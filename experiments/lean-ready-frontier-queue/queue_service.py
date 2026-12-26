"""Local bounded native Lean proof queue. No remote socket or arbitrary user source."""
import argparse, contextlib, fcntl, hashlib, hmac, json, os, pathlib, secrets, shutil, signal, sqlite3, subprocess, sys, tempfile, time
import frontier
if not __debug__: raise RuntimeError('Validation requires normal Python')
P=pathlib.Path
ROOT=P(__file__).resolve().parent
STATE=ROOT/'state'
TOOL=P.home()/'NeoRuntime/lean/lean-4.37.0-rc2-darwin_aarch64'
ORIGINAL=P.home()/'NeoRuntime/neo_lean_verifier_pool.py'
PIN='97c12b4b3a30da846df0acb6ea9bedffa21428ea'
POOL_SHA='35d4595cfca503afdc590f479014fa56c5bfe6cfbdce38d08072dcd79a50a92f'
SOURCE={
'Independent':("theorem fixture_independent (n : Nat) : n=n := rfl\n#print axioms fixture_independent\n",[],None),
'PrerequisiteFailed':("theorem fixture_zero_add_failed (n : Nat) : 0+n=n := by rfl\n#print axioms fixture_zero_add_failed\n",[],None),
'Prerequisite':("theorem fixture_zero_add (n : Nat) : 0+n=n := Nat.zero_add n\n#print axioms fixture_zero_add\n",[],'PrerequisiteFailed'),
'Dependent':("import Prerequisite\nimport Independent\ntheorem fixture_dependent (n : Nat) : 0+n=n ∧ n=n := ⟨fixture_zero_add n, fixture_independent n⟩\n#print axioms fixture_dependent\n",['Prerequisite','Independent'],None)}
def dig(b):return hashlib.sha256(b).hexdigest()
def enc(v):return json.dumps(v,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode()
def fh(p):return dig(p.read_bytes())
def spec(n):
 s,d,a=SOURCE[n]
 return dict(name=n,source=dig(s.encode()),toolchain=PIN,pool=POOL_SHA,imports={k:jid(k) for k in d},branch=jid(a) if a else None)
def jid(n):return dig(enc(spec(n)))
@contextlib.contextmanager
def tx(c):
 c.execute('BEGIN IMMEDIATE')
 try:yield;c.commit()
 except BaseException:c.rollback();raise
def init():
 os.umask(0o077);STATE.mkdir(mode=0o700,exist_ok=True);(STATE/'objects').mkdir(mode=0o700,exist_ok=True)
 c=sqlite3.connect(STATE/'queue.sqlite',isolation_level=None,timeout=5);c.row_factory=sqlite3.Row
 c.execute('PRAGMA foreign_keys=ON');c.execute('PRAGMA journal_mode=WAL');c.execute('PRAGMA synchronous=FULL')
 c.executescript("""
CREATE TABLE IF NOT EXISTS workers(id TEXT PRIMARY KEY,token_hash TEXT NOT NULL,enabled INTEGER NOT NULL DEFAULT 1);
CREATE TABLE IF NOT EXISTS jobs(id TEXT PRIMARY KEY,name TEXT UNIQUE NOT NULL,spec TEXT NOT NULL,state TEXT NOT NULL DEFAULT 'queued',attempt INTEGER NOT NULL DEFAULT 0,lease TEXT,owner TEXT,deadline REAL,artifact TEXT);
CREATE TABLE IF NOT EXISTS deps(job TEXT REFERENCES jobs(id),required TEXT REFERENCES jobs(id),kind TEXT NOT NULL,PRIMARY KEY(job,required));
CREATE TABLE IF NOT EXISTS receipts(job TEXT REFERENCES jobs(id),lease TEXT NOT NULL,receipt TEXT NOT NULL,sha TEXT NOT NULL,PRIMARY KEY(job,lease));
""")
 frontier.schema(c)
 with tx(c):
  for n in SOURCE:
   c.execute('INSERT OR IGNORE INTO jobs(id,name,spec) VALUES(?,?,?)',(jid(n),n,enc(spec(n)).decode()))
   assert json.loads(c.execute('SELECT spec FROM jobs WHERE id=?',(jid(n),)).fetchone()[0])==spec(n)
   for d in SOURCE[n][1]:c.execute('INSERT OR IGNORE INTO deps VALUES(?,?,?)',(jid(n),jid(d),'accepted'))
   if SOURCE[n][2]:c.execute('INSERT OR IGNORE INTO deps VALUES(?,?,?)',(jid(n),jid(SOURCE[n][2]),'rejected'))
  frontier.bootstrap(c)
 return c
def register(c,w):
 if w not in ('mac-approved','cloud-approved'):raise ValueError('worker not approved')
 token=secrets.token_hex(32);f=STATE/(w+'.token')
 fd=os.open(f,os.O_CREAT|os.O_EXCL|os.O_WRONLY,0o600)
 with os.fdopen(fd,'w') as h:h.write(token)
 try:
  with tx(c):c.execute('INSERT INTO workers(id,token_hash) VALUES(?,?)',(w,dig(token.encode())))
 except BaseException:f.unlink();raise
def auth(c,w,t):
 r=c.execute('SELECT token_hash,enabled FROM workers WHERE id=?',(w,)).fetchone()
 if not r or not r['enabled'] or not hmac.compare_digest(r['token_hash'],dig(t.encode())):raise PermissionError('worker rejected')
def claim(c,w,t,ttl=120):
 with tx(c):
  auth(c,w,t);now=time.time()
  frontier.recover(c,now)
  if frontier.active(c):return None
  r=frontier.next_ready(c)
  if not r:return None
  c.execute("UPDATE jobs SET state='leased',attempt=attempt+1,lease=?,owner=?,deadline=? WHERE id=?",(secrets.token_hex(16),w,now+ttl,r['id']))
  frontier.take(c,r['id'])
  return dict(c.execute('SELECT * FROM jobs WHERE id=?',(r['id'],)).fetchone())
def admit(c,w,t,j,r,obj=None):
 assert (r['job'],r['lease'],r['worker'],r['source'],r['pool'])==(j['id'],j['lease'],w,spec(j['name'])['source'],POOL_SHA)
 assert PIN in r['toolchain']
 a=r['native'];assert a['sourceSHA256']==r['source'] and a['file']==j['name']+'.lean'
 assert r['accepted']==(a['nativeExitCode']==0 and a['verified'] is True and a['axiomAudits']>0 and 'sorryAx' not in r['log'])
 data=enc(r);sha=dig(data)
 with tx(c):
  auth(c,w,t)
  old=c.execute('SELECT sha FROM receipts WHERE job=? AND lease=?',(j['id'],j['lease'])).fetchone()
  if old:
   if old[0]!=sha:raise ValueError('conflicting receipt')
   return 'duplicate'
  f=c.execute('SELECT * FROM jobs WHERE id=?',(j['id'],)).fetchone()
  if f['state']!='leased' or f['lease']!=j['lease'] or f['owner']!=w or f['deadline']<=time.time():raise ValueError('stale lease')
  if r['accepted']:
   assert obj and fh(obj)==r['artifact']
   dest=STATE/'objects'/r['artifact']
   if dest.exists():assert fh(dest)==r['artifact']
   else:
    tmp=dest.with_suffix('.tmp');shutil.copyfile(obj,tmp)
    with tmp.open('rb') as h:os.fsync(h.fileno())
    os.replace(tmp,dest)
    fd=os.open(dest.parent,os.O_RDONLY)
    try:os.fsync(fd)
    finally:os.close(fd)
  else:assert obj is None
  c.execute('INSERT INTO receipts VALUES(?,?,?,?)',(j['id'],j['lease'],data.decode(),sha))
  c.execute('UPDATE jobs SET state=?,artifact=?,deadline=NULL WHERE id=?',('accepted' if r['accepted'] else 'rejected',r.get('artifact'),j['id']))
  frontier.children(c,j['id'])
 return 'admitted'
def native(c,w,t,j,lockfd=None):
 assert fh(ORIGINAL)==POOL_SHA
 ver=subprocess.check_output([str(TOOL/'bin/lean'),'--version'],text=True,timeout=5);assert PIN in ver
 n=j['name'];s=spec(n);assert j['id']==jid(n) and json.loads(j['spec'])==s
 with tempfile.TemporaryDirectory(prefix='run-',dir=STATE) as x:
  x=P(x);home=x/'home';project=x/'project';lib=project/'.lake/build/lib/lean';lib.mkdir(parents=True)
  (home/'NeoRuntime/lean').mkdir(parents=True);(home/'NeoRuntime/lean'/TOOL.name).symlink_to(TOOL);(home/'NeoRuntime/mathlib4').symlink_to(project)
  (project/'lakefile.toml').write_text('name = "AxiomQueueFixture"\n[[lean_lib]]\nname = "AxiomQueueFixture"\n')
  (project/'lean-toolchain').write_text('leanprover/lean4:v4.37.0-rc2\n')
  imports={}
  for d in SOURCE[n][1]:
   r=c.execute('SELECT state,artifact FROM jobs WHERE id=?',(jid(d),)).fetchone()
   assert r['state']=='accepted';obj=STATE/'objects'/r['artifact'];assert fh(obj)==r['artifact'];shutil.copyfile(obj,lib/(d+'.olean'));imports[d]=r['artifact']
  src=lib/(n+'.lean');src.write_text(SOURCE[n][0]);assert fh(src)==s['source']
  pool=x/'pool.py';code=ORIGINAL.read_text();old="str(binpath/'lean'),str(path)"
  assert code.count(old)==1;pool.write_text(code.replace(old,"str(binpath/'lean'),'--root='+str(path.parent),'-o',str(path.with_suffix('.olean')),str(path)"))
  proc=subprocess.Popen([sys.executable,str(pool),'--workers','1',str(src)],env={**os.environ,'HOME':str(home)},stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True,start_new_session=True,pass_fds=(() if lockfd is None else (lockfd,)))
  try:out,err=proc.communicate(timeout=45)
  except subprocess.TimeoutExpired:os.killpg(proc.pid,signal.SIGKILL);proc.communicate();raise RuntimeError('timeout leaves recoverable lease')
  assert proc.returncode==0 and len(out)+len(err)<65536
  ledger=json.loads((home/'NeoRuntime/neo-verifier-pool-ledger.json').read_text());assert len(ledger['jobs'])==1
  a=ledger['jobs'][0];assert a['sourceSHA256']==s['source']
  log=(home/'NeoRuntime/neo-verifier-pool-audits'/(n+'.lean.txt')).read_text();assert len(log)<65536
  ok=a['verified'] is True and a['nativeExitCode']==0 and a['axiomAudits']>0 and 'sorryAx' not in log
  if not ok and not(a['nativeExitCode']==1 and 'sorryAx' in log and 'error:' in log):raise RuntimeError('infrastructure or unexpected failure; no rejection receipt')
  obj=src.with_suffix('.olean') if ok else None
  if ok:assert obj.is_file() and obj.stat().st_size<1048576
  r=dict(job=j['id'],lease=j['lease'],worker=w,source=s['source'],pool=POOL_SHA,toolchain=ver.strip(),imports=imports,accepted=ok,artifact=fh(obj) if obj else None,native=a,log=log)
  assert admit(c,w,t,j,r,obj)=='admitted';assert admit(c,w,t,j,r,obj)=='duplicate'
  return r
def serve(c,w,t,count=4):
 auth(c,w,t);records=[]
 with (STATE/'worker.lock').open('a') as lock:
  fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
  for _ in range(count):
   j=claim(c,w,t)
   if j is None:break
   records.append(native(c,w,t,j,lock.fileno()))
 return records
def status(c):return dict(jobs=[dict(r) for r in c.execute('SELECT name,state,attempt,artifact FROM jobs ORDER BY rowid')],receipts=c.execute('SELECT count(*) FROM receipts').fetchone()[0])
def main():
 p=argparse.ArgumentParser();p.add_argument('command',choices=['init','register','serve','status','export']);p.add_argument('--worker',choices=['mac-approved','cloud-approved'],default='mac-approved');p.add_argument('--max-jobs',type=int,choices=range(1,5),default=4);a=p.parse_args();c=init()
 if a.command=='register':register(c,a.worker)
 if a.command=='serve':
  rs=serve(c,a.worker,(STATE/(a.worker+'.token')).read_text(),a.max_jobs);print(json.dumps(dict(processed=len(rs),accepted=sum(r['accepted'] for r in rs))))
 if a.command=='export':print(json.dumps(dict(status=status(c),receipts=[json.loads(r[0]) for r in c.execute('SELECT receipt FROM receipts ORDER BY rowid')]),indent=2))
 else:print(json.dumps(status(c),indent=2))
if __name__=='__main__':main()

