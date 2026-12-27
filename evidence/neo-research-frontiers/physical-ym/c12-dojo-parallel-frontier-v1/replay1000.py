# Author: Uncle Ted. Actual shared frozen Neo batch scoring; no new proof attempts or training.
import hashlib,importlib.util,json,pathlib,gzip,time,os
os.environ['OPENBLAS_NUM_THREADS']='1';os.environ['OMP_NUM_THREADS']='1'
import numpy as np
p=pathlib.Path(__file__).resolve().parent
H=lambda x:hashlib.sha256(x.read_bytes()).hexdigest()
rp=p/'chip-gpu-receipt.json';gp=p/'YangMillsDependencies.json';hp=p.parent/'neo-million-v2'/'heads.json';rt=p.parent/'neo-million-v2'/'neo_runtime.py'
assert H(rp)=='f2ab2adf847601b2d99253f5a0d5aeee4dd3b679c7465810af1c98bf3e4c36c8'
assert H(gp)=='f5c868f5f9f374a1af928befb5d911ce8014d9ae1dc6595037ce214130e973c9'
assert H(hp)=='d6d49848c573438edfbc6aaf28c2e3c6011b17ad170bfb3416c423596ee7c299'
assert H(rt)=='9aae69118804c7e2abf73c41befbd09232214cf7747491fd17bcfb4e83611a2f'
cp=p/'dojo-checkpoint.json';assert H(cp)=='e41967be1b56e4b49a298c023a86502174ad0841cbad31f9a291862d51181f0a'
rec=json.loads(rp.read_text());ledger=json.loads(gp.read_text());heads=json.loads(hp.read_text());modspec=importlib.util.spec_from_file_location('neo',rt);m=importlib.util.module_from_spec(modspec);modspec.loader.exec_module(m);neo=m.Neo.__new__(m.Neo);neo.heads=heads
# Two accepted isolated native leaves are removed from active capacity; canonical main merge is pending.
accepted={'transferStep_aestronglyMeasurable','transferStep_bound_integrable'}
remaining=[x for x in rec['actualNeoProposals'] if x['id'] not in accepted];assert len(remaining)==3
actions=heads['math']['base']['actions'];W=np.asarray(heads['math']['base']['weights']['w']);b=np.asarray(heads['math']['base']['weights']['b']);A=np.asarray(heads['math']['adapter'])
features=np.stack([neo.features(x['goal'],64) for x in remaining]);X=np.repeat(features,1000,axis=0);assert X.shape==(3000,64)
t=time.perf_counter();scores=X@W.T+b+np.c_[X,np.ones(3000)]@A.T;elapsed=time.perf_counter()-t
pred=scores.argmax(1);assert scores.shape==(3000,7);assert (pred==actions.index('grind')).all()
error=0.;goals=[]
for i,q in enumerate(remaining):
 rows=scores[i*1000:(i+1)*1000];assert np.array_equal(rows,np.repeat(rows[:1],1000,axis=0))
 reference=dict(q['rankedSavedActions']);error=max(error,max(abs(float(rows[0,j])-reference[a]) for j,a in enumerate(actions)));assert neo.dispatch({'kind':'math_proposal','goal':q['goal']})['tactic']=='grind'
 order=np.argsort(-rows[0],kind='stable');goals.append(dict(id=q['id'],goal=q['goal'],premises=q['deterministicVerifiedPremises'],scores={a:float(rows[0,j]) for j,a in enumerate(actions)},ranked=[actions[j] for j in order],identical_slots=1000,distinct_ranked_action_strings=7))
assert error<1e-12
# Exact backwards FIN closure, aliases C03/C04 already represented; 5 additional continuum parents.
by={n['id']:n for n in ledger['finiteSU2NativeBinding']['nodes']};seen=set()
def visit(id):
 if id in seen:return
 seen.add(id)
 for d in by[id]['deps']:visit(d)
visit('FIN-C03');visit('FIN-C04');blocked=[n for n in sorted(seen) if by[n]['status']!='native_verified']+['C08','C09','C10','C11','C12'];assert len(blocked)==15
# One record per reserved slot. Scored repeated goal/action features are exact but not unique proof attempts.
records=[];count=0
for id in blocked:
 for j in range(1000):
  records.append(dict(instance_id=f'{id}#{j:04}',node=id,actual_scored=False,state='blocked_no_typed_goal' if id in ['FIN-C03.RP05','FIN-C03.RP08'] else 'blocked_unproved_prerequisite',proof_attempt=False,unique_proof_candidate=False))
for i,q in enumerate(goals):
 for j in range(1000):
  order=q['ranked'];r=dict(instance_id=f'{q["id"]}#{j:04}',node=q['id'],actual_scored=True,score_row=i*1000+j,model_proposal='grind',state='candidate_already_in_registered_bruteforce_queue' if j<7 else 'duplicate_same_exact_goal_features_and_ranking',requested_raw_tactic=order[j] if j<7 else 'grind',proof_attempt=False,unique_raw_goal_action_candidate=j<7)
  records.append(r)
assert len(records)==18000 and len({x['instance_id'] for x in records})==len(records)
with (p/'instances-1000.jsonl.gz').open('wb') as raw:
 with gzip.GzipFile(filename='',fileobj=raw,mode='wb',compresslevel=9,mtime=0) as g:
  for r in records:g.write((json.dumps(r,ensure_ascii=False,separators=(',',':'))+'\n').encode())
np.savez_compressed(p/'all-scores-1000.npz',scores=scores,feature_rows=X,predicted=pred)
report=dict(author='Uncle Ted.',scope='Actual vectorized NumPy score calculation on 3 remaining typed goals from original frozen local GPU receipt; identical goal inputs, not 3000 different proof strategies; no native runs here, original root unchanged. Accepted two retired from logical active capacity only pending canonical integration.',accepted_isolated_native_not_yet_integrated=sorted(accepted),remaining_goals=goals,blocked_node_ids=blocked,capacity_slots=len(records),actual_score_rows=3000,actual_score_values=21000,unique_feature_vectors=len(np.unique(X,axis=0)),raw_unique_goal_action_pairs=21,duplicate_raw_slots=2979,blocked_unscored_slots=15000,actual_native_compiles=0,elapsed_model_seconds=elapsed,cpu_gpu_archived_score_max_abs_difference=error,all_1000_scores_identical_within_each_goal=True,archive=dict(path='instances-1000.jsonl.gz',sha256=H(p/'instances-1000.jsonl.gz'),bytes=(p/'instances-1000.jsonl.gz').stat().st_size),score_array_sha256=H(p/'all-scores-1000.npz'),goal_receipt_sha256=H(rp),heads_sha256=H(hp),root_graph_sha256=H(gp),budget='1000 logical slots per node, unspent if blocked/redundant; no multiplication into one million proof attempts')
(p/'report-1000.json').write_text(json.dumps(report,indent=2,ensure_ascii=False));print(json.dumps({k:v for k,v in report.items() if k!='remaining_goals'},indent=2))
