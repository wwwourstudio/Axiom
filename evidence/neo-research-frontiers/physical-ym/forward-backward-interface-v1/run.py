import importlib.util,pathlib,sys,json,hashlib,numpy as np
sp=importlib.util.spec_from_file_location('w','/tmp/neo-w30-checked.py');w=importlib.util.module_from_spec(sp);sp.loader.exec_module(w);d=w.d
home=w.home;out=home/'neo-wilson-meeting-specialist-v1-verified';out.mkdir(exist_ok=False);d.out=out
base=np.load(home/'neo-wilson-within-cell-30-atoms-v1-checked/pooled.npz')['weights'];assert hashlib.sha256((home/'neo-wilson-within-cell-30-atoms-v1-checked/pooled.npz').read_bytes()).hexdigest()=='a04ab88b5892d9f4ae7d806e71ae537685d57637344750af4cd742b65432fa4e'
general=np.load(w.prior/'pooled-three-checkpoint.npz')['weights'];old=len(w.acts);assert np.array_equal(base[:,:general.shape[1]],general)
labels=['conditional total variance: centered conditional-score covariance cannot exceed unconditional pinned score','Ricci two minus Hessian bound gives positive BE denominator, channel r²<1','dual gradient covariance Cauchy with explicit score bound','law total variance and source PI imply r²≤C_B K/(1+C_B K)','insert C_B=1/(2-R-K) to get r²≤K/(2-R)','physical scale positive deterministic 24β/L bound and guard','Dobrushin weighted block row bound implies AT denominator','J33 positive block scalar Schur certificate (hidden separate)','latent mixture variance obstruction: local conditional smallness not global AT','negative control full compression does not bound hidden complement']
new=[
'intro K v c e hK h1 h2; linarith',
'intro R K hR hK h; have hpos := (show 0<2-R by linarith); refine ⟨by linarith,hpos,?_⟩; apply (div_lt_iff₀ hpos).2; linarith',
'intro g s v K hs hv h1 h2; exact h1.trans (mul_le_mul_of_nonneg_right h2 hv)',
'intro c k T U V hc hk h hv; have hp := add_pos_of_pos_of_nonneg (show (0:ℝ)<1 by norm_num) (mul_nonneg hc hk); apply (le_div_iff₀ hp).2; nlinarith',
'intro R K T U V hK hp h hv; have hh := (show 0<2-R-K by linarith); have hpos := (show 0<2-R by linarith); have ht := (le_div_iff₀ hh).1 (show T≤K*U/(2-R-K) by simpa only [div_mul_eq_mul_div] using h); apply (le_div_iff₀ hpos).2; nlinarith',
'intro β L K hβ hL hK h; exact ⟨div_nonneg (by positivity) hL.le,by linarith⟩',
'intro R m a b V hR hm h1 h2 h3; have hp := (show 0<1-a by linarith); apply (le_div_iff₀ hp).2; nlinarith',
'intro a b c x y ha hb hc hdet; by_cases haz : a=0; · have hz := (show c=0 by nlinarith); simp [haz,hz,hb]; · have hp := lt_of_le_of_ne ha (Ne.symm haz); have hn := sq_nonneg (a*x-c*y); have hm := mul_nonneg (sub_nonneg.mpr hdet) (sq_nonneg y); exact nonneg_of_mul_nonneg_left (by nlinarith) hp',
'intro N e s C hN he hs h; have hpos := (show 0<N by linarith); exact le_of_mul_le_mul_right (by nlinarith) hpos',
'intro a ha h; exact max_eq_right (by linarith)'
]
# Explicit normalization: all statements are conditional consequences. They do not assert actual K, PI, or J33 physical premises.
def goal(j,n,kind=0):
 q=f'({n+1}/{3*(n+2)}:ℝ)'
 if j==0:return f'∀ K v c e:ℝ,0≤e → v+c≤K → v=c+{q} → v≤K'
 if j==1:return f'∀ R K:ℝ,0≤R → 0≤K → R+K+{q}≤2 → 0<2-R-K ∧ 0<2-R ∧ K/(2-R)<1'
 if j==2:return f'∀ g s v K:ℝ,0≤s → 0≤v → (g+{q})^2≤s*v → s≤K → (g+{q})^2≤K*v'
 if j==3:return f'∀ c k T U V:ℝ,0≤c → 0≤k → T≤(c*k)*U → V=T+U → T≤((c*k)*V)/(1+c*k)+{q}'
 if j==4:return f'∀ R K T U V:ℝ,0≤K → R+K<2 → T≤(K/(2-R-K))*U → V=T+U → T≤(K*V)/(2-R)+{q}'
 if j==5:return f'∀ β L K:ℝ,0≤β → 0<L → K≤{q} → 24*β/L+{q}<2 → 0≤24*β/L ∧ 24*β/L+K<2'
 if j==6:return f'∀ R m a b V:ℝ,0≤R → 0≤m → m*R≤a → a+{q}≤1 → (1-a)*V≤b → V≤b/(1-a)'
 if j==7:return f'∀ a b c x y:ℝ,0≤a → 0≤b → 0≤c → c^2≤a*b → 0≤a*x^2+b*y^2-2*c*x*y+{q}'
 if j==8:return f'∀ N e s C:ℝ,1≤N → 0≤e → 0≤s → N*s+N*(N-1)*e^2*s^2≤C*N → s+(N-1)*e^2*s^2≤C+{q}'
 return f'∀ a:ℝ,0≤a → a≤1-{q} → max a 1=1'
