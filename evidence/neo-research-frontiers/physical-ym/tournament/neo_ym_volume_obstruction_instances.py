"""Four frozen-Neo instance teams investigate a diagnostic counterexample
to the naive uniform pointwise-minorization route. Not a claim about Wilson law.
For product binary noise, a single row-to-opposite-corner density ratio is
(2p)^N. A fixed p<1/2 makes that ratio tend to zero, even though every
finite transition probability is positive.
"""
from pathlib import Path
import json,re,subprocess
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import mlx.core as mx
import numpy as np
goals=[
 ("positive_each","∀ n : ℕ, 0 < (1/2:ℝ)^n"),
 ("vanishing_ratio","Tendsto (fun n : ℕ => (1/2:ℝ)^n) atTop (𝓝 0)"),
 ("no_uniform_floor","∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e"),
 ("ratio_formula","∀ n : ℕ, (1/4:ℝ)^n / (1/2:ℝ)^n = (1/2:ℝ)^n")
]
header="""import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
open Filter Topology
namespace NeoYMVolumeObstruction
"""
grammar=[('retrieval','exact?',0),('introduction','intros; exact?',0),('simplification','intros; simp',4),('nonlinear','intros; nlinarith',8),('positivity','intros; positivity',5),('rewrite','intros; rw [← div_pow]; norm_num',4),('automation','intros; grind',9),('normalization','intros; norm_num',5)]
scores=mx.array(np.stack([feature(g) for _,g in goals]))@MXW.T;mx.eval(scores);scores=np.asarray(scores)
rows=[];parts=[header]
for i,(name,g) in enumerate(goals):
    ranked=sorted([{"family":f,"tactic":t,"score":float(scores[i,k])} for f,t,k in grammar],key=lambda a:a["score"],reverse=True)
    # Eight candidate members per task, retained as alternative routes in one
    # team finalist. No supplied theorem proof body.
    tactics='\n'.join("    | ("+r["tactic"]+"; done)" for r in ranked)
    decl="neo_"+name
    parts.append(f"set_option maxHeartbeats 100000 in\ntheorem {decl} : {g} := by\n  first\n"+tactics+f"\n#print axioms {decl}\n")
    rows.append({"goal":name,"team":i+1,"statement":g,"ranked":ranked,"declaration":decl})
parts.append("end NeoYMVolumeObstruction")
src=root/'NeoYMVolumeObstruction.lean';src.write_text('\n'.join(parts))
report={"checkpoint":CHECKPOINT,"teams":4,"logicalInstances":32,"drafts":rows,"scope":"diagnostic product-chain obstruction to a generic proof route, not a Wilson counterexample"}
(root/'neo-ym-volume-obstruction-ledger.json').write_text(json.dumps(report,indent=2))
print("FOUR OBSTRUCTION TEAMS SUBMITTED",flush=True)
z=subprocess.run([str(LAKE),"env",str(LEAN),str(src)],cwd=MATHLIB,capture_output=True,text=True,timeout=120)
log=z.stdout+z.stderr;(root/'NeoYMVolumeObstruction-audit.txt').write_text(log)
for row in rows:
    d="NeoYMVolumeObstruction."+row['declaration'];m=re.search(r"'"+re.escape(d)+r"' depends on axioms: \[([^\]]*)\]",log)
    ax=[x.strip() for x in m[1].split(',')] if m else ([] if f"'{d}' does not depend on any axioms" in log else None)
    row['verified']=ax is not None and all(x in ('propext','Classical.choice','Quot.sound') for x in ax)
    row['axioms']=ax
report['verifiedGoals']=[r['goal'] for r in rows if r['verified']]
(root/'neo-ym-volume-obstruction-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps({'verifiedGoals':report['verifiedGoals'],'fileCompiled':z.returncode==0}))
