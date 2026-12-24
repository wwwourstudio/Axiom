import json, pathlib, subprocess, tempfile, time, hashlib, re, concurrent.futures
root=pathlib.Path('/tmp/neo-fresh3')
lean='/tmp/axiom-pinned37/lean-4.37.0-rc2-linux/bin/lean'
import sys
partition=sys.argv[1]
assert partition in ('development','test')
tasks=[r for r in json.loads((root/'tasks.json').read_text()) if (r['split']=='test')==(partition=='test')]
actions=['rfl','simp','intros; omega','decide','simp_all; omega','exact?','grind']
allowed={'propext','Classical.choice','Quot.sound'}
def one(t, tactic, control=False):
    s='import Lean\nset_option autoImplicit false\nset_option maxHeartbeats 100000\nuniverse u\ntheorem neo_fresh_task : '+t['statement']+' := by\n  '+tactic+'\n#print axioms neo_fresh_task\n'
    start=time.monotonic()
    with tempfile.TemporaryDirectory(dir=root) as d:
        f=pathlib.Path(d)/'Task.lean'; f.write_text(s)
        try:
            p=subprocess.run([lean,str(f)],capture_output=True,text=True,timeout=20)
            out=p.stdout+'\n'+p.stderr
            m=re.search(r"'neo_fresh_task' depends on axioms: \[([^]]*)\]",out)
            axioms=[a.strip() for a in m.group(1).split(',') if a.strip()] if m else [] if "'neo_fresh_task' does not depend on any axioms" in out else None
            status='verified' if p.returncode==0 and axioms is not None and set(axioms)<=allowed else 'rejected'
            if p.returncode<0 or 'out of memory' in out.lower(): status='unavailable'
        except subprocess.TimeoutExpired: out='timeout'; axioms=None;status='unavailable'
    return {'tactic':tactic,'status':status,'ms':round((time.monotonic()-start)*1000,1),'axioms':axioms,'sourceHash':hashlib.sha256(s.encode()).hexdigest(),'diagnostic':out.strip()[-700:]}
def row(t):
    c=one(t,t['reference'],True)
    attempts=[one(t,a) for a in actions] if c['status']=='verified' else []
    return {**t,'control':c,'attempts':attempts,'admitted':c['status']=='verified'}
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as ex:
    rows=list(ex.map(row,tasks))
(root/(partition+'-results.json')).write_text(json.dumps(rows,indent=2)+'\n')
print(json.dumps({'controls':{k:sum(r['control']['status']==k for r in rows) for k in ['verified','rejected','unavailable']},'attempts':{k:sum(a['status']==k for r in rows for a in r['attempts']) for k in ['verified','rejected','unavailable']},'solved':sum(any(a['status']=='verified' for a in r['attempts']) for r in rows),'failures':[r['id'] for r in rows if not r['admitted']]}))
