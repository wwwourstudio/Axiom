"""200 checked teacher examples, learned route adapter, frozen original retake.
Original Neo model unchanged; this is a bounded supervised tactic-route lesson.
"""
from pathlib import Path
import json,re,subprocess,concurrent.futures,time,hashlib
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import numpy as np
import mlx.core as mx
routes=[
 "intro t m ht hm; rw [← Real.exp_zero]; apply Real.exp_le_exp.mpr; nlinarith [mul_nonneg ht hm]",
 "intro t m ht hm; apply Real.exp_le_exp.mpr; nlinarith [mul_nonneg ht hm]",
 "intro t m ht hm; rw [← Real.exp_zero]; apply Real.exp_le_exp.mpr; nlinarith [mul_nonpos_of_nonpos_of_nonneg ht hm]"
]
header="import Mathlib.Analysis.SpecialFunctions.Exp\nimport Mathlib.Tactic.Linarith\nimport Mathlib.Tactic.Positivity\n"
examples=[]
for i in range(200):
 k=i//4+2;f=i%4
 forms=[
   (f"∀ t m : ℝ, 0 ≤ t → 0 ≤ m → Real.exp (-(({k}:ℝ)*t*m)) ≤ 1",0),
   (f"∀ t m : ℝ, 0 ≤ t → 0 ≤ m → Real.exp (-(t*m*({k}:ℝ))) ≤ Real.exp 0",1),
   (f"∀ t m : ℝ, t ≤ 0 → 0 ≤ m → Real.exp (({k}:ℝ)*t*m) ≤ 1",2),
   (f"∀ t m : ℝ, 0 ≤ t → 0 ≤ m → Real.exp (-(t*m/({k}:ℝ))) ≤ Real.exp 0",1)]
 g,label=forms[f];examples.append({'id':i,'statement':g,'label':label,'route':routes[label]})
heldout="∀ t m : ℝ, 0 ≤ t → 0 ≤ m → Real.exp (-t*m) ≤ 1"
assert heldout not in {x['statement'] for x in examples}
def audit(batch):
 ns=f"NeoYMExpLesson{batch}";items=examples[batch*50:(batch+1)*50]
 parts=[header+'namespace '+ns+'\n']
 for x in items:
  d=f"lesson_{x['id']:03d}";x['declaration']=ns+'.'+d
  parts.append(f"theorem {d} : {x['statement']} := by\n  {x['route']}\n#print axioms {d}\n")
 parts.append('end '+ns)
 f=root/(ns+'.lean');f.write_text('\n'.join(parts))
 z=subprocess.run([str(LAKE),"env",str(LEAN),str(f)],cwd=MATHLIB,text=True,capture_output=True,timeout=120)
 lg=z.stdout+z.stderr;(root/(ns+'-audit.txt')).write_text(lg)
 for x in items:
  d=x['declaration'];m=re.search(r"'"+re.escape(d)+r"' depends on axioms: \[([^\]]*)\]",lg)
  ax=[v.strip() for v in m[1].split(',')] if m else ([] if f"'{d}' does not depend on any axioms" in lg else None)
  x['verified']=ax is not None and all(v in ('propext','Classical.choice','Quot.sound') for v in ax)
 print("TEACHER BATCH",batch+1,sum(x['verified'] for x in items),"/50",flush=True)
 return items
print('TEACHING 200 EXAMPLES; ORIGINAL HELD OUT',flush=True)
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as ex:
 allrows=[x for rows in ex.map(audit,range(4)) for x in rows]
report={'baseCheckpoint':CHECKPOINT,'lessonCount':200,'verifiedExamples':sum(x['verified'] for x in allrows),'heldout':heldout,'examples':allrows,'teacher':'programmed generic demonstration routes; no example contains retake statement'}
(root/'neo-ym-exp-lesson-ledger.json').write_text(json.dumps(report,indent=2))
if report['verifiedExamples']!=200:
 print('LESSON VALIDATION INCOMPLETE; RETAKE NOT RUN',flush=True);raise SystemExit(2)
X=mx.array(np.stack([feature(x['statement']) for x in allrows]).astype(np.float32));Y=mx.array(np.eye(3,dtype=np.float32)[[x['label'] for x in allrows]])
weights=mx.zeros((129,3));lr=0.4
def loss(w):
 z=X@w; lp=z-mx.logsumexp(z,axis=1,keepdims=True)
 return -mx.mean(mx.sum(Y*lp,axis=1))
grad=mx.grad(loss);l0=float(loss(weights).item())
for k in range(600):
 weights=weights-lr*grad(weights);mx.eval(weights)
lf=float(loss(weights).item())
accuracy=float(mx.mean((mx.argmax(X@weights,axis=1)==mx.argmax(Y,axis=1)).astype(mx.float32)).item())
np.savez(root/'neo-ym-exp-route-adapter.npz',weights=np.asarray(weights).astype(np.float32))
report['training']={'adapterParameters':387,'steps':600,'lossBefore':l0,'lossAfter':lf,'trainingAccuracy':accuracy,'frozenBase':True,'adapterSHA256':hashlib.sha256((root/'neo-ym-exp-route-adapter.npz').read_bytes()).hexdigest()}
print('ADAPTER TRAINED',json.dumps(report['training']),flush=True)
pred=mx.array(feature(heldout))@weights;mx.eval(pred);route=int(mx.argmax(pred).item())
name='NeoYMExpLessonRetake';f=root/(name+'.lean');f.write_text(header+f"theorem neo_exp_retake : {heldout} := by\n  {routes[route]}\n#print axioms neo_exp_retake\n")
z=subprocess.run([str(LAKE),"env",str(LEAN),str(f)],cwd=MATHLIB,text=True,capture_output=True,timeout=90)
lg=z.stdout+z.stderr;(root/(name+'-audit.txt')).write_text(lg)
m=re.search(r"'neo_exp_retake' depends on axioms: \[([^\]]*)\]",lg)
ax=[v.strip() for v in m[1].split(',')] if m else ([] if "'neo_exp_retake' does not depend on any axioms" in lg else None)
ok=z.returncode==0 and ax is not None and all(v in ('propext','Classical.choice','Quot.sound') for v in ax)
report['retake']={'selectedRoute':route,'scores':np.asarray(pred).tolist(),'verified':ok,'axioms':ax,'file':f.name}
(root/'neo-ym-exp-lesson-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps({'lessonVerified':report['verifiedExamples'],'training':report['training'],'retake':report['retake']}),flush=True)
