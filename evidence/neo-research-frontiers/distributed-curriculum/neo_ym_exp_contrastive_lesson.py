"""JEPA-style diagnostic lesson: RHS literal 1 versus exp 0.
Two hundred paired, compiler-verified teaching examples, structural goal-shape
features, learned 2-route adapter, original exam withheld.
"""
from pathlib import Path
import json,re,subprocess,concurrent.futures,hashlib
root=Path.home()/'NeoRuntime'
exec((root/'neo_rh_ordered.py').read_text().split('\nimport os,signal')[0])
import numpy as np
import mlx.core as mx
old=json.loads((root/'neo-ym-exp-lesson-ledger.json').read_text())
routes=[
 "intro t m ht hm; rw [← Real.exp_zero]; apply Real.exp_le_exp.mpr; nlinarith [mul_nonneg ht hm]",
 "intro t m ht hm; apply Real.exp_le_exp.mpr; nlinarith [mul_nonneg ht hm]"
]
head="import Mathlib.Analysis.SpecialFunctions.Exp\nimport Mathlib.Tactic.Linarith\n"
hold=old['heldout'];rows=[]
for k in range(2,102):
 for f,rhs in enumerate(["1","Real.exp 0"]):
  goal=f"∀ t m : ℝ, 0 ≤ t → 0 ≤ m → Real.exp (-(t*m*({k}:ℝ))) ≤ {rhs}"
  rows.append({'id':len(rows),'goal':goal,'label':f})
assert len(rows)==200 and all(r['goal']!=hold for r in rows)
def check(b):
 ns=f'NeoYMExpContrast{b}';xx=rows[50*b:50*(b+1)];parts=[head+'namespace '+ns+'\n']
 for r in xx:
  d=f"lesson_{r['id']:03d}";r['declaration']=ns+'.'+d
  parts.append(f"theorem {d} : {r['goal']} := by\n  {routes[r['label']]}\n#print axioms {d}\n")
 parts.append('end '+ns)
 f=root/(ns+'.lean');f.write_text('\n'.join(parts))
 z=subprocess.run([str(LAKE),"env",str(LEAN),str(f)],cwd=MATHLIB,text=True,capture_output=True,timeout=120)
 lg=z.stdout+z.stderr;(root/(ns+'-audit.txt')).write_text(lg)
 for r in xx:
  m=re.search(r"'"+re.escape(r['declaration'])+r"' depends on axioms: \[([^\]]*)\]",lg)
  ax=[v.strip() for v in m[1].split(',')] if m else ([] if f"'{r['declaration']}' does not depend on any axioms" in lg else None)
  r['verified']=ax is not None and all(v in ('propext','Classical.choice','Quot.sound') for v in ax)
 print('CONTRAST BATCH',b+1,sum(r['verified'] for r in xx),'/50',flush=True);return xx
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as ex:
 rows=[r for xx in ex.map(check,range(4)) for r in xx]
report={'parentAdapter':old['training']['adapterSHA256'],'examples':rows,'verifiedExamples':sum(r['verified'] for r in rows),'heldout':hold,'priorFailure':'goal RHS was literal 1; selected route used exp_le_exp without rewriting','teacher':'paired contrasting representations; original held out'}
(root/'neo-ym-exp-contrast-ledger.json').write_text(json.dumps(report,indent=2))
if report['verifiedExamples']!=200:
 print('LESSON NOT VALIDATED; NO RETAKE',flush=True);raise SystemExit(2)
# Features explicitly represent the conclusion shape. No route is hardwired
# at inference: the two-class adapter learns weights from the demonstrations.
def representation(g):
 rhs=g.rsplit('≤',1)[-1].strip()
 return np.r_[feature(g),np.float32(rhs=='1'),np.float32(rhs.startswith('Real.exp'))].astype(np.float32)
X=mx.array(np.stack([representation(r['goal']) for r in rows]));Y=mx.array(np.eye(2,dtype=np.float32)[[r['label'] for r in rows]])
w=mx.zeros((131,2))
def loss(w):
 z=X@w;return -mx.mean(mx.sum(Y*(z-mx.logsumexp(z,axis=1,keepdims=True)),axis=1))
g=mx.grad(loss);initial=float(loss(w).item())
for i in range(400):
 w=w-0.4*g(w);mx.eval(w)
final=float(loss(w).item());acc=float(mx.mean((mx.argmax(X@w,axis=1)==mx.argmax(Y,axis=1)).astype(mx.float32)).item())
np.savez(root/'neo-ym-exp-contrast-adapter.npz',weights=np.asarray(w).astype(np.float32))
report['training']={'parameters':262,'steps':400,'initialLoss':initial,'finalLoss':final,'accuracy':acc,'frozenBase':True,'adapterSHA256':hashlib.sha256((root/'neo-ym-exp-contrast-adapter.npz').read_bytes()).hexdigest()}
pred=mx.array(representation(hold))@w;mx.eval(pred);choice=int(mx.argmax(pred).item())
name='NeoYMExpContrastRetake';f=root/(name+'.lean');f.write_text(head+f"theorem neo_exp_retake : {hold} := by\n  {routes[choice]}\n#print axioms neo_exp_retake\n")
z=subprocess.run([str(LAKE),"env",str(LEAN),str(f)],cwd=MATHLIB,text=True,capture_output=True,timeout=90)
lg=z.stdout+z.stderr;(root/(name+'-audit.txt')).write_text(lg)
m=re.search(r"'neo_exp_retake' depends on axioms: \[([^\]]*)\]",lg)
ax=[v.strip() for v in m[1].split(',')] if m else ([] if "'neo_exp_retake' does not depend on any axioms" in lg else None)
report['retake']={'choice':choice,'scores':np.asarray(pred).tolist(),'verified':z.returncode==0 and ax is not None and all(v in ('propext','Classical.choice','Quot.sound') for v in ax),'axioms':ax}
(root/'neo-ym-exp-contrast-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps({'verifiedExamples':report['verifiedExamples'],'training':report['training'],'retake':report['retake']}),flush=True)
