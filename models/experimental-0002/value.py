import numpy as np,json,hashlib,itertools,time
from pathlib import Path
base=Path(__file__).parent;raw=(base/'bank.json').read_bytes();data=json.loads(raw);rows=data['rows'];bank=np.array([r['success'] for r in rows],np.float32);topic=np.array([r['topic'] for r in rows])
train=[np.where(np.array([r['split']=='train' for r in rows])&(topic==k))[0] for k in range(3)]
# No holdout used to construct labels. TRAIN-only expected tactic success per topic.
rates=np.array([bank[i].mean(0) for i in train]);test=np.where(np.array([r['split']=='test' for r in rows]))[0]
def step(p,n,k,rng):
 N=len(p);ix=np.arange(N);u=rng.random(N);ids=np.zeros(N,int)
 for j in range(3):
  mask=k==j;ids[mask]=train[j][(u[mask]*len(train[j])).astype(int)]
 m=p/(p+n);a=np.argmax(m[ix,k]+.15*rng.random((N,6)),1)
 s=bank[ids,a];p[ix,k,a]+=s;n[ix,k,a]+=1-s
def value(p,n):
 m=p/(p+n);q=np.exp(12*(m-m.max(2,keepdims=True)));q/=q.sum(2,keepdims=True)
 return (q*rates).sum((1,2))/3
def inputs(p,n,k):
 return np.concatenate(((p/(p+n)).reshape(-1,18),(np.log1p(p+n)/4).reshape(-1,18),np.eye(3,dtype=np.float32)[k]),1)
def gather(N,seed):
 rng=np.random.default_rng(seed);p=np.ones((N,3,6),np.float32);n=p.copy();xs=[];ys=[]
 for t in range(0,36,6):
  v0=value(p,n)
  for k in range(3):
   a=np.full(N,k); avg=np.zeros(N,np.float32)
   for branch in range(4):
    pp=p.copy();nn=n.copy();br=np.random.default_rng(seed+10000+t*17+branch)
    for j in range(6):step(pp,nn,a,br)
    # Estimate the value after another class of the simple rule, not just last step.
    weak=np.argmin((pp/(pp+nn)).max(2),1)
    for j in range(6):step(pp,nn,weak,br)
    avg+=(value(pp,nn)-v0)/4
   xs.append(inputs(p,n,a));ys.append(avg[:,None]*10)
  k=rng.integers(0,3,N)
  for j in range(6):step(p,n,k,rng)
 return np.concatenate(xs),np.concatenate(ys)
X,Y=gather(3000,661);V,Z=gather(600,662)
rng=np.random.default_rng(51);W=rng.normal(0,.09,(39,32)).astype(np.float32);b=np.zeros(32,np.float32);Q=rng.normal(0,.05,(32,1)).astype(np.float32);c=np.zeros(1,np.float32);params=[W,b,Q,c];vel=[np.zeros_like(a) for a in params]
def fw(x,m):
 w,b,q,c=m;h=np.maximum(x@w+b,0);return h,h@q+c
best=None;st=time.perf_counter()
for epoch in range(20):
 for batch in np.array_split(rng.permutation(len(X)),108):
  x,y=X[batch],Y[batch];h,z=fw(x,params);d=2*(z-y)/len(batch);dh=(d@Q.T)*(h>0);grads=[x.T@dh,dh.sum(0),h.T@d,d.sum(0)]
  for p,v,g in zip(params,vel,grads):v[:]=.8*v+g;p-=.015*v
 l=float(np.mean((fw(V,params)[1]-Z)**2))
 if best is None or l<best[0]:best=(l,[a.copy() for a in params],epoch+1)
m=best[1];PERMS=np.array(list(itertools.permutations(range(3))))
def eval_clock(style,N=6000):
 rng=np.random.default_rng(2027);p=np.ones((N,3,6),np.float32);n=p.copy()
 for t in range(0,36,6):
  if style=="rigid":k=np.tile((np.arange(3)+t//6)%3,N//3)
  else:
   if style=="weakest":score=1-(p/(p+n)).max(2)
   else:score=np.concatenate([fw(inputs(p,n,np.full(N,k)),m)[1] for k in range(3)],1)
   score=score.reshape(-1,3,3);S=np.stack([score[:,np.arange(3),perm].sum(1) for perm in PERMS],1)
   # Fixed common tiny tie jitter independent of model, no extra RNG draws.
   k=PERMS[np.argmax(S+1e-7*np.arange(6)[None,:],1)].reshape(-1)
  for j in range(6):step(p,n,k,rng)
 a=np.argmax(p/(p+n)+1e-6*rng.random(p.shape),2);s=np.zeros(N)
 for i in test:s+=bank[i,a[:,topic[i]]]
 return s/len(test)
u=eval_clock('rigid');a=eval_clock('weakest');j=eval_clock('value')
def out(v):return {'score':float(v.mean()),'gainVsRigid':float((v-u).mean()),'pairedSEVsRigid':float((v-u).reshape(-1,3).mean(1).std(ddof=1)/np.sqrt(len(v)/3))}
report={'name':'class-value head (not full JEPA encoder)','trainActionTargets':len(X),'devActionTargets':len(V),'target':'TRAIN-family expected solve rate gain after 2 classes, 4 Monte Carlo branches per lesson','trainingMse':best[0]/100,'zeroGainBaselineMse':float(np.mean(Z**2))/100,'epoch':best[2],'fitSeconds':time.perf_counter()-st,'exploratoryRetiredTheorems':len(test),'learners':6000,'attempts':6000*36*3,'rigid':out(u),'weakest':out(a),'learnedValue':out(j),'differenceVsWeakest':float((j-a).mean()),'eligibleForRelease':False,'bankSha256':hashlib.sha256(raw).hexdigest()}
ck={'version':'axiom-class-value-0001','architecture':'39 -> 32 ReLU -> 1 class value','weights':[a.tolist() for a in m],'report':report,'eligibleForRelease':False}
(base/'value-checkpoint.json').write_text(json.dumps(ck,separators=(',',':')));print(json.dumps(report,indent=2))
