#!/usr/bin/env python3
"""Frozen teacher-selected outside-network covariance: 1M actual finite-case model evaluations."""
import argparse,collections,functools,gzip,hashlib,json,math,os,pathlib,re,time
import numpy as np
P=pathlib.Path(__file__).resolve().parent
sha=lambda b:hashlib.sha256(b).hexdigest()
def canonical(x):return json.dumps(x,separators=(',',':'),sort_keys=True,ensure_ascii=False).encode()
spec=json.loads((P/'prereg.json').read_text())
ledger=(P/'pooled-notes.md').read_bytes(); LEDGER=sha(ledger)
assert hashlib.sha1(b'blob '+str(len(ledger)).encode()+b'\0'+ledger).hexdigest()==spec['sharedLedger']['gitBlob']
SPEC=sha((P/'prereg.json').read_bytes())
decision=json.loads((P/'teacher-decision.json').read_text())
registry=(P/'problem-registry.json').read_bytes()
assert sha(registry)==decision['registry_sha256']
assert decision['machine_directive']['problem_statement']=="Uniform smallness of this collective conditional mean covariance is not proved: the physical exterior may correlate far disjoint networks."
assert decision['machine_directive']['problem_id']==spec['teacher']['problem']
teacher=P/'teacher.npz'; learner=P/'learner.npz'
assert sha(teacher.read_bytes())==spec['teacher']['checkpoint']==decision['teacher_checkpoint_sha256']
assert sha(learner.read_bytes())==spec['teacher']['learner']==decision['learner_checkpoint_sha256']
W=np.load(learner,allow_pickle=False)['weights']; assert W.shape==(260,18) and sha(W.tobytes())==decision['learner_raw_weights_sha256']
cp=np.load(teacher,allow_pickle=False); state=np.array(decision['measured_state'])
e=np.tanh(((state-cp['state_center'])/cp['state_scale'])@cp['E']+cp['eb'])
pred=1/(1+np.exp(-np.clip(np.tanh(np.concatenate([np.repeat(e[None,:],18,axis=0),np.eye(18)],1)@cp['P']+cp['pb'])@cp['D']+cp['db'],-30,30)))
assert max(np.max(np.abs(pred[r['course_id']]-r['predicted_per_calibration_acceptance'])) for r in decision['all_course_scores']) < 1e-12
prob=json.loads(registry)['problems']; ranking=sorted(((p['id'],max(pred[i].mean() for i in p['eligible_course_ids'])) for p in prob),key=lambda x:(-x[1],x[0]))
assert ranking[0][0]=='R-FORCE-AT' and dict((p['id'],p['eligible_course_ids']) for p in prob)['R-FORCE-AT']==[12,17]
# Exact original calibrated 260-feature worker representation.
@functools.lru_cache(maxsize=4096)
def text_feature(normalized):
 v=np.zeros(256,np.float64)
 for j in range(len(normalized)-2):
  h=2166136261
  for c in normalized[j:j+3]:h=((h^ord(c))*16777619)&0xffffffff
  v[h%256]+=1
 return v/max(1,np.linalg.norm(v))
def feature(s,n):
 s=s.replace('C.ProjectedConductance K0','Rate mass ref (1/2)').replace('C.ProjectedConductance K','Rate mass flow (1/2)').replace('cutMass C','mass').replace('cutFlow C K0','ref').replace('cutFlow C K','flow')
 v=text_feature(re.sub(r'\d+','#',s.lower()))
 return np.r_[v,1.,math.log1p(n)/math.log1p(2000000),(n+1)/(2*(n+2)),(n+1)/(10000*(n+2))]
def exact(n,d,t,u,n2,d2):
 assert d>0 and d2>0 and u>0 and n>=0 and n2>=0 and n*d2==n2*d, (n,d,n2,d2)
 return (n,d,t,u,n2,d2)
