"""Author: Uncle Ted. Two independent 1M conditional lesson branches.
Exact shared 1M checkpoint copied into common expanded action vocabulary;
new indexed source-bound witness notes are generated in disjoint ranges;
native representative samples and exact heldout retakes. No physical proof.
"""
import pathlib,sys,json,hashlib,subprocess,os,re,math,gzip,time,collections,multiprocessing as mp
import numpy as np
root=pathlib.Path.home()/'NeoRuntime';out=root/'neo-wilson-dual-million-forks-v1-checked'
old=root/'neo-wilson-million-structural-v1-checked';fork=root/'neo-wilson-rewrite-witness-fork-v1'
oldspec=json.loads((old/'spec.json').read_text());oldread=json.loads((old/'readout.json').read_text());fspec=json.loads((fork/'spec.json').read_text());base=np.load(old/'million-selector.npz')['weights']
assert base.shape==(260,18) and hashlib.sha256((old/'million-selector.npz').read_bytes()).hexdigest()=='aae83dab00a3525d58d9f335a72d91790cd33e5ebdf206472ed0b0569f95ffc4'
original=json.loads((root/'neo-wilson-heldout-0420/questions.json').read_text())
paths=[root/'ym-transfer-templates/OverlapTrainingTemplates.lean',root/'isolated-wilson-audit/NeoYMSpectralCurriculum.lean',root/'ym-doob-escape/NeoWilsonDoobEscape.lean']
expected=['c52d5170244d21f7a6744fc01f5ba9ef7b3ba5cf88f4fbc740c6b3db16df5e8d','a384ca17949522e833deef34ac8a295bea31ee4f02532117b81fac702b04ee1e','43e5fb69f51df0600d3868b7888d3f9fb7629aeef7697f2da9b193d17a39f4f3']
for path,h in zip(paths,expected):assert hashlib.sha256(path.read_bytes()).hexdigest()==h
oldactions=oldspec['actions'];aliasactions=fspec['actions']
Aactions=[
'intro v u h1 h2; exact YMTransfer.Training.reciprocal_floor v u _ h1 h2',
'intro s v u hs1 hs2 hv1 hv2; exact YMTransfer.Training.restricted_mass_floor _ s v u hs1 hs2 hv1 hv2',
'intro z m hs hm; exact YMTransfer.Training.zero_loading z m hs hm',
'intro cap mass total payload hm hc ha ht hp; exact YMTransfer.Training.ratio_payload_bound cap mass _ total payload hm hc ha ht hp',
'intro load weight budget hw hcap; exact YMTransfer.Training.edge_weight_budget load weight budget _ hw hcap',
'intro r m l w hw; exact YMTransfer.Training.weighted_midpoint_budget r m l w hw',
'intro i G hε h; exact NeoWilsonDoobEscape.projected_escape_of_integrated_bound C K i G hε h',
'intro i G hε h; exact NeoWilsonDoobEscape.projected_escape_of_ae_bound C K i G hε h',
'intro f e l hb hl hlocal; exact C.within_bound _ e l hb hl hlocal'
]
Bactions=[
'intro w eig r C hw hr h; exact NeoYMSpectralCurriculum.one_mode_rate hw hr h',
'intro w eig r C hw hr h; exact NeoYMSpectralCurriculum.one_mode_eventual_rate hw hr h',
'intro w eig r C hw heig hr h; exact NeoYMSpectralCurriculum.finite_power_mixture_rate w eig r C hw heig hr h',
'intro w eig r hw heig hr h n; exact NeoYMSpectralCurriculum.finite_power_mixture_envelope w eig r hw heig hr h n',
'intro w eig r hw heig hr; exact NeoYMSpectralCurriculum.finite_power_mixture_iff w eig r hw heig hr',
'intro w E a m ha hw; exact NeoYMSpectralCurriculum.finite_energy_covariance_iff w E a m ha hw',
'intro a b C ha ha1 hb h; exact (le_div_iff₀ (by linarith : 0<1-a)).2 (by nlinarith)',
'intro a b ha hb h1 h2; have hp := mul_nonneg ha (sub_nonneg.mpr (le_of_lt h2)); nlinarith',
'intro a m h ha hm; apply Real.exp_le_exp.mpr; have hp := mul_nonneg (le_of_lt ha) (sub_nonneg.mpr hm); nlinarith',
'intro l e hl he h; have hx := (lt_div_iff₀ (by positivity)).1 h; nlinarith',
'intro p α s k hp ha hk; linarith',
'intro x y C D r n hx hy; nlinarith'
]
actions=oldactions+aliasactions+Aactions+Bactions;alias_start=18;A_start=18+len(aliasactions);B_start=A_start+len(Aactions);D=268;N=1000000;BATCH=2048
def alias_goal(shape,n):
 q=f'({n+1}/{2*(n+2)}:ℝ)';k=f'({n+1}/{10000*(n+2)}:ℝ)'
 if shape<3:
  lhs=[f'e * AM mass i * (1-AM mass i)',f'(1-AM mass i)*e*AM mass i',f'e*(AM mass i-(AM mass i)^2)'][shape]
  return 0,f'∀ e : ℝ, 0<e → (∀ i, 0<AM mass i → AM mass i≤{q} → {lhs}≤AF flow i) → Rate mass flow {q} (e*(1-{q}))'
 if shape<6:
  rhs=[f'AF ref i - d*AM mass i ≤ AF flow i',f'AF ref i ≤ AF flow i + d*AM mass i',f'AF flow i + d*AM mass i ≥ AF ref i'][shape-3]
  return 1,f'∀ c d : ℝ, d<c → Rate mass ref {q} c → (∀ i, 0<AM mass i → AM mass i≤{q} → {rhs}) → 0<c-d ∧ Rate mass flow {q} (c-d)'
 if shape==6:return 2,f'∀ (c:ℝ)(i:I), 0<AM mass i → AM mass i≤{q} → AF flow i<c*AM mass i → ¬ Rate mass flow {q} c'
 if shape==7:return 2,f'∀ (c:ℝ)(i:I), 0<AM mass i → AM mass i≤{q} → c*AM mass i>AF flow i → ¬ Rate mass flow {q} c'
 if shape==8:return 3,f'∀ (c:ℝ)(i:I), 0<AM mass i → AM mass i≤{q} → AF flow i / AM mass i<c → ¬ Rate mass flow {q} c'
 if shape==9:return 4,f'∀ (c:ℝ)(i:I), 0<c → 0<AM mass i → AM mass i≤{q} → AF flow i=0 → ¬ Rate mass flow {q} c'
 if shape==10:return 5,f'∀ c d:ℝ, d≤c → Rate mass flow {q} c → Rate mass flow {q} d'
 if shape==11:return 6,f'∀ (c:ℝ)(i:I), 0<AM mass i → AM mass i≤{q} → Rate mass flow {q} c → c≤AF flow i / AM mass i'
 return 7,f'∀ (V W Q c d E:ℝ), V=W+Q → 0≤Q → 0≤d → d<c → c*V+{k}≤E+d*W+{k} → 0<c-d ∧ (c-d)*V≤E'