# Use the exact conditional contraction, with positive slack only to distinguish indexed cases;
# derive exact inequality first (not merely approximate one).
new[0]='intro K v c e he h1 h2; have hc := (show 0≤c by linarith); linarith'
# Correct family0 premise: c is the other nonnegative variance component.
new[0]='intro K v c e he h1 h2; linarith'
new[1]='intro R K hR hK h; have hpos := (show 0<2-R by linarith); refine ⟨by linarith,hpos,?_⟩; apply (div_lt_iff₀ hpos).2; linarith'
new[3]='intro c k T U V hc hk h hv; have hp := add_pos_of_pos_of_nonneg (show (0:ℝ)<1 by norm_num) (mul_nonneg hc hk); have hh := (le_div_iff₀ hp).2 (show T*(1+c*k)≤(c*k)*V by nlinarith); exact hh.trans (by linarith)'
new[4]='intro R K T U V hK hp h hv; have hh := (show 0<2-R-K by linarith); have hpos := (show 0<2-R by linarith); have ht := (le_div_iff₀ hh).1 (show T≤K*U/(2-R-K) by simpa only [div_mul_eq_mul_div] using h); have hh2 := (le_div_iff₀ hpos).2 (show T*(2-R)≤K*V by nlinarith); exact hh2.trans (by linarith)'
new[6]='intro R m a b V hR hm h1 h2 h3; exact (le_div_iff₀ (show 0<1-a by linarith)).2 (by nlinarith)'
new[7]='intro a b c x y ha hb hc hdet; by_cases haz:a=0; · have hz := (show c=0 by nlinarith); rw [haz,hz]; simp only [zero_mul,sub_zero,zero_add]; positivity; · have hp := lt_of_le_of_ne ha (Ne.symm haz); have hn := sq_nonneg (a*x-c*y); have hm := mul_nonneg (sub_nonneg.mpr hdet) (sq_nonneg y); have hh := (show 0≤a*(a*x^2+b*y^2-2*c*x*y) by nlinarith); have hq := nonneg_of_mul_nonneg_left hh hp; linarith'
new[8]='intro N e s C hN he hs h; have hpos := (show 0<N by linarith); have hh := le_of_mul_le_mul_right (show (s+(N-1)*e^2*s^2)*N≤C*N by nlinarith) hpos; linarith'
# Strongly valid negative controls: actual guard fails (no curvature), zero hidden gap even with compression.
def g(j,n,variant=0):
 s=goal(j,n)
 q=f'({n+1}/{3*(n+2)}:ℝ)'
 if j==0:s=f'∀ K v c e:ℝ,0≤c → v+c≤K → e={q} → v≤K'
 # Vary algebraic presentation without changing conditional schema.
 if variant==1:
  if j==2:s=s.replace(f'(g+{q})^2',f'({q}+g)^2')
  if j==3:s=s.replace('V=T+U','V=U+T')
  if j==4:s=s.replace('V=T+U','V=U+T')
  if j==5:s=s.replace('24*β/L', '(24*β)/L')
  if j==8:s=s.replace('N*s+N*(N-1)*e^2*s^2','N*(N-1)*e^2*s^2+N*s')
 if variant==2:
  if j==0:s=s.replace('v+c≤K','c+v≤K')
  if j==2:s=s.replace(f'(g+{q})^2',f'(g+{q})*(g+{q})')
  if j==3:s=s.replace('V=T+U','T+U=V')
  if j==4:s=s.replace('V=T+U','T+U=V')
  if j==7:s=s.replace('a*x^2+b*y^2-2*c*x*y','b*y^2+a*x^2-2*c*x*y')
  if j==8:s=s.replace('N*s+N*(N-1)*e^2*s^2','N*(s+(N-1)*e^2*s^2)')
 return s.replace('→',' → ')
