import json,time,hashlib,pathlib
import numpy as np
from sklearn.datasets import load_digits
from sklearn.model_selection import train_test_split
start=time.perf_counter()
root=pathlib.Path('/tmp/neo-vision-digits')
z=np.load(root/'neo-visual-adapter.npz'); initial=[z[f'w{i}'].copy() for i in range(4)]; initial_b=[z[f'b{i}'].copy() for i in range(4)]
D=load_digits();X=D.data.astype(np.float32)/16;y=D.target
tr,te=train_test_split(np.arange(len(y)),test_size=.25,random_state=8127,stratify=y)
assert np.array_equal(te,z['test_ids'])
B=tr[y[tr]<8]; enrolled=np.concatenate([B,z['lesson_ids']]); assert not set(enrolled)&set(te)
rng=np.random.default_rng(721918)
evalrng=np.random.default_rng(42791); fixedmask=(evalrng.random((len(X),64))>.3).astype(np.float32)
def forward(x,W,b):
 hs=[x]
 for i in range(4):
  a=hs[-1]@W[i]+b[i];hs.append(1/(1+np.exp(-np.clip(a,-30,30))) if i==3 else np.tanh(a))
 return hs
def evaluate(W,b,mask):
 out=forward(X[te]*mask[te],W,b)[-1]
 def metric(idx):
  a=X[te[idx]];r=out[idx];inter=((a>=.5)&(r>=.5)).sum(1);union=((a>=.5)|(r>=.5)).sum(1)
  return {'mse':float(np.mean((a-r)**2)),'iou':float(np.mean(inter/np.maximum(1,union)))}
 return {'all':metric(np.arange(len(te))),**{str(k):metric(np.flatnonzero(y[te]==k)) for k in range(10)}}
W=[x.copy() for x in initial];b=[x.copy() for x in initial_b]
before=evaluate(W,b,fixedmask); params=[p for pair in zip(W,b) for p in pair];m=[np.zeros_like(p) for p in params];v=[np.zeros_like(p) for p in params]
N=1_000_000; batch=1024; source=np.empty(N,np.uint16); masks=np.empty((N,8),np.uint8);loss=np.empty(N,np.float32);step=0
for offset in range(0,N,batch):
 n=min(batch,N-offset);ids=rng.choice(enrolled,n);true=X[ids];rate=rng.uniform(.15,.55,(n,1));keep=(rng.random(true.shape)>=rate);inp=true*keep
 hs=forward(inp,W,b);error=hs[-1]-true;source[offset:offset+n]=ids;masks[offset:offset+n]=np.packbits(keep,axis=1);loss[offset:offset+n]=np.mean(error**2,axis=1)
 delta=error*hs[-1]*(1-hs[-1])*2/(true.size);grads=[]
 for layer in range(3,-1,-1):
  grads[0:0]=[hs[layer].T@delta,delta.sum(axis=0)]
  if layer:delta=(delta@W[layer].T)*(1-hs[layer]**2)
 step+=1
 for k,(p,g) in enumerate(zip(params,grads)):
  m[k]=.9*m[k]+.1*g;v[k]=.999*v[k]+.001*g*g;p-=.0005*(m[k]/(1-.9**step))/(np.sqrt(v[k]/(1-.999**step))+1e-8)
 if step%200==0: print(json.dumps({'processed':offset+n,'mean_training_mse':float(np.mean(loss[max(0,offset+n-100000):offset+n]))}),flush=True)
assert len(source)==N and not np.any(np.isin(source,te))
after=evaluate(W,b,fixedmask)
stress={}
for rate in [.1,.3,.5,.7]:
 R=np.random.default_rng(int(rate*1000)+11999); mask=(R.random(X.shape)>rate)
 stress[str(rate)]={'before':evaluate(initial,initial_b,mask)['all'],'after':evaluate(W,b,mask)['all']}
np.savez_compressed(root/'million-visual-notes.npz',source_id=source,mask_bits=masks,reconstruction_mse=loss)
np.savez_compressed(root/'million-visual-adapter.npz',**{f'w{i}':x for i,x in enumerate(W)},**{f'b{i}':x for i,x in enumerate(b)},test_ids=te,lesson_ids=z['lesson_ids'])
report={'notes':N,'training_source_images':len(enrolled),'shared_updates':step,'params':sum(p.size for p in params),'before':before,'after':after,'stress':stress,'duration_seconds':time.perf_counter()-start,'notes_sha256':hashlib.sha256((root/'million-visual-notes.npz').read_bytes()).hexdigest(),'notes_bytes':(root/'million-visual-notes.npz').stat().st_size}
(root/'million-visual-readout.json').write_text(json.dumps(report,indent=2));print(json.dumps(report,indent=2))