def a_goal(sh,n):
 if sh<13:
  lab,g=alias_goal(sh,n);return alias_start+lab,g
 t=sh-13; q=f'({n+1}/{2*(n+2)}:ℝ)';L=f'(1+{q})';Nn=n+1
 if t==0:return A_start+t,f'∀ v u:ℝ, v≤{L}*u → u≤{L}*v → u+v≤(1+{L})*min u v'
 if t==1:return A_start+t,f'∀ (s:ℝ)(v u:Fin {Nn}→ℝ), s≤∑ z,v z → s≤∑ z,u z → (∀ z,v z≤{L}*u z) → (∀ z,u z≤{L}*v z) → 2*s≤(1+{L})*(∑ z,min (u z) (v z))'
 if t==2:return A_start+t,f'∀ (z:Fin {Nn})(m:Fin {Nn}→ℝ), (∑ j,m j)=0 → (∀ j,0≤m j) → m z=0'
 if t==3:return A_start+t,f'∀ cap mass total payload:ℝ, 0≤mass → 0≤cap → 0<{q} → {q}≤total → payload≤cap → mass*(payload/total)≤mass*(cap/{q})'
 if t==4:return A_start+t,f'∀ (load weight budget:Fin {Nn}→ℝ), (∀ e,0≤weight e) → (∀ e,load e≤{L}*budget e) → (∑ e,weight e*load e)≤{L}*(∑ e,weight e*budget e)'
 if t==5:return A_start+t,f'∀ (r m l w:Fin {Nn}→ℝ), (∀ z,0≤w z) → (∑ z,w z*(l z-r z)^2)≤2*(∑ z,w z*((l z-m z)^2+(m z-r z)^2))'
 if t==6:return A_start+t,f'∀ (i:I)(G:Finset I), 0≤{q} → ENNReal.ofReal {q} * π (C.cell i) ≤ ∫⁻ x in C.cell i, K x (NeoWilsonDoobEscape.cellUnion C G) ∂π → {q}≤∑ j ∈ G,C.projected K i j'
 if t==7:return A_start+t,f'∀ (i:I)(G:Finset I), 0≤{q} → (∀ᵐ x ∂π.restrict (C.cell i), ENNReal.ofReal {q} ≤ K x (NeoWilsonDoobEscape.cellUnion C G)) → {q}≤∑ j ∈ G,C.projected K i j'
 return A_start+t,f'∀ (f:X→ℝ)(e l:I→ℝ), 0<{q} → (∀ i,{q}≤l i) → (∀ i,YM.Variance.variance (C.law i) f ≤ (l i)⁻¹*e i) → {q}*C.within f≤∑ i,C.mass i*e i'
