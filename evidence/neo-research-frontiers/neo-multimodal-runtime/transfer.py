import json,time,numpy as np
from sklearn.datasets import load_digits
from sklearn.model_selection import train_test_split
from sklearn.decomposition import PCA
from pathlib import Path
start=time.perf_counter()
D=load_digits(); X=D.data.astype(np.float32)/16; y=D.target
ids=np.arange(len(y)); tr,te=train_test_split(ids,test_size=.25,random_state=8127,stratify=y)
A=tr[y[tr]<6]; B=tr[y[tr]<8]; seen=te[y[te]<6]; acquired=te[(y[te]>=6)&(y[te]<8)]; unknown=te[y[te]>=8]
rng=np.random.default_rng(42791); mask=(rng.random((len(X),64))>.30).astype(np.float32); corrupted=X*mask
def metrics(a,b):
 a=np.asarray(a);b=np.clip(b,0,1); mse=float(np.mean((a-b)**2)); psnr=float(-10*np.log10(max(mse,1e-12))); inter=np.logical_and(a>=.5,b>=.5).sum(1); union=np.logical_or(a>=.5,b>=.5).sum(1);return dict(mse=mse,psnr_db=psnr,shape_iou=float(np.mean(inter/np.maximum(1,union))))
def evaluate(model,fn):
 out={}
 for k,j in [('familiar',seen),('newly_taught',acquired),('withheld_8_9',unknown)]:
  out[k]={'clean':metrics(X[j],fn(model,X[j])),'masked_30pct':metrics(X[j],fn(model,corrupted[j])),'count':len(j)}
 return out
base=PCA(n_components=16,svd_solver='full').fit(X[A]); expanded=PCA(n_components=16,svd_solver='full').fit(X[B])
pca_predict=lambda m,x:m.inverse_transform(m.transform(x))
class AE:
 def __init__(self,seed):
  self.rng=np.random.default_rng(seed);dims=[64,48,16,48,64];self.W=[];self.b=[]
  for a,b in zip(dims,dims[1:]):self.W.append((self.rng.normal(0,(2/a)**.5,(a,b))).astype(np.float32));self.b.append(np.zeros(b,np.float32))
 def forward(self,x):
  hs=[x];zs=[]
  for n,(W,b) in enumerate(zip(self.W,self.b)):
   z=hs[-1]@W+b;zs.append(z);hs.append(1/(1+np.exp(-np.clip(z,-30,30))) if n==3 else np.tanh(z))
  return hs,zs
 def fit(self,data,epochs=150):
  params=[v for pair in zip(self.W,self.b) for v in pair]; m=[np.zeros_like(p) for p in params];v=[np.zeros_like(p) for p in params];step=0
  for _ in range(epochs):
   for ix in np.array_split(self.rng.permutation(len(data)),max(1,len(data)//48)):
    true=data[ix];keep=(self.rng.random(true.shape)>.30).astype(np.float32);inp=true*keep
    hs,zs=self.forward(inp);delta=(hs[-1]-true)*hs[-1]*(1-hs[-1])*2/(true.size)
    grads=[]
    for l in range(3,-1,-1):
     grads[0:0]=[hs[l].T@delta,delta.sum(axis=0)]
     if l:delta=(delta@self.W[l].T)*(1-hs[l]**2)
    step+=1
    for k,(p,g) in enumerate(zip(params,grads)):
     m[k]=.9*m[k]+.1*g;v[k]=.999*v[k]+.001*g*g;p-=.002*(m[k]/(1-.9**step))/(np.sqrt(v[k]/(1-.999**step))+1e-8)
  return self

old=np.load('/tmp/neo-vision-digits/digit-specialist.npz')
brain=AE(218);brain.W=[old[f'w{i}'].copy() for i in range(4)];brain.b=[old[f'b{i}'].copy() for i in range(4)]
def report(ae):
 return {str(k):{'n':int(sum(y[te]==k)),**metrics(X[te[y[te]==k]],ae.forward(corrupted[te[y[te]==k]])[0][-1])} for k in range(10)}
before=report(brain);cohorts=[];notes=[]
r=np.random.default_rng(92913); lesson8=r.choice(tr[y[tr]==8],100,replace=False);lesson9=r.choice(tr[y[tr]==9],100,replace=False)
for k,selected in [(8,lesson8),(9,lesson9)]:
 for x in selected: notes.append({'instance':len(notes),'dataset_index':int(x),'label':k,'goal':'restore masked pixel array to known clean image','verified_teacher_target':True})
 cohorts.extend(selected.tolist())
 # Replay previous digit classes to reduce forgetting, retain old training examples.
 ids=np.concatenate([B,np.asarray(cohorts)])
 brain.fit(X[ids],epochs=100)
 stage=report(brain)
 print(json.dumps({'stage':k,'lesson_notes':len(notes),'masked_iou':{j:round(stage[j]['shape_iou'],4) for j in ['8','9']}}),flush=True)
after=report(brain)
out=Path('/tmp/neo-vision-digits');np.savez_compressed(out/'neo-visual-adapter.npz',**{f'w{i}':v for i,v in enumerate(brain.W)},**{f'b{i}':v for i,v in enumerate(brain.b)},test_ids=te,lesson_ids=np.asarray(cohorts)); (out/'visual-notes.json').write_text(json.dumps(notes,indent=2))
result={'before':before,'after':after,'lesson_count':len(notes),'retention_before_iou':float(np.mean([before[str(x)]['shape_iou'] for x in range(8)])),'retention_after_iou':float(np.mean([after[str(x)]['shape_iou'] for x in range(8)]))}
(out/'visual-transfer-readout.json').write_text(json.dumps(result,indent=2));print(json.dumps(result,indent=2))

