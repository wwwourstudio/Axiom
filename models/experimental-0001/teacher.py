import numpy as np,json,hashlib,time
from pathlib import Path
base=Path(__file__).parent; raw=(base/'bank.json').read_bytes(); corpus=json.loads(raw)
rows=corpus['rows']; bank=np.array([r['success'] for r in rows],dtype=np.float32); topics=np.array([r['topic'] for r in rows])
training=[np.where(np.array([r['split']=='train' for r in rows])&(topics==k))[0] for k in range(3)]
# Old held-out families are now exploratory validation, NOT a fresh blind test.
eval_ids=np.where(np.array([r['split']=='test' for r in rows]))[0]
def latent(p,n):
 m=p/(p+n);return np.concatenate((m.mean(2),m.max(2)),axis=1)
def context(p,n,k):
 m=p/(p+n); cnt=np.log1p(p+n)/4
 return np.concatenate((m.reshape(-1,18),cnt.reshape(-1,18),np.eye(3,dtype=np.float32)[k]),axis=1)
def transition(p,n,k,rng):
 N=len(p);ix=np.arange(N); u=rng.random(N);ids=np.empty(N,dtype=int)
 for z in range(3):
  mask=k==z;ids[mask]=training[z][(u[mask]*len(training[z])).astype(int)]
 mean=p/(p+n);action=np.argmax(mean[ix,k]+.15*rng.random((N,6)),axis=1)
 s=bank[ids,action];p[ix,k,action]+=s;n[ix,k,action]+=1-s
def collect(seed,N):
 rng=np.random.default_rng(seed);p=np.ones((N,3,6),dtype=np.float32);n=p.copy();features=[];targets=[]
 for t in range(18):
  k=rng.integers(0,3,N);x=context(p,n,k);z=latent(p,n);transition(p,n,k,rng);p2=p.copy();n2=n.copy()
  for _ in range(3):transition(p2,n2,rng.integers(0,3,N),rng)
  y=(latent(p2,n2)-z)*10
  features.append(x);targets.append(y)
 return np.concatenate(features),np.concatenate(targets)
X,Y=collect(100,3000);V,Z=collect(101,600)
rng=np.random.default_rng(2026); W=(rng.normal(0,.08,(39,32))).astype(np.float32);b=np.zeros(32,np.float32);Q=(rng.normal(0,.04,(32,6))).astype(np.float32);c=np.zeros(6,np.float32)
params=[W,b,Q,c]; velocity=[np.zeros_like(x) for x in params];best=None;start=time.perf_counter()
def forward(x,params):
 w,b,q,c=params;h=np.maximum(x@w+b,0);return h,h@q+c
for epoch in range(20):
 order=rng.permutation(len(X))
 for batch in np.array_split(order,108):
  x,y=X[batch],Y[batch];h,v=forward(x,params);d=2*(v-y)/(len(batch)*6);dh=(d@Q.T)*(h>0)
  grads=[x.T@dh,dh.sum(0),h.T@d,d.sum(0)]
  for param,vel,grad in zip(params,velocity,grads):vel[:]=.8*vel+grad;param-=.05*vel
 score=float(np.mean((forward(V,params)[1]-Z)**2))
 if best is None or score<best[0]:best=(score,[p.copy() for p in params],epoch+1)
val,model,epoch=best
# Evaluate three teaching policies on identical fresh learner cohorts, equal 18 exercise attempts.
def roll(style,N=20000):
 rng=np.random.default_rng(999);p=np.ones((N,3,6),dtype=np.float32);n=p.copy()
 for t in range(18):
  mean=p/(p+n);random=rng.integers(0,3,N);jitter=rng.random((N,3))
  if style=='uniform':k=random
  elif style=='weakest':k=np.where(t%4==0,random,np.argmin(mean.max(2)+.01*jitter,1))
  else:
   # Predict positive latent change; periodic uniform exploration is fixed across adaptive policies.
   gain=np.stack([forward(context(p,n,np.full(N,j)),model)[1].mean(1) for j in range(3)],axis=1)
   k=np.where(t%4==0,random,np.argmax(gain+1e-6*jitter,axis=1))
  transition(p,n,k,rng)
 best=np.argmax(p/(p+n)+1e-6*rng.random(p.shape),axis=2);scores=np.zeros(N)
 for i in eval_ids:scores+=bank[i,best[:,topics[i]]]
 return scores/len(eval_ids)
u=roll('uniform');a=roll('weakest');j=roll('learned')
def summary(v):return {'score':float(v.mean()),'differenceVsUniform':float((v-u).mean()),'pairedSE':float((v-u).std(ddof=1)/np.sqrt(len(v)))}
report={'type':'fixed-encoder JEPA-style residual four-step tutor; real checked outcome bank, simulated learner transitions','bankSha256':hashlib.sha256(raw).hexdigest(),'trainTransitions':len(X),'validationTransitions':len(V),'validationPersistenceMse':float(np.mean(Z**2))/100,'validationPredictorMse':val/100,'epoch':epoch,'hidden':32,'fitSeconds':time.perf_counter()-start,'rollouts':60000,'attempts':1080000,'evalFamilies':'retired holdout (exploratory, not blind)','evalTheorems':len(eval_ids),'uniform':summary(u),'weakest':summary(a),'learned':summary(j),'learnedVsWeakest':float((j-a).mean()),'eligibleForRelease':False}
(base/'teacher-results.json').write_text(json.dumps(report,indent=2));
checkpoint={'version':'axiom-teacher-0002','architecture':'39 learner/action features -> 32 ReLU -> 6 four-step latent deltas','targetEncoder':'fixed posterior mean/max by topic','weights':[p.tolist() for p in model],'results':report,'eligibleForRelease':False}; (base/'teacher-checkpoint.json').write_text(json.dumps(checkpoint,separators=(',',':')));loaded=json.loads((base/'teacher-checkpoint.json').read_text());assert np.allclose(forward(V[:32],model)[1],forward(V[:32],[np.array(a,dtype=np.float32) for a in loaded['weights']])[1]);print(json.dumps(report,indent=2))
