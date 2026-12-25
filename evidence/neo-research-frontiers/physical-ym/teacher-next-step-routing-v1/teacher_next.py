"""Frozen next-step inference test. Author: Uncle Ted. No retraining."""
import json,pathlib,hashlib
import numpy as np
from finalize_acceptance import P,BASE,WEAK,parse_grade,learner_state,update,names
H=lambda b:hashlib.sha256(b).hexdigest()
raw=(P/'teacher-next-registry.json').read_bytes();reg=json.loads(raw)
source=P/'native-acceptance-teacher-candidate.npz'
assert H(source.read_bytes())==reg['checkpoint_sha256']
tracefile=P/'native-acceptance-teacher-readout.json';assert H(tracefile.read_bytes())=='bc17da324ce732ce24c1116d338150cc1d4b474e410fafe4dea7a216f0b065f5'
trace=json.loads(tracefile.read_text());trial=trace['experimental_machine_trials'][-1];assert trial['kind']=='strong_saved_million';choice=trial['two_experimental_directives'][-1]
grade,lookup=parse_grade(P/'native-grades.json')
w=BASE.copy();history=np.zeros(18)
warm=np.random.default_rng(trial['seed']).permutation(18)[:6].tolist()
for a in warm:w=update(w,a);history[a]+=1
w=update(w,choice['action']);history[choice['action']]+=1
assert H(w.tobytes())==choice['worker_sha_after']
state,top,accepted=learner_state(w,trial['kind'],history,lookup)
assert accepted==choice['actual_native_acceptance_after'] and top==choice['top1_after']
cp=np.load(source,allow_pickle=False)
S=(state-cp['state_center'])/cp['state_scale'];Z=np.tanh(S@cp['E']+cp['eb']);inp=np.c_[np.tile(Z,(18,1)),np.eye(18)]
pred_lat=np.tanh(inp@cp['P']+cp['pb']);pred=1/(1+np.exp(-np.clip(pred_lat@cp['D']+cp['db'],-30,30)))
values=pred.mean(1);registry={x['course']:x for x in reg['eligible']};assert all(names[i]==r['family'] for i,r in registry.items())
current=float(np.mean(accepted));rank=sorted(registry,key=lambda i:(-values[i],i));selected=rank[0];gain=float(values[selected]-current)
decision='dispatch_exploratory_proxy' if gain>0 else 'abstain_no_predicted_native_acceptance_gain'
result={'teacher_checkpoint_sha256':H(source.read_bytes()),'registry_sha256':H(raw),'registry_frozen_commit':'4f3b22b0709e5d35d8f6260a5d2f0a53d1e81907','learner_weights_sha256':H(w.tobytes()),'measured_state':state.tolist(),'source_trial_seed':trial['seed'],'source_trial_last_action':choice['action'],'warmup_action_ids':warm,'native_current_acceptance_flags':accepted,'native_current_top_action_ids':top,'native_current_fraction':current,'all_ranked_courses':[{'course_id':int(i),'family':names[i],'eligible_physical_proxy':int(i) in registry,'predicted_per_calibration_acceptance':pred[i].tolist(),'predicted_mean_next_acceptance':float(values[i])} for i in np.argsort(-values,kind='stable')],'eligible_ranking':[{'course_id':i,'family':names[i],'score':float(values[i])} for i in rank],'decision':decision,'selected_course':selected,'predicted_native_gain':gain,'selected_physical_registry_entry':registry[selected] if gain>0 else None,'scope':'Actual frozen experimental conditional next-acceptance teacher inference on latest measured native-calibrated learner branch. Human-frozen semantic physical compatibility map only; no actual physical chance or proof ability predicted. No native or physical check performed by this inference.'}
(P/'teacher-next-decision.json').write_text(json.dumps(result,indent=2,allow_nan=False)+'\n')
print(json.dumps(result,indent=2,allow_nan=False))
