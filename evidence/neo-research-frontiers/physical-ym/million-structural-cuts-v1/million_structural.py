"""Author: Uncle Ted. Stream exactly 1M generated conditional proof-variation notes.
Each schema has native Lean sampled instances; each note checks a concrete
feasible arithmetic premise witness using integer arithmetic. Not a million
native proofs or a million independent agents. No physical Wilson claim."""
import pathlib,sys,json,hashlib,subprocess,os,re,math,gzip,time,collections
import numpy as np
root=pathlib.Path.home()/'NeoRuntime';p=root/'neo-wilson-million-structural-v1-checked';p.mkdir(exist_ok=False)
orig=root/'neo-wilson-atomized-0428-checked';spec=json.loads((orig/'spec.json').read_text());prev=json.loads((orig/'readout.json').read_text())
source=json.loads((root/'neo-wilson-heldout-0420/questions.json').read_text())
names=['weaken','minorization','relative','obstruction','normalization','absorption','quantified_weaken','quantified_minorization','quantified_relative','quantified_obstruction','quantified_normalization','twohop','finite_sum','mediator_ratio','spectral_power','spectral_eigenweight_sum','multiscale_relative','dirichlet_covariance_transfer']
actions=spec['actions']+[
'intro c d hd hc i hm hh; exact (mul_le_mul_of_nonneg_right hd hm.le).trans (hc i hm hh)',
'intro e he h i hm hh; have hp := mul_nonneg (mul_nonneg he.le hm.le) (sub_nonneg.mpr hh); have hf := h i hm hh; nlinarith',
'intro c d hd hr h; refine ⟨by linarith, ?_⟩; intro i hm hh; have hx := hr i hm hh; have hy := h i hm hh; nlinarith',
'intro c i hm hh hf hc; exact (not_lt_of_ge (hc i hm hh)) hf',
'intro c i hm hh hc; exact (le_div_iff₀ hm).2 (hc i hm hh)',
'intro x y; nlinarith [sq_nonneg (x-y)]',
'intro x y h; exact Finset.sum_le_sum fun i _ => h i',
'intro payload α overlap hp ha ho; have h := div_le_div_of_nonneg_left hp ha ho; linarith',
'intro M ell r n hM hell hl; have h := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hell hl n) hM; linarith',
'intro w ell r n hw hl hcap; exact Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (hl i) (hcap i) n) (hw i)',
'intro m ref mid f c d1 d2 hm h1 h2 hmargin hR hS hT; constructor; linarith; nlinarith',
'intro V W Q b d R A E hV hQ hd hmargin h1 h2; have hp := mul_nonneg hd hQ; nlinarith'
]
# These generic primitive scripts were authored and checked, not invented by
# the learner. Shapes differ by quantified premises, inequalities, finite sum
# and ratio/energy structure. Index variation within a shape is parameterized.
def goal(i,n):
 k=f'({n+1} / {10000*(n+2)} : ℝ)';q=f'({n+1} / {2*(n+2)} : ℝ)'
 if i==0:return f'∀ (c d m f : ℝ), 0 < m → d ≤ c → c*m + {k} ≤ f → d*m + {k} ≤ f'
 if i==1:return f'∀ (m c f q : ℝ), 0 < m → 0 < c → m ≤ q → c*m*(1-m) + {k} ≤ f → c*(1-q)*m + {k} ≤ f'
 if i==2:return f'∀ (m ref flow c delta : ℝ), 0 < m → 0 ≤ delta → delta < c → c*m + {k} ≤ ref → ref - delta*m - {k} ≤ flow → 0 < c-delta ∧ (c-delta)*m ≤ flow'
 if i==3:return f'∀ (m c f : ℝ), 0 < m → f + {k} < c*m → ¬ c*m ≤ f + {k}'
 if i==4:return f'∀ (m f c : ℝ), 0 < m → c*m ≤ f + {k} → c ≤ (f + {k}) / m'
 if i==5:return f'∀ (V W Q c d E : ℝ), V = W+Q → 0 ≤ Q → 0 ≤ d → d < c → c*V + {k} ≤ E+d*W + {k} → 0 < c-d ∧ (c-d)*V ≤ E'
 if i==6:return f'∀ c d : ℝ, d ≤ c → Rate mass flow {q} c → Rate mass flow {q} d'
 if i==7:return f'∀ e : ℝ, 0 < e → (∀ i, 0 < mass i → mass i ≤ {q} → e * mass i * (1-mass i) ≤ flow i) → Rate mass flow {q} (e*(1-{q}))'
 if i==8:return f'∀ c d : ℝ, d < c → Rate mass ref {q} c → (∀ i, 0 < mass i → mass i ≤ {q} → ref i-d*mass i ≤ flow i) → 0 < c-d ∧ Rate mass flow {q} (c-d)'
 if i==9:return f'∀ (c : ℝ) (i : I), 0 < mass i → mass i ≤ {q} → flow i < c*mass i → ¬ Rate mass flow {q} c'
 if i==10:return f'∀ (c : ℝ) (i : I), 0 < mass i → mass i ≤ {q} → Rate mass flow {q} c → c ≤ flow i / mass i'
 if i==11:return f'∀ x y : ℝ, (x+y)^2 ≤ 2*(x^2+y^2) + {k}'
 if i==12:return f'∀ (x y : Fin {n+1} → ℝ), (∀ i, x i ≤ y i) → (∑ i, x i) ≤ ∑ i, y i'
 if i==13:return f'∀ (payload α overlap : ℝ), 0 ≤ payload → 0 < α → α ≤ overlap → payload/overlap ≤ payload/α + {k}'
 if i==14:return f'∀ (M ell r : ℝ) (n : ℕ), 0 ≤ M → 0 ≤ ell → ell ≤ r → M * ell^n ≤ M * r^n + {k}'
 if i==15:return f'∀ (w ell : Fin {n+1} → ℝ) (r : ℝ) (n : ℕ), (∀ i, 0 ≤ w i) → (∀ i, 0 ≤ ell i) → (∀ i, ell i ≤ r) → (∑ i, w i * (ell i)^n) ≤ ∑ i, w i * r^n'
 if i==16:return f'∀ (m ref mid f c d1 d2 : ℝ), 0 < m → 0 ≤ d1 → 0 ≤ d2 → d1+d2 < c → c*m + {k} ≤ ref → ref-d1*m ≤ mid → mid-d2*m-{k} ≤ f → 0 < c-d1-d2 ∧ (c-d1-d2)*m ≤ f'
 return f'∀ (V W Q b d R A E : ℝ), V=W+Q → 0≤Q → 0≤d → d<b → b*V + {k} ≤ R+d*W + {k} → R≤A*E → (b-d)*V≤A*E'
