"""Eight proposals per atomic goal, carrying the previous team's notebook.
No handwritten proof body. Reuse the existing generic tactic grammar.
"""
from pathlib import Path
import json,re,subprocess
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import mlx.core as mx
import numpy as np
prior=json.loads((root/'neo-ym-volume-retake-ledger.json').read_text())
goals=[
 ("threshold_eventual","∀ (f : ℕ → ℝ) (e : ℝ), Tendsto f atTop (𝓝 0) → 0 < e → ∀ᶠ n in atTop, f n < e"),
 ("eventual_witness","∀ (P : ℕ → Prop), (∀ᶠ n in atTop, P n) → ∃ n, P n")
]
grammar=[("intros; exact?",0),("intros; apply?",0),("intros; solve_by_elim",7),("intros; aesop",7),("intros; simp_all",4),("intros; grind",9),("intros; first | exact? | assumption",0),("intros; first | solve_by_elim | exact?",7)]
head=(root/'NeoYMVolumeObstruction.lean').read_text().split('set_option maxHeartbeats')[0].replace('namespace NeoYMVolumeObstruction','namespace NeoYMObstructionAtoms')
parts=[head];rows=[]
for i,(name,goal) in enumerate(goals):
    x=mx.array(feature(goal+prior["inheritedDiagnostic"][-1000:]))@MXW.T;mx.eval(x);a=np.asarray(x)
    candidates=[{'instance':k,'parentInstance':k%4,'tactic':t,'score':float(a[j]),'inheritedNotes':True} for k,(t,j) in enumerate(grammar)]
    ranked=sorted(candidates,key=lambda r:r['score'],reverse=True)
    # Eight members vote by ranked utility; submit one portfolio per atomic goal,
    # with distinct tactics and heartbeat budget, never an instructor proof.
    decl='neo_'+name
    parts.append(f"set_option maxHeartbeats 100000 in\ntheorem {decl} : {goal} := by\n  first\n"+'\n'.join("    | ("+c['tactic']+"; done)" for c in ranked)+f"\n#print axioms {decl}\n")
    rows.append({'goal':name,'statement':goal,'ranked':ranked,'declaration':decl,'inheritedFrom':'no_uniform_floor'})
parts.append('end NeoYMObstructionAtoms')
src=root/'NeoYMObstructionAtoms.lean';src.write_text('\n'.join(parts))
report={'checkpoint':CHECKPOINT,'teams':2,'instances':16,'drafts':rows,'parent':prior['drafts'],'scope':'scalar diagnostic only, not Wilson theorem'}
(root/'neo-ym-obstruction-atoms-ledger.json').write_text(json.dumps(report,indent=2))
print("FORKED TWO ATOMIC GOALS, SIXTEEN PROPOSALS",flush=True)
z=subprocess.run([str(LAKE),"env",str(LEAN),str(src)],cwd=MATHLIB,text=True,capture_output=True,timeout=120)
log=z.stdout+z.stderr;(root/'NeoYMObstructionAtoms-audit.txt').write_text(log)
for row in rows:
    d='NeoYMObstructionAtoms.'+row['declaration'];m=re.search(r"'"+re.escape(d)+r"' depends on axioms: \[([^\]]*)\]",log)
    ax=[s.strip() for s in m[1].split(',')] if m else ([] if f"'{d}' does not depend on any axioms" in log else None)
    row['verified']=ax is not None and all(s in ('propext','Classical.choice','Quot.sound') for s in ax)
    row['axioms']=ax
report['verifiedGoals']=[x['goal'] for x in rows if x['verified']]
(root/'neo-ym-obstruction-atoms-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps({'verifiedGoals':report['verifiedGoals'],'compiled':z.returncode==0}))