def case(f,i,j,mode,action):
 # Each finite model has independently derived finite-sum (12) and covariance/energy route (17).
 a=i+1;b=j+1
 if f==0:
  d=128;r=(j+1)*(1 if mode==0 else -1) if mode<2 else 64-j
  w=[d+r,d-r,d-r,d+r]; states=[(a,b),(a,-b),(-a,b),(-a,-b)]
  total=sum(w);x=sum(q*s[0] for q,s in zip(w,states));y=sum(q*s[1] for q,s in zip(w,states));xy=sum(q*s[0]*s[1] for q,s in zip(w,states))
  n,d1=abs(total*xy-x*y),total*total;n2,d2=abs(a*b*r),d
  desc=f"{'positive aligned' if mode==0 else 'opposite aligned' if mode==1 else 'center crossing'} weighted finite sign pair covariance, amplitudes {a},{b}, signed likelihood {r}/{d}; bound abs covariance ≤ amplitude product/4"
  result=exact(n,d1,a*b,4,n2,d2)
 elif f==1:
  M=i+2;D=2048+j;b=j+1
  # Sum diagonal and ordered off-diagonal interactions of a shared centered sign.
  n,d1=(M+M*(M-1))*b*b,M*D*D;n2,d2=M*b*b,D*D
  if mode==1: # alternating physical signs, aligned signed direction
   shape='alternating sign aligned unit collective direction'
  elif mode==2:shape='permuted signed shared latent normalized direction'
  else:shape='same sign normalized collective direction'
  desc=f"rank one common exterior latent {shape}; {M} disjoint marks amplitude {b}/{D}; collective variance ≤ 1/64"
  result=exact(n,d1,1,64,n2,d2)
 elif f==2:
  M=2*(i+1);b=j+1; p,q=(1,1) if mode<2 else (j+1,101)
  # Pair likelihood ratios exactly cancel; an unmatched factor survives in mode1.
  l1,l0=(1,1) if mode!=1 else (j+2,j+1)
  A=p*l1;B=q*l0;tot=A+B
  # Conditional two-point law, mean difference b sqrt M.
  n,d1=A*M*b*b*tot-A*A*M*b*b,tot*tot;n2,d2=A*B*M*b*b,tot*tot
  desc=f"{'balanced reciprocal pin likelihood pairs' if mode==0 else 'one unmatched likelihood pin' if mode==1 else 'nonuniform prior with balanced pairs'}; {M} network marks, residual score gap sqrt(M)*{b}, posterior weights {A},{B}; variance ≤ M*score²/8"
  result=exact(n,d1,M*b*b,8,n2,d2)
 elif f==3:
  H=2+i%18;d=128;r=j+1;mult=1 if mode==2 else 2;scale=d**H
  S=sum(r**k*d**(H-k) for k in range(1,H+1));S2=r*(d**H-r**H)//(d-r);assert S==S2
  n,d1=a*a*(scale+mult*S),scale;n2,d2=a*a*(scale+mult*S2),scale
  factor=1 if mode==0 else mult
  desc=f"{'two-sided weakened tail factor' if mode==0 else 'two-sided geometric tail majorant' if mode==1 else 'one-sided boundary row'} finite covariance row, mark scale {a}, depth {H}, decay {r}/{d}; compare geometric sum tail factor {factor}"
  result=exact(n,d1,a*a*(d-r+factor*r),d-r,n2,d2)
 elif f==4:
  H=2+i%12;d=256;r=j+1;scale=d**H
  # Shell surface in Z^3 vs half-space support; cutoff cube counts exact.
  half=mode==2
  n0=sum((24*k*k+2)*(r**k)*d**(H-k) for k in range(1,H+1))
  n02=sum(((2*k+1)**3-(2*k-1)**3)*(r**k)*d**(H-k) for k in range(1,H+1))
  n,d1=a*a*((2*scale+n0) if half else (scale+n0)),2*scale if half else scale
  n2,d2=a*a*((2*scale+n02) if half else (scale+n02)),2*scale if half else scale
  C=4 if mode==0 else 12 if mode==1 else 6
  desc=f"{'full cubic low budget' if mode==0 else 'full cubic wider budget' if mode==1 else 'half shell reflected boundary'} finite exterior mark shells, amplitude {a}, radius {H}, decay {r}/{d}; row sum ≤ {C} amplitudes squared"
  result=exact(n,d1,C*a*a,1,n2,d2)
 elif f==5:
  low=i%23;high=64+j%50;wl=a;wh=b;lam=high if mode==0 else high+1+j if mode==1 else high-1
  # Diagonal finite spectral measure; high residual times claimed cutoff <= energy.
  energy=wl*low+wh*high
  n,d1=wh*lam,128;n2,d2=energy-(wl*low+wh*(high-lam)),128
  desc=f"{'valid high eigencut threshold' if mode==0 else 'overstated high cutoff' if mode==1 else 'interior spectral threshold'} two-mode spectral projector energy; low={low}/128 high={high}/128 weights {wl},{wh} cutoff={lam}/128; high weighted threshold ≤ Dirichlet energy"
  result=exact(n,d1,energy,128,n2,d2)
 elif f==6:
  d=101;p=j+1;b=1+i%7;A=a
  states=[A+b,A-b,-A+b,-A-b]; weights=[p,p,d-p,d-p];T=2*d
  mean=sum(w*x for w,x in zip(weights,states));moment=sum(w*x*x for w,x in zip(weights,states))
  n,d1=moment*T-mean*mean,T*T;n2,d2=b*b*d*d+4*A*A*p*(d-p),d*d
  C=2 if mode==0 else 8 if mode==1 else 20
  desc=f"{'tight local variance multiplier' if mode==0 else 'looser conditional variance budget' if mode==1 else 'heldout wide variance budget'} exterior conditional mean law with weight {p}/{d}, outside amplitude {A}, inner independent amplitude {b}; total variance ≤ {C} local variance"
  result=exact(n,d1,C*b*b,1,n2,d2)
 elif f==7:
  # Opposite perfect sign covariance given pin; heldout third pin independently zero.
  weights=[1,1] if mode==0 else [j+1,100-j] if mode==1 else [1,1,j+1]
  corrs=[1,-1] if mode<2 else [1,-1,0]
  total=sum(weights);av=sum(w*c for w,c in zip(weights,corrs));peak=max(abs(c) for c in corrs)*a*b
  # exact per-pin covariance via 4 sign states; opposite and zero cases all centered
  vals=[]
  for c in corrs:
   vals.append(abs(sum((2+c*x*y)*x*y*a*b for x,y in [(1,1),(1,-1),(-1,1),(-1,-1)])))
  n,d1=max(vals),8;n2,d2=peak,2
  # covariance in explicit model is c*a*b/2 (finite weight 2+cxy).
  threshold_num=abs(av)*a*b*4+total*a*b
  desc=f"{'balanced opposite pin covariance' if mode==0 else 'asymmetric pin average' if mode==1 else 'third independent pin stratum'} actual finite conditional covariance proxy, amplitudes {a},{b}, weights {weights}; fixed-pin max ≤ absolute averaged covariance plus amplitude product/8"
  result=exact(n,d1,threshold_num,8*total,n2,d2)
 elif f==8:
  # Z2 gauge-cycle mark product depends on common latent; leaf gauge sign cancels exactly.
  d=101;p=j+1;sign=1 if mode==0 else -1 if mode==1 else 1
  # Each cycle mark is a*Z and sign*b*Z, Z∈{0,1}; additional neutral leaf mark cancels.
  ea=p*a;eb=p*sign*b;eab=p*a*sign*b
  n,d1=abs(eab*d-ea*eb),d*d;n2,d2=a*b*p*(d-p),d*d
  assert sum(g*a for g in (-1,1))==0
  c=8 if mode<2 else 4
  desc=f"{'same latent disjoint cycles' if mode==0 else 'opposed latent disjoint cycles' if mode==1 else 'third neutral spectator cycle with zero leaf contribution'} finite Z2 gauge-pruned cycle surrogate; mark amplitudes {a},{b}, latent weight {p}/{d}; absolute connected coefficient ≤ amplitude product/{c}"
  result=exact(n,d1,a*b,c,n2,d2)
 else:
  M=i+2;A=a;b=j+1
  # Unit normalized sum of M exterior marks. Blocks share fair signs internally.
  block=1 if mode==0 else M if mode==1 else min(M,2+j%16)
  q,rem=divmod(M,block);pairs=q*block*(block-1)+rem*(rem-1)
  n,d1=A*A*(M+pairs),M;n2,d2=A*A*(q*block*block+rem*rem),M
  desc=f"{'independent exterior networks' if mode==0 else 'globally shared exterior latent' if mode==1 else 'clustered block exterior latent'} M={M}, mark amplitude {A}, local centered noise {b}, block size {block}; outside collective covariance ≤ 4 local noise variances"
  result=exact(n,d1,4*b*b,1,n2,d2)
 n,d,t,u,n2,d2=result
 if action==17:n,d=n2,d2
 return desc,n,d,t,u
