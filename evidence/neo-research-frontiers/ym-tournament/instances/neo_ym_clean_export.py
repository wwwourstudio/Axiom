"""Build a standalone clean replay from native-Lean accepted instance submissions only."""
from pathlib import Path
import json, subprocess
p=Path.home()/'NeoRuntime'
header=(p/'NeoYMSpectralInstances.lean').read_text().split("set_option maxHeartbeats")[0].replace("namespace NeoYMSpectralInstances","namespace NeoYMVerifiedInstances")
parts=[header]
first=json.loads((p/'neo-ym-spectral-instance-ledger.json').read_text())["drafts"]
fork=json.loads((p/'neo-ym-spectral-fork-ledger.json').read_text())["drafts"]
for goal in ["eigenvector_action","unit_eigenvector","orthogonal_pair","coordinate_cancel"]:
    row=max([x for x in first if x["goal"]==goal and x["verified"]],key=lambda x:x["winner"]["score"])
    name="verified_"+goal
    parts.append(f"theorem {name} : {row['statement']} := by\n  {row['winner']['tactic']}\n#print axioms {name}\n")
row=next(x for x in fork if x["goal"]=="ordered_retry" and x["verified"])
parts.append("theorem verified_sorted_spectrum : Antitone (hT.eigenvalues hn) := by\n  "+row["winner"]["tactic"]+"\n#print axioms verified_sorted_spectrum\n")
# Copy the accepted dependency bodies and the highest ranked successful
# assembly attempt, without copying any unsuccessful candidate declarations.
old=(p/'NeoYMAssemblyInstances.lean').read_text()
start=old.index("theorem sq_step")
end=old.index("set_option maxHeartbeats",start)
parts.append(old[start:end])
a=json.loads((p/'neo-ym-assembly-instance-ledger.json').read_text())["drafts"]
winner=max([x for x in a if x["verified"]],key=lambda x:x["modelScore"])
parts.append("theorem verified_weighted_upper : ∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by\n  "+winner["tactic"]+"\n#print axioms verified_weighted_upper\n")
parts.append("end NeoYMVerifiedInstances\n")
src=p/'NeoYMVerifiedInstances.lean';src.write_text("\n".join(parts))
B=p/'lean'/'lean-4.37.0-rc2-darwin_aarch64'/'bin'
z=subprocess.run([str(B/'lake'),'env',str(B/'lean'),str(src)],cwd=p/'mathlib4',capture_output=True,text=True,timeout=120)
log=z.stdout+z.stderr;(p/'NeoYMVerifiedInstances-audit.txt').write_text(log)
print(log)
assert z.returncode==0 and 'sorryAx' not in log