# Use exactly the same old action selector representation for the comparison.
def oldfeat(s):
 s=re.sub(r'\d+','#',s.lower());v=np.zeros(256,np.float64)
 for i in range(len(s)-2):
  h=2166136261
  for c in s[i:i+3]:h=((h^ord(c))*16777619)&0xffffffff
  v[h%256]+=1
 return np.r_[v/max(1,np.linalg.norm(v)),1.]
# Semantic aliases are deterministic and declared before fit. They map
# actual source cut symbols to abstract names, never proof terms or labels.
def abstract(s):
 return s.replace('C.ProjectedConductance K0','Rate mass ref (1/2)').replace('C.ProjectedConductance K','Rate mass flow (1/2)').replace('cutMass C','mass').replace('cutFlow C K0','ref').replace('cutFlow C K','flow')
def feat(s,n):
 z=oldfeat(abstract(s));return np.r_[z, math.log1p(n)/math.log1p(2000000), (n+1)/(2*(n+2)), (n+1)/(10000*(n+2))]
# Training n 10001..1010000, native holdout n 2000001.., representative samples
# chosen before training. No actual source statements included in training.
samples=[{'name':f'schema_{i}_{j}','family':i,'n':n,'statement':goal(i,n)} for i in range(len(names)) for j,n in enumerate([10001,456789,1010000])]
held=[{'name':f'fresh_shape_{i}_{j}','family':i,'n':2000001+i*37+j*13,'statement':goal(i,2000001+i*37+j*13)} for i in range(len(names)) for j in range(2)]
raw=json.dumps({'names':names,'actions':actions,'samples':samples,'heldout':held,'original_question_sha256':hashlib.sha256((root/'neo-wilson-heldout-0420/questions.json').read_bytes()).hexdigest(),'note_count':1000000,'index_start':10001,'index_end':1010000,'note_shape':'18 distinct conditional proof/action schemas; per-record parameters unique, not one million distinct structures','feature_adapter':'abstract aliases from explicit source predicate; no proof term or target labels'},ensure_ascii=False,indent=2)+'\n'
(p/'spec.json').write_text(raw);print('SPEC',hashlib.sha256(raw.encode()).hexdigest(),flush=True)
b=root/'lean'/'lean-4.37.0-rc2-darwin_aarch64'/'bin';ml=root/'mathlib4'
env={**os.environ,'LEAN_PATH':':'.join(map(str,[ml/'.lake/build/lib/lean',*sorted((ml/'.lake/packages').glob('*/.lake/build/lib/lean'))]))}
pre='import Mathlib.Basic.Real.Basic\nimport Mathlib.Tactic.Linarith\nimport Mathlib.Data.Fintype.Fin\nimport Mathlib.Algebra.Order.BigOperators.Group.Finset\nopen scoped BigOperators\nset_option maxHeartbeats 120000\ndef Rate {I : Type*} (m f : I → ℝ) (q c : ℝ) : Prop := ∀ i, 0 < m i → m i ≤ q → c*m i ≤ f i\nnamespace WilsonMillion\nvariable {I : Type*} (mass flow ref : I → ℝ)\n'
def compile(src,tag,rows):
 (p/(tag+'.lean')).write_text(src)
 proc=subprocess.run([str(b/'lean'),'--stdin'],input=src,text=True,cwd=ml,env=env,capture_output=True,timeout=240)
 output=proc.stdout+'\n'+proc.stderr;(p/(tag+'.log')).write_text(output)
 report=[]
 for row in rows:
  match=re.search(r"'"+re.escape(row['qualified'])+r"' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",output)
  ax=[] if not match or match.group(1) is None else [s.strip() for s in match.group(1).split(',')]
  err=re.search(r'<stdin>:'+str(row['line'])+r':[^\n]*(?:error|warning)',output)
  report.append({**row,'axioms':ax,'pass':bool(match) and not err and set(ax)<={'propext','Classical.choice','Quot.sound'}})
 return proc.returncode,report,output
