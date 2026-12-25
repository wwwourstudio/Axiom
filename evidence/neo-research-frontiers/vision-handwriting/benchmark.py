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
ae_a=AE(218).fit(X[A]);ae_b=AE(218).fit(X[B]);ae_predict=lambda m,x:m.forward(x)[0][-1]
results={'dataset':'scikit-learn load_digits: UCI Optical Recognition of Handwritten Digits, 8x8 grayscale','train_baseline':len(A),'train_expanded':len(B),'test_ids_sha':__import__('hashlib').sha256(te.tobytes()).hexdigest(),'bottleneck':16,'pca_base':evaluate(base,pca_predict),'pca_expanded':evaluate(expanded,pca_predict),'ae_base':evaluate(ae_a,ae_predict),'ae_expanded':evaluate(ae_b,ae_predict),'wall_seconds':time.perf_counter()-start}
out=Path('/tmp/neo-vision-digits');out.mkdir(exist_ok=True)
(out/'readout.json').write_text(json.dumps(results,indent=2));np.savez_compressed(out/'digit-specialist.npz',train_ids=B,test_ids=te,mean=expanded.mean_,components=expanded.components_,**{f'w{i}':v for i,v in enumerate(ae_b.W)},**{f'b{i}':v for i,v in enumerate(ae_b.b)})
print(json.dumps(results,indent=2))

