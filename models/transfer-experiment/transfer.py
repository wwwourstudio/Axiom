import numpy as np, json, hashlib, re
from pathlib import Path
p=Path(__file__).parent
data=json.loads((p/'bank.json').read_text());rows=data['rows'];base=json.loads((p/'base.json').read_text());evolved=json.loads((p/'evolved.json').read_text())
def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def feat(text):
 x=np.zeros(64,dtype=np.float32);s=' '+re.sub(r'\s+',' ',text)+' '
 for i in range(len(s)-2):
  h=hashlib.sha256(s[i:i+3].encode()).digest();x[h[0]%64]+=1 if h[1]&1 else -1
 return x/max(1,np.linalg.norm(x))
X=np.array([feat(r['type']) for r in rows]);Y=np.array([r['success'] for r in rows],np.float32);topic=np.array([r['topic'] for r in rows]);spl=np.array([r['split'] for r in rows])
def get(ws):return [np.array(w,np.float32) for w in ws]
parents={'base':get(base['weights']),'evolved':get(evolved['agentWeights'])}
def f(x,ps):
 w,b,v,c=ps;h=np.tanh(x@w+b);return h,1/(1+np.exp(-np.clip(h@v+c,-30,30)))
def update(ps,x,y):
 w,b,v,c=ps;h,z=f(x,ps);d=(z-y)/(len(y)*6);dh=(d@v.T)*(1-h*h)
 for a,g in zip(ps,[x.T@dh+.001*w,dh.sum(0),h.T@d+.001*v,d.sum(0)]):a-=.3*g
def score(ps,ix):
 a=f(X[ix],ps)[1].argmax(1);return float(Y[ix][np.arange(len(ix)),a].mean())
styles=('scratch','base-warm','evolved-warm','evolved-distill')
steps=(0,1,5,10,20);stats={s:{n:[] for n in steps} for s in styles};desc={}
for t in range(3):
 train=np.where((topic==t)&(spl=='train'))[0];retired=np.where((topic==t)&(spl=='test'))[0];other=np.where((topic!=t)&(spl=='test'))[0]
 assert len(train) and len(retired)
 for seed in range(30):
  rg=np.random.default_rng(seed+1000*t);init=[rg.normal(0,.15,(64,16)).astype(np.float32),np.zeros(16,np.float32),rg.normal(0,.1,(16,6)).astype(np.float32),np.zeros(6,np.float32)]
  soft=f(X[train],parents['evolved'])[1]
  for style in styles:
   ps=[a.copy() for a in (parents['base'] if style=='base-warm' else parents['evolved'] if style=='evolved-warm' else init)]
   target=.75*Y[train]+.25*soft if style=='evolved-distill' else Y[train]
   for n in range(21):
    if n in steps:stats[style][n].append((score(ps,retired),score(ps,other)))
    if n<20:update(ps,X[train],target)
   if seed==0:desc[style+str(t)]={'modelWeights':[a.tolist() for a in ps],'topic':t,'eligibleForRelease':False,'style':style,'parentSha256':digest(p/'evolved.json') if style.startswith('evolved') else digest(p/'base.json') if style=='base-warm' else None}
report={'runs':3*30*4,'stepsPerChild':20,'results':{s:{n:{'retiredTopicScore':float(np.mean(np.array(a)[:,0])),'retiredOtherTopicRetention':float(np.mean(np.array(a)[:,1]))} for n,a in by.items()} for s,by in stats.items()},'data':'old 42-theorem core outcome bank, train topics only, retired test families exploratory','eligibleForRelease':False,'baseHash':digest(p/'base.json'),'evolvedHash':digest(p/'evolved.json')}
(p/'transfer-report.json').write_text(json.dumps(report,indent=2));(p/'descendant-candidate.json').write_text(json.dumps(desc['evolved-warm0'],separators=(',',':')))
print(json.dumps(report,indent=2))
