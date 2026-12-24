"""Return actual compiler failures to forked teams; atomic repair candidates.
The scalar target remains conditional on the real Wilson minorization estimate.
"""
from pathlib import Path
import json,re,subprocess,time
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import mlx.core as mx
import numpy as np
parents=[]
for i in (1,3,4):
    p=root/f'NeoYMConductanceFinalist{i}.lean.audit.txt'
    if p.exists():
        log=p.read_text()
        if 'error:' in log:
            parents.append({'team':i,'file':f'NeoYMConductanceFinalist{i}.lean','diagnostic':log[-2000:]})
goals=[
 ("complement_half","∀ p q : ℝ, p ≤ 1/2 → q = 1-p → 1/2 ≤ q"),
 ("product_nonnegative","∀ e p : ℝ, 0 < e → 0 ≤ p → 0 ≤ e*p"),
 ("monotone_half","∀ r q : ℝ, 0 ≤ r → 1/2 ≤ q → r/2 ≤ r*q"),
 ("half_reassociate","∀ e p : ℝ, (e/2)*p = (e*p)/2"),
 ("flow_chain","∀ a b c : ℝ, a ≤ b → b ≤ c → a ≤ c")
]
grammar=[('arithmetic','intros; linarith',8),('nonlinear','intros; nlinarith',8),('positivity','intros; positivity',5),('rewrite','intros; ring',4),('retrieval','intros; exact?',0),('structural','intros; gcongr',7)]
head="""import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
namespace NeoYMConductanceRepair
"""
scores=mx.array(np.stack([feature(g) for _,g in goals]))@MXW.T;mx.eval(scores);scores=np.asarray(scores)
parts=[head];rows=[]
for i,(name,g) in enumerate(goals):
    # Each atomic team evaluates its learned rankings and submits a limited
    # distinct alternative portfolio, never the timed-out whole-goal search.
    ranked=sorted([dict(family=f,tactic=t,score=float(scores[i,k])) for f,t,k in grammar],key=lambda x:x['score'],reverse=True)
    choices=[x for x in ranked if x['family']!='retrieval'][:5]
    decl="neo_"+name
    body="first\n"+'\n'.join("    | ("+x['tactic']+"; done)" for x in choices)
    parts.append(f"set_option maxHeartbeats 60000 in\ntheorem {decl} : {g} := by\n  {body}\n#print axioms {decl}\n")
    rows.append({'goal':name,'statement':g,'team':i,'ranked':ranked,'submitted':choices,'declaration':decl})
parts.append('end NeoYMConductanceRepair')
src=root/'NeoYMConductanceRepair.lean';src.write_text('\n'.join(parts))
report={'checkpoint':CHECKPOINT,'parents':parents,'teams':len(rows),'proposals':len(rows)*len(grammar),'drafts':rows}
(root/'neo-ym-conductance-repair-ledger.json').write_text(json.dumps(report,indent=2))
print("REPAIR",len(parents),"parent teams",len(rows),"atomic jobs",flush=True)
z=subprocess.run([str(LAKE),"env",str(LEAN),str(src)],cwd=MATHLIB,capture_output=True,text=True,timeout=120)
log=z.stdout+z.stderr;(root/'NeoYMConductanceRepair-audit.txt').write_text(log)
for row in rows:
    decl="NeoYMConductanceRepair."+row['declaration']
    m=re.search(r"'"+decl+r"' depends on axioms: \[([^\]]*)\]",log)
    ax=[x.strip() for x in m[1].split(',')] if m else ([] if f"'{decl}' does not depend on any axioms" in log else None)
    row['verified']=ax is not None and all(x in ('propext','Classical.choice','Quot.sound') for x in ax)
    row['axioms']=ax
report['verifiedGoals']=[r['goal'] for r in rows if r['verified']]
(root/'neo-ym-conductance-repair-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps({'verifiedGoals':report['verifiedGoals'],'total':len(rows),'fileCompiled':z.returncode==0}),flush=True)
