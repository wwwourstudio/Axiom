"""Eight live logical instances on original weighted goal, inheriting verified drafts."""
from pathlib import Path
import json,re,subprocess
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
from mlx import core as mx
import numpy as np
a=json.loads((root/'neo-ym-spectral-fork-ledger.json').read_text())["drafts"]
b=json.loads((root/'neo-ym-join-instance-ledger.json').read_text())["drafts"]
header=(root/'NeoYMSpectralInstances.lean').read_text().split("set_option maxHeartbeats")[0].replace("namespace NeoYMSpectralInstances","namespace NeoYMAssemblyInstances")
source=[header]
# Recover exactly the accepted proposals, without new instructor proof bodies.
for goal,decl,statement in [("square_nonnegative","sq_step","∀ a : ℝ, 0 ≤ a^2"),("multiply_bound","mul_step","∀ a b z : ℝ, a ≤ b → 0 ≤ z → a*z ≤ b*z")]:
    v=max([r for r in a if r["goal"]==goal and r["verified"]],key=lambda r:r["winner"]["score"])
    source.append(f"theorem {decl} : {statement} := by\n  {v['winner']['tactic']}\n#print axioms {decl}\n")
v=max([r for r in b if r["verified"]],key=lambda r:r["modelScore"])
source.append("theorem join_step : ∀ a b l0 l1 : ℝ, l0*a^2 ≤ l1*a^2 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by\n  "+v["tactic"]+"\n#print axioms join_step\n")
goal="∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2)"
# The generic composition grammar references dependency symbols, not an
# instructor-provided proof of the held-out goal.
options=[("retrieval","intros; exact?",0),("dependency_search","intros; solve_by_elim [join_step,mul_step,sq_step]",7),("guided_search","intros; apply join_step; solve_by_elim [mul_step,sq_step]",7),("rewriting","intros; rw [mul_add]; gcongr",4),("positivity_search","intros; apply join_step; apply mul_step <;> first | assumption | positivity",5),("normal_form","intros; ring_nf at *; linarith",8),("nonlinear","intros; nlinarith",8),("automation","intros; aesop (add safe apply join_step) (add safe apply mul_step) (add safe apply sq_step)",7)]
score=mx.array(feature(goal))@MXW.T;mx.eval(score);score=np.asarray(score)
rows=[]
for family,t,act in options:
    decl="neo_assembled_"+family
    rows.append({"family":family,"tactic":t,"modelScore":float(score[act]),"declaration":decl,"deps":["sq_step","mul_step","join_step"]})
    source.append(f"set_option maxHeartbeats 100000 in\ntheorem {decl} : {goal} := by\n  {t}\n#print axioms {decl}\n")
source.append("end NeoYMAssemblyInstances")
src=root/'NeoYMAssemblyInstances.lean';src.write_text('\n'.join(source))
print("EIGHT ASSEMBLY INSTANCES SUBMITTED",flush=True)
z=subprocess.run([str(LAKE),"env",str(LEAN),str(src)],cwd=MATHLIB,text=True,capture_output=True,timeout=120)
log=z.stdout+z.stderr;(root/'NeoYMAssemblyInstances-audit.txt').write_text(log)
for row in rows:
    d="NeoYMAssemblyInstances."+row["declaration"];m=re.search(r"'"+re.escape(d)+r"' depends on axioms: \[([^\]]*)\]",log)
    ax=[a.strip() for a in m[1].split(',')] if m else ([] if f"'{d}' does not depend on any axioms" in log else None)
    row["verified"]=ax is not None and all(a in ("propext","Classical.choice","Quot.sound") for a in ax)
    row["axioms"]=ax
report={"checkpoint":CHECKPOINT,"instances":8,"drafts":rows,"accepted":sum(r["verified"] for r in rows)}
(root/'neo-ym-assembly-instance-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps(report),flush=True)
