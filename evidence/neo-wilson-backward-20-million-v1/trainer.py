import importlib.util,pathlib,sys,os,json,hashlib,gzip,time,math,collections
import numpy as np
from fractions import Fraction as F
sp=importlib.util.spec_from_file_location('w','/tmp/neo-w30-checked.py');w=importlib.util.module_from_spec(sp);sp.loader.exec_module(w);d=w.d
home=w.home;out=home/'neo-wilson-backward-20-million-v1';out.mkdir(exist_ok=True);d.out=out
meeting=home/'neo-wilson-meeting-specialist-v1-verified'
ms=json.loads((meeting/'spec.json').read_text());base=np.load(meeting/'checkpoint.npz')['weights'];assert hashlib.sha256((meeting/'checkpoint.npz').read_bytes()).hexdigest()=='6f989173c596d18376e796e94a043d6f517b1da7ccafdc73218fa789baee2933'
old=len(ms['actions']);assert base.shape==(268,old)
labels=['C1 quaternion product compact metric','C2 normalized Doob row balance','C3 score sum bound','C4 low-state gradient Jensen scalar','C5 Casimir cutoff tail','C6 projection overlap','C7 center odd orthogonality','C8 invisible-mode support obstruction','C9 strict overlap spectral exclusion','C10 thick approximate recovery','D1 positive spectral covariance','D2 cyclic quaternion scalar trace','D3 normalized mixed log coefficient','D4 exact marked mass transport mixture','D5 connected marked coefficient domination','D6 susceptibility partial sum obstruction','D7 physical-time weighted tail conversion','D8 conditional force class bound','D9 spectral weight detection exclusion','D10 continuum form gap limit margin']
scope=['finite identity','finite identity','conditional scalar','conditional scalar','conditional scalar','finite variance identity','finite symmetry','conditional obstruction','conditional obstruction','conditional recovery','finite positive spectral sample','finite identity','finite identity','finite identity','conditional scalar tail','conditional obstruction','conditional scalar ratio','conditional scalar; actual AT open','conditional spectral obstruction','conditional limit margin']
def goal(j,n):
 q=f'({n+1}/{2*(n+2)}:ℝ)'
 if j==0:return f'∀ a b c d u v x y:ℝ, (a*u-b*v-c*x-d*y)^2+(a*v+b*u+c*y-d*x)^2+(a*x-b*y+c*u+d*v)^2+(a*y+b*x-c*v+d*u)^2=(a^2+b^2+c^2+d^2)*(u^2+v^2+x^2+y^2) → 0≤{q}'
 if j==1:return f'∀ A B T :ℝ,0<T → A+B=T → A/T+B/T+{q}=1+{q}'
 if j==2:return f'∀ x y z C β:ℝ,x≤C*β → y≤C*β → z≤C*β → x+y+z≤3*C*β+{q}'
 if j==3:return f'∀ g σ u E:ℝ,0≤σ → 0≤E → g^2≤σ*u → u≤E → g^2≤σ*E+{q}'
 if j==4:return f'∀ tail energy R:ℝ,0<R → tail*R≤energy → tail≤energy/R+{q}'
 if j==5:return f'∀ proj err:ℝ,proj+err=1 → err≤{q} → 1-{q}≤proj'
 if j==6:return f'∀ ip :ℝ,ip=-ip → ip+{q}={q}'
 if j==7:return f'∀ k lam norm energy :ℝ,0<norm → 0≤energy → (k+1)*lam*norm≤energy → (k+1)*lam≤energy/norm+{q}'
 if j==8:return f'∀ overlap cap:ℝ,overlap≤cap → cap<{q} → overlap<{q}'
 if j==9:return f'∀ dist error δ:ℝ,dist≤error → error≤δ → dist+{q}≤δ+{q}'
 if j==10:return f'∀ r s p t:ℝ,0≤r → 0≤s → 0≤p → 0≤t → 0≤r*p^2+s*t^2+{q}'
 if j==11:return f'∀ a b c d u v x y:ℝ,a*u-b*v-c*x-d*y+{q}=u*a-v*b-x*c-y*d+{q}'
 if j==12:return f'∀ A B C Z :ℝ,Z=1 → C*Z-A*B+{q}=C-A*B+{q}'
 if j==13:return f'∀ x y mass θ:ℝ,x=mass → y=mass → θ*x+(1-θ)*y+{q}=mass+{q}'
 if j==14:return f'∀ c A w:ℝ,0≤w → |c|≤A → |c| * w≤A*w+{q}'
 if j==15:return f'∀ psum overlap n cap:ℝ,0<overlap → n*overlap≤psum → psum≤cap → n≤cap/overlap+{q}'
 if j==16:return f'∀ r s x y:ℝ,0≤r → 0≤s → r≤s → x≤y → 0≤x → r*x≤s*y+{q}'
 if j==17:return f'∀ K CAT loc β L:ℝ,0≤CAT → 0<L → K≤CAT*loc → loc≤2304*β^2/L → K≤CAT*(2304*β^2/L)+{q}'
 if j==18:return f'∀ cov weight factor bound:ℝ,0<factor → weight*factor≤cov → cov≤bound → weight≤bound/factor+{q}'
 return f'∀ limitEnergy sampleEnergy limitNorm sampleNorm m ε:ℝ,0≤m → 0≤ε → m*sampleNorm≤sampleEnergy → sampleEnergy≤limitEnergy+ε → limitNorm≤sampleNorm+ε → m*limitNorm≤limitEnergy+(m+1)*ε+{q}'
