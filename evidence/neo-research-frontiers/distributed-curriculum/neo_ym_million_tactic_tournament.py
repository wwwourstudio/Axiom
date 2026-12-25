"""Four groups x 250k distinct ordered tactic plans. One shared Neo checkpoint.
Only four voted finalists are checked. This is a sufficient scalar consequence of
a uniform minorization estimate, NOT a proof that the Wilson law satisfies it.
"""
from pathlib import Path
import json,time,re,subprocess
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import mlx.core as mx
import numpy as np
# One unchanged goal for four groups. The physical inequality e*p*q<=flow is
# an explicit independent input, not a claimed Wilson estimate.
goal="∀ (e p q flow : ℝ), 0 < e → 0 ≤ p → p ≤ 1/2 → q = 1-p → e*p*q ≤ flow → (e/2)*p ≤ flow"
header="""import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
set_option maxHeartbeats 100000
"""
# Group members combine five ordered suggestions from a finite grammar.
# In-group scoring uses checkpoint action score, distinctness, and a deterministic
# structural review. It is not a language-model conversation.
common=[
 ("exact?",0),("apply?",0),("solve_by_elim",7),("aesop",7),
 ("grind",9),("linarith",8),("nlinarith",8),("simp_all",4),
 ("ring_nf at *; linarith",4),("positivity",5),
]
# Generic side-condition templates enumerate operations over local hypotheses;
# no previous proof body is imported.
extra=[
 ("nlinarith [mul_nonneg he.le hp]",8),
 ("nlinarith [mul_nonneg he.le (sub_nonneg.mpr hp2)]",8),
 ("nlinarith [mul_nonneg hp (sub_nonneg.mpr hp2)]",8),
 ("nlinarith [mul_nonneg (mul_nonneg he.le hp) (sub_nonneg.mpr hp2)]",8),
 ("have hz : 0 ≤ e*p := by positivity; nlinarith [mul_nonneg hz (sub_nonneg.mpr hp2)]",8),
 ("have hz : 0 ≤ e*p := by positivity; have hq2 : 1/2 ≤ q := by linarith; nlinarith [mul_le_mul_of_nonneg_left hq2 hz]",7),
 ("rw [hq] at *; nlinarith [mul_nonneg (mul_nonneg he.le hp) (sub_nonneg.mpr hp2)]",4),
 ("have hq2 : 1/2 ≤ q := by linarith; gcongr",7),
 ("nlinarith [sq_nonneg p]",8),
 ("nlinarith [sq_nonneg e]",8),
 ("nlinarith [sq_nonneg q]",8),
 ("ring_nf at *; nlinarith",4),
 ("norm_num at *; nlinarith",5),
 ("simp_all; nlinarith",4),
 ("grind [mul_nonneg]",9),
]
allops=common+extra
scores=mx.array(feature(goal))@MXW.T;mx.eval(scores); logits=np.asarray(scores)
M=250000
base=mx.arange(M,dtype=mx.int32)
indices=mx.stack([(base//25000)%10,(base//2500)%10,(base//250)%10,(base//25)%10,base%25],axis=1)
# Four group specialties have distinct generic primary recommendations.
groupprimary=[6,8,2,4]
priority=[3,6,5,4] # review biases for normalization, retrieval and side-condition attempts
result=[];start=time.monotonic()
for g,primary in enumerate(groupprimary):
    # Each group has 10^4 * 25 unique ordered plan IDs. Model scores rank the
    # suggested action tokens; the reviewer favors four nonrepeated suggestions
    # and explicitly handles the three nonnegative factors in the target.
    arr=mx.array(np.asarray([logits[k] for _,k in allops],dtype=np.float32))
    vals=mx.sum(arr[indices],axis=1)
    # Structural review of side-condition coverage, not proof verification.
    vals=vals+mx.where(indices[:,4]>=10,12.,0.)
    vals=vals+mx.where(indices[:,4]==10+priority[g],5.,0.)
    for a in range(5):
      for b in range(a): vals=vals-mx.where(indices[:,a]==indices[:,b],3.,0.)
    winner=mx.argmax(vals);mx.eval(winner)
    wi=int(winner.item()); seq=[int(k) for k in np.asarray(indices[wi])]
    # Group's independently preferred primary move and ranked alternate plans.
    ordered=[primary,seq[-1],*seq[:-1]]
    unique=list(dict.fromkeys(ordered))
    tactic="first\n"+'\n'.join("    | ("+allops[k][0]+"; done)" for k in unique)
    decl=f"neo_conductance_team_{g+1}"
    body=header+f"theorem {decl} : {goal} := by\n  intro e p q flow he hp hp2 hq hflow\n  "+tactic+"\n#print axioms "+decl+"\n"
    path=root/f'NeoYMConductanceFinalist{g+1}.lean';path.write_text(body)
    row={"team":g+1,"plansEvaluated":M,"selectedPlanIndex":wi,"routeGrammar":[allops[k][0] for k in unique],"modelReviewScore":float(vals[wi].item()),"file":path.name,"declaration":decl}
    result.append(row);print("FINALIST",g+1,"selected",wi,flush=True)
draftSeconds=time.monotonic()-start
print("ONE MILLION TACTIC PLANS SCORED",draftSeconds,flush=True)
for row in result:
    z=subprocess.run([str(LAKE),"env",str(LEAN),str(root/row['file'])],cwd=MATHLIB,capture_output=True,text=True,timeout=60)
    log=z.stdout+z.stderr;(root/(row['file']+'.audit.txt')).write_text(log)
    m=re.search(r"'"+row['declaration']+r"' depends on axioms: \[([^\]]*)\]",log)
    ax=[a.strip() for a in m[1].split(',')] if m else ([] if f"'{row['declaration']}' does not depend on any axioms" in log else None)
    row['verified']=z.returncode==0 and ax is not None and all(a in ("propext","Classical.choice","Quot.sound") for a in ax)
    row['axioms']=ax; row['diagnostic']=log[-1000:] if not row['verified'] else ''
    print("LEAN",row['team'],row['verified'],flush=True)
report={"checkpoint":CHECKPOINT,"candidatePlans":4*M,"groups":result,"candidateSeconds":draftSeconds,"verifiedFinalists":sum(r['verified'] for r in result),"scope":"Conditional scalar consequence of uniform minorization, not the physical Wilson bound. Ordered tactic alternatives are not independent intelligent agents; structural review is programmed."}
(root/'neo-ym-million-conductance-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps(report),flush=True)
