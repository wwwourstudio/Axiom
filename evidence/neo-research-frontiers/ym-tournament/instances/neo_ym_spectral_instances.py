"""Frozen Neo, finite spectral prerequisites. No instructor proof bodies.
Each logical instance proposes a tactic from a general grammar.
Four different route families submit a finalist independently. Lean grades them.
These are established linear-algebra prerequisites, not the open YM mass gap.
"""
from pathlib import Path
import json, time, re, subprocess, hashlib
root=Path.home()/'NeoRuntime'
# Load the previously validated frozen classifier and feature encoder only,
# never execute the earlier RH experiment or copy proof bodies.
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
from mlx import core as mx
import numpy as np
goals=[
 ("sorted_spectrum","Antitone (hT.eigenvalues hn)"),
 ("eigenvector_action","T (hT.eigenvectorBasis hn i) = (hT.eigenvalues hn i : ℝ) • hT.eigenvectorBasis hn i"),
 ("unit_eigenvector","‖hT.eigenvectorBasis hn i‖ = 1"),
 ("orthogonal_pair","i ≠ j → @inner ℝ E _ (hT.eigenvectorBasis hn i) (hT.eigenvectorBasis hn j) = 0"),
 ("coordinate_cancel","∀ u v : ℝ, v*u+(-u)*v=0"),
 ("weighted_upper","∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2)"),
]
# Existing tactic grammar, no theorem names supplied in the proof bodies.
groups=[
 ("retrieval",[("exact?",0),("solve_by_elim",7),("intros; exact?",0),("intros; solve_by_elim",7)]),
 ("simplification",[("simp",4),("intros; simp_all",4),("simp_all",4),("intros; simpa",4)]),
 ("automation",[("aesop",7),("grind",9),("intros; aesop",7),("intros; grind",9)]),
 ("algebra",[("intros; ring",4),("intros; linarith",8),("intros; nlinarith",8),("intros; positivity",5)])
]
header="""import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic
noncomputable section
namespace NeoYMSpectralInstances
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
variable {d : ℕ} {T : E →ₗ[ℝ] E} (hT : T.IsSymmetric) (hn : Module.finrank ℝ E = d) (i j : Fin d)
"""
# Use only installed narrow imports; Mathlib.Tactic umbrella may not be cached.
header=header.replace("import Mathlib.Tactic\n","")
scores=mx.array(np.stack([feature(g) for _,g in goals]))@MXW.T
mx.eval(scores); scores=np.asarray(scores)
drafts=[]; parts=[header]
for q,(name,goal) in enumerate(goals):
    for group,(family,options) in enumerate(groups):
        # Four logical members rank their distinct drafts, then submit the top tactic.
        ranked=sorted([{"instance":k,"tactic":t,"score":float(scores[q,idx])} for k,(t,idx) in enumerate(options)],key=lambda x:(x["score"],-len(x["tactic"])),reverse=True)
        win=ranked[0]
        decl=f"neo_{name}_{family}"
        parts.append(f"set_option maxHeartbeats 100000 in\ntheorem {decl} : {goal} := by\n  {win['tactic']}\n#print axioms {decl}\n")
        drafts.append({"goal":name,"statement":goal,"team":family,"instances":ranked,"winner":win,"declaration":decl})
parts.append("end NeoYMSpectralInstances\n")
src=root/'NeoYMSpectralInstances.lean';src.write_text('\n'.join(parts))
ledger=root/'neo-ym-spectral-instance-ledger.json'
report={"checkpoint":CHECKPOINT,"logicalTeams":len(drafts),"logicalInstances":sum(len(x["instances"]) for x in drafts),"drafts":drafts,"note":"Frozen classifier ranking a finite tactic grammar; not independent language models. Only team finalists compiled. Actual 4D gap remains open."}
ledger.write_text(json.dumps(report,indent=2))
print("PREPARED",report["logicalTeams"],"teams",report["logicalInstances"],"instances; submitted",len(drafts),"finalists",flush=True)
start=time.monotonic()
try:
    z=subprocess.run([str(LAKE),"env",str(LEAN),str(src)],cwd=MATHLIB,text=True,capture_output=True,timeout=180)
    log=z.stdout+z.stderr
except subprocess.TimeoutExpired as e:
    log=(e.stdout or b'').decode(errors='replace') if isinstance(e.stdout,bytes) else (e.stdout or '')
    report["timeout"]=True
(root/'NeoYMSpectralInstances-audit.txt').write_text(log)
for row in drafts:
    # Verify declaration-specific axiom output; also rule out errors in that declaration's source.
    decl="NeoYMSpectralInstances."+row["declaration"]
    m=re.search(r"'"+re.escape(decl)+r"' depends on axioms: \[([^\]]*)\]",log)
    ax=[a.strip() for a in m[1].split(',')] if m else ([] if f"'{decl}' does not depend on any axioms" in log else None)
    row["verified"]=ax is not None and all(a in ("propext","Classical.choice","Quot.sound") for a in ax)
    row["axioms"]=ax
report["wallSeconds"]=time.monotonic()-start
report["verifiedFinalists"]=sum(r["verified"] for r in drafts)
report["verifiedGoals"]=sorted({r["goal"] for r in drafts if r["verified"]})
ledger.write_text(json.dumps(report,indent=2))
print(json.dumps({k:report[k] for k in ["logicalTeams","logicalInstances","verifiedFinalists","verifiedGoals","wallSeconds"]}),flush=True)