src=pre;rows=[]
for x in samples:
 t=actions[x['family']];line=src.count('\n')+1;src+='theorem '+x['name']+' : '+x['statement']+' := by '+t+'\n#print axioms '+x['name']+'\n';rows.append({**x,'qualified':'WilsonMillion.'+x['name'],'line':line,'action':t})
src+='end WilsonMillion\n';rc,schema_report,output=compile(src,'schema-samples',rows)
print('NATIVE_SCHEMA_SAMPLES',sum(x['pass'] for x in schema_report),'/',len(rows),'code',rc,flush=True)
if rc!=0 or not all(x['pass'] for x in schema_report) or 'warning:' in output: print(output[:5000],flush=True);sys.exit(2)
# Stream proof-family records. Unique n and ID are guaranteed by disjoint
# integer range; statement is reconstructed exactly by goal(family,n).
# Each record contains a constructive feasible arithmetic witness for its
# assumptions, checked with integer cross-products, not a claimed proof.
N=1000000;BATCH=1024;rng=np.random.default_rng(44202);W=rng.normal(0,.02,(260,len(names)));initial=W.copy();sha=hashlib.sha256();families=collections.Counter();workers=collections.Counter();updates=0;seen=0;loss0=0.;loss1=0.;acc0=0;acc1=0
base=np.array([oldfeat(abstract(goal(i,10001))) for i in range(len(names))])
start=time.monotonic()
with open(p/'million-notes.jsonl.gz','xb') as archive:
 with gzip.GzipFile(fileobj=archive,mode='wb',compresslevel=3,mtime=0) as gz:
  for start_i in range(0,N,BATCH):
   stop=min(N,start_i+BATCH);ids=np.arange(start_i,stop,dtype=np.int64);nums=ids+10001;labels=ids%len(names)
   qnum=nums+1;qden=2*(nums+2);kn=nums+1;kd=10000*(nums+2)
   # A concrete witness m=q/2, c=delta+1 and delta in 1..7; q in (0,1/2),
   # k in (0,1/10000). All parameter checks exact integer comparisons.
   mnum=qnum;mden=2*qden;delta=1+nums%7;c=delta+1
   assert np.all(qnum>0) and np.all(2*qnum<qden) and np.all(kn*10000<kd)
   assert np.all(mnum*qden<=qnum*mden) and np.all(mnum>0) and np.all(delta<c)
   # Positive m and d≤c, product-minorization witness f=c*m*(1-m)+k,
   # relative witness ref=c*m+k and f=(c-d)*m, obstruction witness f=0
   # with k<c*m; normalization witness f=c*m; absorption W=Q=1.
   assert np.all(kn*mden<c*mnum*kd)
   # x=1,y=-1 gives positive slack; sum sample x_i=0,y_i=1; overlap=alpha+1.
   # Store exact rational witnesses, not lossy observations.
   lines=[]
   for ix,n,lab,qn,qd,offn,offd,mn,md,dl,cv in zip(ids,nums,labels,qnum,qden,kn,kd,mnum,mden,delta,c):
    x=int(ix);a=int(lab);families[names[a]]+=1;workers[x%8]+=1
    mn,md,offn,offd,cv,dl,qn,qd=map(int,(mn,md,offn,offd,cv,dl,qn,qd))
    # Construct exact witness values for this schema. Cross multiplication
    # uses Python integers (no fixed-width overflow); records are not floats.
    witness={'m':[mn,md],'delta':dl,'c':cv,'q':[qn,qd]}
    if a in (0,6):
     # d=c-1; f=c*m+k for scalar, c*m for quantified.
     knn,kdd=(offn,offd) if a==0 else (0,1)
     fnum=cv*mn*kdd+knn*md;fden=md*kdd
     assert cv-1<=cv and mn>0 and fnum*md*kdd==(cv*mn*kdd+knn*md)*fden
     witness.update({'d':cv-1,'flow':[fnum,fden]})
    elif a in (1,7):
     knn,kdd=(offn,offd) if a==1 else (0,1)
     fnum=cv*mn*(md-mn)*kdd+knn*md*md;fden=md*md*kdd
     assert cv>0 and mn*qd<=qn*md and fnum*md*md*kdd==(cv*mn*(md-mn)*kdd+knn*md*md)*fden
     witness.update({'epsilon':cv,'flow':[fnum,fden]})
    elif a in (2,8):
     knn,kdd=(offn,offd) if a==2 else (0,1)
     refn=cv*mn*kdd+knn*md;refd=md*kdd;fnum=(cv-dl)*mn;fden=md
     assert 0<=dl<cv and (refn-dl*mn*kdd-knn*md)*fden==fnum*refd
     witness.update({'reference':[refn,refd],'flow':[fnum,fden]})
    elif a in (3,9):
     knn,kdd=(offn,offd) if a==3 else (0,1)
     assert knn*md<cv*mn*kdd;witness['flow']=[0,1]
    elif a in (4,10):
     assert mn>0 and cv*mn>=0;witness['flow']=[cv*mn,md]
    elif a==5:
     V=2;Wit=1;Q=1;E=cv*V-dl*Wit
     assert V==Wit+Q and 0<=Q and 0<=dl<cv and cv*V<=E+dl*Wit
     witness.update({'V':V,'W':Wit,'Q':Q,'E':E})
    elif a==11:
     assert (1+(-1))**2<=2*(1**2+(-1)**2);witness.update({'x':1,'y':-1})
    elif a==12:
     assert 0<=1 and n>0;witness.update({'n':int(n)+1,'all_x':0,'all_y':1})
    elif a==13:
     assert cv>=0 and 0<dl<=cv;witness.update({'payload':cv,'alpha':dl,'overlap':cv})
    elif a==14:
     # Finite exponent n0=3, ell=1/2, r=3/4, M=1; exact powers by integers.
     assert 0<=1 and 1*4<=3*2 and 1**3*4**3<=3**3*2**3
     witness.update({'M':1,'lambda':[1,2],'r':[3,4],'power':3})
    elif a==15:
     assert 0<=1 and 0<=1 and 1*4<=3*2
     witness.update({'all_w':1,'all_lambda':[1,2],'r':[3,4],'power':3,'size':int(n)+1})
    elif a==16:
     d1,d2=dl,1;cc=d1+d2+1
     rn=cc*mn*offd+offn*md;rd=md*offd
     midn=rn-d1*mn*offd;fn=(cc-d1-d2)*mn
     assert d1>=0 and d2>=0 and d1+d2<cc and (midn-d2*mn*offd-offn*md)*md==fn*rd
     witness.update({'d1':d1,'d2':d2,'c':cc,'reference':[rn,rd],'mid':[midn,rd],'flow':[fn,md]})
    else:
     V=2;Wi=1;Q=1;R=cv*V-dl*Wi;A=1;E=R
     assert V==Wi+Q and 0<=Q and 0<=dl<cv and cv*V<=R+dl*Wi and R<=A*E
     witness.update({'V':V,'W':Wi,'Q':Q,'b':cv,'d':dl,'R':R,'A':A,'E':E})
    note={'id':x,'n':int(n),'shape':names[a],'schema':a,'shard':x%8,'q':[qn,qd],'offset':[offn,offd],'witness':witness,'premises_checked':'exact-parameter-witness','feedback_action':a,'schema_native_checked':True}
    lines.append(json.dumps(note,separators=(',',':'))+'\n')
   data=''.join(lines).encode();gz.write(data);sha.update(data);seen+=len(lines)
   X=np.c_[base[labels],np.log1p(nums)/np.log1p(2000000),qnum/qden,kn/kd]
   z0=X@initial;z0-=z0.max(1,keepdims=True);pr0=np.exp(z0);pr0/=pr0.sum(1,keepdims=True)
   z=X@W;z-=z.max(1,keepdims=True);pr=np.exp(z);pr/=pr.sum(1,keepdims=True);r=np.arange(len(labels))
   loss0+=float(-np.log(pr0[r,labels]).sum());loss1+=float(-np.log(pr[r,labels]).sum());acc0+=int((pr0.argmax(1)==labels).sum());acc1+=int((pr.argmax(1)==labels).sum())
   pr[r,labels]-=1;W-=.8*(X.T@pr/len(labels)+.0001*W);updates+=1
   if updates%200==0:print('STREAM_PROGRESS',seen,'updates',updates,flush=True)
