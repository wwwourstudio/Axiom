import importlib.util,pathlib,sys,os,re,json,time,math,gzip,hashlib,collections,multiprocessing as mp
import numpy as np
p='/tmp/neo-dual-million-checked.py';sp=importlib.util.spec_from_file_location('dual',p);d=importlib.util.module_from_spec(sp);sp.loader.exec_module(d)
home=d.root; prior=home/'neo-wilson-three-million-pooled-v1'; third=home/'neo-wilson-third-million-v1-checked'; dual=home/'neo-wilson-dual-million-forks-v1-checked';out=home/'neo-wilson-within-cell-30-atoms-v1-checked';d.out=out
base=np.load(prior/'pooled-three-checkpoint.npz')['weights'];assert hashlib.sha256((prior/'pooled-three-checkpoint.npz').read_bytes()).hexdigest()=='ef7a39b624a7631b07d8b846e02739ce48b1ad9c42c96dc750fac678b8675805'
cs=json.loads((third/'spec.json').read_text());old=len(cs['actions']);assert base.shape==(268,old)
labels=['stationary stay cap reflected energy','conditional row lower comparison','conditional row upper comparison','normalized density Hessian maximum cap','residual smoothing upper density','separated-loop product window','shrinking-event upper threshold','necessary reflected gap from nonzero centered variance','regrouped partition row lower bound','actual conditional row relative L2 scalar CS lower',
'normalized joint edge marginal','reverse conditional Doob ratio cancellation','Bayes two-sample conditional variance expansion','pair affinity lower loading','likelihood affine envelope','likelihood ratio TV bound','positive composition lower upper ratio propagation','block weighted influence elimination','two-projection correlation to residual','conditional residual product contraction',
'positive mass conditional law normalization','actual exterior support inclusion finite form','conditional expectation orthogonal variance identity','two-sample fiber variance expansion','actual restricted conditional Bayes positive denominator','two-sided density AT transfer variance ratio','martingale product conditional variance bound','nonproduct sweep residual contraction','uniform CAT from uniform contraction','correlated-bit AT obstruction']
new=[
'intro E s v q hE hv h; exact (mul_le_mul_of_nonneg_left hE h).trans (by nlinarith)',
'intro a s p ha h; exact mul_le_mul_of_nonneg_left h ha',
'intro a s p ha h; exact mul_le_mul_of_nonneg_right h ha',
'intro M v a ha hv h; exact (le_div_iff₀ (mul_pos ha hv)).2 (by nlinarith)',
'intro α M; ring',
'intro P a n h; simpa only [mul_pow] using h',
'intro w p u h1 h2; exact h1.trans h2',
'intro l E s v hv h1 h2; exact le_of_mul_le_mul_right (h1.trans h2) hv',
'intro c p k hc hp h; exact (mul_le_mul_of_nonneg_left hp hc).trans h',
'intro b M r hr h1 h2; by_contra! hn; have hbr : r<b := by linarith; have hpos : 0<b+r := by linarith; nlinarith [mul_pos (sub_pos.mpr hbr) hpos]',
'intro w e h hn; rw [← Finset.sum_div, hn]; exact div_self h.ne\'',
'intro z a b ha hb; field_simp',
'intro p x y; ring',
'intro a b ha hb; exact YMTransfer.Influence.min_sq_le_product a b ha hb',
'intro l h x hl hh hlx hxh; exact YMTransfer.Influence.likelihood_envelope l h x hl hh hlx hxh',
'intro l h hl hl1 hh hlh hr hratio; exact YMTransfer.Influence.likelihood_ratio_tv_bound l h _ hl hl1 hh hlh hr hratio',
'intro x y z a b ha hb hx hy; exact (mul_le_mul_of_nonneg_left hx hb).trans (by nlinarith)',
'intro a b p D ha h; exact YMTransfer.Influence.block_weighted_elimination a b p D ha h',
'intro F2 U2 V2 UV2 hF hU hV hρ hUV hcs; exact YMTransfer.Influence.two_projection_variance F2 U2 V2 UV2 _ hF hU hV hρ hUV hcs',
'intro x r s h1 h2 hx; exact (mul_le_mul_of_nonneg_left h1 hx).trans h2',
'intro w h; exact div_self h.ne\'',
'intro w S T hs hw; exact Finset.sum_le_sum_of_subset_of_nonneg hs (fun i hi hn => hw i)',
'intro X M R h; nlinarith',
'intro p x y; ring',
'intro u c v hc hv; field_simp',
'intro V R V0 R0 a b C ha hb hC h1 h2 h3; have h := mul_le_mul_of_nonneg_left h2 hb; have h4 := mul_le_mul_of_nonneg_left h3 (mul_nonneg hb hC); have hh : V*a≤(b*C)*R := by nlinarith; exact (le_div_iff₀ ha).2 (by nlinarith)',
'intro v w x y a b h1 h2 h3; nlinarith',
'intro s t r L R hs ht hρ h1 h2 h3; have hd : 0≤(1-r)*s := mul_nonneg (by linarith) hs; have hle : (1-r)*s≤t := by nlinarith; nlinarith [mul_nonneg (sub_nonneg.mpr hle) (add_nonneg hd ht)]',
'intro L L0 r C hL hr hρ hq h; have hden : 0<(1-r)^2 := sq_pos_of_ne_zero (by linarith); have hden0 : 0<(1-_)^2 := by positivity; have hle : (1-_)^2≤(1-r)^2 := by nlinarith; exact h.trans ((div_le_div_iff₀ hden hden0).2 (by nlinarith [mul_nonneg (sub_nonneg.mpr hL) (le_of_lt hden0),mul_nonneg (sub_nonneg.mpr hle) (le_of_lt hr)]))',
'intro δ c hd hδ h; have hp : 0<1-δ := by linarith; have h1 : 4*(1-δ)≤(c*(2*δ))*4*(1-δ) := by nlinarith; have h2 := le_of_mul_le_mul_right (show 1*(4*(1-δ))≤(c*(2*δ))*(4*(1-δ)) by nlinarith) (by positivity : 0<4*(1-δ)); exact (div_le_iff₀ (by positivity : 0<2*δ)).2 (by nlinarith)'
]
# All propositions are conditional algebraic/source forms, not physical Wilson facts.
def goal(j,n):
 q=f'({n+1}/{2*(n+2)}:ℝ)';qn=n+1
 if j==0:return f'∀ E s v q:ℝ,E≤s*v→0≤v→0≤q→q*E≤q*(s*v)+{q}'
 if j==1:return f'∀ a s p:ℝ,0≤{q}→a*s≤p→{q}*(a*s)≤{q}*p'
 if j==2:return f'∀ a s p:ℝ,0≤{q}→p≤a*s→p*{q}≤(a*s)*{q}'
 if j==3:return f'∀ M v a:ℝ,0<a→0<v→M*(a*v)≤{q}→M≤{q}/(a*v)'
 if j==4:return f'∀ α M:ℝ,(α+(1-α)*M)-1+{q}=(1-α)*(M-1)+{q}'
 if j==5:return f'∀ (P a:ℝ)(n:ℕ),P≤a^n*{q}^n→P≤(a*{q})^n'
 if j==6:return f'∀ w p u:ℝ,p≤u*w→u*w≤{q}→p≤{q}'
 if j==7:return f'∀ l E s v:ℝ,0<v→(l+{q})*v≤E→E≤s*v→l+{q}≤s'
 if j==8:return f'∀ c p k:ℝ,0≤c→{q}≤p→c*p≤k→c*{q}≤k'
 if j==9:return f'∀ b M r:ℝ,0≤r→b^2≤M*{q}→M*{q}≤r^2→1-r≤1-b'
 if j==10:return f'∀ (w:Fin {qn}→ℝ)(e:ℝ),0<e→(∑ i,w i)=e→(∑ i,w i/e)=1'
 if j==11:return f'∀ z a b:ℝ,a≠0→b≠0→({q}*z/a)/(b/a)={q}*z/b'
 if j==12:return f'∀ p x y:ℝ,p*(x-(p*x+(1-p)*y))^2+(1-p)*(y-(p*x+(1-p)*y))^2+{q}=p*(1-p)*(x-y)^2+{q}'
 if j==13:return f'∀ a b:ℝ,0≤a+{q}→0≤b→(min (a+{q}) b)^2≤(a+{q})*b'
 if j==14:return f'∀ l h x:ℝ,l≤1→1≤h+{q}→l≤x→x≤h+{q}→max 0 (x-1)*(h+{q}-l)≤(h+{q}-1)*(x-l)'
 if j==15:return f'∀ l h:ℝ,0<l→l≤1→1≤h→l<h→1<2+{q}→h≤(2+{q})^2*l→(1-l)*(h-1)/(h-l)≤((2+{q})-1)/((2+{q})+1)'
 if j==16:return f'∀ x y z a b:ℝ,0≤a→0≤b→x≤a*y→y≤b*z→x≤a*b*z+{q}'
 if j==17:return f'∀ a b p D:ℝ,a<1→p≤a*p+(b+{q})*D→p≤((b+{q})/(1-a))*D'
 if j==18:return f'∀ F2 U2 V2 UV2:ℝ,0≤F2→0≤U2→0≤V2→0≤{q}→UV2≤(1+{q})*(U2+V2)→(U2+V2)^2≤F2*UV2→(1-{q})*F2≤2*F2-U2-V2'
 if j==19:return f'∀ x r s:ℝ,x≤r→r*{q}≤s→0≤{q}→x*{q}≤s'
 if j==20:return f'∀ w:ℝ,0<w+{q}→(w+{q})/(w+{q})=1'
 if j==21:return f'∀ (w:Fin {qn}→ℝ)(S T:Finset (Fin {qn})),S⊆T→(∀ i,0≤w i)→∑ i∈S,w i≤∑ i∈T,w i'
 if j==22:return f'∀ X M R:ℝ,X=M+R→X-M+{q}=R+{q}'
 if j==23:return f'∀ p x y:ℝ,(p*x^2+(1-p)*y^2)-(p*x+(1-p)*y)^2+{q}=p*(1-p)*(x-y)^2+{q}'
 if j==24:return f'∀ u c v:ℝ,c≠0→v≠0→((u+{q})/v)/(c/v)=(u+{q})/c'
 if j==25:return f'∀ V R V0 R0 a b C:ℝ,0<a→0≤b→0≤C→V≤b*V0→V0≤C*R0→a*R0≤R→V≤(b*C*R)/a'
 if j==26:return f'∀ v w x y a b:ℝ,v=w+x→w≤a+{q}→x≤b→v≤a+b+{q}'
 if j==27:return f'∀ s t r L R:ℝ,0≤s→0≤t→r≤1→s≤r*s+t→t^2≤L*R→0≤{q}→(1-r)^2*s^2≤L*R+{q}'
 if j==28:return f'∀ L L0 r C:ℝ,L≤L0→0<L0→0<(1-r)^2→0<(1-{q})^2→(1-{q})^2≤(1-r)^2→C≤L/(1-r)^2→C≤L0/(1-{q})^2'
 return f'∀ δ c:ℝ,0<δ→δ<1→4*(1-δ)≤c*8*δ*(1-δ)→1/(2*δ)≤c+{q}'