new=[
'by intros; positivity',
"intro A B T hp h; rw [← add_div,h,div_self hp.ne']",
'intro x y z C β hx hy hz; linarith',
'intro g σ u E hs he h1 h2; have h3 := mul_le_mul_of_nonneg_left h2 hs; linarith',
'intro tail energy R hr h; have hh := (le_div_iff₀ hr).2 h; linarith',
'intro proj err h he; linarith',
'intro ip h; linarith',
'intro k lam norm energy hn he h; have hh := (le_div_iff₀ hn).2 (show ((k+1)*lam)*norm≤energy from h); linarith',
'intro overlap cap h hc; exact h.trans_lt hc',
'intro dist error δ h h2; linarith',
'intro r s p t hr hs hp ht; positivity',
'intro a b c d u v x y; ring',
'intro A B C Z h; rw [h,mul_one]',
'intro x y mass θ hx hy; rw [hx,hy]; ring',
'intro c A w hw h; have hh := mul_le_mul_of_nonneg_right h hw; linarith',
'intro psum overlap n cap ho h1 h2; have hh := (le_div_iff₀ ho).2 (h1.trans h2); linarith',
'intro r s x y hr hs hrs hxy hx; have hh := (mul_le_mul_of_nonneg_right hrs hx).trans (mul_le_mul_of_nonneg_left hxy hs); linarith',
'intro K CAT loc β L hCAT hL hK hlocal; have hh := hK.trans (mul_le_mul_of_nonneg_left hlocal hCAT); linarith',
'intro cov weight factor bound hf h1 h2; have hh := (le_div_iff₀ hf).2 (h1.trans h2); linarith',
'intro limitEnergy sampleEnergy limitNorm sampleNorm m ε hm he h1 h2 h3; have hh := mul_le_mul_of_nonneg_left h3 hm; nlinarith'
]
# Compile actual compact norm multiplicativity, not positivity unrelated to its identity.
def g(j,n):
 q=f'({n+1}/{2*(n+2)}:ℝ)'
 s=goal(j,n)
 if j==0:s=s.replace(' → 0≤'+q,'').replace('=(a^2','= '+q+' - '+q+' + (a^2')
 if j==1:s=s.replace('A/T+B/T','(A+B)/T')
 return s.replace('→',' → ')
new[0]='intro a b c d u v x y; ring'
new[1]="intro A B T hp h; rw [h,div_self hp.ne']"
acts=ms['actions']+new
pre='import Mathlib.Tactic.Linarith\nimport Mathlib.Tactic.NormNum\nimport Mathlib.Tactic.Positivity\nimport Mathlib.Tactic.Ring\nimport Mathlib.Algebra.Order.Field.Basic\nimport Mathlib.Basic.Real.Basic\nset_option maxHeartbeats 180000\nset_option maxRecDepth 3000\nset_option linter.unusedVariables false\nnamespace DualMillion\n'
def row(j,n,tag):return {'name':f'{tag}_{j}_{n}','branch':'packet20','family':j,'n':n,'label':old+j,'statement':g(j,n)}
def verify(items,tag,choices,preamble=pre,library=acts):
 src=d.add(preamble,rows:=[],items,choices,tag,library)+'end DualMillion\n';return d.compile(src,tag,rows)