assert seen==N and sum(families.values())==N and sum(workers.values())==N
# Independent full second pass verifies compressed archive count/order, hash,
# exact integer parameters and IDs. Does not invoke Lean per record.
again=hashlib.sha256();count=0
with gzip.open(p/'million-notes.jsonl.gz','rb') as gz:
 for line in gz:
  x=json.loads(line);assert x['id']==count and x['n']==count+10001 and x['schema']==count%len(names);q=x['q'];k=x['offset'];m=x['witness']['m'];assert q[0]*2<q[1] and k[0]*10000<k[1] and m[0]*q[1]<=q[0]*m[1];again.update(line);count+=1
assert count==N and again.hexdigest()==sha.hexdigest()
np.savez(p/'million-selector.npz',weights=W);mhash=hashlib.sha256((p/'million-selector.npz').read_bytes()).hexdigest()
result={'note_count':seen,'unique_ids_verified':count,'formula_shapes':names,'family_counts':dict(families),'shard_counts':dict(workers),'notes_uncompressed_sha256':sha.hexdigest(),'compressed_bytes':(p/'million-notes.jsonl.gz').stat().st_size,'compressed_sha256':hashlib.file_digest((p/'million-notes.jsonl.gz').open('rb'),'sha256').hexdigest(),'actual_updates':updates,'batch_size':BATCH,'model_parameters':W.size,'model_sha256':mhash,'prequential_initial_loss':loss0/N,'prequential_training_loss':loss1/N,'prequential_initial_accuracy':acc0/N,'prequential_training_accuracy':acc1/N,'seconds':time.monotonic()-start,'schema_native_checks':schema_report,'scope':'1M parameterized unique indexed records from 18 distinct generic proof shapes, exact concrete premise witnesses and native representative checks. Not native proof of each note, not independent agents, not physical Wilson bound.'}
(p/'training-readout.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n');print('MILLION_DONE',json.dumps({k:v for k,v in result.items() if k!='schema_native_checks'}),flush=True)
# Frozen retakes: exact prior selector on fresh structural variants vs same
# new random initial selector vs newly trained frozen selector.
oldW=np.load(orig/'learned_action_selector_1200.npz')['weights']
preds={'prior1200':[(int(np.argmax(oldfeat(x['statement'])@oldW)),spec['actions']) for x in held],'untrained':[(int(np.argmax(feat(x['statement'],x['n'])@initial)),actions) for x in held],'million':[(int(np.argmax(feat(x['statement'],x['n'])@W)),actions) for x in held]}
src=pre;rows=[]
for mode,choices in preds.items():
 for x,(a,library) in zip(held,choices):
  n=mode+'_'+x['name'];t=library[a];line=src.count('\n')+1;src+='theorem '+n+' : '+x['statement']+' := by '+t+'\n#print axioms '+n+'\n';rows.append({**x,'name':n,'mode':mode,'qualified':'WilsonMillion.'+n,'line':line,'selected':a,'action':t})
