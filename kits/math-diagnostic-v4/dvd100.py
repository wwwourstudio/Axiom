import json, subprocess, tempfile, time, re, pathlib, hashlib, concurrent.futures, sys
root=pathlib.Path('/tmp/neo-lean-exam')
lean=root/'lean-4.37.0-rc2-linux/bin/lean'
tasks=json.loads((root/'dvd100.json').read_text())
actions=["exact?","grind","intros; solve_by_elim [Nat.dvd_add, Nat.dvd_trans, Nat.dvd_mul_left, Nat.dvd_mul_right, Nat.dvd_refl]","intros; solve_by_elim (config := {maxDepth := 8}) [Nat.dvd_add, Nat.dvd_trans, Nat.dvd_mul_left, Nat.dvd_mul_right, Nat.dvd_refl]"]
def attempt(task,tactic):
    source=f"import Lean\nset_option maxHeartbeats 200000\nset_option warningAsError false\nuniverse u v\ntheorem neo_task : {task['statement']} := by\n  {tactic}\n#print axioms neo_task\n"
    with tempfile.TemporaryDirectory(dir=root) as dirname:
        p=pathlib.Path(dirname)/'Task.lean';p.write_text(source)
        start=time.monotonic()
        try:
            a=subprocess.run([str(lean),str(p)],capture_output=True,text=True,timeout=12);out=a.stdout+'\n'+a.stderr
            m=re.search(r"'neo_task' depends on axioms: \[([^\]]*)\]",out)
            ax=[] if "does not depend on any axioms" in out else ([x.strip() for x in m.group(1).split(',') if x.strip()] if m else None)
            verified=a.returncode==0 and ax is not None and all(x in ['propext','Classical.choice','Quot.sound'] for x in ax) and 'sorryAx' not in out
            return {'tactic':tactic,'status':'verified' if verified else 'rejected','ms':(time.monotonic()-start)*1000,'axioms':ax,'sourceHash':hashlib.sha256(source.encode()).hexdigest(),'diagnostic':out[-550:] if not verified else ''}
        except subprocess.TimeoutExpired: return {'tactic':tactic,'status':'timeout','ms':12000,'axioms':None,'sourceHash':hashlib.sha256(source.encode()).hexdigest()}
def main():
    with concurrent.futures.ThreadPoolExecutor(max_workers=6) as ex:
        controls=list(ex.map(lambda t:attempt(t,t['reference']),tasks))
        jobs=[(i,a) for i,c in enumerate(controls) if c['status']=='verified' for a in (actions if tasks[i]['split']!='train' else actions[2:])]
        print(f"Controls verified {sum(c['status']=='verified' for c in controls)}/{len(controls)}; {len(jobs)} tactics",flush=True)
        results=list(ex.map(lambda j:(j[0],attempt(tasks[j[0]],j[1])),jobs))
    rows=[]
    for i,t in enumerate(tasks):rows.append({**t,'control':controls[i],'attempts':[a for j,a in results if i==j]})
    (root/'dvd100-results.json').write_text(json.dumps(rows,ensure_ascii=False))
    print(json.dumps({'controls':sum(c['status']=='verified' for c in controls),'attempts':len(results),'verified':sum(a['status']=='verified' for _,a in results),'timeouts':sum(a['status']=='timeout' for _,a in results),'families':{f:sum(any(a['status']=='verified' for a in r['attempts']) for r in rows if r['family']==f) for f in {t['family'] for t in tasks}}}),flush=True)
if __name__=='__main__':main()