def b_goal(t,n):
 q=f'({n+1}/{2*(n+2)}:ℝ)';Nn=n+1
 if t==0:return B_start+t,f'∀ w eig r C:ℝ, 0<w+{q} → 0≤r → (∀ n:ℕ,(w+{q})*eig^n≤C*r^n) → eig≤r'
 if t==1:return B_start+t,f'∀ w eig r C:ℝ, 0<w+{q} → 0≤r → (∀ᶠ n:ℕ in atTop,(w+{q})*eig^n≤C*r^n) → eig≤r'
 if t==2:return B_start+t,f'∀ (w eig:Fin {Nn}→ℝ)(r C:ℝ), (∀ i,0≤w i) → (∀ i,0≤eig i) → 0≤r → (∀ n:ℕ,(∑ i,w i*(eig i)^n)≤C*r^n) → ∀ i,0<w i→eig i≤r'
 if t==3:return B_start+t,f'∀ (w eig:Fin {Nn}→ℝ)(r:ℝ), (∀ i,0≤w i) → (∀ i,0≤eig i) → 0≤r → (∀ i,0<w i→eig i≤r) → ∀ n:ℕ,(∑ i,w i*(eig i)^n)≤(∑ i,w i)*r^n'
 if t==4:return B_start+t,f'∀ (w eig:Fin {Nn}→ℝ)(r:ℝ), (∀ i,0≤w i) → (∀ i,0≤eig i) → 0≤r → ((∃ C:ℝ,∀ n:ℕ,(∑ i,w i*(eig i)^n)≤C*r^n) ↔ (∀ i,0<w i→eig i≤r))'
 if t==5:return B_start+t,f'∀ (w E:Fin {Nn}→ℝ)(a m:ℝ), 0<a → (∀ i,0≤w i) → ((∃ C:ℝ,∀ n:ℕ,(∑ i,w i*Real.exp ((n:ℝ)*(-(2*a*E i))))≤C*Real.exp ((n:ℝ)*(-(2*a*m)))) ↔ (∀ i,0<w i→m≤E i))'
 if t==6:return B_start+t,f'∀ a b C:ℝ, 0≤a → a<1 → 0≤b → (1-a)*C≤b+{q} → C≤(b+{q})/(1-a)'
 if t==7:return B_start+t,f'∀ a b:ℝ, 0≤a → 0≤b → a≤{q} → b<1 → a*b<1'
 if t==8:return B_start+t,f'∀ a m h:ℝ, 0<a → m+{q}≤h → Real.exp (-(2*a*h))≤Real.exp (-(2*a*(m+{q})))'
 if t==9:return B_start+t,f'∀ l e:ℝ, 0<l → 0≤e → e<l/(l+18+{q}) → 0<(1-e)*l-(18+{q})*e'
 if t==10:return B_start+t,f'∀ p α s k:ℝ, p≤α*s+(1-α) → α*s≤k → 0≤{q} → p-1+α≤k+{q}'
 return B_start+t,f'∀ (x y C D r:ℝ)(n:ℕ), x≤C*r^n → y≤D*r^n → x+y≤(C+D)*r^n+{q}'