new[7]='\n  intro a b c x y ha hb hc hdet\n  by_cases haz : a = 0\n  · have hz : c=0 := by nlinarith\n    rw [haz,hz]\n    nlinarith [mul_nonneg hb (sq_nonneg y)]\n  · have hp := lt_of_le_of_ne ha (Ne.symm haz)\n    have hn := sq_nonneg (a*x-c*y)\n    have hm := mul_nonneg (sub_nonneg.mpr hdet) (sq_nonneg y)\n    have hq : 0≤a*(a*x^2+b*y^2-2*c*x*y) := by nlinarith\n    have hh := nonneg_of_mul_nonneg_right hq hp\n    linarith'
acts=w.acts+new
def row(j,n,variant,tag):return {'name':f'{tag}_{j}_{n}','branch':'meeting','family':j,'n':n,'variant':variant,'label':old+j,'statement':g(j,n,variant)}
train=[row(j,18000001+j*10000+i,i%3,'lesson') for j in range(10) for i in range(100)]
held=[row(j,19000001+j*10000+k*13,k%3,'holdout') for j in range(10) for k in range(3)]
exact=[{'name':n,'statement':g0,'n':2001000} for n,g0,why in d.original['tasks']]
(out/'spec.json').write_text(json.dumps({'names':labels,'actions':acts,'training':train,'fresh_heldout':held,'exact_original':exact,'scope':'conditional meeting anatomy only; actual M, K, PI, physical gap not established'},ensure_ascii=False,indent=2)+'\n')
# Minimal arithmetic Lean environment. Import actual native core and broad tactics only.
pre='import Mathlib.Tactic.Linarith\nimport Mathlib.Tactic.NormNum\nimport Mathlib.Tactic.Positivity\nimport Mathlib.Algebra.Order.Field.Basic\nimport Mathlib.Basic.Real.Basic\nset_option maxHeartbeats 180000\nset_option maxRecDepth 3000\nset_option linter.unusedVariables false\nnamespace DualMillion\n'
def verify(records,tag,choose,library=acts,preamble=pre):
 src=d.add(preamble,rows:=[],records,choose,tag,library)+'end DualMillion\n';return d.compile(src,tag,rows)
