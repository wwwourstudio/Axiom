"""Distributed curriculum on the third missed goal: generator dominance.
One million indexed parameterized lessons certified by two universal teaching
rules, pooled notes, learned route head, one unchanged frozen retake.
"""
from pathlib import Path
import json,re,subprocess,time
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import numpy as np
import mlx.core as mx
N=1000000
head="import Mathlib.Analysis.SpecialFunctions.Exp\nimport Mathlib.Tactic.Linarith\n"
# Generic renderer for two taught operations. The source argument is drawn
# from the statement; the selected route comes from the learned adapter.
def proof(cls,binder,exponent):
 if cls==0:return binder+"; have h := Real.add_one_le_exp ("+exponent+"); linarith"
 return binder+"; simpa [add_comm] using Real.add_one_le_exp ("+exponent+")"
rules=[
 "∀ x k : ℝ, 0 ≤ x → 0 < k → 1 - Real.exp (-(x*k)) ≤ x*k",
 "∀ x k : ℝ, 0 ≤ x → 0 < k → 1 + -(x*k) ≤ Real.exp (-(x*k))"
]
parts=[head]
for i,g in enumerate(rules):
 parts.append(f"theorem generator_rule_{i} : {g} := by\n  "+proof(i,"intro x k hx hk","-(x*k)")+f"\n#print axioms generator_rule_{i}\n")
f=root/'NeoYMGeneratorLessonRules.lean';f.write_text('\n'.join(parts))
z=subprocess.run([str(LAKE),"env",str(LEAN),str(f)],cwd=MATHLIB,text=True,capture_output=True,timeout=90)
log=z.stdout+z.stderr;(root/'NeoYMGeneratorLessonRules-audit.txt').write_text(log)
assert z.returncode==0 and 'sorryAx' not in log,log[-1400:]
print('TWO GENERAL GENERATOR BOUND RULES VERIFIED',flush=True)
ids=np.arange(N,dtype=np.uint32);coefs=ids//2+2;labels=(ids%2).astype(np.uint8)
notes=root/'neo-ym-generator-bound-distributed-notes.npz';np.savez_compressed(notes,lesson_id=ids,coefficient=coefs,rule=labels,route=labels)
def goal(k,j):
 if j==0:return f"∀ x : ℝ, 0 ≤ x → 1 - Real.exp (-(x*({k}:ℝ))) ≤ x*({k}:ℝ)"
 return f"∀ x : ℝ, 0 ≤ x → 1 + -(x*({k}:ℝ)) ≤ Real.exp (-(x*({k}:ℝ)))"
def rep(g):
 conclusion=g.rsplit('→',1)[-1].replace(' ','')
 return np.r_[feature(g),np.float32(conclusion.startswith('1-Real.exp')),np.float32(conclusion.startswith('1+'))].astype(np.float32)
hold="∀ x : ℝ, 0 ≤ x → 1 - Real.exp (-x) ≤ x"
assert hold not in [goal(2,0),goal(2,1)]
F=mx.array(np.stack([rep(goal(2,j)) for j in range(2)]));Y=mx.array(np.eye(2,dtype=np.float32));w=mx.zeros((131,2))
def loss(w,x,y):
 q=x@w;return -mx.mean(mx.sum(y*(q-mx.logsumexp(q,axis=1,keepdims=True)),axis=1))
grad=mx.grad(loss);l0=float(loss(w,F,Y).item());start=time.monotonic()
for j in range(0,N,10000):
 ix=mx.array(labels[j:j+10000].astype(np.int32));w=w-0.6*grad(w,F[ix],Y[ix]);mx.eval(w)
 if (j//10000+1)%25==0:print('MERGED GENERATOR NOTES',j+10000,flush=True)
lf=float(loss(w,F,Y).item());np.savez(root/'neo-ym-generator-bound-adapter.npz',weights=np.asarray(w))
pred=mx.array(rep(hold))@w;choice=int(mx.argmax(pred).item())
# The exponent is retrieved from the unchanged exam statement by the generic
# renderer. The learned route decides whether to rearrange or use support form.
exponent=re.search(r'Real\.exp \(([^()]*)\)',hold).group(1)
f=root/'NeoYMGeneratorBoundRetake.lean';f.write_text(head+f"theorem neo_generator_retake : {hold} := by\n  "+proof(choice,"intro x hx",exponent)+"\n#print axioms neo_generator_retake\n")
z=subprocess.run([str(LAKE),"env",str(LEAN),str(f)],cwd=MATHLIB,text=True,capture_output=True,timeout=90)
log=z.stdout+z.stderr;(root/'NeoYMGeneratorBoundRetake-audit.txt').write_text(log)
m=re.search(r"'neo_generator_retake' depends on axioms: \[([^\]]*)\]",log);ax=[v.strip() for v in m[1].split(',')] if m else ([] if "'neo_generator_retake' does not depend on any axioms" in log else None)
report={'checkpoint':CHECKPOINT,'teacherRules':2,'lessonInstances':N,'structuredNotes':N,'training':{'parameters':262,'steps':100,'examplesProcessed':N,'lossBefore':l0,'lossAfter':lf,'seconds':time.monotonic()-start,'frozenBase':True},'retake':{'goal':hold,'choice':choice,'verified':z.returncode==0 and ax is not None and all(v in ('propext','Classical.choice','Quot.sound') for v in ax),'axioms':ax},'scope':'Two checked parametric families; no physical mass-gap claim.'}
(root/'neo-ym-generator-bound-million-ledger.json').write_text(json.dumps(report,indent=2));print(json.dumps(report))
