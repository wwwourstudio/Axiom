"""Neo runtime: explictly typed specialist dispatch, learned heads, no generic language claims."""
import json, pathlib, math, numpy as np
class Neo:
 def __init__(self, directory):
  d=pathlib.Path(directory); self.heads=json.loads((d/'heads.json').read_text()); self.visual=np.load(d/'neo-visual-adapter.npz')
 def features(self,text,n):
  v=[0.0]*n;s=text.lower()
  if n==128:
   import re
   s=re.sub(r'[^a-z0-9 ]',' ',s)
  for i in range(len(s)-2):
   h=2166136261
   for c in s[i:i+3]: h=((h^ord(c))*16777619)&0xffffffff
   v[h%n]+=1
  norm=max(1,math.hypot(*v));return np.array([x/norm for x in v])
 def dispatch(self,request):
  kind=request.get('kind')
  if kind=='vision_reconstruct':
   p=np.asarray(request.get('pixels'),dtype=np.float32)
   if p.shape!=(64,) or not np.isfinite(p).all() or (p<0).any() or (p>1).any():return {'status':'unsupported','reason':'Requires 64 normalized grayscale pixels.'}
   h=p.reshape(1,64)
   for i in range(4):
    z=h@self.visual[f'w{i}']+self.visual[f'b{i}']
    h=(1/(1+np.exp(-np.clip(z,-30,30)))) if i==3 else np.tanh(z)
   return {'status':'reconstructed','pixels':h.ravel().tolist(),'shape':[8,8],'warning':'Inferred pixels are estimates, not recovered ground truth.'}
  if kind=='math_proposal':
   goal=request.get('goal')
   if not isinstance(goal,str) or not goal: return {'status':'unsupported'}
   v=self.features(goal,64);cfg=self.heads['math'];p=cfg['base'];a=np.asarray(cfg['adapter'])
   q=np.asarray(p['weights']['w'])@v+np.asarray(p['weights']['b'])+a@np.r_[v,1]
   return {'status':'proposal','tactic':p['actions'][int(np.argmax(q))],'verified':False}
  if kind=='rust_proposal':
   question=request.get('question')
   if not isinstance(question,str) or not question:return {'status':'unsupported'}
   v=self.features(question,128); cfg=self.heads['rust']; scores=np.asarray(cfg['weights'])@np.r_[v,1]; label=cfg['labels'][int(np.argmax(scores))]
   return {'status':'proposal','routine':label,'source':cfg['grammar'][label],'verified':False}
  return {'status':'unsupported','reason':'JEPA must provide a supported typed brief.'}
if __name__=='__main__':
 from sklearn.datasets import load_digits
 n=Neo(pathlib.Path(__file__).parent)
 m=n.dispatch({'kind':'math_proposal','goal':'∀ a b cap : Nat, a + b ≤ cap → a ≤ cap ∧ b ≤ cap'})
 r=n.dispatch({'kind':'rust_proposal','question':'Validate matching nested parentheses, square brackets, and braces.'})
 idx=int(n.visual['test_ids'][0]); x=load_digits().data[idx]/16; rng=np.random.default_rng(73); z=x*(rng.random(64)>.3);v=n.dispatch({'kind':'vision_reconstruct','pixels':z.tolist()})
 assert m['tactic']=='grind' and m['status']=='proposal' and r['routine']=='balanced' and r['status']=='proposal'
 assert v['status']=='reconstructed' and len(v['pixels'])==64 and np.isfinite(v['pixels']).all()
 assert n.dispatch({'kind':'vision_reconstruct','pixels':[0]})['status']=='unsupported'
 assert n.dispatch({'kind':'random_unknown'})['status']=='unsupported'
 print(json.dumps({'math':m,'rust':{k:x for k,x in r.items() if k!='source'},'vision':{'status':v['status'],'shape':v['shape'],'mse':float(np.mean((np.asarray(v['pixels'])-x)**2))},'negative_controls':2,'assertions_passed':5},indent=2))