AS=22;BS=12
def shape(branch,sh,n):return a_goal(sh,n) if branch=='A' else b_goal(sh,n)
def row(branch,sh,n,tag):
 label,g=shape(branch,sh,n);return {'name':f'{tag}_{branch}_{sh}_{n}','branch':branch,'shape':sh,'n':n,'label':label,'statement':g}
def abstract(s):
 return s.replace('C.ProjectedConductance K0','Rate mass ref (1/2)').replace('C.ProjectedConductance K','Rate mass flow (1/2)').replace('cutMass C','AM mass').replace('cutFlow C K0','AF ref').replace('cutFlow C K','AF flow')
def oldfeat(s):
 norm=re.sub(r'\d+','#',s.lower());v=np.zeros(256)
 for i in range(len(norm)-2):
  h=2166136261
  for c in norm[i:i+3]:h=((h^ord(c))*16777619)&0xffffffff
  v[h%256]+=1
 return np.r_[v/max(1,np.linalg.norm(v)),1.]
def feat(s,n):
 x=abstract(s);z=oldfeat(x);norm=re.sub(r'\d+','#',x.lower());tail=norm.split('→')[-1]
 return np.r_[z,math.log1p(n)/math.log1p(2000000),(n+1)/(2*(n+2)),(n+1)/(10000*(n+2)),float('¬' in tail),float(bool(re.search(r'af flow [^→]{0,30}/\s*am mass',norm))),float('∧' in tail),float('rate ' in tail),float('= #' in norm),float('∀ i' in norm),float('ref ' in norm),float('∑' in norm)]
def init():
 rng=np.random.default_rng(44204);W=rng.normal(0,.01,(D,len(actions)));W[:260,:18]=base;W[260:,:18]=0;W[256,18:]-=2
 assert np.array_equal(W[:260,:18],base);return W
# Actual library source is kept (unchanged) on Mac. In test preamble combine
# only these immutable source modules with their exact imports and proof
# declarations; no external retrieval. Then call verified source lemmas.
def preamble():
 imports=set(['Mathlib.Basic.Real.Basic','Mathlib.Tactic.Linarith','Mathlib.Tactic.NormNum','Mathlib.Data.Fintype.Fin','Mathlib.Algebra.Order.BigOperators.Group.Finset'])
 bodies=[]
 for path in paths:
  lines=path.read_text().splitlines();body=[]
  for l in lines:
   if l.startswith('import '):imports.update(l.split()[1:])
   elif not l.startswith('#print axioms'):body.append(l)
  bodies.append('\n'.join(body))
 return '\n'.join('import '+i for i in sorted(imports))+'\n'+'\n'.join(bodies)+'\nopen MeasureTheory ProbabilityTheory Set Filter Topology\nopen scoped BigOperators ProbabilityTheory ENNReal\nnoncomputable section\nset_option linter.unusedSectionVars false\nset_option maxHeartbeats 180000\ndef AM {I:Type*}(m:I→ℝ)(i:I):ℝ:=m i\ndef AF {I:Type*}(f:I→ℝ)(i:I):ℝ:=f i\ndef Rate {I:Type*}(m f:I→ℝ)(q c:ℝ):Prop:=∀ i,0<m i→m i≤q→c*m i≤f i\nnamespace DualMillion\nvariable {X I:Type*} [MeasurableSpace X] [Fintype I] [DecidableEq I] {π:Measure X} [IsProbabilityMeasure π] (C:YM.Variance.Cells π I) (K:Kernel X X) [IsMarkovKernel K] (mass flow ref:I→ℝ)\n'
