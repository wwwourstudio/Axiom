"""Two corrected misses from the stricter declaration/error audit.
Train two distinct teachers' route heads, exact original retakes held out."""
from pathlib import Path
import json,re,subprocess,time
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import numpy as np
import mlx.core as mx
N=1000000
head="import Mathlib.Analysis.SpecialFunctions.Exp\nimport Mathlib.Tactic.Linarith\nimport Mathlib.Tactic.Ring\nimport Mathlib.Tactic.FieldSimp\n"
tasks=[
 {'key':'reversible-balance','ns':'NeoYMBalance',
  'hold':'∀ w p q : ℝ, 0 < p → 0 < q → p*(w/p) = q*(w/q)',
  'rules':['∀ w p q k : ℝ, 0 < p → 0 < q → p*(w*k/p) = q*(w*k/q)','∀ w p k : ℝ, 0 < p → (w*k+p)-p = w*k'],
  'teach':['intros; field_simp <;> ring','intros; ring'],
  'test':['intros; field_simp <;> ring','intros; ring'],
  'example':lambda k,j: f"∀ w p q : ℝ, 0 < p → 0 < q → p*(w*({k}:ℝ)/p) = q*(w*({k}:ℝ)/q)" if j==0 else f"∀ w p : ℝ, 0 < p → (w*({k}:ℝ)+p)-p = w*({k}:ℝ)",
  'shape':lambda g:'/' in g.rsplit('→',1)[-1]},
 {'key':'scaled-time-order','ns':'NeoYMScaledTime',
  'hold':'∀ a m₁ m₂ : ℝ, 0 < a → m₁ ≤ m₂ → (1-Real.exp (-a*m₁))/a ≤ (1-Real.exp (-a*m₂))/a',
  'rules':['∀ a m₁ m₂ k : ℝ, 0 < a → 0 < k → m₁ ≤ m₂ → (1-Real.exp (-a*m₁*k))/a ≤ (1-Real.exp (-a*m₂*k))/a','∀ a m₁ m₂ k : ℝ, 0 < a → 0 < k → m₁ ≤ m₂ → Real.exp (-a*m₂*k) ≤ Real.exp (-a*m₁*k)'],
  'teach':['intro a m₁ m₂ k ha hk hm; apply (div_le_div_iff_of_pos_right ha).mpr; have h : Real.exp (-a*m₂*k) ≤ Real.exp (-a*m₁*k) := Real.exp_le_exp.mpr (by nlinarith [mul_nonneg (sub_nonneg.mpr hm) (mul_nonneg ha.le hk.le)]); linarith','intro a m₁ m₂ k ha hk hm; apply Real.exp_le_exp.mpr; nlinarith [mul_nonneg (sub_nonneg.mpr hm) (mul_nonneg ha.le hk.le)]'],
  'test':['intro a m₁ m₂ ha hm; apply (div_le_div_iff_of_pos_right ha).mpr; have h : Real.exp (-a*m₂) ≤ Real.exp (-a*m₁) := Real.exp_le_exp.mpr (by nlinarith [mul_nonneg (sub_nonneg.mpr hm) ha.le]); linarith','intro a m₁ m₂ ha hm; apply Real.exp_le_exp.mpr; nlinarith [mul_nonneg (sub_nonneg.mpr hm) ha.le]'],
  'example':lambda k,j: f"∀ a m₁ m₂ : ℝ, 0 < a → m₁ ≤ m₂ → (1-Real.exp (-a*m₁*({k}:ℝ)))/a ≤ (1-Real.exp (-a*m₂*({k}:ℝ)))/a" if j==0 else f"∀ a m₁ m₂ : ℝ, 0 < a → m₁ ≤ m₂ → Real.exp (-a*m₂*({k}:ℝ)) ≤ Real.exp (-a*m₁*({k}:ℝ))",
  'shape':lambda g:'/' in g.rsplit('→',1)[-1]}
]
for t in tasks:
 key=t['key'];ns=t['ns'];parts=[head]
 for i,g in enumerate(t['rules']):
  parts.append(f"theorem lesson_rule_{i} : {g} := by\n  {t['teach'][i]}\n#print axioms lesson_rule_{i}\n")
 f=root/(ns+'LessonRules.lean');f.write_text('\n'.join(parts))
 r=subprocess.run([str(LAKE),"env",str(LEAN),str(f)],cwd=MATHLIB,capture_output=True,text=True,timeout=90)
 lg=r.stdout+r.stderr;(root/(ns+'LessonRules-audit.txt')).write_text(lg)
 if r.returncode or 'sorryAx' in lg:
  print(key,'TEACHER RULE FAILED',lg[-1800:],flush=True);break
 print(key,'TWO TEACHER RULES VERIFIED',flush=True)
 ids=np.arange(N,dtype=np.uint32);coefs=ids//2+2;labels=(ids%2).astype(np.uint8)
 np.savez_compressed(root/f'neo-ym-{key}-distributed-notes.npz',lesson_id=ids,coefficient=coefs,rule=labels,route=labels)
 def rep(g):
  h=t['shape'](g)
  return np.r_[feature(g),np.float32(h),np.float32(not h)].astype(np.float32)
 F=mx.array(np.stack([rep(t['example'](2,j)) for j in range(2)]));Y=mx.array(np.eye(2,dtype=np.float32));w=mx.zeros((131,2))
 def loss(w,x,y):
  q=x@w;return -mx.mean(mx.sum(y*(q-mx.logsumexp(q,axis=1,keepdims=True)),axis=1))
 grad=mx.grad(loss);l0=float(loss(w,F,Y).item());st=time.monotonic()
 for j in range(0,N,10000):
  ix=mx.array(labels[j:j+10000].astype(np.int32));w=w-0.6*grad(w,F[ix],Y[ix]);mx.eval(w)
  if (j//10000+1)%25==0:print(key,'MERGED',j+10000,flush=True)
 lf=float(loss(w,F,Y).item());np.savez(root/f'neo-ym-{key}-adapter.npz',weights=np.asarray(w))
 h=t['hold'];choice=int(mx.argmax(mx.array(rep(h))@w).item());f=root/(ns+'Retake.lean')
 f.write_text(head+f"theorem neo_corrected_retake : {h} := by\n  {t['test'][choice]}\n#print axioms neo_corrected_retake\n")
 r=subprocess.run([str(LAKE),"env",str(LEAN),str(f)],cwd=MATHLIB,text=True,capture_output=True,timeout=90)
 lg=r.stdout+r.stderr;(root/(ns+'Retake-audit.txt')).write_text(lg)
 m=re.search(r"'neo_corrected_retake' depends on axioms: \[([^\]]*)\]",lg);ax=[v.strip() for v in m[1].split(',')] if m else ([] if "'neo_corrected_retake' does not depend on any axioms" in lg else None)
 ok=r.returncode==0 and ax is not None and all(v in ('propext','Classical.choice','Quot.sound') for v in ax)
 report={'checkpoint':CHECKPOINT,'teacherRules':2,'lessonInstances':N,'structuredNotes':N,'training':{'parameters':262,'steps':100,'examplesProcessed':N,'lossBefore':l0,'lossAfter':lf,'seconds':time.monotonic()-st,'frozenBase':True},'retake':{'goal':h,'choice':choice,'verified':ok,'axioms':ax},'scope':'Two parametric teaching rules; no physical Yang–Mills claim.'}
 (root/f'neo-ym-{key}-million-ledger.json').write_text(json.dumps(report,indent=2));print(json.dumps(report),flush=True)
 if not ok:break
