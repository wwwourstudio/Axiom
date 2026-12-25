import importlib.util,pathlib,sys,os,re,json,time,math,gzip,hashlib,collections
import numpy as np
p='/tmp/neo-dual-million-checked.py'
sp=importlib.util.spec_from_file_location('dual',p);d=importlib.util.module_from_spec(sp);sp.loader.exec_module(d)
out=d.root/'neo-wilson-third-million-v1-checked';out.mkdir(exist_ok=False);d.out=out
A=[
'intro i G; rw [NeoWilsonDoobEscape.projected_row_mass C K i G]',
'intro i G; rw [NeoWilsonDoobEscape.projected_row_disintegration C K i G]',
'intro w e hw hn he hs h; exact NeoWilsonDoobEscape.defect_threshold_mass w e _ _ hw hn he hs h',
'intro e he hs h; exact NeoWilsonDoobEscape.stationary_good_mass_of_defect C e _ _ he hs h',
'intro sym i e he hs h; exact NeoWilsonDoobEscape.projected_escape_of_defect C K sym i e _ _ he hs h',
'intro a m E ha h; have hh := Real.exp_le_exp.mp h; nlinarith',
'intro a g m ha h; exact (le_div_iff₀ ha).2 (by nlinarith)',
'intro a b m ha hb; rw [← Real.exp_add]; congr 1; ring',
'intro u v w hu hv; nlinarith',
'intro x y t hx hy ht; exact mul_le_mul_of_nonneg_right (show x≤y from hx.trans hy) ht',
'intro a b c ha hb hc; exact le_trans ha (le_trans hb hc)',
'intro a b c ha hb hc; have hh := mul_nonneg ha (sub_nonneg.mpr hb); nlinarith']
oldlen=len(d.actions);actions=d.actions+A
def goal(sh,n):
 q=f'({n+1}/{2*(n+2)}:ℝ)';m=f'({n+1}/{4*(n+2)}:ℝ)'
 if sh==0:return f'∀ (i:I)(G:Finset I), {q}*(C.mass i*(∑ j ∈ G,C.projected K i j)) = {q}*(π ⊗ₘ K).real (C.cell i ×ˢ NeoWilsonDoobEscape.cellUnion C G)'
 if sh==1:return f'∀ (i:I)(G:Finset I), {q}*(∑ j ∈ G,C.projected K i j) = {q}*((∫⁻ x in C.cell i,K x (NeoWilsonDoobEscape.cellUnion C G) ∂π).toReal/C.mass i)'
 if sh==2:return f'∀ (w e:Fin {n+1}→ℝ), (∀ j,0≤w j) → (∑ j,w j)=1 → (∀ j,0≤e j) → 0<{q} → (∑ j,w j*e j)≤{m} → 1-{m}/{q}≤∑ j ∈ NeoWilsonDoobEscape.goodCells e {q},w j'
 if sh==3:return f'∀ (e:I→ℝ), (∀ j,0≤e j) → 0<{q} → (∑ j,C.mass j*e j)≤{m} → 1-{m}/{q}≤∑ j ∈ NeoWilsonDoobEscape.goodCells e {q},C.mass j'
 if sh==4:return f'∀ (_sym:(π ⊗ₘ K).map Prod.swap=π ⊗ₘ K)(i:I)(e:I→ℝ), (∀ j,0≤e j) → 0<{q} → (∑ j,C.projected K i j*e j)≤{m} → 1-{m}/{q}≤∑ j ∈ NeoWilsonDoobEscape.goodCells e {q},C.projected K i j'
 if sh==5:return f'∀ a m E:ℝ, 0<a → Real.exp (-a*E)≤Real.exp (-a*(m+{q})) → m+{q}≤E'
 if sh==6:return f'∀ a g m:ℝ, 0<a → a*(m+{q})≤g → m+{q}≤g/a'
 if sh==7:return f'∀ a b m:ℝ, 0≤a → 0≤b → Real.exp (-a*(m+{q}))*Real.exp (-b*(m+{q}))=Real.exp (-(a+b)*(m+{q}))'
 if sh==8:return f'∀ u v w:ℝ,u≤v+{q}→v≤w+{q}→u≤w+2*{q}'
 if sh==9:return f'∀ x y t:ℝ,x≤{q}→{q}≤y→0≤t→x*t≤y*t'
 if sh==10:return f'∀ a b c:ℝ,a≤{q}→{q}≤b→b≤c→a≤c'
 return f'∀ a b c:ℝ,0≤a→b≤c→c≤{q}→a*b≤a*{q}'
def witness(sh,n):
 q=n+1;de=2*(n+2);assert 0<q<de and 2*q<de
 assert q*(2*de)>0
 # Synthetic parameter premises are trivially witnessed by normalized
 # singleton cell / zero defects, positive scalar clock and equal bounds.
 return {'q':[q,de],'m':[q,2*de],'fixture':'normalized singleton and zero defect' if sh<5 else 'positive clock/equal scalar bounds','dimension':n+1}
