"""Eight groups of 250k unique ordered tactic plans across two atomic goals.
One shared frozen checkpoint; deterministic score/review; only eight finalists.
This is a diagnostic proof-learning benchmark, not proof of 4D Yang–Mills.
"""
from pathlib import Path
import json,re,subprocess,time
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import mlx.core as mx
import numpy as np
prior=json.loads((root/'neo-ym-volume-retake-ledger.json').read_text())
goals=[
 ("threshold_eventual","∀ (f : ℕ → ℝ) (e : ℝ), Tendsto f atTop (𝓝 0) → 0 < e → ∀ᶠ n in atTop, f n < e"),
 ("eventual_witness","∀ (P : ℕ → Prop), (∀ᶠ n in atTop, P n) → ∃ n, P n")
]
# General tactics only, with no handwritten proof or lemma name for the goal.
ops=[("exact?",0),("apply?",0),("solve_by_elim",7),("aesop",7),("grind",9),("simp_all",4),("intros; exact?",0),("intros; solve_by_elim",7),("intros; aesop",7),("intros; simp_all",4),("intros; apply?",0),("intros; grind",9),("intros; assumption",5),("intros; positivity",5),("intros; norm_num",5),("intros; first | exact? | assumption",0),("intros; first | solve_by_elim | exact?",7),("intros; first | simp_all | exact?",4),("intros; first | aesop | exact?",7),("intros; first | grind | exact?",9),("intros; first | apply? | assumption",0),("intros; first | positivity | assumption",5),("intros; first | assumption | exact?",0),("intros; first | norm_num | exact?",5),("intros; first | solve_by_elim | assumption",7)]
M=250000
base=mx.arange(M,dtype=mx.int32)
ix=mx.stack([(base//25000)%10,(base//2500)%10,(base//250)%10,(base//25)%10,base%25],axis=1)
scores=mx.array(np.stack([feature(g+prior["inheritedDiagnostic"][-1500:]) for _,g in goals]))@MXW.T;mx.eval(scores);a=np.asarray(scores)
header=(root/'NeoYMVolumeObstruction.lean').read_text().split('set_option maxHeartbeats')[0].replace('namespace NeoYMVolumeObstruction','namespace NeoYMTwoMillion')
parts=[header];rows=[];start=time.monotonic()
for g in range(8):
    q=g//4;name,goal=goals[q];primary=[6,7,8,9][g%4]
    logits=mx.array(np.asarray([a[q,k] for _,k in ops],dtype=np.float32))
    val=mx.sum(logits[ix],axis=1)
    val=val+mx.where(ix[:,4]==[10,16,18,17][g%4],9.,0.)
    for i in range(5):
      for j in range(i): val=val-mx.where(ix[:,i]==ix[:,j],3.,0.)
    w=mx.argmax(val);mx.eval(w)
    k=int(w.item());plan=[primary,*[int(v) for v in np.asarray(ix[k])]]
    ordered=list(dict.fromkeys(plan))
    decl=f"neo_{name}_team_{g+1}"
    parts.append(f"set_option maxHeartbeats 70000 in\ntheorem {decl} : {goal} := by\n  first\n"+'\n'.join("    | ("+ops[j][0]+"; done)" for j in ordered)+f"\n#print axioms {decl}\n")
    rows.append({'team':g+1,'goal':name,'plansEvaluated':M,'winningPlan':k,'routes':[ops[j][0] for j in ordered],'declaration':decl,'score':float(val[k].item()),'parent':'no_uniform_floor','inheritedNotes':True})
parts.append('end NeoYMTwoMillion')
src=root/'NeoYMTwoMillion.lean';src.write_text('\n'.join(parts))
report={'checkpoint':CHECKPOINT,'candidatePlans':8*M,'finalists':8,'drafts':rows,'candidateSeconds':time.monotonic()-start,'scope':'atomic diagnostic only; no physical estimate claimed; ordered tactic plans not autonomous agents'}
(root/'neo-ym-two-million-ledger.json').write_text(json.dumps(report,indent=2))
print("TWO MILLION PLANS SCORED",report['candidateSeconds'],"EIGHT FINALISTS",flush=True)
z=subprocess.run([str(LAKE),"env",str(LEAN),str(src)],cwd=MATHLIB,text=True,capture_output=True,timeout=180)
log=z.stdout+z.stderr;(root/'NeoYMTwoMillion-audit.txt').write_text(log)
for row in rows:
    d='NeoYMTwoMillion.'+row['declaration'];m=re.search(r"'"+re.escape(d)+r"' depends on axioms: \[([^\]]*)\]",log)
    ax=[s.strip() for s in m[1].split(',')] if m else ([] if f"'{d}' does not depend on any axioms" in log else None)
    row['verified']=ax is not None and all(s in ('propext','Classical.choice','Quot.sound') for s in ax)
    row['axioms']=ax
report['verifiedFinalists']=sum(x['verified'] for x in rows)
report['verifiedGoals']=sorted({x['goal'] for x in rows if x['verified']})
(root/'neo-ym-two-million-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps({'verifiedFinalists':report['verifiedFinalists'],'verifiedGoals':report['verifiedGoals']}))
