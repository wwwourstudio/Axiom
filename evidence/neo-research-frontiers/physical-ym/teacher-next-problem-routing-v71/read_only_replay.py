"""Read-only actual saved teacher finite inference on exact archived measured state. Author: Uncle Ted.
Input JSON on stdin: exact current registry/after-state document strings and saved teacher npz.base64; prior registry/prior decision exact comparison fields projected from immutable archived documents to fit OS argument-length limit (unused prior narrative omitted).
No training, file writes, archived training source or native feature reconstruction.
"""
import sys,json,io,base64,hashlib,numpy as np
data=json.load(sys.stdin)
H=lambda b:hashlib.sha256(b).hexdigest()
reg=json.loads(data["registry"]);prior=json.loads(data["prior_registry"])
prev=json.loads(data["prior_decision"]);aft=json.loads(data["after_state"])
teacher=base64.b64decode(data["teacher_b64"])
assert H(teacher)==reg["teacher_checkpoint_sha256"]==prev["teacher_checkpoint_sha256"]
assert reg["learner_checkpoint_sha256"]==aft["after_checkpoint_file_sha256"]==prev["learner_checkpoint_sha256"]
assert aft["after_worker_weight_sha256"]==prev["learner_raw_weights_sha256"]
state=np.array(aft["after_state"])
flags=aft["after_native_flags"]
assert state.tolist()==prev["measured_state"] and state[:6].tolist()==flags==prev["actual_native_acceptance_flags"]
assert flags==[0.,0.,1.,0.,0.,1.]
assert {x["id"]:x["eligible_course_ids"] for x in reg["problems"]}=={x["id"]:x["eligible_course_ids"] for x in prior["problems"]}
assert {x["id"]:x["statement"] for x in reg["problems"] if x["id"]!="R-FORCE-AT"}=={x["id"]:x["statement"] for x in prior["problems"] if x["id"]!="R-FORCE-AT"}
cp=np.load(io.BytesIO(teacher),allow_pickle=False)
assert sum(cp[k].size for k in ["E","eb","P","pb","D","db","emaE","emaeb"])==1242
enc=np.tanh(((state-cp["state_center"])/cp["state_scale"])@cp["E"]+cp["eb"])
lat=np.tanh(np.c_[np.tile(enc,(18,1)),np.eye(18)]@cp["P"]+cp["pb"])
pr=1/(1+np.exp(-np.clip(lat@cp["D"]+cp["db"],-30,30)));sc=pr.mean(1)
ref=np.zeros_like(pr);names={}
for row in prev["all_course_scores"]:
 ref[row["course_id"]]=row["predicted_per_calibration_acceptance"];names[row["course_id"]]=row["family"]
assert np.array_equal(pr,ref)
ranked=[]
for row in reg["problems"]:
 ids=row["eligible_course_ids"]
 ranked.append({"problem_id":row["id"],"problem_statement":row["statement"],"score":float(max(sc[i] for i in ids)),"proxy_course_scores":[{"id":i,"family":names[i],"predicted_mean_native_acceptance":float(sc[i])} for i in ids]})
ranked.sort(key=lambda x:(-x["score"],x["problem_id"]))
selected=ranked[0]
out={"teacher_checkpoint_sha256":H(teacher),"learner_checkpoint_sha256":aft["after_checkpoint_file_sha256"],"learner_raw_weights_sha256":aft["after_worker_weight_sha256"],"registry_sha256":H(data["registry"].encode()),"registry_frozen_commit":sys.argv[1],"measured_state":state.tolist(),"actual_native_acceptance_flags":flags,"actual_native_fraction":float(np.mean(flags)),"all_course_scores":[{"course_id":int(i),"family":names[i],"predicted_mean_native_acceptance":float(sc[i]),"predicted_per_calibration_acceptance":pr[i].tolist()} for i in np.argsort(-sc,kind="stable")],"ranked_open_problems":ranked,"machine_directive":{"problem_id":selected["problem_id"],"problem_statement":selected["problem_statement"],"scope":"Independently choose and test any rigorous method for this exact open problem. Return proof, exact obstruction, or explicitly unresolved result; preserve true physical Wilson law, physical time, gauge quotient, normalization, and assumptions. No proof tactic, intermediate lemma or answer prescribed. No mass-gap claim without independent verification."},"max_abs_prediction_change_vs_previous":float(np.max(np.abs(pr-ref))),"learner_state_changed":False,"negative_predicted_proxy_gain":float(selected["score"]-np.mean(flags)),"score_scope":"Exact saved teacher finite inference on unchanged independently verified measured state; fixed native acceptance proxy, not physical proof probability. Owner permits highest compatible problem despite negative proxy.","replay_scope":"Read-only in-memory inference using archived immutable teacher checkpoint and measured state from independently verified v32–v35, primary v36–v70 replay cross-checked. Teacher hash verified; worker checkpoint hashes and native flags carried from prior verified state and cross-checked against immutable prior decision, not reexecuted or rehashed this turn. No archived training source, native reconstruction or file writes."}
print(json.dumps(out,indent=2,allow_nan=False))
