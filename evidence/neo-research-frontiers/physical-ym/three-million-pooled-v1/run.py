import importlib.util,sys,pathlib,json,hashlib,gzip,numpy as np, time
p='/tmp/neo-dual-million-checked.py';sp=importlib.util.spec_from_file_location('dual',p);d=importlib.util.module_from_spec(sp);sp.loader.exec_module(d)
dual=d.out;third=d.root/'neo-wilson-third-million-v1-checked';out=d.root/'neo-wilson-three-million-pooled-v1';out.mkdir(exist_ok=False);d.out=out
ab=json.loads((dual/'spec.json').read_text());cs=json.loads((third/'spec.json').read_text());acts=cs['actions'];assert acts[:len(d.actions)]==d.actions;oldlen=len(d.actions);Ctable=np.array([d.feat(cs['samples'][2*j]['statement'],cs['samples'][2*j]['n']) for j in range(12)])
W=np.c_[d.init(),np.random.default_rng(44205).normal(0,.01,(d.D,12))];W[256,oldlen:]-=2;assert hashlib.sha256(W.tobytes()).hexdigest()==cs['initial_weight_sha256']
replayX,replayY=d.REPLAY
def fitc(ids):
 sh=ids%12;n=ids+8000001;X=Ctable[sh].copy();X[:,257]=np.log1p(n)/np.log1p(2000000);X[:,258]=(n+1)/(2*(n+2));X[:,259]=(n+1)/(10000*(n+2))
 X=np.r_[X,replayX];Y=np.r_[oldlen+sh,replayY];z=X@W;z-=z.max(1,keepdims=True);pr=np.exp(z);pr/=pr.sum(1,keepdims=True);pr[np.arange(len(Y)),Y]-=1
 W[:]-=.55*(X.T@pr/len(Y)+.0001*W);W[:260,:18]=d.base
h={b:hashlib.sha256() for b in 'ABC'};counts={b:0 for b in 'ABC'};updates=0;start=time.monotonic()
with gzip.open(dual/'A/notes.jsonl.gz','rb') as ag,gzip.open(dual/'B/notes.jsonl.gz','rb') as bg,gzip.open(third/'notes.jsonl.gz','rb') as cg:
 for i in range(0,1000000,d.BATCH):
  n=min(d.BATCH,1000000-i)
  for b,g in [('A',ag),('B',bg),('C',cg)]:
   for k in range(n):
    v=g.readline();x=json.loads(v);assert x['id']==counts[b]+(1000000*(1+'ABC'.index(b)));assert x['shape']==counts[b]%({'A':22,'B':12,'C':12}[b]);counts[b]+=1;h[b].update(v)
   ids=np.arange(i,i+n)
   if b=='C':fitc(ids)
   else:d.fit_batch(W,b,ids)
   updates+=1
  if updates%300==0:print('POOL3_PROGRESS',counts,updates,flush=True)
for b in 'ABC':
 receipt=json.loads(((dual/b/'result.json') if b!='C' else (third/'result.json')).read_text());assert h[b].hexdigest()==receipt['stream_sha256']
assert counts=={b:1000000 for b in 'ABC'} and np.array_equal(W[:260,:18],d.base)
np.savez(out/'pooled-three-checkpoint.npz',weights=W)
res={'counts':counts,'updates':updates,'parameters':W.size,'initial_weight_sha256':cs['initial_weight_sha256'],'streams':{b:h[b].hexdigest() for b in 'ABC'},'checkpoint_sha256':hashlib.sha256((out/'pooled-three-checkpoint.npz').read_bytes()).hexdigest(),'seconds':time.monotonic()-start,'base_unchanged':True}
(out/'result.json').write_text(json.dumps(res,indent=2)+'\n');print('POOL3_DONE',json.dumps(res),flush=True)
models={b:np.load(dual/b/'checkpoint.npz')['weights'] for b in 'AB'};models['AB']=np.load(dual/'pooled-checkpoint.npz')['weights'];models['C']=np.load(third/'checkpoint.npz')['weights'];models['ABC']=W
held=ab['heldout']+cs['heldout'];scores={};source_scores={};allf=[];alls=[]
for mode,ww in models.items():
 src=d.add(d.preamble(),rows:=[],held,[np.argmax(d.feat(x['statement'],x['n'])@ww) for x in held],'held',acts)+'end DualMillion\n'
 rc,r,log=d.compile(src,mode+'-new-heldout',rows);scores[mode]={b:sum(x['pass'] for x in r if x['branch']==b) for b in 'ABC'};allf.extend([{'mode':mode,**x} for x in r])
 src=d.preamble().replace('namespace DualMillion\nvariable {X I:Type*} [MeasurableSpace X] [Fintype I] [DecidableEq I] {π:Measure X} [IsProbabilityMeasure π] (C:YM.Variance.Cells π I) (K:Kernel X X) [IsMarkovKernel K] (mass flow ref:I→ℝ)\n','namespace DualMillion\n');src+='\n'.join(l for l in d.original['preamble'].splitlines() if not l.startswith('import ') and not l.startswith('namespace '))+'\n';rows=[]
 for n,g,why in d.original['tasks']:
  i=int(np.argmax(d.feat(g,2001000)@ww));t=acts[i].replace('[AM, AF]','[cutMass, cutFlow]');line=src.count('\n')+1;src+='theorem ret_'+n+' : '+g+' := by '+t+'\n#print axioms ret_'+n+'\n';rows.append({'name':'ret_'+n,'statement':g,'selected':i,'qualified':'DualMillion.ret_'+n,'line':line,'action':t})
 src+='end DualMillion\n';_,r,_=d.compile(src,mode+'-exact-original',rows);source_scores[mode]=sum(x['pass'] for x in r);alls.extend([{'mode':mode,**x} for x in r]);print('MODEL',mode,scores[mode],source_scores[mode],flush=True)
 res.update({'fresh_scores':scores,'source_scores':source_scores,'fresh_records':allf,'source_records':alls});(out/'readout.json').write_text(json.dumps(res,ensure_ascii=False,indent=2)+'\n')

