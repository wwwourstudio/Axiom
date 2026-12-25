import importlib.util,pathlib,json,numpy as np,hashlib
sp=importlib.util.spec_from_file_location('w','/tmp/neo-w30-checked.py');w=importlib.util.module_from_spec(sp);sp.loader.exec_module(w);d=w.d
home=w.home;out=home/'neo-wilson-domain-router-v1';out.mkdir(exist_ok=False);d.out=out
general=np.load(w.prior/'pooled-three-checkpoint.npz')['weights'];special=np.load(home/'neo-wilson-within-cell-30-atoms-v1-checked/pooled.npz')['weights'];assert np.array_equal(general,special[:,:general.shape[1]])
acts=w.acts
# Route exclusively from public source/workflow metadata, never correct action labels.
def route(source):return special if source.startswith('actual-within-cell/') else general
def choices(x,k=1):return list(map(int,np.argsort(d.feat(x['statement'],x['n'])@route(x['source']))[-k:][::-1]))
records=[]
for b,size in [('A',22),('B',12)]:
 for j in range(size):
  x=d.row(b,j,15000001+(0 if b=='A' else 100000)+j*1001,'fresh');x['source']='archive-general/'+b;records.append(x)
for j in range(12):
 # All C statements genuinely new indexed values, not previously generated or heldout.
 x=w.cs['heldout'][2*j].copy();oldn=x['n'];n=15150001+j*1001
 oldq=f'{oldn+1}/{2*(oldn+2)}';newq=f'{n+1}/{2*(n+2)}';oldm=f'{oldn+1}/{4*(oldn+2)}';newm=f'{n+1}/{4*(n+2)}'
 x.update({'name':f'fresh_C_{j}_{n}','n':n,'source':'archive-general/C','statement':x['statement'].replace(oldq,newq).replace(oldm,newm).replace('Fin '+str(oldn+1),'Fin '+str(n+1))});records.append(x)
for j in range(30):
 x=w.row(j,16000001+j*1001,'fresh');x['source']='actual-within-cell/'+str(1+j//10);records.append(x)
# Truly novel product-complement presentations, not a rewrite of the exact heldout statement.
for j in range(8):
 n=17000001+j*1001;q=f'({n+1}/{3*(n+2)}:ℝ)';m='AM mass i'
 lhs=[f'(e*{m}) - e*{m}^2',f'(1-{m})*({m}*e)',f'({m} - {m}*{m})*e',f'e*({m}*(1-{m}))',f'({m}*(1-{m}))*e',f'{m}*e*(1-{m})',f'({m}*e)-({m}*{m}*e)',f'e*{m}*(1-{m}) + 0'][j]
 statement=f'∀ e:ℝ,0<e → (∀ i, 0<AM mass i → AM mass i≤{q} → {lhs}≤AF flow i) → Rate mass flow {q} (e*(1-{q}))'
 records.append({'name':f'novel_product_{j}','branch':'minorization-shape','shape':j,'n':n,'statement':statement,'source':'archive-general/minorization'})
# Preregister before proof execution. Candidate ranking comes solely from immutable learned scores.
for x in records:x['candidates']=choices(x,2 if x['branch']=='minorization-shape' else 1)
exact=[]
for n,g,why in d.original['tasks']:
 x={'name':n,'statement':g,'n':2001000,'source':'archive-general/exact','branch':'original'};x['candidates']=choices(x,2);exact.append(x)
spec={'router':'metadata actual-within-cell source -> specialist, all others general; fixed top2 fallback only for original six and new minorization family; no labels at routing','general_sha256':'ef7a39b624a7631b07d8b846e02739ce48b1ad9c42c96dc750fac678b8675805','special_sha256':'a04ab88b5892d9f4ae7d806e71ae537685d57637344750af4cd742b65432fa4e','new':records,'original':exact}
(out/'spec.json').write_text(json.dumps(spec,ensure_ascii=False,indent=2)+'\n')
def candidate_rows(items,orig=False):
 if orig:
  src=w.pre().replace('namespace DualMillion\nvariable {X I:Type*} [MeasurableSpace X] [Fintype I] [DecidableEq I] {π:Measure X} [IsProbabilityMeasure π] (C:YM.Variance.Cells π I) (K:Kernel X X) [IsMarkovKernel K] (mass flow ref:I→ℝ)\n','namespace DualMillion\n');src+='\n'.join(l for l in d.original['preamble'].splitlines() if not l.startswith('import ') and not l.startswith('namespace '))+'\n'
 else:src=w.pre()
 rows=[]
 for x in items:
  for k,i in enumerate(x['candidates']):
   t=acts[i];t=t.replace('[AM, AF]','[cutMass, cutFlow]') if orig else t;name=f"try{k}_{x['name']}";line=src.count('\n')+1;src+='theorem '+name+' : '+x['statement']+' := by '+t+'\n#print axioms '+name+'\n';rows.append({**x,'rank':k+1,'selected':i,'qualified':'DualMillion.'+name,'line':line,'action':t})
 return src+'end DualMillion\n',rows
reports=[]
for b in ['A','B','C','W1','W2','W3','minorization-shape','original']:
 items=exact if b=='original' else [x for x in records if x['branch']==b];src,rows=candidate_rows(items,b=='original');_,r,log=d.compile(src,b,rows);assert all(x['qualified'] in log for x in r);reports.extend(r);score=sum(any(y['pass'] for y in r if y['name']==x['name']) for x in items);one=sum(any(y['pass'] and y['rank']==1 for y in r if y['name']==x['name']) for x in items);print('ROUTER',b,one,score,len(items),flush=True)
scores={}
for b in set(x['branch'] for x in reports):
 r=[x for x in reports if x['branch']==b];ns=set(x['name'] for x in r);scores[b]={'top1':sum(any(y['pass'] and y['rank']==1 for y in r if y['name']==n) for n in ns),'bounded':sum(any(y['pass'] for y in r if y['name']==n) for n in ns),'count':len(ns)}
res={'scores':scores,'attempts':len(reports),'records':reports,'training_updates':0,'scope':'metadata router and frozen model top-2 native verifier fallback; fresh parameter variants and eight novel algebraic shapes; repeated original six not a virgin exam; no physical statement proved'};(out/'readout.json').write_text(json.dumps(res,ensure_ascii=False,indent=2)+'\n');print('ROUTER_DONE',scores,flush=True)

