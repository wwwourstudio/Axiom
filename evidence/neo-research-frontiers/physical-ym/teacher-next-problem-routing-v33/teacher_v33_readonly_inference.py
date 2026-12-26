import pathlib, json, hashlib, io, base64, numpy as np
p=pathlib.Path(".")
H=lambda b:hashlib.sha256(b).hexdigest()
r=lambda n:(p/n).read_bytes()
j=lambda n:json.loads(r(n))
reg=j("retained-source-capture-problem-registry.json")
prior=j("crossing-cycle-response-problem-registry.json")
prev=j("published-v32.json")
aft=j("after_state.json")
old=j("old_state.json")
teacher=base64.b64decode(r("teacher.npz.b64"))
worker=base64.b64decode(r("worker.npz.b64"))
assert H(teacher)==reg["teacher_checkpoint_sha256"]
assert H(worker)==reg["learner_checkpoint_sha256"]==aft["after_checkpoint_file_sha256"]
assert H(r("old_state.json"))==aft["decision_file_sha256"]
assert H(np.load(io.BytesIO(worker),allow_pickle=False)["weights"].tobytes())==aft["after_worker_weight_sha256"]
assert H(r("acceptance-pilot.lean"))==j("native-grades.json")["source_sha256"]
lookup={x["name"].split(".")[-1]:x for x in j("native-grades.json")["rows"]}
assert len(lookup)==144
flags=[float(lookup[f"pilot_cal_{i}_act_{a}"]["pass"]) for i,a in enumerate(aft["after_top1"])]
assert flags==aft["after_native_flags"]==prev["actual_native_acceptance_flags"]
assert all(set(lookup[f"pilot_cal_{i}_act_{a}"]["axioms"])<={"propext","Classical.choice","Quot.sound"} for i,a in enumerate(aft["after_top1"]) if flags[i])
# Immutable measured state was reconstructed and independently checked in v32 exact replay.
state=np.array(aft["after_state"])
assert state.tolist()==prev["measured_state"]
assert state[:6].tolist()==flags
assert {x["id"]:x["eligible_course_ids"] for x in reg["problems"]}=={x["id"]:x["eligible_course_ids"] for x in prior["problems"]}
assert {x["id"]:x["statement"] for x in reg["problems"] if x["id"]!="R-FORCE-AT"}=={x["id"]:x["statement"] for x in prior["problems"] if x["id"]!="R-FORCE-AT"}
cp=np.load(io.BytesIO(teacher),allow_pickle=False)
assert sum(cp[k].size for k in ["E","eb","P","pb","D","db","emaE","emaeb"])==1242
enc=np.tanh(((state-cp["state_center"])/cp["state_scale"])@cp["E"]+cp["eb"])
lat=np.tanh(np.c_[np.tile(enc,(18,1)),np.eye(18)]@cp["P"]+cp["pb"])
pr=1/(1+np.exp(-np.clip(lat@cp["D"]+cp["db"],-30,30)));sc=pr.mean(1)
ref=np.zeros_like(pr)
names={}
for row in prev["all_course_scores"]:
 ref[row["course_id"]]=row["predicted_per_calibration_acceptance"];names[row["course_id"]]=row["family"]
assert np.array_equal(pr,ref)
ranked=[]
for row in reg["problems"]:
 ids=row["eligible_course_ids"]
 ranked.append({"problem_id":row["id"],"problem_statement":row["statement"],"score":float(max(sc[i] for i in ids)),"proxy_course_scores":[{"id":i,"family":names[i],"predicted_mean_native_acceptance":float(sc[i])} for i in ids]})
ranked.sort(key=lambda x:(-x["score"],x["problem_id"]))
selected=ranked[0]
out={"teacher_checkpoint_sha256":H(teacher),"learner_checkpoint_sha256":H(worker),"learner_raw_weights_sha256":aft["after_worker_weight_sha256"],"registry_sha256":H(r("retained-source-capture-problem-registry.json")),"registry_frozen_commit":"99050d6c4c71756c5e687eb004cda600e78e33d7","measured_state":state.tolist(),"actual_native_acceptance_flags":flags,"actual_native_fraction":float(np.mean(flags)),"all_course_scores":[{"course_id":int(i),"family":names[i],"predicted_mean_native_acceptance":float(sc[i]),"predicted_per_calibration_acceptance":pr[i].tolist()} for i in np.argsort(-sc,kind="stable")],"ranked_open_problems":ranked,"machine_directive":{"problem_id":selected["problem_id"],"problem_statement":selected["problem_statement"],"scope":"Independently choose and test any rigorous method for this exact open problem. Return proof, exact obstruction, or explicitly unresolved result; preserve true physical Wilson law, physical time, gauge quotient, normalization, and assumptions. No proof tactic, intermediate lemma or answer prescribed. No mass-gap claim without independent verification."},"max_abs_prediction_change_vs_previous":float(np.max(np.abs(pr-ref))),"learner_state_changed":False,"negative_predicted_proxy_gain":float(selected["score"]-np.mean(flags)),"score_scope":"Exact saved teacher finite inference on unchanged independently verified measured state; fixed native acceptance proxy, not physical proof probability. Owner permits highest compatible problem despite negative proxy.","replay_scope":"Read-only finite inference; original preregistered full audit restoration rejected before execution, no training. Measured state reused from exact prior independently verified 77d5a78f v32 replay, cross-checked against archived six native grade flags and raw checkpoint hashes, all108 model predictions equal. Did not reconstruct native feature vectors or rehash absent native log/manifest this turn."}
print(json.dumps(out,indent=2,allow_nan=False))
