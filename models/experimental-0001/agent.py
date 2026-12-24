import hashlib,json,re,time,numpy as np
from pathlib import Path
base=Path(__file__).parent
raw=(base/'bank.json').read_bytes(); bank=json.loads(raw);rows=bank['rows']
# Fixed deterministic character trigram hashing, no pretrained tokenizer or outside data.
def feature(text):
 x=np.zeros(64,dtype=np.float32)
 text=' '+re.sub(r'\s+',' ',text)+' '
 for i in range(len(text)-2):
  h=hashlib.sha256(text[i:i+3].encode()).digest()
  x[h[0]%64]+=1 if h[1]&1 else -1
 return x/max(1,np.linalg.norm(x))
x=np.array([feature(r['type']) for r in rows]);y=np.array([r['success'] for r in rows],np.float32)
tr=np.array([i for i,r in enumerate(rows) if r['split']=='train']);va=np.array([i for i,r in enumerate(rows) if r['split']=='dev']);te=np.array([i for i,r in enumerate(rows) if r['split']=='test'])
rng=np.random.default_rng(917);w=rng.normal(0,.15,(64,16)).astype(np.float32);b=np.zeros(16,np.float32);v=rng.normal(0,.1,(16,6)).astype(np.float32);c=np.zeros(6,np.float32);params=[w,b,v,c]
def forward(x,params):
 w,b,v,c=params;h=np.tanh(x@w+b);z=np.clip(h@v+c,-30,30);return h,1/(1+np.exp(-z))
def loss(ids,p):
 z=np.clip(forward(x[ids],p)[1],1e-7,1-1e-7);return float(-(y[ids]*np.log(z)+(1-y[ids])*np.log(1-z)).mean())
best=None;start=time.perf_counter()
for ep in range(200):
 h,z=forward(x[tr],params);d=(z-y[tr])/(len(tr)*6);dh=(d@v.T)*(1-h*h)
 grads=[x[tr].T@dh+.001*w,dh.sum(0),h.T@d+.001*v,d.sum(0)]
 for p,g in zip(params,grads):p-=.3*g
 score=loss(va,params)
 if best is None or score<best[0]:best=(score,[p.copy() for p in params],ep+1)
model=best[1]
def metrics(scores,ids):
 order=np.argsort(-scores,axis=1,kind='stable');labels=y[ids];first=labels[np.arange(len(ids)),order[:,0]];top3=np.take_along_axis(labels,order[:,:3],1).max(1)
 return {'n':len(ids),'top1':float(first.mean()),'top3':float(top3.mean())}
freq=y[tr].mean(0);results={}
for name,ids in [('training',tr),('development',va),('retiredTestExploratory',te)]:
 results[name]={'frequencyBaseline':metrics(np.repeat(freq[None,:],len(ids),0),ids),'agent':metrics(forward(x[ids],model)[1],ids)}
artifact={'version':'tactic-agent-0001','architecture':'64 hashed character trigrams -> 16 tanh -> 6 sigmoid tactic success probabilities','bankSha256':hashlib.sha256(raw).hexdigest(),'seed':917,'tactics':bank['tactics'],'weights':[p.tolist() for p in model],'eligibleForRelease':False,'results':results,'selectedEpoch':best[2],'elapsedSeconds':time.perf_counter()-start}
(base/'agent-checkpoint.json').write_text(json.dumps(artifact,separators=(',',':')))
loaded=json.loads((base/'agent-checkpoint.json').read_text());assert np.allclose(forward(x,[np.array(a,dtype=np.float32) for a in loaded['weights']])[1],forward(x,model)[1])
print(json.dumps({k:v for k,v in artifact.items() if k!='weights'},indent=2))
