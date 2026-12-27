# Author: Uncle Ted. Exact independent numerical replay of stored training updates; not another training run.
import argparse,gzip,hashlib,json,pathlib
import run as r
import numpy as np
p=argparse.ArgumentParser();p.add_argument('curriculum');p.add_argument('directory');a=p.parse_args()
cp=pathlib.Path(a.curriculum);d=pathlib.Path(a.directory);rep=json.loads((d/'report.json').read_text())
assert r.SHA(cp)==rep['curriculum_sha256']
rows=r.load_rows(cp);neo,W,b,A0=r.load_neo();F=np.stack([np.r_[neo.features(x['goal'],64),1] for x in rows]);Y=np.array([[v is True for v in x['native']] for x in rows],bool);K=np.array([[v is not None for v in x['native']] for x in rows],bool)
practice=np.array([i for i,x in enumerate(rows) if x['split']=='train' and K[i].all() and Y[i].any()],int);dev=np.array([i for i,x in enumerate(rows) if x['split']=='dev'],int)
rng=np.random.default_rng(r.SEED);cur=A0.copy();best=A0.copy();stat=r.stats(r.all_scores(F,W,b,cur),Y,K,dev);key=(stat['native_matrix_pass'],-stat['mean_marginal_nll']);selected=0;seen=0;updates=0;maxerr=0.
with gzip.open(d/'instances.bin.gz','rb') as f:
 while raw:=f.read(r.BATCH*r.RECORD.itemsize):
  rec=np.frombuffer(raw,dtype=r.RECORD);n=len(rec);ix=rng.choice(practice,size=n,replace=True);assert np.array_equal(ix,rec['row'])
  features=F[ix];valid=Y[ix]
  # Independent expression uses the exact archived model base and adapter; no cached proposals.
  scores=features[:,:64]@W.T+b+features@cur.T;rank=np.argmax(scores,axis=1);oldscore=scores[np.arange(n),rank]
  assert np.array_equal(rank,rec['action']);assert np.array_equal(valid[np.arange(n),rank],rec['native_pass']);maxerr=max(maxerr,float(np.max(np.abs(oldscore-rec['score']))));assert np.array_equal(oldscore,rec['score'])
  p=np.exp(scores-scores.max(1,keepdims=True));p/=p.sum(1,keepdims=True);mass=np.sum(p*valid,axis=1,keepdims=True)
  cur=cur-r.LR*((p-(p*valid)/mass).T@features/n+r.REG*(cur-A0));updates+=1;seen+=n
  if seen==r.TOTAL or seen//100000>(seen-n)//100000:
   s=r.stats(r.all_scores(F,W,b,cur),Y,K,dev);new=(s['native_matrix_pass'],-s['mean_marginal_nll'])
   if new>key:best=cur.copy();key=new;selected=seen
candidate=np.load(d/'candidate-adapter.npz');assert np.array_equal(cur,candidate['final_adapter']);assert np.array_equal(best,candidate['adapter']);assert selected==rep['selected_dev_exposure'];assert seen==r.TOTAL and updates==rep['updates']
receipt=dict(exact_instances_replayed=seen,exact_preupdate_action_and_scores=True,score_max_abs_difference=maxerr,rng_schedule_identical=True,all_updates=updates,final_adapter_bit_identical=True,dev_selected_adapter_bit_identical=True,selected_dev_exposure=selected,scope='Independent exact numerical replay of original archived training computation, no additional unique goals/native proofs, no candidate promotion.')
(d/'numerical-audit.json').write_text(json.dumps(receipt,indent=2));print(json.dumps(receipt))
