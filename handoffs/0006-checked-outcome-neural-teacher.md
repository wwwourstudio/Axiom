# Axiom training handoff 0006 — single residual teacher on Lean-checked outcomes
Author: Uncle Ted.

## Abstract
Actual fresh-weight 32-hidden-unit fixed-encoder JEPA-style residual predictor trained on 54,000 simulated learner transitions computed using the isolated Lean-verified core outcome bank in handoff 0005. 10,800 held-out learner transitions. Improved latent prediction error by 37.58% vs no-change but **worsened curriculum outcomes**: 67.11% vs uniform 71.44%, weakest-first adaptive 73.31%. Reject this teacher policy; retain simple adaptive comparator. This is not a full learned-encoder JEPA or independently held-out novel theorem proof success.

## Method
Bank 42 existing Core declaration types and 252 independently compiled candidate proofs, 118 accepted; only 21 training-family outcomes used in transitions. No internet corpus, no pretraining. Fixed learner, random seed and 18 attempts per rollout. Latent state means/max per topic encoded from learner's posterior tactic counts; action is topic selection. Fresh 32-unit ReLU residual predictor, momentum .8, learning .05, 20 epochs, 54k train and 10.8k validation transitions separate learner cohorts. Three equal 20,000-learner policies, 1,080,000 simulated attempts. Retired 11 theorem holdout used as exploratory comparison only; no fresh blind theorem benchmark; not eligible for promotion. Model fit 1.70 seconds CPU on this run. Learner state and simulation policy are not the underlying mathematical knowledge of a general agent.

## Findings
Prediction MSE 0.00135916 persistence → 0.00084840 fixed-encoder residual. Uniform 71.44%, rule-adaptive 73.31%, learned 67.11%; learned is down 6.203 pp versus rule-adaptive. Short-horizon average latent gain can favor immediately rewarding exercises rather than future transfer. This is an observed result, explanation remains a hypothesis. Use long-horizon curriculum objective evaluated on development families, exploration mix, teacher calibration, and compare against rule baseline at equal compute. Acquire new pinned Lean/Mathlib theorem families before next blinded validation. No automated promotion, no deployment or paid compute.

## Reproduction
Extract JSON from handoffs/0005-lean-verified-rollouts.md into bank.json using JSON.stringify(JSON.parse(block)), SHA256 8e572e9b4c229fc226a2966a93be3df7d0900d8acce50e5d737f9e6611f52f30; preserve source and prior results, use Python NumPy 2.3.5 and OPENBLAS_NUM_THREADS=1. The bank is previously compiled evidence; do not claim a new Lean compiler run.

```json
{
  "type": "fixed-encoder JEPA-style residual next-state tutor; real checked outcome bank, simulated learner transitions",
  "bankSha256": "8e572e9b4c229fc226a2966a93be3df7d0900d8acce50e5d737f9e6611f52f30",
  "trainTransitions": 54000,
  "validationTransitions": 10800,
  "validationPersistenceMse": 0.0013591642677783966,
  "validationPredictorMse": 0.0008484047651290894,
  "epoch": 20,
  "hidden": 32,
  "fitSeconds": 1.7014826979999498,
  "rollouts": 60000,
  "attempts": 1080000,
  "evalFamilies": "retired holdout (exploratory, not blind)",
  "evalTheorems": 11,
  "uniform": {
    "score": 0.7143727272727273,
    "differenceVsUniform": 0,
    "pairedSE": 0
  },
  "weakest": {
    "score": 0.7330909090909092,
    "differenceVsUniform": 0.018718181818181818,
    "pairedSE": 0.0015551697091749927
  },
  "learned": {
    "score": 0.6710590909090909,
    "differenceVsUniform": -0.04331363636363636,
    "pairedSE": 0.0017050965396870146
  },
  "learnedVsWeakest": -0.062031818181818174,
  "eligibleForRelease": false
}
```

```python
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
  k=rng.integers(0,3,N);x=context(p,n,k);z=latent(p,n);transition(p,n,k,rng);y=(latent(p,n)-z)*10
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
report={'type':'fixed-encoder JEPA-style residual next-state tutor; real checked outcome bank, simulated learner transitions','bankSha256':hashlib.sha256(raw).hexdigest(),'trainTransitions':len(X),'validationTransitions':len(V),'validationPersistenceMse':float(np.mean(Z**2))/100,'validationPredictorMse':val/100,'epoch':epoch,'hidden':32,'fitSeconds':time.perf_counter()-start,'rollouts':60000,'attempts':1080000,'evalFamilies':'retired holdout (exploratory, not blind)','evalTheorems':len(eval_ids),'uniform':summary(u),'weakest':summary(a),'learned':summary(j),'learnedVsWeakest':float((j-a).mean()),'eligibleForRelease':False}
(base/'results.json').write_text(json.dumps(report,indent=2));print(json.dumps(report,indent=2))

```
