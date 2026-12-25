"""Actual frozen teacher next-PROBLEM routing, owner revised decision rule."""
import pathlib,json,hashlib,numpy as np
from finalize_acceptance import P,parse_grade,learner_state,names
H=lambda b:hashlib.sha256(b).hexdigest()
raw=(P/'successor-problem-registry.json').read_bytes();reg=json.loads(raw)
before=(P/'teacher-next-native-worker.npz').read_bytes();assert H(before)==reg['learner_checkpoint_sha256']
model=(P/'native-acceptance-teacher-candidate.npz').read_bytes();assert H(model)==reg['teacher_checkpoint_sha256']
state_ref=json.loads((P/'teacher-next-native-result.json').read_text());decision=json.loads((P/'teacher-next-decision.json').read_text())
w=np.load(P/'teacher-next-native-worker.npz',allow_pickle=False)['weights'];assert H(w.tobytes())==state_ref['after_worker_weight_sha256']
_,lookup=parse_grade(P/'native-grades.json');history=np.zeros(18)
for a in decision['warmup_action_ids']+[decision['source_trial_last_action'],state_ref['selected_global_native_course']]:history[a]+=1
state,top,flags=learner_state(w,'strong_saved_million',history,lookup)
assert state.tolist()==state_ref['after_state'] and flags==state_ref['after_native_flags'] and top==state_ref['after_top1']
cp=np.load(P/'native-acceptance-teacher-candidate.npz',allow_pickle=False)
z=np.tanh(((state-cp['state_center'])/cp['state_scale'])@cp['E']+cp['eb'])
latent=np.tanh(np.c_[np.tile(z,(18,1)),np.eye(18)]@cp['P']+cp['pb'])
pr=1/(1+np.exp(-np.clip(latent@cp['D']+cp['db'],-30,30)));scores=pr.mean(1)
available=[]
for p in reg['problems']:
    v=float(max(scores[i] for i in p['eligible_course_ids']))
    available.append({'problem_id':p['id'],'problem_statement':p['statement'],'score':v,'proxy_course_scores':[{'id':i,'family':names[i],'predicted_mean_native_acceptance':float(scores[i])} for i in p['eligible_course_ids']]})
ranked=sorted(available,key=lambda x:(-x['score'],x['problem_id']));selected=ranked[0]
directive={'problem_id':selected['problem_id'],'problem_statement':selected['problem_statement'],'scope':'Independently choose and test any rigorous method for this exact open problem. Return proof, obstruction, or explicitly unresolved result; preserve true physical Wilson law, time, gauge quotient, and assumptions. No proof tactic, intermediate lemma or answer prescribed. No mass-gap claim without independent verification.'}
out={'teacher_checkpoint_sha256':H(model),'learner_checkpoint_sha256':H(before),'learner_raw_weights_sha256':H(w.tobytes()),'registry_sha256':H(raw),'registry_frozen_commit':'1920e09c41f9a0425ae562609f8c500d43b65fb1','measured_state':state.tolist(),'actual_native_acceptance_flags':flags,'actual_native_fraction':float(np.mean(flags)),'all_course_scores':[{'course_id':int(i),'family':names[i],'predicted_mean_native_acceptance':float(scores[i]),'predicted_per_calibration_acceptance':pr[i].tolist()} for i in np.argsort(-scores,kind='stable')],'ranked_open_problems':ranked,'machine_directive':directive,'score_scope':'conditional curriculum next native acceptance proxy, not probability of physical theorem proof; owner selected max-score problem even with negative expected native gain. No post-inference tactic assignment.'}
(P/'teacher-successor-problem-decision.json').write_text(json.dumps(out,indent=2,allow_nan=False)+'\n')
print(json.dumps({'machine_directive':directive,'problem_ranking':ranked,'current_native_fraction':float(np.mean(flags)),'learner_checkpoint_sha256':H(before),'teacher_checkpoint_sha256':H(model),'registry_frozen_commit':'1920e09c41f9a0425ae562609f8c500d43b65fb1','registry_sha256':H(raw)},indent=2))
