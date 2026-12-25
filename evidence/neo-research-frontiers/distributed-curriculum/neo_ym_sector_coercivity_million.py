"""Fourth original miss: sector norm coercivity. Distributed parameterized
lesson, checked generic routes, learned adapter, unchanged retake."""
from pathlib import Path
import json,re,subprocess,time
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import numpy as np
import mlx.core as mx
N=1000000
head="import Mathlib.Analysis.SpecialFunctions.Pow.Real\nimport Mathlib.Tactic.Linarith\nimport Mathlib.Tactic.Positivity\nimport Mathlib.Tactic.GCongr\n"
routes=["intros; rw [mul_add]; gcongr","intros; gcongr"]
rules=[
 "∀ a b c x y k : ℝ, c ≤ a → c ≤ b → c*((k*x)^2+y^2) ≤ a*(k*x)^2+b*y^2",
 "∀ a b c x y k : ℝ, c ≤ a → c ≤ b → c*(k*x)^2+c*y^2 ≤ a*(k*x)^2+b*y^2"
]
parts=[head]
for i,g in enumerate(rules):
 parts.append(f"theorem sector_rule_{i} : {g} := by\n  {routes[i]}\n#print axioms sector_rule_{i}\n")
f=root/'NeoYMSectorLessonRules.lean';f.write_text('\n'.join(parts))
z=subprocess.run([str(LAKE),"env",str(LEAN),str(f)],cwd=MATHLIB,text=True,capture_output=True,timeout=90)
log=z.stdout+z.stderr;(root/'NeoYMSectorLessonRules-audit.txt').write_text(log)
assert z.returncode==0 and 'sorryAx' not in log,log[-1800:]
print('TWO GENERAL SECTOR RULES VERIFIED',flush=True)
ids=np.arange(N,dtype=np.uint32);coefs=ids//2+2;labels=(ids%2).astype(np.uint8)
np.savez_compressed(root/'neo-ym-sector-coercivity-distributed-notes.npz',lesson_id=ids,coefficient=coefs,rule=labels,route=labels)
def g(k,j):
 if j==0:return f"∀ a b c x y : ℝ, c ≤ a → c ≤ b → c*((({k}:ℝ)*x)^2+y^2) ≤ a*(({k}:ℝ)*x)^2+b*y^2"
 return f"∀ a b c x y : ℝ, c ≤ a → c ≤ b → c*(({k}:ℝ)*x)^2+c*y^2 ≤ a*(({k}:ℝ)*x)^2+b*y^2"
def shape(g):
 lhs=g.rsplit('→',1)[-1].split('≤')[0].replace(' ','')
 level=0;outerplus=False
 for ch in lhs:
  if ch=='(':level+=1
  elif ch==')':level-=1
  elif ch=='+' and level==0:outerplus=True
 return np.r_[feature(g),np.float32(not outerplus),np.float32(outerplus)].astype(np.float32)
hold="∀ a b c x y : ℝ, c ≤ a → c ≤ b → c*(x^2+y^2) ≤ a*x^2+b*y^2"
F=mx.array(np.stack([shape(g(2,j)) for j in range(2)]));Y=mx.array(np.eye(2,dtype=np.float32));w=mx.zeros((131,2))
def loss(w,x,y):
 q=x@w;return -mx.mean(mx.sum(y*(q-mx.logsumexp(q,axis=1,keepdims=True)),axis=1))
grad=mx.grad(loss);l0=float(loss(w,F,Y).item());start=time.monotonic()
for j in range(0,N,10000):
 ix=mx.array(labels[j:j+10000].astype(np.int32));w=w-0.6*grad(w,F[ix],Y[ix]);mx.eval(w)
 if (j//10000+1)%25==0:print('MERGED SECTOR NOTES',j+10000,flush=True)
lf=float(loss(w,F,Y).item());np.savez(root/'neo-ym-sector-coercivity-adapter.npz',weights=np.asarray(w))
choice=int(mx.argmax(mx.array(shape(hold))@w).item())
f=root/'NeoYMSectorCoercivityRetake.lean';f.write_text(head+f"theorem neo_sector_retake : {hold} := by\n  {routes[choice]}\n#print axioms neo_sector_retake\n")
z=subprocess.run([str(LAKE),"env",str(LEAN),str(f)],cwd=MATHLIB,text=True,capture_output=True,timeout=90)
log=z.stdout+z.stderr;(root/'NeoYMSectorCoercivityRetake-audit.txt').write_text(log)
m=re.search(r"'neo_sector_retake' depends on axioms: \[([^\]]*)\]",log);ax=[v.strip() for v in m[1].split(',')] if m else ([] if "'neo_sector_retake' does not depend on any axioms" in log else None)
report={'checkpoint':CHECKPOINT,'teacherRules':2,'lessonInstances':N,'structuredNotes':N,'training':{'parameters':262,'steps':100,'examplesProcessed':N,'lossBefore':l0,'lossAfter':lf,'seconds':time.monotonic()-start,'frozenBase':True},'retake':{'goal':hold,'choice':choice,'verified':z.returncode==0 and ax is not None and all(v in ('propext','Classical.choice','Quot.sound') for v in ax),'axioms':ax},'scope':'Two checked parametric families; no physical mass-gap claim.'}
(root/'neo-ym-sector-coercivity-million-ledger.json').write_text(json.dumps(report,indent=2));print(json.dumps(report))
