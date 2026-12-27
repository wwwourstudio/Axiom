# Author: Uncle Ted. One million logical Neo practice exposures; one shared model.
import argparse,collections,gzip,hashlib,importlib.util,json,math,os,pathlib,struct,time
os.environ['OPENBLAS_NUM_THREADS']='1';os.environ['OMP_NUM_THREADS']='1'
import numpy as np
HERE=pathlib.Path(__file__).resolve().parent
SHA=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
HEAD_SHA='d6d49848c573438edfbc6aaf28c2e3c6011b17ad170bfb3416c423596ee7c299'
RUNTIME_SHA='9aae69118804c7e2abf73c41befbd09232214cf7747491fd17bcfb4e83611a2f'
ACTIONS=['rfl','simp','intros; omega','decide','simp_all; omega','exact?','grind']
SEED=271220400;BATCH=1024;TOTAL=1_000_000;LR=.04;REG=.001
# Exact record layout, little-endian. IDs contiguous across model exposures.
RECORD=np.dtype([('instance','<u8'),('row','<u4'),('attempt','<u4'),('action','u1'),('native_pass','u1'),('score','<f8')],align=False)
def load_neo():
 assert SHA(HERE/'heads.json')==HEAD_SHA and SHA(HERE/'neo_runtime.py')==RUNTIME_SHA
 spec=importlib.util.spec_from_file_location('exact_neo_runtime',HERE/'neo_runtime.py')
 module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
 # Math-only runtime does not need visual weights; dispatch math branch is actual archived code.
 neo=module.Neo.__new__(module.Neo);neo.heads=json.loads((HERE/'heads.json').read_text())
 cfg=neo.heads['math'];p=cfg['base'];assert p['actions']==ACTIONS
 W=np.asarray(p['weights']['w'],np.float64);b=np.asarray(p['weights']['b'],np.float64)
 A=np.asarray(cfg['adapter'],np.float64);assert W.shape==(7,64) and b.shape==(7,) and A.shape==(7,65)
 return neo,W,b,A.copy()
def load_rows(path):
 payload=json.loads(path.read_text());rows=payload['rows'];assert type(rows)==list and rows
 assert payload['actions']==ACTIONS
 ids=set();statements=set();groups={}
 for r in rows:
  # Native matrix on unchanged statement, seven independently checked labels.
  assert isinstance(r['id'],str) and r['id'] not in ids;ids.add(r['id'])
  assert isinstance(r['goal'],str) and r['goal'] and r['goal'] not in statements;statements.add(r['goal'])
  r['split']={'heldout':'test','holdout':'test','negative-control':'negative','negative_control':'negative'}.get(r['split'],r['split']);assert r['split'] in ('train','dev','test','negative')
  assert isinstance(r['family'],str) and r['family']
  assert r['family'] not in groups or groups[r['family']]==r['split'];groups[r['family']]=r['split']
  r['native']=r['nativeAccepted'];assert type(r['native'])==list and len(r['native'])==7 and all(type(v) is bool or v is None for v in r['native'])
  r['native_receipt']=r['nativeReceipt'];assert isinstance(r['native_receipt'],dict) and all(r['native_receipt'].get(k) for k in ['sourceBlob','logBlob','toolchain'])
 return rows
def all_scores(F,W,b,A):
 return F[:,:64]@W.T+b+F@A.T
def stats(scores,Y,K,idx):
 a=np.argmax(scores[idx],axis=1);y=Y[idx];known=K[idx]
 fully=known.all(axis=1);admissible=fully & y.any(axis=1)
 judged=known[np.arange(len(idx)),a]
 hits=y[np.arange(len(idx)),a] & judged
 exp=np.exp(scores[idx]-scores[idx].max(axis=1,keepdims=True));p=exp/exp.sum(axis=1,keepdims=True);mass=(p*y).sum(1)
 return dict(rows=len(idx),fully_verified_rows=int(fully.sum()),eligible=int(admissible.sum()),native_matrix_pass=int(hits.sum()),selected_action_judged=int(judged.sum()),selected_action_unknown=int((~judged).sum()),no_registered_success=int((fully&~y.any(axis=1)).sum()),mean_marginal_nll=float(-np.log(np.maximum(mass[admissible],1e-300)).mean()) if admissible.any() else None,predictions=[int(x) for x in a])