gate=[row(j,20000001+j*50000+k,'gate') for j in range(20) for k in (0,49999)]
hold=[row(j,22000001+j*1000+k*31,'fresh') for j in range(20) for k in (1,2,3)]
# Explicit synthetic rational premise witness and exact consequent for each indexed lesson.
def witness(j,n):
 q=F(n+1,2*(n+2));assert 0<q<F(1,2)
 # independently varying rational witness coordinates, every premise checked.
 a=F(n%97+1,97);b=F(n%89+1,89);c=F(n%83+1,83);p=a+b; r=q
 if j==0:
  u,v,x,y=a,b,c,q; A,B,C,D=b,c,q,a
  lhs=(A*u-B*v-C*x-D*y)**2+(A*v+B*u+C*y-D*x)**2+(A*x-B*y+C*u+D*v)**2+(A*y+B*x-C*v+D*u)**2
  rhs=(A*A+B*B+C*C+D*D)*(u*u+v*v+x*x+y*y);assert lhs==rhs
 elif j==1:
  T=p;assert T>0 and a+b==T and (a+b)/T+q==1+q
 elif j==2:
  C,β=a,b;x,y,z=C*β,C*β-q,C*β-c;assert x<=C*β and y<=C*β and z<=C*β and x+y+z<=3*C*β+q
 elif j==3:
  σ,u,E=a,b*b/a,b*b/a+c;assert σ>=0 and E>=0 and b*b<=σ*u and u<=E and b*b<=σ*E+q
 elif j==4:
  tail,R,energy=a,b,a*b+c;assert R>0 and tail*R<=energy and tail<=energy/R+q
 elif j==5:
  err=q*a;proj=1-err;assert proj+err==1 and err<=q and 1-q<=proj
 elif j==6:
  ip=F(0);assert ip==-ip and ip+q==q
 elif j==7:
  k,lam,norm=a,b,c;energy=(k+1)*lam*norm+q;assert norm>0 and energy>=0 and (k+1)*lam*norm<=energy and (k+1)*lam<=energy/norm+q
 elif j==8:
  overlap=q*a/3;cap=q*(1+a)/3;assert overlap<=cap<q and overlap<q
 elif j==9:
  dist,error,δ=a,a+b,a+b+c;assert dist<=error<=δ and dist+q<=δ+q
 elif j==10:
  assert a>=0 and b>=0 and c>=0 and q>=0 and a*c*c+b*q*q+q>=0
 elif j==11:
  assert a*b-b*c-c*q-q*a+q==b*a-c*b-q*c-a*q+q
 elif j==12:
  Z=F(1);assert Z==1 and c*Z-a*b+q==c-a*b+q
 elif j==13:
  x=y=mass=a;θ=b;assert x==mass==y and θ*x+(1-θ)*y+q==mass+q
 elif j==14:
  mark=-a;A=a+b;weight=c;assert weight>=0 and abs(mark)<=A and abs(mark)*weight<=A*weight+q
 elif j==15:
  n0=a;overlap=b;partial=n0*overlap+c;cap=partial+q;assert overlap>0 and n0*overlap<=partial<=cap and n0<=cap/overlap+q
 elif j==16:
  r,s,x,y=a,a+b,c,c+q;assert 0<=r<=s and 0<=x<=y and r*x<=s*y+q
 elif j==17:
  CAT,β,L=a,b,c;local=2304*β*β/L*q;K=CAT*local*a;assert CAT>=0 and L>0 and K<=CAT*local and local<=2304*β*β/L and K<=CAT*2304*β*β/L+q
 elif j==18:
  weight,factor=a,b;cov=weight*factor+c;bound=cov+q;assert factor>0 and weight*factor<=cov<=bound and weight<=bound/factor+q
 else:
  m,ε=a,b;sampleNorm=c;limitNorm=c+ε;sampleEnergy=m*sampleNorm+q;limitEnergy=sampleEnergy-ε;assert m>=0 and ε>=0 and m*sampleNorm<=sampleEnergy and sampleEnergy<=limitEnergy+ε and limitNorm<=sampleNorm+ε and m*limitNorm<=limitEnergy+(m+1)*ε+q
 return [n+1,2*(n+2),n%97+1,n%89+1,n%83+1]