def rec(sh,n,tag):return {'name':f'{tag}_C_{sh}_{n}','branch':'C','shape':sh,'n':n,'label':oldlen+sh,'statement':goal(sh,n)}
samples=[rec(j,n,'sample') for j in range(len(A)) for n in [8000001+j,9000000-j]]
held=[rec(j,9300001+100*j+k*13,'holdout') for j in range(len(A)) for k in range(2)]
W0=np.c_[d.init(),np.random.default_rng(44205).normal(0,.01,(d.D,len(A)))];W0[256,oldlen:]-=2
(out/'spec.json').write_text(json.dumps({'actions':actions,'samples':samples,'heldout':held,'source_checkpoint':d.oldread['model_sha256'],'initial_weight_sha256':hashlib.sha256(W0.tobytes()).hexdigest(),'range':[8000001,9000000],'scope':'one independent indexed parameterized conditional training branch; exact original base protected'},ensure_ascii=False,indent=2)+'\n')
src=d.add(d.preamble(),rows:=[],samples,[r['label'] for r in samples],'schema',actions)+'end DualMillion\n';rc,r,log=d.compile(src,'schema-samples',rows)
print('C_NATIVE',sum(x['pass'] for x in r),len(r),rc,flush=True)
if rc or not all(x['pass'] for x in r):sys.exit(2)
W=W0.copy();table=np.array([d.feat(goal(j,8000001),8000001) for j in range(len(A))]);replayX,replayY=d.REPLAY
h=hashlib.sha256();seen=updates=0;training_loss=0.;total=0;correct=0;start=time.monotonic()
with (out/'notes.jsonl.gz').open('xb') as f:
 with gzip.GzipFile(fileobj=f,mode='wb',compresslevel=3,mtime=0) as gz:
  for i in range(0,1000000,d.BATCH):
   ids=np.arange(i,min(i+d.BATCH,1000000));sh=ids%len(A);n=ids+8000001
   raw=''.join(json.dumps({'id':int(ix)+3000000,'branch':'C','n':int(nn),'shape':int(j),'action':oldlen+int(j),'witness':witness(int(j),int(nn)),'feedback':'native representative schema and exact parameter checks'},separators=(',',':'))+'\n' for ix,nn,j in zip(ids,n,sh)).encode()
   gz.write(raw);h.update(raw);seen+=len(ids)
   X=table[sh].copy();X[:,257]=np.log1p(n)/np.log1p(2000000);X[:,258]=(n+1)/(2*(n+2));X[:,259]=(n+1)/(10000*(n+2))
   X=np.r_[X,replayX];Y=np.r_[oldlen+sh,replayY];z=X@W;z-=z.max(1,keepdims=True);pr=np.exp(z);pr/=pr.sum(1,keepdims=True);ri=np.arange(len(Y));training_loss+=float(-np.log(pr[ri,Y]).sum());correct+=int((pr.argmax(1)==Y).sum());total+=len(Y);pr[ri,Y]-=1
   W-=.55*(X.T@pr/len(Y)+.0001*W);W[:260,:18]=d.base;updates+=1
   if updates%100==0:print('C_PROGRESS',seen,updates,flush=True)
hh=hashlib.sha256();count=0
with gzip.open(out/'notes.jsonl.gz','rb') as f:
 for line in f:
  x=json.loads(line);assert x['id']==count+3000000 and x['n']==count+8000001 and x['shape']==count%len(A);witness(x['shape'],x['n']);hh.update(line);count+=1
assert seen==count==1000000 and hh.hexdigest()==h.hexdigest() and np.array_equal(W[:260,:18],d.base)
np.savez(out/'checkpoint.npz',weights=W)
res={'count':count,'first_id':3000000,'last_id':3999999,'updates':updates,'parameters':W.size,'base_unchanged':True,'compressed_bytes':(out/'notes.jsonl.gz').stat().st_size,'compressed_sha256':hashlib.file_digest((out/'notes.jsonl.gz').open('rb'),'sha256').hexdigest(),'stream_sha256':h.hexdigest(),'checkpoint_sha256':hashlib.sha256((out/'checkpoint.npz').read_bytes()).hexdigest(),'prequential_accuracy':correct/total,'prequential_loss':training_loss/total,'seconds':time.monotonic()-start}
(out/'result.json').write_text(json.dumps(res,indent=2)+'\n');print('C_DONE',json.dumps(res),flush=True)
src=d.add(d.preamble(),rows:=[],held,[np.argmax(d.feat(x['statement'],x['n'])@W) for x in held],'held',actions)+'end DualMillion\n';rc,r,log=d.compile(src,'new-heldout',rows);res['fresh_score']=sum(x['pass'] for x in r);res['fresh_records']=r
src=d.preamble().replace('namespace DualMillion\nvariable {X I:Type*} [MeasurableSpace X] [Fintype I] [DecidableEq I] {π:Measure X} [IsProbabilityMeasure π] (C:YM.Variance.Cells π I) (K:Kernel X X) [IsMarkovKernel K] (mass flow ref:I→ℝ)\n','namespace DualMillion\n')
src+='\n'.join(l for l in d.original['preamble'].splitlines() if not l.startswith('import ') and not l.startswith('namespace '))+'\n';rows=[]
for n,g,why in d.original['tasks']:
 i=int(np.argmax(d.feat(g,2001000)@W));t=actions[i].replace('[AM, AF]','[cutMass, cutFlow]');line=src.count('\n')+1;src+='theorem c_'+n+' : '+g+' := by '+t+'\n#print axioms c_'+n+'\n';rows.append({'name':'c_'+n,'statement':g,'selected':i,'qualified':'DualMillion.c_'+n,'line':line,'action':t})
src+='end DualMillion\n';_,r,_=d.compile(src,'exact-original',rows);res['source_score']=sum(x['pass'] for x in r);res['source_records']=r
(out/'readout.json').write_text(json.dumps(res,ensure_ascii=False,indent=2)+'\n');print('C_RETAKE',res['fresh_score'],res['source_score'],flush=True)