# Adjust proof actions for exact shape and avoid semicolon binders.
new[0]='intro E s v q hE hv hq; have hh := mul_le_mul_of_nonneg_left hE hq; nlinarith'
new[3]='intro M v a ha hv h; exact (le_div_iff₀ (mul_pos ha hv)).2 h'
new[9]='intro b M r hr h1 h2; by_contra! hn; have hbr : r<b := by (linarith); have hpos : 0<b+r := by (linarith); nlinarith [mul_pos (sub_pos.mpr hbr) hpos]'
new[10]="intro w e h hn; rw [← Finset.sum_div, hn]; exact div_self h.ne'"
new[13]='intro a b ha hb; exact YMTransfer.Influence.min_sq_le_product _ b ha hb'
new[14]='intro l h x hl hh hlx hxh; exact YMTransfer.Influence.likelihood_envelope l _ x hl hh hlx hxh'
new[16]='intro x y z a b ha hb hx hy; have hh := mul_le_mul_of_nonneg_left hy ha; nlinarith'
new[19]='intro x r s h1 h2 hx; exact (mul_le_mul_of_nonneg_right h1 hx).trans h2'
new[25]='intro V R V0 R0 a b C ha hb hC h1 h2 h3; have h := mul_le_mul_of_nonneg_left h2 hb; have h4 := mul_le_mul_of_nonneg_left h3 (mul_nonneg hb hC); have ht := mul_le_mul_of_nonneg_right (h1.trans h) ha.le; exact (le_div_iff₀ ha).2 (by nlinarith)'
new[26]='intro v w x y a b h1 h2 h3; nlinarith'
new[27]='intro s t r L R hs ht hρ h1 h2 hq; have hd : 0≤(1-r)*s := mul_nonneg (by linarith) hs; have hle : (1-r)*s≤t := by (nlinarith); nlinarith [mul_nonneg (sub_nonneg.mpr hle) (add_nonneg hd ht)]'
new[28]='intro L L0 r C hL hr hρ hq h; apply h.trans; apply (div_le_div_iff₀ (sq_pos_of_ne_zero (by linarith)) (sq_pos_of_ne_zero (by linarith))).2; have h1 : 0≤(1-_)^2 := sq_nonneg _; nlinarith [mul_nonneg (sub_nonneg.mpr hL) h1, mul_nonneg hr.le (mul_nonneg (sub_nonneg.mpr hρ) (by linarith : 0≤2-r-_))]'
# 29 direct cancellation plus slack; the q term is positive.
new[29]='intro δ c hd hδ h; have hp : 0<1-δ := by (linarith); have h1 : 4*(1-δ)≤(c*(2*δ))*4*(1-δ) := by (nlinarith); have h2 := le_of_mul_le_mul_right (show 1*(4*(1-δ))≤(c*(2*δ))*(4*(1-δ)) by nlinarith) (by positivity : 0<4*(1-δ)); apply ((div_le_iff₀ (by positivity : 0<2*δ)).2 (by nlinarith):1/(2*δ)≤c).trans; linarith'
new[9]='intro b M r hr h1 h2; by_contra! hn; nlinarith [mul_pos (show 0<b-r by linarith) (show 0<b+r by linarith)]'
new[17]='intro a b p D ha h; exact YMTransfer.Influence.block_weighted_elimination a _ p D ha h'
new[27]='intro s t r L R hs ht hρ h1 h2 hq; have hle := (show (1-r)*s≤t by nlinarith); have hd := mul_nonneg (show 0≤1-r by linarith) hs; nlinarith [mul_nonneg (sub_nonneg.mpr hle) (add_nonneg hd ht)]'
new[28]='intro L L0 r C hL hr hp hq hd h; exact h.trans ((div_le_div_iff₀ hp hq).2 (by nlinarith [mul_nonneg (sub_nonneg.mpr hL) hq.le, mul_nonneg hr.le (sub_nonneg.mpr hd)]))'
new[29]='intro δ c hd hδ h; have h2 := le_of_mul_le_mul_right (show 1*(4*(1-δ))≤(c*(2*δ))*(4*(1-δ)) by nlinarith) (by linarith : 0<4*(1-δ)); exact (show 1/(2*δ)≤c from (div_le_iff₀ (by positivity)).2 (by nlinarith)).trans (by linarith)'
acts=cs['actions']+new
d.paths.append(home/'ym-transfer-decomposition/InfluenceAtoms.lean')
def pre():return d.preamble()+'set_option maxErrors 10000\nset_option linter.unusedVariables false\n'
def row(j,n,tag):return {'name':f'{tag}_W_{j}_{n}','branch':'W'+str(1+j//10),'shape':j,'n':n,'label':old+j,'statement':goal(j,n).replace('→',' → ')}
def init():
 w=np.c_[base,np.random.default_rng(44206).normal(0,.01,(268,30))];w[256,old:]-=2;return w
BATCH=2048
# Selected parameter samples use normalized exact rationals and synthetic premise
# witnesses. Open Wilson-specific analytic validation remains red.
def witness(j,n):
 a=n+1;b=2*(n+2);assert a>0 and 2*a<b
 # all indexed values exact; positive rational threshold and finite dimensions;
 # no claim that actual Wilson row attains the synthetic premise.
 return {'q':[a,b],'dimension':n+1,'atom':labels[j],'evidence':'conditional schema; exact parameter positivity'}
tables={k:np.array([d.feat(goal(j,10000001),10000001) for j in range(10*k,10*k+10)]) for k in range(3)}
# Replay original exact schema samples, never fresh holdouts.
ab=json.loads((dual/'spec.json').read_text());reps=ab['samples']+cs['samples'];repX=np.array([d.feat(x['statement'],x['n']) for x in reps]);repY=np.array([x['label'] for x in reps])
def fit(W,team,ids):
 sh=ids%10;n=ids+10000001+team*1000000;X=tables[team][sh].copy();X[:,257]=np.log1p(n)/np.log1p(2000000);X[:,258]=(n+1)/(2*(n+2));X[:,259]=(n+1)/(10000*(n+2));Y=old+10*team+sh
 X=np.r_[X,repX];Y=np.r_[Y,repY];z=X@W;z-=z.max(1,keepdims=True);P=np.exp(z);P/=P.sum(1,keepdims=True);i=np.arange(len(Y));c=int((P.argmax(1)==Y).sum());loss=float(-np.log(P[i,Y]).sum());P[i,Y]-=1;W-=.45*(X.T@P/len(Y)+.0001*W)
 # preserve entire strongest prior block; only new route columns learn.
 W[:,:old]=base;return c,loss,len(Y)
def worker(t):
 path=out/('W'+str(t+1));path.mkdir(exist_ok=False);W=init();h=hashlib.sha256();count=updates=correct=cases=0;loss=0;start=time.monotonic()
 with (path/'notes.jsonl.gz').open('xb') as f:
  with gzip.GzipFile(fileobj=f,mode='wb',compresslevel=3,mtime=0) as gz:
   for ix in range(0,1000000,BATCH):
    ids=np.arange(ix,min(ix+BATCH,1000000));raw=''.join(json.dumps({'id':int(i)+4000000+t*1000000,'team':t+1,'shape':int(i)%10+10*t,'n':int(i)+10000001+t*1000000,'label':old+int(i)%10+10*t,'witness':witness(int(i)%10+10*t,int(i)+10000001+t*1000000)},separators=(',',':'))+'\n' for i in ids).encode();gz.write(raw);h.update(raw);count+=len(ids);c,l,k=fit(W,t,ids);correct+=c;loss+=l;cases+=k;updates+=1
    if updates%100==0:print('W'+str(t+1),'PROGRESS',count,flush=True)
 hh=hashlib.sha256();seen=0;per=collections.Counter()
 with gzip.open(path/'notes.jsonl.gz','rb') as gz:
  for line in gz:
   x=json.loads(line);assert x['id']==seen+4000000+t*1000000 and x['n']==seen+10000001+t*1000000 and x['shape']==seen%10+10*t;witness(x['shape'],x['n']);hh.update(line);per[x['shape']]+=1;seen+=1
 assert seen==count==1000000 and all(v==100000 for v in per.values()) and hh.hexdigest()==h.hexdigest() and np.array_equal(W[:,:old],base)
 np.savez(path/'checkpoint.npz',weights=W);r={'team':t+1,'pid':os.getpid(),'count':count,'per_atom':dict(per),'updates':updates,'sha256':hashlib.sha256((path/'checkpoint.npz').read_bytes()).hexdigest(),'stream_sha256':h.hexdigest(),'archive_bytes':(path/'notes.jsonl.gz').stat().st_size,'archive_sha256':hashlib.file_digest((path/'notes.jsonl.gz').open('rb'),'sha256').hexdigest(),'prequential_accuracy':correct/cases,'prequential_loss':loss/cases,'seconds':time.monotonic()-start};(path/'result.json').write_text(json.dumps(r,indent=2)+'\n');print('W_DONE',json.dumps(r),flush=True)
def main():
 out.mkdir(exist_ok=False)
 sample=[row(j,10000001+(j//10)*1000000+j,'schema') for j in range(30)]+[row(j,11000000+(j//10)*1000000-j,'schema') for j in range(30)]
 held=[row(j,14000001+j*100+k*13,'holdout') for j in range(30) for k in range(2)]
 (out/'spec.json').write_text(json.dumps({'labels':labels,'actions':acts,'samples':sample,'heldout':held,'original_base_sha256':'ef7a39b624a7631b07d8b846e02739ce48b1ad9c42c96dc750fac678b8675805','scope':'30 exact conditional atoms; no physical hypotheses claimed; 100000 indexed variations each, 3M total'},ensure_ascii=False,indent=2)+'\n')
 src=d.add(pre(),rows:=[],sample,[r['label'] for r in sample],'native',acts)+'end DualMillion\n';rc,r,log=d.compile(src,'schema-samples',rows);print('W_NATIVE_GATE',sum(x['pass'] for x in r),len(r),rc,flush=True)
 if rc!=0 or not all(x['pass'] for x in r):sys.exit(2)
 ctx=mp.get_context('spawn');ps=[ctx.Process(target=worker,args=(t,)) for t in range(3)]
 for p in ps:p.start()
 for p in ps:p.join()
 if any(p.exitcode for p in ps):sys.exit(3)
 W=init();h=[hashlib.sha256() for t in range(3)];counts=[0,0,0];updates=0;handles=[gzip.open(out/('W'+str(t+1))/'notes.jsonl.gz','rb') for t in range(3)]
 for ix in range(0,1000000,BATCH):
  n=min(BATCH,1000000-ix)
  for t,g in enumerate(handles):
   for k in range(n):
    line=g.readline();x=json.loads(line);assert x['id']==counts[t]+4000000+t*1000000;h[t].update(line);counts[t]+=1
   fit(W,t,np.arange(ix,ix+n));updates+=1
 for t,g in enumerate(handles):
  g.close();r=json.loads((out/('W'+str(t+1))/'result.json').read_text());assert h[t].hexdigest()==r['stream_sha256'] and counts[t]==1000000
 np.savez(out/'pooled.npz',weights=W);r={'counts':counts,'updates':updates,'parameters':W.size,'stream_sha256':[v.hexdigest() for v in h],'checkpoint_sha256':hashlib.sha256((out/'pooled.npz').read_bytes()).hexdigest(),'base_unchanged':bool(np.array_equal(W[:,:old],base))};(out/'result.json').write_text(json.dumps(r,indent=2)+'\n');print('W_POOL_DONE',json.dumps(r),flush=True)
 # All 60 untouched new structural holdout and previous 92 + exact six.
 hold=held+ab['heldout']+cs['heldout'];src=d.add(pre(),rows:=[],hold,[np.argmax(d.feat(x['statement'],x['n'])@W) for x in hold],'held',acts)+'end DualMillion\n';rc,res,log=d.compile(src,'pooled-heldout',rows);r['scores']={b:sum(x['pass'] for x in res if x['branch']==b) for b in ['A','B','C','W1','W2','W3']};r['fresh_records']=res
 src=pre().replace('namespace DualMillion\nvariable {X I:Type*} [MeasurableSpace X] [Fintype I] [DecidableEq I] {π:Measure X} [IsProbabilityMeasure π] (C:YM.Variance.Cells π I) (K:Kernel X X) [IsMarkovKernel K] (mass flow ref:I→ℝ)\n','namespace DualMillion\n');src+='\n'.join(l for l in d.original['preamble'].splitlines() if not l.startswith('import ') and not l.startswith('namespace '))+'\n';rows=[]
 for n,g,why in d.original['tasks']:
  i=int(np.argmax(d.feat(g,2001000)@W));t=acts[i].replace('[AM, AF]','[cutMass, cutFlow]');line=src.count('\n')+1;src+='theorem ret_'+n+' : '+g+' := by '+t+'\n#print axioms ret_'+n+'\n';rows.append({'name':'ret_'+n,'statement':g,'selected':i,'qualified':'DualMillion.ret_'+n,'line':line,'action':t})
 src+='end DualMillion\n';_,res,_=d.compile(src,'exact-original',rows);r['source_score']=sum(x['pass'] for x in res);r['source_records']=res;(out/'readout.json').write_text(json.dumps(r,ensure_ascii=False,indent=2)+'\n');print('W_RETAKE',r['scores'],r['source_score'],flush=True)
if __name__=='__main__':main()