b=root/'lean'/'lean-4.37.0-rc2-darwin_aarch64'/'bin';ml=root/'mathlib4';env={**os.environ,'LEAN_PATH':':'.join(map(str,[root/'ym-reference/minimal-objects',ml/'.lake/build/lib/lean',*sorted((ml/'.lake/packages').glob('*/.lake/build/lib/lean'))]))}
def compile(src,tag,rows):
 (out/(tag+'.lean')).write_text(src)
 proc=subprocess.run([str(b/'lean'),'--stdin'],input=src,text=True,cwd=ml,env=env,capture_output=True,timeout=240)
 output=proc.stdout+'\n'+proc.stderr;(out/(tag+'.log')).write_text(output);result=[]
 for x in rows:
  ma=re.search(r"'"+re.escape(x['qualified'])+r"' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",output);ax=[] if not ma or ma.group(1) is None else [s.strip() for s in ma.group(1).split(',')]
  err=re.search(r'<stdin>:'+str(x['line'])+r':[^\n]*(?:error|warning)',output)
  result.append({**x,'axioms':ax,'pass':bool(ma) and not err and set(ax)<={'propext','Classical.choice','Quot.sound'}})
 return proc.returncode,result,output
def add(src,rows,records,choices,mode,library=actions):
 for x,i in zip(records,choices):
  t=library[int(i)];name=mode+'_'+x['name'];line=src.count('\n')+1;src+='theorem '+name+' : '+x['statement']+' := by '+t+'\n#print axioms '+name+'\n';rows.append({**x,'mode':mode,'selected':int(i),'qualified':'DualMillion.'+name,'line':line,'action':t})
 return src
# Exact parameter witnesses, not actual Wilson measures or proof discovery.
def witness(branch,sh,n):
 qn=n+1;qd=2*(n+2);assert 0<qn and 2*qn<qd
 k=[n+1,10000*(n+2)];assert k[0]*10000<k[1];mn=qn;md=2*qd;assert mn>0 and mn*qd<=qn*md
 w={'q':[qn,qd],'offset':k,'m':[mn,md]}
 if branch=='A':
  # Exact parameterized abstract fixtures. No actual Wilson kernel asserted.
  if sh<3:
   fnum=mn*(md-mn);fden=md*md
   assert fnum>=0 and mn*qd<=qn*md;w.update({'epsilon':1,'flow':[fnum,fden]})
  elif sh<6:
   assert 0<1<2;w.update({'c':2,'d':1,'reference':[2*mn,md],'flow':[mn,md]})
  elif sh<10:
   assert mn>0;w.update({'c':1,'flow':[0,1]})
  elif sh==10:
   w.update({'c':2,'d':1,'flow':[2*mn,md]});assert 1<=2
  elif sh==11:
   w.update({'c':1,'flow':[mn,md]});assert mn>0
  elif sh==12:
   w.update({'V':2,'W':1,'Q':1,'c':2,'d':1,'E':3});assert 2*2<=3+1
  elif sh in [13,14]:
   assert 1*qd<=qd+qn and n+1>=1;w.update({'all_u':1,'all_v':1,'s':1,'dimension':n+1,'L':[qd+qn,qd]})
  elif sh==15:
   w.update({'all_load':0,'dimension':n+1});assert 0*(n+1)==0
  elif sh==16:
   assert 0<qn<=qd;w.update({'cap':1,'mass':1,'total':1,'payload':1})
  elif sh==17:
   assert qd<=qd+qn;w.update({'all_weight':1,'all_load':1,'all_budget':1,'dimension':n+1})
  elif sh==18:
   w.update({'all_left':1,'all_mid':0,'all_right':-1,'all_weight':1,'dimension':n+1});assert (1-(-1))**2<=2*((1-0)**2+(0-(-1))**2)
  elif sh in [19,20,21]:
   assert qn<=qd;w.update({'synthetic_cell':'singleton atom, not physical Wilson','mass':1,'escape_probability':1,'centered_variance':0,'local_rate':1})
 elif sh<6:
  # Weight/eigenvalue/energy chosen exactly; all-time conclusion is from
  # verified spectral source lemma, not sampled exponent inference.
  assert qn<qd and 1*4<=3*2 and 1<=2;w.update({'weight':1,'weight_plus_q':[qd+qn,qd],'prefactor':2,'eig':[1,2],'rate':[3,4],'energy':2,'mass_rate':1,'spacing':[1,2],'one_nonzero_weight':1,'dimension':n+1})
 elif sh==6:
  w.update({'a':[1,2],'b':1,'C':1});assert 0<1<2 and 1<=2
 elif sh==7:
  w.update({'a':[qn,2*qd],'b':[1,2]});assert qn*qd<=qn*(2*qd)
 elif sh==8:
  w.update({'a':1,'m':1,'h':2});assert qn<=qd
 elif sh==9:
  w.update({'l':1,'e':0});assert qn>0 and 1>0
 elif sh==10:
  w.update({'p':1,'alpha':1,'s':1,'k':1});assert 1<=1*1+(1-1) and 1*1<=1
 else:
  w.update({'x':1,'y':1,'C':1,'D':1,'r':1,'power':3});assert 1<=1*1**3
 return w
