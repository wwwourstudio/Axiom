"""Execute globally selected native course after physical proxy abstention, frozen teacher only."""
import json,pathlib,hashlib
import numpy as np
from finalize_acceptance import P,BASE,parse_grade,learner_state,update,names
H=lambda b:hashlib.sha256(b).hexdigest()
decision=json.loads((P/'teacher-next-decision.json').read_text())
assert decision['decision']=='abstain_no_predicted_native_acceptance_gain'
assert decision['teacher_checkpoint_sha256']==H((P/'native-acceptance-teacher-candidate.npz').read_bytes())
trace=json.loads((P/'native-acceptance-teacher-readout.json').read_text());trial=trace['experimental_machine_trials'][-1];prev=trial['two_experimental_directives'][-1]
w=BASE.copy();history=np.zeros(18)
for a in decision['warmup_action_ids']:w=update(w,a);history[a]+=1
w=update(w,prev['action']);history[prev['action']]+=1
assert H(w.tobytes())==decision['learner_weights_sha256']
_,lookup=parse_grade(P/'native-grades.json');state,top,accept=learner_state(w,trial['kind'],history,lookup)
assert state.tolist()==decision['measured_state']
# Here action choice is the actual global top score, independent of physical mapping.
rank=decision['all_ranked_courses'];selected=rank[0]['course_id'];assert selected==int(max(rank,key=lambda x:x['predicted_mean_next_acceptance'])['course_id'])
assert rank[0]['predicted_mean_next_acceptance']>float(np.mean(accept))
assert all(lookup[f'pilot_practice_{selected}_{i}']['pass'] for i in [0,1])
afterW=update(w,selected);history[selected]+=1;afterState,afterTop,afterAccept=learner_state(afterW,trial['kind'],history,lookup)
np.savez(P/'teacher-next-native-worker.npz',weights=afterW)
out={'teacher_checkpoint_sha256':decision['teacher_checkpoint_sha256'],'decision_file_sha256':H((P/'teacher-next-decision.json').read_bytes()),'selected_global_native_course':selected,'family':names[selected],'predicted_mean_next_acceptance':rank[0]['predicted_mean_next_acceptance'],'before_native_flags':accept,'after_native_flags':afterAccept,'before_top1':top,'after_top1':afterTop,'after_state':afterState.tolist(),'before_worker_weight_sha256':H(w.tobytes()),'after_worker_weight_sha256':H(afterW.tobytes()),'after_checkpoint_file_sha256':H((P/'teacher-next-native-worker.npz').read_bytes()),'practice_native_ids':[f'pilot_practice_{selected}_{i}' for i in [0,1]],'actual_sgd_updates':6,'scope':'Separate experimentally selected native conditional curriculum; actual learner SGD updates and exact prior independent native proof pair checks. No fresh proof invocation or physical research assignment; original teacher unchanged and no promotion.'}
(P/'teacher-next-native-result.json').write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps(out,indent=2))
