"""Third fork: retain learned notebook, try unused distinct proof proposals.
Export only audited passing bodies into a clean replay.
"""
from pathlib import Path
import json,re,subprocess
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
from mlx import core as mx
import numpy as np
prior=json.loads((root/'neo-ym-spectral-fork-ledger.json').read_text())
statement=next(r for r in prior["drafts"] if r["goal"]=="weighted_join")["goal"]
goal="∀ a b l0 l1 : ℝ, l0*a^2 ≤ l1*a^2 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2)"
options=[("nonlinear","intros; nlinarith",8),("normalization","intros; ring_nf at *; linarith",4),("rewriting","intros; rw [mul_add]; gcongr",4),("retrieval","intros; rw [mul_add]; exact? ",0)]
s=mx.array(feature(goal))@MXW.T;mx.eval(s);s=np.asarray(s)
header=(root/'NeoYMSpectralInstances.lean').read_text().split("set_option maxHeartbeats")[0].replace("namespace NeoYMSpectralInstances","namespace NeoYMJoinInstances")
rows=[];parts=[header]
for i,(family,tactic,action) in enumerate(options):
    decl="neo_join_"+family
    rows.append({"family":family,"tactic":tactic,"modelScore":float(s[action]),"declaration":decl,"parent":"weighted_join","inheritedNotes":True})
    parts.append(f"set_option maxHeartbeats 100000 in\ntheorem {decl} : {goal} := by\n  {tactic}\n#print axioms {decl}\n")
parts.append("end NeoYMJoinInstances")
src=root/'NeoYMJoinInstances.lean';src.write_text('\n'.join(parts))
z=subprocess.run([str(LAKE),"env",str(LEAN),str(src)],cwd=MATHLIB,text=True,capture_output=True,timeout=120)
log=z.stdout+z.stderr;(root/'NeoYMJoinInstances-audit.txt').write_text(log)
for row in rows:
    d="NeoYMJoinInstances."+row["declaration"];m=re.search(r"'"+re.escape(d)+r"' depends on axioms: \[([^\]]*)\]",log)
    ax=[a.strip() for a in m[1].split(',')] if m else ([] if f"'{d}' does not depend on any axioms" in log else None)
    row["verified"]=ax is not None and all(a in ("propext","Classical.choice","Quot.sound") for a in ax)
    row["axioms"]=ax
out={"checkpoint":CHECKPOINT,"instances":len(rows),"drafts":rows,"accepted":sum(r["verified"] for r in rows)}
(root/'neo-ym-join-instance-ledger.json').write_text(json.dumps(out,indent=2))
print(json.dumps(out),flush=True)