if __name__=='__main__':
 if sys.argv[1]=='gate':
  (out/'spec.json').write_text(json.dumps({'labels':labels,'scope_by_family':scope,'actions':acts,'gate':gate,'fresh_holdout':hold,'source':'COVERAGE-TEN-DEPENDENCY-LEAVES, DECAY-TEN-ATOMS, DECAY-A-MARKED-RG, BACKWARD-DECAY-D6-D10','base_sha':'6f989173c596d18376e796e94a043d6f517b1da7ccafdc73218fa789baee2933'},ensure_ascii=False,indent=2))
  rc,rows,log=verify(gate,'native_gate',[x['label'] for x in gate]);print('GATE',rc,sum(x['pass'] for x in rows),len(rows));print(log[-9000:]);(out/'gate_result.json').write_text(json.dumps(rows,ensure_ascii=False,indent=2));sys.exit(0 if rc==0 and all(x['pass'] for x in rows) else 2)

 elif sys.argv[1]=='train':
  gate_result=json.loads((out/'gate_result.json').read_text());assert len(gate_result)==40 and all(x['pass'] for x in gate_result)
  assert not (out/'notes.jsonl.gz').exists()
  st=time.monotonic();W=np.c_[base,np.random.default_rng(44209).normal(0,.01,(268,20))];W[256,old:]-=2
  X0=np.array([d.feat(g(j,20000001+j*50000),20000001+j*50000) for j in range(20)])
  # Every training statement shares its family skeleton; numeric features
  # are recomputed exactly as the inherited feature encoder for all n.
  for j in range(20):
   n=20000001+j*50000+49999
   x=d.feat(g(j,n),n);assert np.array_equal(x[:257],X0[j,:257]) and np.array_equal(x[260:],X0[j,260:])
  reps=ms['training'][::10]+w.reps
  repX=np.array([d.feat(x['statement'],x['n']) for x in reps]);repY=np.array([x['label'] for x in reps])
  h=hashlib.sha256();counts=collections.Counter();updates=correct=seen=total=0;loss=0
  with (out/'notes.jsonl.gz').open('xb') as f:
   with gzip.GzipFile(fileobj=f,mode='wb',compresslevel=3,mtime=0) as gz:
    for start in range(0,1000000,2048):
     ids=np.arange(start,min(1000000,start+2048));sh=ids%20;ns=20000001+sh*50000+ids//20
     lines=[]
     for i,j,n in zip(ids.tolist(),sh.tolist(),ns.tolist()):
      wt=witness(j,n);counts[j]+=1;lines.append(json.dumps({'id':7000000+i,'family':j,'n':n,'witness':wt,'label':old+j},separators=(',',':'))+'\n')
     raw=''.join(lines).encode();h.update(raw);gz.write(raw);seen+=len(ids)
     X=X0[sh].copy();X[:,257]=np.log1p(ns)/np.log1p(2000000);X[:,258]=(ns+1)/(2*(ns+2));X[:,259]=(ns+1)/(10000*(ns+2));Y=old+sh
     X=np.r_[X,repX];Y=np.r_[Y,repY];z=X@W;z-=z.max(1,keepdims=True);P=np.exp(z);P/=P.sum(1,keepdims=True);ix=np.arange(len(Y));correct+=int((P[:len(ids)].argmax(1)==Y[:len(ids)]).sum());loss-=float(np.log(P[ix[:len(ids)],Y[:len(ids)]]).sum());P[ix,Y]-=1
     W-=.45*(X.T@P/len(Y)+.0001*W);W[:,:old]=base;updates+=1
     if updates%50==0:print('PROGRESS',seen,'records',flush=True)
  assert seen==1000000 and len(counts)==20 and all(v==50000 for v in counts.values()) and np.array_equal(W[:,:old],base)
  # Exact independent immutable replay of every unique ID, family and witness.
  hh=hashlib.sha256();recount=collections.Counter()
  with gzip.open(out/'notes.jsonl.gz','rb') as gz:
   for i,line in enumerate(gz):
    x=json.loads(line);j=i%20;n=20000001+j*50000+i//20;assert x['id']==7000000+i and x['family']==j and x['n']==n and x['witness']==witness(j,n) and x['label']==old+j;recount[j]+=1;hh.update(line)
  assert recount==counts and hh.hexdigest()==h.hexdigest()
  np.savez(out/'checkpoint.npz',weights=W)
  r={'count':seen,'counts':dict(counts),'updates':updates,'params':W.size,'base_unchanged':bool(np.array_equal(W[:,:old],base)),'base_sha256':'6f989173c596d18376e796e94a043d6f517b1da7ccafdc73218fa789baee2933','checkpoint_sha256':hashlib.sha256((out/'checkpoint.npz').read_bytes()).hexdigest(),'stream_sha256':h.hexdigest(),'archive_sha256':hashlib.file_digest((out/'notes.jsonl.gz').open('rb'),'sha256').hexdigest(),'archive_bytes':(out/'notes.jsonl.gz').stat().st_size,'prequential_accuracy':correct/seen,'prequential_loss':loss/seen,'elapsed_s':time.monotonic()-st,'native_gate':40,'scope':'1M synthetic rational parameter records across 20 conditional/structural schemas, not 1M native proofs or actual Wilson physics'}
  (out/'result.json').write_text(json.dumps(r,indent=2));print('STREAM_DONE',json.dumps(r),flush=True)
 elif sys.argv[1]=='eval':
  r=json.loads((out/'result.json').read_text());W=np.load(out/'checkpoint.npz')['weights'];assert np.array_equal(W[:,:old],base)
  scores={};logs={}
  for tag,ww in [('frozen',base),('trained',W)]:
   choices=[int(np.argmax(d.feat(x['statement'],x['n'])@ww)) for x in hold];rc,rows,_=verify(hold,tag,choices,preamble=w.pre());scores[tag]=sum(x['pass'] for x in rows);logs[tag]=rows;print(tag,scores[tag],len(rows),flush=True)
  # Frozen pre-existing routing heads are tested as a regression, not used
  # for training new records. Same exact original six, meeting30, W60.
  wbase=np.load(home/'neo-wilson-within-cell-30-atoms-v1-checked/pooled.npz')['weights'];general=np.load(w.prior/'pooled-three-checkpoint.npz')['weights']
  for tag,items,ww,lib in [('meeting30',ms['fresh_heldout'],base,ms['actions']),('within60',json.loads((home/'neo-wilson-within-cell-30-atoms-v1-checked'/'spec.json').read_text())['heldout'],wbase,w.acts)]:
   choices=[int(np.argmax(d.feat(x['statement'],x['n'])@ww)) for x in items];rc,rows,_=verify(items,tag,choices,preamble=w.pre(),library=lib);scores[tag]=sum(x['pass'] for x in rows);logs[tag]=rows;print(tag,scores[tag],len(rows),flush=True)
  src=w.pre().replace('namespace DualMillion\nvariable {X I:Type*} [MeasurableSpace X] [Fintype I] [DecidableEq I] {π:Measure X} [IsProbabilityMeasure π] (C:YM.Variance.Cells π I) (K:Kernel X X) [IsMarkovKernel K] (mass flow ref:I→ℝ)\n','namespace DualMillion\n');src+='\n'.join(l for l in d.original['preamble'].splitlines() if not l.startswith('import ') and not l.startswith('namespace '))+'\n';rows=[]
  for n,gg,why in d.original['tasks']:
   for k,i in enumerate(np.argsort(d.feat(gg,2001000)@general)[-2:][::-1]):
    name=f'try{k}_{n}';t=acts[int(i)].replace('[AM, AF]','[cutMass, cutFlow]');line=src.count('\n')+1;src+='theorem '+name+' : '+gg+' := by '+t+'\n#print axioms '+name+'\n';rows.append({'name':n,'qualified':'DualMillion.'+name,'statement':gg,'line':line,'selected':int(i),'rank':k+1,'action':t})
  src+='end DualMillion\n';_,rr,_=d.compile(src,'original',rows);scores['original6']=sum(any(z['pass'] for z in rr if z['name']==x[0]) for x in d.original['tasks']);logs['original6']=rr
  r['scores']=scores;r['native_records']=logs;(out/'readout.json').write_text(json.dumps(r,ensure_ascii=False,indent=2));print('EVAL_DONE',scores,flush=True)