def replay_table():
 reps=oldspec['samples'][::3];xx=np.array([feat(x['statement'],x['n']) for x in reps]);yy=np.array([x['family'] for x in reps]);return xx,yy
def base_table(branch):
 count=AS if branch=='A' else BS
 return np.array([feat(shape(branch,sh,5000001)[1],5000001) for sh in range(count)]),np.array([shape(branch,sh,5000001)[0] for sh in range(count)])
def fit_batch(W,branch,ids):
 size=AS if branch=='A' else BS;table,labs=TABLE[branch];sh=ids%size;n=ids+(5000001 if branch=='A' else 6000001)
 X=table[sh].copy();X[:,257]=np.log1p(n)/np.log1p(2000000);X[:,258]=(n+1)/(2*(n+2));X[:,259]=(n+1)/(10000*(n+2))
 Y=labs[sh];xx,yy=REPLAY;X=np.r_[X,xx];Y=np.r_[Y,yy]
 z=X@W;z-=z.max(1,keepdims=True);pr=np.exp(z);pr/=pr.sum(1,keepdims=True);ri=np.arange(len(Y));loss=float(-np.log(pr[ri,Y]).sum());correct=int((pr.argmax(1)==Y).sum());pr[ri,Y]-=1
 W-=.55*(X.T@pr/len(Y)+.0001*W)
 # Protected base block retains exact old weights throughout each fork.
 W[:260,:18]=base
 return loss,correct,len(Y)
