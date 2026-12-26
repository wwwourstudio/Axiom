"""Transactional index of the immutable DAG ready set; caller owns transaction."""
BASE="""j.state='queued' AND j.attempt<2 AND NOT EXISTS(
 SELECT 1 FROM deps d JOIN jobs p ON p.id=d.required WHERE d.job=j.id AND p.state<>d.kind)"""
def schema(c):
 c.executescript("""
CREATE TABLE IF NOT EXISTS ready(job TEXT PRIMARY KEY REFERENCES jobs(id),seq INTEGER NOT NULL UNIQUE);
CREATE TABLE IF NOT EXISTS frontier_meta(version INT PRIMARY KEY);
CREATE INDEX IF NOT EXISTS deps_required_kind_job ON deps(required,kind,job);
CREATE INDEX IF NOT EXISTS jobs_active_deadline ON jobs(deadline) WHERE state='leased';
""")
def bootstrap(c):
 if not c.execute('SELECT 1 FROM frontier_meta WHERE version=1').fetchone():
  c.execute('DELETE FROM ready')
  c.execute('INSERT INTO ready SELECT j.id,j.rowid FROM jobs j WHERE '+BASE)
  c.execute('INSERT INTO frontier_meta VALUES(1)')
def refresh(c,job):
 c.execute('DELETE FROM ready WHERE job=?',(job,))
 c.execute('INSERT INTO ready SELECT j.id,j.rowid FROM jobs j WHERE j.id=? AND '+BASE,(job,))
def children(c,job):
 c.execute('DELETE FROM ready WHERE job IN (SELECT job FROM deps WHERE required=?)',(job,))
 c.execute('INSERT INTO ready SELECT j.id,j.rowid FROM jobs j WHERE j.id IN (SELECT job FROM deps WHERE required=?) AND '+BASE,(job,))
def recover(c,now):
 rows=list(c.execute("SELECT id,attempt FROM jobs WHERE state='leased' AND deadline<=?",(now,)))
 for r in rows:
  c.execute("UPDATE jobs SET state=?,lease=NULL,owner=NULL,deadline=NULL WHERE id=?",('exhausted' if r['attempt']>=2 else 'queued',r['id']))
  refresh(c,r['id'])
 return len(rows)
def active(c):
 return c.execute("SELECT count(*) FROM jobs WHERE state='leased'").fetchone()[0]
def next_ready(c):
 return c.execute('SELECT j.* FROM ready r CROSS JOIN jobs j ON j.id=r.job WHERE '+BASE+' ORDER BY r.seq LIMIT 1').fetchone()
def take(c,job):
 c.execute('DELETE FROM ready WHERE job=?',(job,))
def consistency(c):
 expected=[r[0] for r in c.execute('SELECT j.id FROM jobs j WHERE '+BASE+' ORDER BY j.rowid')]
 actual=[r[0] for r in c.execute('SELECT job FROM ready ORDER BY seq')]
 return expected==actual, len(expected)