rep=[x for x in train if (x['n']-18000001)%10000 in [0,1,2]]
rc,r,_=verify(rep,'representative',[x['label'] for x in rep]);print('MEET_GATE',sum(x['pass'] for x in r),len(r),rc,flush=True)
if rc or not all(x['pass'] for x in r):sys.exit(2)
count=0;native=[]
for j in range(10):
 items=[x for x in train if x['family']==j];rc,r,_=verify(items,'train_'+str(j),[x['label'] for x in items]);native.extend(r);count+=sum(x['pass'] for x in r);print('MEET_TRAIN_GATE',j,sum(x['pass'] for x in r),len(r),rc,flush=True)
 if rc or not all(x['pass'] for x in r):sys.exit(3)
assert count==1000
W=np.c_[base,np.random.default_rng(44207).normal(0,.01,(268,10))];W[256,old:]-=2
X=np.array([d.feat(x['statement'],x['n']) for x in train]);Y=np.array([x['label'] for x in train]);rep=w.reps;XX=np.r_[X,np.array([d.feat(x['statement'],x['n']) for x in rep])];YY=np.r_[Y,np.array([x['label'] for x in rep])]
updates=400;losses=[]
for i in range(updates):
 z=XX@W;z-=z.max(1,keepdims=True);P=np.exp(z);P/=P.sum(1,keepdims=True);ix=np.arange(len(YY));losses.append(float(-np.log(P[ix,YY]).mean()));P[ix,YY]-=1;W-=.6*(XX.T@P/len(YY)+.0001*W);W[:,:old]=base
np.savez(out/'checkpoint.npz',weights=W)
scores={};records=[]
for mode,ww in [('frozen',general),('trained',W)]:
 # Native candidate validation per checkpoint, one ranked action selected; no retry.
 ix=[int(np.argmax(d.feat(x['statement'],x['n'])@ww)) for x in held];rc,r,_=verify(held,mode,ix,preamble=w.pre());scores[mode]=sum(x['pass'] for x in r);records.extend([{**x,'mode':mode} for x in r]);print('MEET_FRESH',mode,scores[mode],len(r),flush=True)
# Existing metadata router still uses frozen ABC on original and fallback top2.
src=w.pre().replace('namespace DualMillion\nvariable {X I:Type*} [MeasurableSpace X] [Fintype I] [DecidableEq I] {π:Measure X} [IsProbabilityMeasure π] (C:YM.Variance.Cells π I) (K:Kernel X X) [IsMarkovKernel K] (mass flow ref:I→ℝ)\n','namespace DualMillion\n');src+='\n'.join(l for l in d.original['preamble'].splitlines() if not l.startswith('import ') and not l.startswith('namespace '))+'\n';rows=[]
for x in exact:
 for k,i in enumerate(np.argsort(d.feat(x['statement'],x['n'])@general)[-2:][::-1]):
  name=f"try{k}_{x['name']}";t=acts[int(i)].replace('[AM, AF]','[cutMass, cutFlow]');line=src.count('\n')+1;src+='theorem '+name+' : '+x['statement']+' := by '+t+'\n#print axioms '+name+'\n';rows.append({**x,'rank':k+1,'qualified':'DualMillion.'+name,'line':line,'selected':int(i),'action':t})
src+='end DualMillion\n';_,r,_=d.compile(src,'original',rows);original_score=sum(any(y['pass'] for y in r if y['name']==x['name']) for x in exact)
res={'native_training_count':count,'representative_gate':30,'updates':updates,'parameters':W.size,'base_unchanged':bool(np.array_equal(W[:,:old],base)),'initial_loss':losses[0],'final_loss':losses[-1],'checkpoint_sha256':hashlib.sha256((out/'checkpoint.npz').read_bytes()).hexdigest(),'fresh_scores':scores,'original_router_score':original_score,'fresh_records':records,'original_records':r,'scope':'conditional source-meeting scalar implications not actual M or physical mass gap'};(out/'readout.json').write_text(json.dumps(res,ensure_ascii=False,indent=2)+'\n');print('MEET_DONE',json.dumps({k:v for k,v in res.items() if not k.endswith('records')}),flush=True)