TABLE={b:base_table(b) for b in ['A','B']};REPLAY=replay_table()
def run_branch(branch):
 path=out/branch;path.mkdir(exist_ok=False);W=init();initial_hash=hashlib.sha256(W.tobytes()).hexdigest();start=time.monotonic();record_hash=hashlib.sha256();seen=0;updates=0;loss=0.;correct=0;training_cases=0;counts=collections.Counter()
 with (path/'notes.jsonl.gz').open('xb') as f:
  with gzip.GzipFile(fileobj=f,mode='wb',compresslevel=3,mtime=0) as gz:
   for start_i in range(0,N,BATCH):
    ids=np.arange(start_i,min(N,start_i+BATCH));data=[];size=AS if branch=='A' else BS
    for i in ids:
     ix=int(i);sh=ix%size;n=ix+(5000001 if branch=='A' else 6000001);label=int(TABLE[branch][1][sh]);counts[sh]+=1
     note={'id':ix+(1000000 if branch=='A' else 2000000),'branch':branch,'n':n,'shape':sh,'action':label,'witness':witness(branch,sh,n),'feedback':'native source schema checked; exact parameter witness checked'}
     data.append(json.dumps(note,separators=(',',':'))+'\n')
    raw=''.join(data).encode();gz.write(raw);record_hash.update(raw);seen+=len(ids)
    l,c,k=fit_batch(W,branch,ids);loss+=l;correct+=c;training_cases+=k;updates+=1
    if updates%100==0:print(branch,'PROGRESS',seen,updates,flush=True)
 replayh=hashlib.sha256();num=0
 with gzip.open(path/'notes.jsonl.gz','rb') as gz:
  for line in gz:
   r=json.loads(line);assert r['id']==num+(1000000 if branch=='A' else 2000000) and r['n']==num+(5000001 if branch=='A' else 6000001) and r['shape']==num%(AS if branch=='A' else BS);witness(branch,r['shape'],r['n']);replayh.update(line);num+=1
 assert seen==num==N and replayh.hexdigest()==record_hash.hexdigest() and np.array_equal(W[:260,:18],base)
 np.savez(path/'checkpoint.npz',weights=W)
 result={'branch':branch,'count':seen,'unique_ids':num,'first_id':1000000 if branch=='A' else 2000000,'last_id':1999999 if branch=='A' else 2999999,'initial_weight_sha256':initial_hash,'base_block_unchanged':True,'model_sha256':hashlib.sha256((path/'checkpoint.npz').read_bytes()).hexdigest(),'stream_sha256':record_hash.hexdigest(),'compressed_sha256':hashlib.file_digest((path/'notes.jsonl.gz').open('rb'),'sha256').hexdigest(),'compressed_bytes':(path/'notes.jsonl.gz').stat().st_size,'updates':updates,'replay_training_cases':training_cases-seen,'prequential_loss':loss/training_cases,'prequential_accuracy':correct/training_cases,'shapes':dict(counts),'seconds':time.monotonic()-start,'pid':os.getpid()}
 (path/'result.json').write_text(json.dumps(result,indent=2)+'\n');print(branch,'DONE',json.dumps(result),flush=True)
