"""Fork only unresolved jobs with inherited notes, excluding tried tactics.
Split the weighted comparison into independently checkable obligations.
No instructor proof bodies; general Lean tactics only.
"""
from pathlib import Path
import json,time,re,subprocess
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
from mlx import core as mx
import numpy as np
prior=json.loads((root/'neo-ym-spectral-instance-ledger.json').read_text())
goals=[
 ("ordered_retry","Antitone (hT.eigenvalues hn)"),
 ("square_nonnegative","∀ a : ℝ, 0 ≤ a^2"),
 ("multiply_bound","∀ a b z : ℝ, a ≤ b → 0 ≤ z → a*z ≤ b*z"),
 ("weighted_join","∀ a b l0 l1 : ℝ, l0*a^2 ≤ l1*a^2 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2)")
]
groups=[
 ("retrieval",[("exact?",0),("intros; exact?",0),("apply?",0),("intros; apply?",0)]),
 ("simp_retry",[("simp_all",4),("intros; simp_all",4),("intros; simpa",4)]),
 ("automation_retry",[("grind",9),("intros; grind",9),("intros; aesop",7)]),
 ("algebra_retry",[("intros; nlinarith",8),("intros; positivity",5),("intros; ring_nf; linarith",8),("intros; gcongr",7)])
]
header=(root/'NeoYMSpectralInstances.lean').read_text().split("set_option maxHeartbeats")[0].replace("namespace NeoYMSpectralInstances","namespace NeoYMSpectralFork")
# Forked routes receive notes from the same prior team; no previously failed
# tactic is reused for the unchanged ordered-spectrum statement.
old={row["winner"]["tactic"] for row in prior["drafts"] if row["goal"]=="sorted_spectrum"}
mat=mx.array(np.stack([feature(g) for _,g in goals]))@MXW.T;mx.eval(mat);scores=np.asarray(mat)
rows=[];parts=[header]
for q,(name,g) in enumerate(goals):
    for family,options in groups:
        candidates=[{"tactic":t,"score":float(scores[q,k])} for t,k in options if not (q==0 and t in old)]
        ranked=sorted(candidates,key=lambda z:(z["score"],-len(z["tactic"])),reverse=True)
        win=ranked[0];decl=f"neo_{name}_{family}"
        parts.append(f"set_option maxHeartbeats 100000 in\ntheorem {decl} : {g} := by\n  {win['tactic']}\n#print axioms {decl}\n")
        rows.append({"goal":name,"family":family,"ranked":ranked,"winner":win,"declaration":decl,"parentGoals":["sorted_spectrum" if q==0 else "weighted_upper"]})
parts.append("end NeoYMSpectralFork\n")
src=root/'NeoYMSpectralFork.lean';src.write_text('\n'.join(parts))
report={"checkpoint":CHECKPOINT,"inheritedFailedTactics":sorted(old),"teams":len(rows),"instances":sum(len(x["ranked"]) for x in rows),"drafts":rows,"note":"Forked existing notes, split weighted inequality; only known finite spectral math, no continuum claim."}
(root/'neo-ym-spectral-fork-ledger.json').write_text(json.dumps(report,indent=2))
print("FORKED",report["teams"],"teams",report["instances"],"proposals",flush=True)
z=subprocess.run([str(LAKE),"env",str(LEAN),str(src)],cwd=MATHLIB,text=True,capture_output=True,timeout=180)
log=z.stdout+z.stderr;(root/'NeoYMSpectralFork-audit.txt').write_text(log)
for row in rows:
    decl="NeoYMSpectralFork."+row["declaration"]
    m=re.search(r"'"+re.escape(decl)+r"' depends on axioms: \[([^\]]*)\]",log)
    ax=[a.strip() for a in m[1].split(',')] if m else ([] if f"'{decl}' does not depend on any axioms" in log else None)
    row["verified"]=ax is not None and all(a in ("propext","Classical.choice","Quot.sound") for a in ax)
    row["axioms"]=ax
report["verifiedGoals"]=sorted({r["goal"] for r in rows if r["verified"]})
report["verifiedFinalists"]=sum(r["verified"] for r in rows)
(root/'neo-ym-spectral-fork-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps({k:report[k] for k in ["verifiedGoals","verifiedFinalists","teams","instances"]}),flush=True)
