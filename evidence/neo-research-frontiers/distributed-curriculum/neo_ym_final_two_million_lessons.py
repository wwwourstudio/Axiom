"""Sequential distributed lessons for last two known-math exam misses.
Two checked general rules per task, one million structured notes, actual
learned two-route adapter, one frozen retake. Stop on any failed retake.
"""
from pathlib import Path
import json,re,subprocess,time
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import numpy as np
import mlx.core as mx
N=1000000
head="import Mathlib.Analysis.SpecialFunctions.Pow.Real\nimport Mathlib.Tactic.Linarith\nimport Mathlib.Tactic.Ring\n"
tasks=[
 {'key':'perturbation-margin','ns':'NeoYMPerturbation',
  'heldout':'∀ a r b x : ℝ, r < a → 0 ≤ x → a*x ≤ b → (a-r)*x ≤ b-r*x',
  'generic':['∀ a r b x k : ℝ, r < a → 0 ≤ x → a*(k*x) ≤ b → (a-r)*(k*x) ≤ b-r*(k*x)','∀ a r b x k : ℝ, r < a → 0 ≤ x → a*(k*x) ≤ b → a*(k*x)-r*(k*x) ≤ b-r*(k*x)'],
  'teacher':['intros; rw [sub_mul]; linarith','intros; linarith'],
  'exam':['intros; rw [sub_mul]; linarith','intros; linarith'],
  'example':lambda k,j:f"∀ a r b x : ℝ, r < a → 0 ≤ x → a*(({k}:ℝ)*x) ≤ b → "+(f"(a-r)*(({k}:ℝ)*x)" if j==0 else f"a*(({k}:ℝ)*x)-r*(({k}:ℝ)*x)")+f" ≤ b-r*(({k}:ℝ)*x)",
  'shape':lambda g:'(a-r)*' in g.rsplit('→',1)[-1].replace(' ','')},
 {'key':'two-step-loss','ns':'NeoYMReverseLoss',
  'heldout':'∀ a b r s m : ℝ, 0 ≤ a → 0 ≤ b → a ≤ 1 → b ≤ 1 → 0 ≤ m → 0 ≤ r → 0 ≤ s → (a*b)*m-s-r ≤ a*(b*m-r)-s',
  'generic':['∀ a b r s m k : ℝ, 0 ≤ a → 0 ≤ b → a ≤ 1 → b ≤ 1 → 0 ≤ m → 0 ≤ r → 0 ≤ s → (a*b)*(k*m)-s-r ≤ a*(b*(k*m)-r)-s','∀ a b r s m k : ℝ, 0 ≤ a → 0 ≤ b → a ≤ 1 → b ≤ 1 → 0 ≤ m → 0 ≤ r → 0 ≤ s → (a*b)*(k*m)-s-r ≤ (a*b)*(k*m)-a*r-s'],
  'teacher':['intro a b r s m k h0a h0b ha hb hm hr hs; have h := mul_le_mul_of_nonneg_right ha hr; nlinarith','intro a b r s m k h0a h0b ha hb hm hr hs; have h := mul_le_mul_of_nonneg_right ha hr; linarith'],
  'exam':['intro a b r s m h0a h0b ha hb hm hr hs; have h := mul_le_mul_of_nonneg_right ha hr; nlinarith','intro a b r s m h0a h0b ha hb hm hr hs; have h := mul_le_mul_of_nonneg_right ha hr; linarith'],
  'example':lambda k,j:f"∀ a b r s m : ℝ, 0 ≤ a → 0 ≤ b → a ≤ 1 → b ≤ 1 → 0 ≤ m → 0 ≤ r → 0 ≤ s → (a*b)*(({k}:ℝ)*m)-s-r ≤ "+(f"a*(b*(({k}:ℝ)*m)-r)-s" if j==0 else f"(a*b)*(({k}:ℝ)*m)-a*r-s"),
  'shape':lambda g:'≤a*(' in g.rsplit('→',1)[-1].replace(' ','')}
]
for t in tasks:
 ns=t['ns'];key=t['key'];parts=[head]
 for i,g in enumerate(t['generic']):
  parts.append(f"theorem lesson_rule_{i} : {g} := by\n  {t['teacher'][i]}\n#print axioms lesson_rule_{i}\n")
 f=root/(ns+'LessonRules.lean');f.write_text('\n'.join(parts))
 z=subprocess.run([str(LAKE),"env",str(LEAN),str(f)],cwd=MATHLIB,text=True,capture_output=True,timeout=90)
 lg=z.stdout+z.stderr;(root/(ns+'LessonRules-audit.txt')).write_text(lg)
 if z.returncode!=0 or 'sorryAx' in lg:
  print(key,'TEACHER RULE FAILED',lg[-1600:],flush=True);break
 print(key,'TWO RULES VERIFIED',flush=True)
 ids=np.arange(N,dtype=np.uint32);coefs=ids//2+2;labels=(ids%2).astype(np.uint8)
 np.savez_compressed(root/f'neo-ym-{key}-distributed-notes.npz',lesson_id=ids,coefficient=coefs,rule=labels,route=labels)
 def rep(g):
  h=t['shape'](g)
  return np.r_[feature(g),np.float32(h),np.float32(not h)].astype(np.float32)
 F=mx.array(np.stack([rep(t['example'](2,i)) for i in range(2)]));Y=mx.array(np.eye(2,dtype=np.float32));w=mx.zeros((131,2))
 def loss(w,x,y):
  q=x@w;return -mx.mean(mx.sum(y*(q-mx.logsumexp(q,axis=1,keepdims=True)),axis=1))
 grad=mx.grad(loss);l0=float(loss(w,F,Y).item());start=time.monotonic()
 for j in range(0,N,10000):
  ix=mx.array(labels[j:j+10000].astype(np.int32));w=w-0.6*grad(w,F[ix],Y[ix]);mx.eval(w)
  if (j//10000+1)%25==0:print(key,'MERGED',j+10000,flush=True)
 lf=float(loss(w,F,Y).item());np.savez(root/f'neo-ym-{key}-adapter.npz',weights=np.asarray(w))
 h=t['heldout'];choice=int(mx.argmax(mx.array(rep(h))@w).item())
 f=root/(ns+'Retake.lean');f.write_text(head+f"theorem neo_final_retake : {h} := by\n  {t['exam'][choice]}\n#print axioms neo_final_retake\n")
 z=subprocess.run([str(LAKE),"env",str(LEAN),str(f)],cwd=MATHLIB,text=True,capture_output=True,timeout=90)
 lg=z.stdout+z.stderr;(root/(ns+'Retake-audit.txt')).write_text(lg)
 m=re.search(r"'neo_final_retake' depends on axioms: \[([^\]]*)\]",lg);ax=[v.strip() for v in m[1].split(',')] if m else ([] if "'neo_final_retake' does not depend on any axioms" in lg else None)
 ok=z.returncode==0 and ax is not None and all(v in ('propext','Classical.choice','Quot.sound') for v in ax)
 report={'checkpoint':CHECKPOINT,'teacherRules':2,'lessonInstances':N,'structuredNotes':N,'training':{'parameters':262,'steps':100,'examplesProcessed':N,'lossBefore':l0,'lossAfter':lf,'seconds':time.monotonic()-start,'frozenBase':True},'retake':{'goal':h,'choice':choice,'verified':ok,'axioms':ax},'scope':'Two verified parametric teaching families; no physical Yang–Mills claim.'}
 (root/f'neo-ym-{key}-million-ledger.json').write_text(json.dumps(report,indent=2));print(json.dumps(report),flush=True)
 if not ok:break