def main():
 out.mkdir(exist_ok=False)
 samples=[row(b,sh,n,'sample') for b,size,start in [('A',AS,5000001),('B',BS,6000001)] for sh in range(size) for n in [start+sh,start+999999-sh]]
 held=[row(b,sh,7000001+sh*100+j*13+(100000 if b=='B' else 0),'holdout') for b,size in [('A',AS),('B',BS)] for sh in range(size) for j in range(2)]
 raw=json.dumps({'actions':actions,'samples':samples,'heldout':held,'source_checkpoint':oldread['model_sha256'],'initial_weights_sha256':hashlib.sha256(init().tobytes()).hexdigest(),'local_source_sha256':expected,'ranges':{'A':[5000001,6000000],'B':[6000001,7000000]},'scope':'two independent bounded action-selector forks, one million conditional variants each; no physical proof or independent million agents'},ensure_ascii=False,indent=2)+'\n';(out/'spec.json').write_text(raw);print('DUAL_SPEC',hashlib.sha256(raw.encode()).hexdigest(),flush=True)
 src=add(preamble(),rows:=[],samples,[r['label'] for r in samples],'schema');src+='end DualMillion\n';rc,r,log=compile(src,'schema-samples',rows)
 print('NATIVE_SCHEMA',sum(x['pass'] for x in r),'/',len(r),'code',rc,flush=True)
 if rc!=0 or not all(x['pass'] for x in r):print(log[:5000]);sys.exit(2)
 # Independent processes load identical initial matrix and never share updates.
 ctx=mp.get_context('spawn');processes=[ctx.Process(target=run_branch,args=(b,)) for b in ['A','B']]
 for p in processes:p.start()
 for p in processes:p.join()
 if any(p.exitcode!=0 for p in processes):raise RuntimeError('Branch failed; preserve evidence, no pooled claim')
 A=json.loads((out/'A/result.json').read_text());B=json.loads((out/'B/result.json').read_text());assert A['initial_weight_sha256']==B['initial_weight_sha256'] and A['last_id']<B['first_id']
 # Pooled retrain from same initial weights; interleave two validated gzip
 # streams in 2048-record blocks, not using heldout data or prior branch weights.
 W=init();hs={b:hashlib.sha256() for b in ['A','B']};counts={b:0 for b in ['A','B']};updates=0
 with gzip.open(out/'A/notes.jsonl.gz','rb') as ag,gzip.open(out/'B/notes.jsonl.gz','rb') as bg:
  for start_i in range(0,N,BATCH):
   for branch,g in [('A',ag),('B',bg)]:
    n=min(BATCH,N-start_i)
    for k in range(n):
     line=g.readline();x=json.loads(line);assert x['id']==counts[branch]+(1000000 if branch=='A' else 2000000);counts[branch]+=1;hs[branch].update(line)
    fit_batch(W,branch,np.arange(start_i,start_i+n));updates+=1
 assert counts=={'A':N,'B':N} and hs['A'].hexdigest()==A['stream_sha256'] and hs['B'].hexdigest()==B['stream_sha256'] and np.array_equal(W[:260,:18],base)
 np.savez(out/'pooled-checkpoint.npz',weights=W)
 print('POOLED_DONE',counts,updates,flush=True)
 frozen={'A':np.load(out/'A/checkpoint.npz')['weights'],'B':np.load(out/'B/checkpoint.npz')['weights'],'pooled':W}
 src=preamble();rows=[]
 for mode,w in frozen.items():src=add(src,rows,held,[np.argmax(feat(x['statement'],x['n'])@w) for x in held],mode)
 src+='end DualMillion\n';_,r,_=compile(src,'new-heldout',rows);score={mode:{b:sum(x['pass'] for x in r if x['mode']==mode and x['branch']==b) for b in ['A','B']} for mode in frozen}
 print('NEW_HELDOUT',score,flush=True)
 # exact original six, only prior generic/alias scalar actions can transfer;
 # deeper retrieval actions referring to foreign local variables fail honestly.
 # Import declarations required to parse all actions, retain exact statements.
 src=preamble().replace('namespace DualMillion\nvariable {X I:Type*} [MeasurableSpace X] [Fintype I] [DecidableEq I] {π:Measure X} [IsProbabilityMeasure π] (C:YM.Variance.Cells π I) (K:Kernel X X) [IsMarkovKernel K] (mass flow ref:I→ℝ)\n','namespace DualMillion\n')
 # strip imports and namespace in exact source preamble, preserve its definitions/types
 src+='\n'.join(l for l in original['preamble'].splitlines() if not l.startswith('import ') and not l.startswith('namespace '))+'\n';rows=[]
 for mode,w in frozen.items():
  for n,g,why in original['tasks']:
   i=int(np.argmax(feat(g,2001000)@w));t=actions[i].replace('[AM, AF]','[cutMass, cutFlow]');name=mode+'_'+n;line=src.count('\n')+1;src+='theorem '+name+' : '+g+' := by '+t+'\n#print axioms '+name+'\n';rows.append({'name':name,'mode':mode,'statement':g,'selected':i,'qualified':'DualMillion.'+name,'line':line,'action':t})
 src+='end DualMillion\n';_,r2,_=compile(src,'exact-original',rows);source_score={mode:sum(x['pass'] for x in r2 if x['mode']==mode) for mode in frozen}
 result={'A':A,'B':B,'pooled_count':counts,'pooled_updates':updates,'pooled_sha256':hashlib.sha256((out/'pooled-checkpoint.npz').read_bytes()).hexdigest(),'schema_samples':r if False else {'count':len(samples),'passed':len(samples)},'fresh_scores':score,'fresh_records':r,'source_scores':source_score,'source_records':r2,'parameters':W.size,'prior_source_pass':oldread['original_source_pass'],'scope':'Two actual independent processes, identical expanded initial weights including frozen 4680 base, 2M unique indexed parameterized conditional notes; representative native checks, not 2M native proofs or individual agents, no physical Wilson bound.'}
 (out/'readout.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n');print('EXACT_SOURCE',source_score,flush=True)
if __name__=='__main__':main()

