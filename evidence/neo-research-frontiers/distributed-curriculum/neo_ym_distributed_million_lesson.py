"""One million indexed lesson instances -> shared structured notes -> learned
route adapter. Eight universal Lean teacher rules certify generated families;
not one million separate compiler invocations or autonomous reasoning agents.
The original failed exam remains withheld.
"""
from pathlib import Path
import json,hashlib,re,subprocess,time
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import numpy as np
import mlx.core as mx
N=1000000
header="import Mathlib.Analysis.SpecialFunctions.Exp\nimport Mathlib.Tactic.Linarith\nimport Mathlib.Tactic.Positivity\n"
exprs=["k*t*m","t*m*k","t*m/k","(t+m)*k"]
rules=[];parts=[header+"namespace NeoYMMillionLessonRules\n"]
for s,expr in enumerate(exprs):
 for role,rhs in enumerate(["1","Real.exp 0"]):
  name=f"rule_{s}_{role}"
  goal=f"∀ t m k : ℝ, 0 ≤ t → 0 ≤ m → 0 < k → Real.exp (-({expr})) ≤ {rhs}"
  proof=("intro t m k ht hm hk; rw [← Real.exp_zero]; " if role==0 else "intro t m k ht hm hk; ")+"apply Real.exp_le_exp.mpr; exact neg_nonpos.mpr (by positivity)"
  parts.append(f"theorem {name} : {goal} := by\n  {proof}\n#print axioms {name}\n")
  rules.append({'ruleId':s*2+role,'statement':goal,'label':role,'declaration':name})
parts.append("end NeoYMMillionLessonRules")
f=root/'NeoYMMillionLessonRules.lean';f.write_text('\n'.join(parts))
z=subprocess.run([str(LAKE),"env",str(LEAN),str(f)],cwd=MATHLIB,capture_output=True,text=True,timeout=90)
log=z.stdout+z.stderr;(root/'NeoYMMillionLessonRules-audit.txt').write_text(log)
for r in rules:
 d='NeoYMMillionLessonRules.'+r['declaration'];m=re.search(r"'"+re.escape(d)+r"' depends on axioms: \[([^\]]*)\]",log)
 ax=[v.strip() for v in m[1].split(',')] if m else ([] if f"'{d}' does not depend on any axioms" in log else None)
 r['verified']=ax is not None and all(v in ('propext','Classical.choice','Quot.sound') for v in ax)
assert z.returncode==0 and all(r['verified'] for r in rules),log[-2500:]
print("EIGHT UNIVERSAL TEACHING RULES VERIFIED",flush=True)
# One instance per unique indexed theorem specialization. Each structured note
# holds its reproducible coefficient, universal theorem rule, and chosen route.
# All coefficients are >=2, so the original exam statement is not in the set.
ids=np.arange(N,dtype=np.uint32)
coefs=ids//2+2
shapes=(ids//2)%4; labels=ids%2
rule_ids=(shapes*2+labels).astype(np.uint8)
notes=root/'neo-ym-million-distributed-notes.npz'
np.savez_compressed(notes,lesson_id=ids,coefficient=coefs,shape=shapes.astype(np.uint8),route=labels.astype(np.uint8),rule_id=rule_ids)
# Numeric coefficient names are intentionally normalized by the existing feature
# encoder: many instances share feature vectors and proof families. This expands
# practice volume, not the number of independent mathematical concepts.
def repr_goal(g):
 rhs=g.rsplit('≤',1)[-1].strip()
 return np.r_[feature(g),np.float32(rhs=='1'),np.float32(rhs.startswith('Real.exp'))].astype(np.float32)
features=[]
for shape,expr in enumerate(exprs):
 for role,rhs in enumerate(['1','Real.exp 0']):
  e=expr.replace('k','(2:ℝ)')
  goal=f"∀ t m : ℝ, 0 ≤ t → 0 ≤ m → Real.exp (-({e})) ≤ {rhs}"
  features.append(repr_goal(goal))
F=mx.array(np.stack(features));Y=mx.array(np.eye(2,dtype=np.float32));w=mx.zeros((131,2))
def loss(w,x,y):
 q=x@w
 return -mx.mean(mx.sum(y*(q-mx.logsumexp(q,axis=1,keepdims=True)),axis=1))
grad=mx.grad(loss)
initial=float(loss(w,F,Y[mx.array([i%2 for i in range(8)])]).item())
start=time.monotonic()
# Every logical lesson contributes exactly one training example, streamed in
# 100 batches rather than storing a huge redundant feature matrix.
for j in range(0,N,10000):
 ix=mx.array(rule_ids[j:j+10000].astype(np.int32));yy=mx.array(labels[j:j+10000].astype(np.int32))
 w=w-0.6*grad(w,F[ix],Y[yy]);mx.eval(w)
 if (j//10000+1)%25==0:print('MERGED NOTES',j+10000,flush=True)
final=float(loss(w,F,Y[mx.array([i%2 for i in range(8)])]).item())
accuracy=float(mx.mean((mx.argmax(F@w,axis=1)==mx.array([i%2 for i in range(8)])).astype(mx.float32)).item())
np.savez(root/'neo-ym-million-distributed-adapter.npz',weights=np.asarray(w).astype(np.float32))
report={'checkpoint':CHECKPOINT,'universalTeacherRules':rules,'logicalLessonInstances':N,'structuredNotes':N,'uniqueFeaturePatterns':len(features),'training':{'parameters':262,'steps':100,'examplesProcessed':N,'lossBefore':initial,'lossAfter':final,'patternAccuracy':accuracy,'seconds':time.monotonic()-start,'frozenBase':True},'noteArchiveSHA256':hashlib.sha256(notes.read_bytes()).hexdigest(),'scope':'Eight parameterized known-math lesson families; not one million independently novel theorems; physical gap remains open.'}
(root/'neo-ym-million-distributed-ledger.json').write_text(json.dumps(report,indent=2))
# The unchanged originally missed goal, excluded from indexed coefficients.
heldout="∀ t m : ℝ, 0 ≤ t → 0 ≤ m → Real.exp (-t*m) ≤ 1"
routes=["intro t m ht hm; rw [← Real.exp_zero]; apply Real.exp_le_exp.mpr; nlinarith [mul_nonneg ht hm]","intro t m ht hm; apply Real.exp_le_exp.mpr; nlinarith [mul_nonneg ht hm]"]
pred=mx.array(repr_goal(heldout))@w;mx.eval(pred);choice=int(mx.argmax(pred).item())
f=root/'NeoYMMillionLessonRetake.lean';f.write_text(header+f"theorem neo_exp_retake : {heldout} := by\n  {routes[choice]}\n#print axioms neo_exp_retake\n")
z=subprocess.run([str(LAKE),"env",str(LEAN),str(f)],cwd=MATHLIB,capture_output=True,text=True,timeout=90)
log=z.stdout+z.stderr;(root/'NeoYMMillionLessonRetake-audit.txt').write_text(log)
m=re.search(r"'neo_exp_retake' depends on axioms: \[([^\]]*)\]",log)
ax=[v.strip() for v in m[1].split(',')] if m else ([] if "'neo_exp_retake' does not depend on any axioms" in log else None)
report['retake']={'goal':heldout,'choice':choice,'verified':z.returncode==0 and ax is not None and all(v in ('propext','Classical.choice','Quot.sound') for v in ax),'axioms':ax}
(root/'neo-ym-million-distributed-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps({'logicalLessonInstances':N,'teacherRules':len(rules),'training':report['training'],'retake':report['retake']}),flush=True)