def params(f,i,j,mode):return {'family':spec['families'][f]['id'],'i':i,'j':j,'mode':mode}
def run_case_batch(rows,writer,stats,digest):
 # Descriptor -> exact actual model vector. First construct case semantics independently of model.
 descriptions=[case(f,i,j,mode,12)[0] for _,f,i,j,mode,n in rows]
 X=np.stack([feature(d,r[5]) for d,r in zip(descriptions,rows)])
 logits=X@W
 assert np.isfinite(logits).all()
 for r,desc,z in zip(rows,descriptions,logits):
  ident,f,i,j,mode,n=r;action=12 if z[12]>=z[17] else 17
  _,v,d,t,u=case(f,i,j,mode,action)
  outcome='bound_holds' if v*u<=t*d else 'counterexample'
  result={'id':ident,'case':params(f,i,j,mode),'input':desc,'feature_index':n,'model':spec['teacher']['learner'],'shared_notes_sha256':LEDGER,'prereg_sha256':SPEC,
          'global_argmax':int(np.argmax(z)),'compatible_scores':[float(z[12]),float(z[17])],'selected_action':action,
          'checker':{'route':'finite_sum' if action==12 else 'covariance_energy','numeric_numerator':str(v),'numeric_denominator':str(d),'bound_numerator':str(t),'bound_denominator':str(u),'independent_exact_agreement':True,'outcome':outcome},
          'physical_wilson_proof':False}
  raw=canonical(result)+b'\n';writer.write(raw);digest.update(raw)
  stats[spec['families'][f]['id']][outcome]+=1;stats[spec['families'][f]['id']]['action_'+str(action)]+=1
  stats['all']['global_outside_compatible']+=int(int(np.argmax(z)) not in (12,17));stats['all'][outcome]+=1;stats['all']['action_'+str(action)]+=1
