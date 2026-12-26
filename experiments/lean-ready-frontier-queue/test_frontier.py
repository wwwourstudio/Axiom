"""Metadata-only tests, no Lean call or fabricated native proof receipt."""
import json,pathlib,sqlite3,tempfile,time,statistics,secrets,threading
import frontier as f
import queue_service as q
def connect(p):
 c=sqlite3.connect(p,timeout=5,isolation_level=None);c.row_factory=sqlite3.Row;c.execute('PRAGMA journal_mode=WAL');c.execute('PRAGMA synchronous=FULL');return c
def build(c,n):
 c.executescript("""CREATE TABLE jobs(id TEXT PRIMARY KEY,name TEXT,state TEXT,attempt INT DEFAULT 0,lease TEXT,owner TEXT,deadline REAL,artifact TEXT);CREATE TABLE deps(job TEXT,required TEXT,kind TEXT,PRIMARY KEY(job,required));""")
 c.executemany('INSERT INTO jobs(id,name,state) VALUES(?,?,?)',[(i,i,'queued') for i in ['rootA','rootB','independent','failure','branch']+[f'child{x:05}' for x in range(n)]])
 c.executemany('INSERT INTO deps VALUES(?,?,?)',[(f'child{x:05}','rootA','accepted') for x in range(n)]+[(f'child{x:05}','rootB','accepted') for x in range(0,n,2)]+[('branch','failure','rejected')]);f.schema(c)
 with q.tx(c):f.bootstrap(c)
def eq(c,n):
 v=f.consistency(c);assert v==(True,n),v
def terminal(c,node,state):
 # Test-only synthetic metadata transition, no proof receipt.
 with q.tx(c):
  c.execute('UPDATE jobs SET state=? WHERE id=?',(state,node));f.take(c,node);f.children(c,node)
def reserve_meta(c,worker,now,ttl,global_cap=3,worker_cap=1):
 # Model of bounded reservations only; not service or native admission.
 with q.tx(c):
  f.recover(c,now)
  if f.active(c)>=global_cap:return None
  if c.execute("SELECT count(*) FROM jobs WHERE state='leased' AND owner=?",(worker,)).fetchone()[0]>=worker_cap:return None
  j=f.next_ready(c)
  if j is None:return None
  lease=secrets.token_hex(8)
  c.execute("UPDATE jobs SET state='leased',attempt=attempt+1,lease=?,owner=?,deadline=? WHERE id=?",(lease,worker,now+ttl,j['id']));f.take(c,j['id'])
  return (j['id'],lease)
def run(n):
 with tempfile.TemporaryDirectory() as d:
  p=str(pathlib.Path(d)/'q.sqlite');c=connect(p);build(c,n);eq(c,4)
  t=time.perf_counter_ns();terminal(c,'rootA','accepted');ta=(time.perf_counter_ns()-t)/1000;eq(c,n//2+3)
  t=time.perf_counter_ns();terminal(c,'rootB','accepted');tb=(time.perf_counter_ns()-t)/1000;eq(c,n+2)
  terminal(c,'failure','accepted');eq(c,n+1) # failure branch stays blocked
  c.close();c=connect(p);f.schema(c)
  with q.tx(c):f.bootstrap(c)
  eq(c,n+1) # restart
  results=[];gate=threading.Barrier(3)
  def worker(i):
   cc=connect(p);gate.wait();results.append((i,reserve_meta(cc,str(i),0,10)));cc.close()
  ts=[threading.Thread(target=worker,args=(i,)) for i in range(3)]
  for x in ts:x.start()
  for x in ts:x.join()
  assert len(results)==3 and all(r[1] for r in results) and len({r[1][0] for r in results})==3;eq(c,n-2)
  assert reserve_meta(c,'fourth',0,10) is None
  old=dict(results)[0];c.execute("UPDATE jobs SET deadline=-1 WHERE id=?",(old[0],)) # only one expiry
  retry=reserve_meta(c,'0',0,10);assert retry[0]==old[0] and retry[1]!=old[1];eq(c,n-2)
  assert reserve_meta(c,'0',0,10) is None
  c.execute("UPDATE jobs SET deadline=-1 WHERE id=?",(retry[0],))
  with q.tx(c):assert f.recover(c,0)==1
  assert c.execute('SELECT state FROM jobs WHERE id=?',(retry[0],)).fetchone()[0]=='exhausted';eq(c,n-2)
  # Late worker has mismatched lease; no other reservations changed.
  assert c.execute('SELECT lease FROM jobs WHERE id=?',(old[0],)).fetchone()[0] is None
  assert f.active(c)==2
  c.close()
  return {'n':n,'rootA_publish_wall_us':round(ta,2),'rootB_publish_wall_us':round(tb,2),'oracle_all_stages':True,'distinct_concurrent_metadata_leases':3,'fourth_blocked':True,'single_expiry_isolation':True,'two_attempt_cap':True,'bad_branch_stays_blocked':True}
def branch_rejected():
 with tempfile.TemporaryDirectory() as d:
  c=connect(str(pathlib.Path(d)/'b.sqlite'));build(c,100);terminal(c,'failure','rejected');eq(c,4);assert c.execute("SELECT 1 FROM ready WHERE job='branch'").fetchone()
def real_claim_control():
 with tempfile.TemporaryDirectory() as d:
  q.STATE=pathlib.Path(d)/'state';c=q.init();q.register(c,'cloud-approved');token=(q.STATE/'cloud-approved.token').read_text()
  assert f.consistency(c)==(True,2)
  try:q.claim(c,'cloud-approved','wrong');raise AssertionError('auth')
  except PermissionError:pass
  old=q.claim(c,'cloud-approved',token,.001);assert f.consistency(c)==(True,1);c.close();time.sleep(.003)
  c=q.init();new=q.claim(c,'cloud-approved',token);assert new['id']==old['id'] and new['attempt']==2 and new['lease']!=old['lease']
  assert f.consistency(c)==(True,1);assert q.claim(c,'cloud-approved',token) is None
  assert c.execute('SELECT count(*) FROM receipts').fetchone()[0]==0;c.close()
branch_rejected();real_claim_control()
print(json.dumps({'scope':'metadata only, actual patched queue claim used; synthetic state transitions never admitted as proofs; multi-lease metadata prototype only','samples':[run(n) for n in (100,1000,10000)],'rejected_branch_unlocked':True,'actual_patch_auth_lease_restart':True,'native_rerun':'blocked Mac offline/cloud toolchain reset'},indent=2))

