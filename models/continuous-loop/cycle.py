import argparse, hashlib, json, re, time
from pathlib import Path
import numpy as np

BASE=Path(__file__).parent
def digest(bs):return hashlib.sha256(bs).hexdigest()
def feature(text):
 x=np.zeros(64,np.float32);text=' '+re.sub(r'\s+',' ',text)+' '
 for i in range(len(text)-2):
  h=hashlib.sha256(text[i:i+3].encode()).digest();x[h[0]%64]+=1 if h[1]&1 else -1
 return x/max(1,np.linalg.norm(x))
def forward(x,p):
 w,b,v,c=p;h=np.tanh(x@w+b);z=np.clip(h@v+c,-30,30);return h,1/(1+np.exp(-z))
def loss(x,y,p):
 z=np.clip(forward(x,p)[1],1e-7,1-1e-7);return float(-(y*np.log(z)+(1-y)*np.log(1-z)).mean())
def train(p,x,y,steps=8):
 w,b,v,c=[a.copy() for a in p]
 for _ in range(steps):
  h,z=forward(x,[w,b,v,c]);d=(z-y)/(len(y)*6);dh=(d@v.T)*(1-h*h);w-=.2*(x.T@dh+.001*w);b-=.2*dh.sum(0);v-=.2*(h.T@d+.001*v);c-=.2*d.sum(0)
 return [w,b,v,c]
def teacher_forward(x,p):
 w,b,v,c=p;h=np.maximum(x@w+b,0);return h,h@v+c
def teacher_fit(p,X,Y):
 w,b,v,c=[a.copy() for a in p]
 for _ in range(24):
  h,z=teacher_forward(X,[w,b,v,c]);d=2*(z-Y)/(len(Y)*3);dh=(d@v.T)*(h>0);w-=.015*(X.T@dh);b-=.015*dh.sum(0);v-=.015*(h.T@d);c-=.015*d.sum(0)
 return [w,b,v,c]
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--bank',type=Path,required=True);ap.add_argument('--initial',type=Path,required=True);ap.add_argument('--resume',type=Path);ap.add_argument('--out',type=Path,required=True);ap.add_argument('--cycles',type=int,default=1);args=ap.parse_args()
 if not 1<=args.cycles<=12 or args.out.exists():raise SystemExit('Require 1–12 cycles and new output path')
 data=args.bank.read_bytes();bank=json.loads(data);rows=bank['rows'];bh=digest(data);initial_raw=args.initial.read_bytes();initial=json.loads(initial_raw)
 if initial['bankSha256']!=bh:raise SystemExit('Wrong corpus: initial bank hash does not match')
 X=np.array([feature(r['type']) for r in rows]);Y=np.array([r['success'] for r in rows],np.float32)
 topics=np.array([r['topic'] for r in rows]);trainmask=np.array([r['split']=='train' for r in rows])
 dev=np.where(np.array([r['split']=='dev' for r in rows]))[0]
 # Probe subsets belong to TRAIN only (not blind); reserve them from agent SGD.
 group=[np.where(trainmask & (topics==k))[0] for k in range(3)]
 probe=[g[-max(1,len(g)//3):] for g in group];lessons=[g[:-len(pr)] for g,pr in zip(group,probe)]
 if not all(len(g)>0 for g in lessons):raise SystemExit('Empty lesson group')
 probeids=np.concatenate(probe)
 def latent(p):return np.array([loss(X[i],Y[i],p) for i in probe],np.float32)
 def metrics(p):
  z=forward(X[dev],p)[1];a=z.argmax(1);return {'devBCE':loss(X[dev],Y[dev],p),'devTop1':float(Y[dev][np.arange(len(dev)),a].mean()),'trainProbeBCE':float(latent(p).mean())}
 def tensor(p):return [a.tolist() for a in p]
 def restored(x,shapes):
  p=[np.array(a,np.float32) for a in x]
  if [a.shape for a in p]!=shapes or not all(np.isfinite(a).all() for a in p):raise SystemExit('Invalid checkpoint')
  return p
 rng=np.random.default_rng(2701)
 ishapes=[(64,16),(16,),(16,6),(6,)];tshapes=[(9,16),(16,),(16,3),(3,)]
 init=restored(initial['weights'],ishapes)
 if args.resume:
  previous=json.loads(args.resume.read_text())
  if previous['bankSha256']!=bh or previous['initialSha256']!=digest(initial_raw) or previous['schema']!=1:raise SystemExit('Resume identity mismatch')
  agent=restored(previous['agentWeights'],ishapes);teacher=restored(previous['teacherWeights'],tshapes);history=previous['history'];classCounts=np.array(previous['classCounts'],np.int32)
 else:
  agent=[p.copy() for p in init];teacher=[rng.normal(0,.06,tshapes[0]).astype(np.float32),np.zeros(16,np.float32),rng.normal(0,.04,tshapes[2]).astype(np.float32),np.zeros(3,np.float32)];history=[];classCounts=np.zeros(3,np.int32)
 start_metrics=metrics(init)
 for _ in range(args.cycles):
  k=len(history);z=latent(agent)
  contexts=np.array([np.concatenate((z,np.log1p(classCounts)/4,np.eye(3)[j])) for j in range(3)],np.float32)
  pred=teacher_forward(contexts,teacher)[1]
  # Periodic exploration ensures each station is represented. Otherwise maximize predicted loss reduction.
  chosen=k%3 if k<3 or k%4==0 else int(pred.mean(1).argmax())
  # Exact bounded counterfactual model copies; every gradient update is accounted for.
  candidates=[train(agent,X[i],Y[i]) for i in lessons]
  changes=np.array([z-latent(a) for a in candidates],np.float32)
  prediction_mse=float(np.mean((pred-changes)**2))
  teacher=teacher_fit(teacher,contexts,changes)
  agent=candidates[chosen];classCounts[chosen]+=1
  h=dict(cycle=k+1,chosenTopic=int(chosen),gradientSteps=3*8,teacherSteps=24,preUpdatePredictionMse=prediction_mse,**metrics(agent))
  history.append(h);print(json.dumps(h))
 out={'schema':1,'bankSha256':bh,'initialSha256':digest(initial_raw),'classCounts':classCounts.tolist(),'agentWeights':tensor(agent),'teacherWeights':tensor(teacher),'initialMetrics':start_metrics,'history':history,'eligibleForRelease':False,'note':'Experimental resumable actual neural learner and fixed-encoder class progress predictor trained on prior Lean-checked labels. Training probes overlap the original initial training; no blind proof results. Each class trains three candidates but retains one, so 24 learner gradient steps and 24 teacher steps per class; actual wall clock is not 30 minutes.'}
 args.out.write_text(json.dumps(out,separators=(',',':')))
if __name__=='__main__':main()