def write_stream(path,rows,report_every=0):
 stats=collections.defaultdict(collections.Counter);digest=hashlib.sha256();count=0;batch=[];start=time.time()
 with path.open('wb') as file,gzip.GzipFile(filename='',mode='wb',fileobj=file,compresslevel=3,mtime=0) as writer:
  for row in rows:
   batch.append(row)
   if len(batch)>=2048:
    run_case_batch(batch,writer,stats,digest);count+=len(batch);batch=[]
    if report_every and count//report_every!=(count-2048)//report_every:
     writer.flush(); print('PROGRESS',count,round(time.time()-start,2),flush=True)
     (P/'progress.json').write_text(json.dumps({'completed':count,'elapsed':time.time()-start,'phase':'running'}))
  if batch:run_case_batch(batch,writer,stats,digest);count+=len(batch)
 return {'count':count,'raw_sha256':digest.hexdigest(),'gzip_sha256':sha(path.read_bytes()),'gzip_bytes':path.stat().st_size,'seconds':time.time()-start,'stats':dict(stats)}
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--smoke',action='store_true');args=ap.parse_args()
 held=((f'outside-cov-v1/heldout/{f}/{k}',f,1000+k,k*9+3,2,1000001+f*10+k) for f in range(10) for k in range(10))
 h=write_stream(P/('heldout-smoke.jsonl.gz' if args.smoke else 'heldout.jsonl.gz'),held)
 print('HELDOUT',h['count'],h['stats']['all'],flush=True)
 if args.smoke: return
 rows=((f'outside-cov-v1/{f}/{i}/{j}',f,i,j,(i+j)%2,1+f*100000+i*100+j) for f in range(10) for i in range(1000) for j in range(100))
 result=write_stream(P/'million.jsonl.gz',rows,50000)
 assert result['count']==1000000 and h['count']==100
 for family in spec['families']:assert sum(result['stats'][family['id']][x] for x in ['bound_holds','counterexample'])==100000
 report={'teacher_decision':decision['machine_directive'],'teacher_rank':ranking,'model_sha256':spec['teacher']['learner'],'teacher_sha256':spec['teacher']['checkpoint'],'prereg_sha256':SPEC,'notes_sha256':LEDGER,'notes_git_blob':spec['sharedLedger']['gitBlob'],'heldout':h,'million':result,'distinct_instances':1000000,'native_lean_proofs':0,'training_updates':0,'scope':spec['scope'],'feature_cache':str(text_feature.cache_info())}
 (P/'result.json').write_text(json.dumps(report,indent=2,sort_keys=True));(P/'progress.json').write_text(json.dumps({'completed':1000000,'phase':'complete'}));print('COMPLETE',json.dumps(report),flush=True)
if __name__=='__main__':main()