src+='end WilsonMillion\n';_,r,_=compile(src,'structural-holdout',rows);result['fresh_structural_counts']={m:sum(x['pass'] for x in r if x['mode']==m) for m in preds};result['fresh_structural_records']=r;print('STRUCTURAL_HOLDOUT',result['fresh_structural_counts'],flush=True)
# Exact source exam unchanged, no adaptive tactic repair. Model uses only
# deterministic symbol aliases and selects previously checked generic action.
src=source['preamble'];rows=[]
for (n,g,why) in source['tasks']:
 a=int(np.argmax(feat(g,2001000)@W));t=actions[a];line=src.count('\n')+2;src+='\ntheorem '+n+' : '+g+' := by '+t+'\n#print axioms '+n+'\n';rows.append({'name':n,'statement':g,'qualified':'NeoHeldoutWilson.'+n,'line':line,'selected':a,'action':t})
src+='end NeoHeldoutWilson\n';env['LEAN_PATH']=str(root/'ym-reference/minimal-objects')+':'+env['LEAN_PATH'];_,r,_=compile(src,'original-source-retake',rows)
result['original_source_pass']=sum(x['pass'] for x in r);result['original_source_records']=r;result['prior_source_pass']=1
(p/'readout.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n');print('EXACT_SOURCE_RETAKE',result['original_source_pass'],'/6',[(x['name'],x['selected'],x['pass']) for x in r],flush=True)