def train(args):
 out=pathlib.Path(args.output);out.mkdir(exist_ok=False)
 path=pathlib.Path(args.curriculum);assert SHA(path)==args.curriculum_sha256
 rows=load_rows(path);neo,W,b,A0=load_neo()
 F=np.stack([np.r_[neo.features(r['goal'],64),1.] for r in rows]);Y=np.array([[v is True for v in r['native']] for r in rows],bool);K=np.array([[v is not None for v in r['native']] for r in rows],bool)
 assert F.shape==(len(rows),65) and np.isfinite(F).all()
 split={k:np.array([i for i,r in enumerate(rows) if r['split']==k],int) for k in ('train','dev','test','negative')};assert all(len(split[k]) for k in ('train','dev','test'))
 base_scores=all_scores(F,W,b,A0)
 assert all(neo.dispatch({'kind':'math_proposal','goal':r['goal']})['tactic']==ACTIONS[int(np.argmax(base_scores[i]))] for i,r in enumerate(rows))
 # Evaluate baseline predictions but do not use sealed test labels for updates or selection.
 baseline_predictions=np.argmax(base_scores,axis=1)
 practice=split['train'][Y[split['train']].any(axis=1)&K[split['train']].all(axis=1)]
 assert len(practice)>0
 rng=np.random.default_rng(SEED);A=A0.copy();visits=np.zeros(len(rows),np.uint32);count=0;updates=0
 old_stat=stats(base_scores,Y,K,split['dev']);best_key=(old_stat['native_matrix_pass'],-(old_stat['mean_marginal_nll'] or 0.))
 best=A.copy();best_step=0;dev_log=[dict(exposures=0,**old_stat)]
 archive=out/'instances.bin.gz';digest=hashlib.sha256();train_hits=0;loss_sum=0;start=time.perf_counter();changes=0
 # Use zlib compression stream, fixed deterministic gzip mtime; no million-element in-memory list.
 with archive.open('wb') as raw:
  with gzip.GzipFile(filename='',fileobj=raw,mode='wb',compresslevel=5,mtime=0) as g:
   while count<TOTAL:
    n=min(BATCH,TOTAL-count)
    ix=rng.choice(practice,size=n,replace=True);f=F[ix];y=Y[ix]
    scores=all_scores(f,W,b,A);a=np.argmax(scores,axis=1);hits=y[np.arange(n),a];train_hits+=int(hits.sum())
    p=np.exp(scores-scores.max(1,keepdims=True));p/=p.sum(1,keepdims=True)
    mass=(p*y).sum(1,keepdims=True);assert (mass>0).all()
    loss_sum+=float(-np.log(mass).sum())
    # Gradient of -log total probability of any independently native-accepted action.
    d=p-(p*y)/mass
    grad=(d.T@f)/n+REG*(A-A0)
    nextA=A-LR*grad;changes+=int(not np.array_equal(nextA,A));A=nextA;updates+=1
    rec=np.empty(n,dtype=RECORD);rec['instance']=np.arange(count,count+n,dtype=np.uint64);rec['row']=ix;rec['action']=a;rec['native_pass']=hits;rec['score']=scores[np.arange(n),a]
    for j,k in enumerate(ix):visits[k]+=1;rec['attempt'][j]=visits[k]
    packed=rec.tobytes();g.write(packed);digest.update(packed);count+=n
    if count==TOTAL or count//100000>(count-n)//100000:
     stat=stats(all_scores(F,W,b,A),Y,K,split['dev']);key=(stat['native_matrix_pass'],-(stat['mean_marginal_nll'] or 0.))
     dev_log.append(dict(exposures=count,**stat))
     if key>best_key:best=A.copy();best_key=key;best_step=count
     print(json.dumps({'count':count,'updates':updates,'preupdate_accuracy':train_hits/count,'dev_native':stat['native_matrix_pass'],'dev_nll':stat['mean_marginal_nll']}),flush=True)
 elapsed=time.perf_counter()-start;assert count==TOTAL and visits.sum()==TOTAL and changes>0
 # Freeze selected candidate from dev only before reporting test accuracy.
 np.savez_compressed(out/'candidate-adapter.npz',adapter=best,final_adapter=A)
 csha=SHA(out/'candidate-adapter.npz')
 before=all_scores(F,W,b,A0);after=all_scores(F,W,b,best);final=all_scores(F,W,b,A)
 summary={k:{'baseline':stats(before,Y,K,v),'dev_selected':stats(after,Y,K,v),'final_after_1m':stats(final,Y,K,v)} for k,v in split.items()}
 # Strong simple controls are fixed from prior practice/dev, never chosen from heldout.
 train_action=int(np.argmax(Y[practice].sum(0)))
 dev_action=int(np.argmax(Y[split['dev']].sum(0)))
 for k,v in split.items():
  summary[k]['fixed_best_practice']={'action':ACTIONS[train_action],'matrix_pass':int(Y[v,train_action].sum()),'judged':int(K[v,train_action].sum())}
  summary[k]['fixed_best_dev']={'action':ACTIONS[dev_action],'matrix_pass':int(Y[v,dev_action].sum()),'judged':int(K[v,dev_action].sum())}
 neo.heads['math']['adapter']=best.tolist()
 assert all(neo.dispatch({'kind':'math_proposal','goal':r['goal']})['tactic']==ACTIONS[int(np.argmax(after[i]))] for i,r in enumerate(rows))
 holdout=[]
 for i in split['test']:
  b0,b1=int(np.argmax(before[i])),int(np.argmax(after[i]))
  holdout.append(dict(id=rows[i]['id'],goal=rows[i]['goal'],family=rows[i]['family'],baseline_action=ACTIONS[b0],candidate_action=ACTIONS[b1],baseline_matrix_pass=bool(Y[i,b0]) if K[i,b0] else None,candidate_matrix_pass=bool(Y[i,b1]) if K[i,b1] else None,native_receipt=rows[i]['native_receipt']))
 report=dict(author='Uncle Ted.',model_sha256=HEAD_SHA,runtime_sha256=RUNTIME_SHA,curriculum_sha256=args.curriculum_sha256,candidate_sha256=csha,scope='Actual cloud CPU training of isolated shared 7-action adapter on independently native-labeled repeated practice goals; no 1M distinct proof questions or native compilations; no promotion.',total_logical_exposures=count,actual_unique_train_goals=int((visits>0).sum()),repeated_exposures=count-int((visits>0).sum()),unique_goals=len(rows),device='cloud CPU / NumPy, 1 BLAS thread',negative_controls='Known rejected actions only; model still emits unverified proposal, never automatic proof claim',batch=BATCH,optimizer='SGD marginal multi-label native acceptance probability + L2 anchor',lr=LR,anchor_reg=REG,updates=updates,actual_nonidentical_updates=changes,selected_dev_exposure=best_step,changed_parameters=int(np.count_nonzero(best!=A0)),changed_parameters_final=int(np.count_nonzero(A!=A0)),seconds=elapsed,exposures_per_second=count/elapsed,preupdate_native_matrix_accuracy=train_hits/count,preupdate_marginal_nll=loss_sum/count,summary=summary,dev_log=dev_log,holdout=holdout,archive=dict(file=archive.name,byte_count=archive.stat().st_size,sha256=SHA(archive),raw_sha256=digest.hexdigest(),record_dtype=RECORD.descr,records=TOTAL,visits={r['id']:int(visits[i]) for i,r in enumerate(rows)},native_pass_meaning='selected action accepted by precomputed independent native matrix for that exact fixed goal; no fresh native compile per exposure'))
 (out/'report.json').write_text(json.dumps(report,indent=2));print(json.dumps({k:v for k,v in report.items() if k not in ('dev_log','holdout','archive','summary')},indent=2));print('SUMMARY',json.dumps(summary))
 # Independent archive replay: count IDs, monotonic per-goal repeat count, exact recorded matrix label.
 seen=np.zeros(len(rows),np.uint32);n=0;rawsha=hashlib.sha256();hit=0
 with gzip.open(archive,'rb') as g:
  while chunk:=g.read(RECORD.itemsize*BATCH):
   assert len(chunk)%RECORD.itemsize==0;rawsha.update(chunk);a=np.frombuffer(chunk,dtype=RECORD);assert np.array_equal(a['instance'],np.arange(n,n+len(a),dtype=np.uint64));assert np.isin(a['row'],practice).all();assert (a['action']<7).all();assert np.array_equal(a['native_pass'],Y[a['row'],a['action']]);assert np.isfinite(a['score']).all()
   for row,attempt in zip(a['row'],a['attempt']):seen[row]+=1;assert seen[row]==attempt
   hit+=int(a['native_pass'].sum());n+=len(a)
 assert n==TOTAL and rawsha.hexdigest()==digest.hexdigest() and np.array_equal(seen,visits) and hit==train_hits
 (out/'archive-audit.json').write_text(json.dumps({'records':n,'native_labels_match_exact_matrix':True,'ids_distinct_contiguous':True,'per_goal_repeat_sequence':True,'raw_sha256':rawsha.hexdigest(),'gzip_sha256':SHA(archive),'no_test_or_dev_exposure':True,'model_input_is_goal_only':True},indent=2))
 print('ARCHIVE REPLAY PASS',n,flush=True)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--curriculum',required=True);p.add_argument('--curriculum-sha256',required=True);p.add_argument('--output',required=True);train(p.parse_args())
