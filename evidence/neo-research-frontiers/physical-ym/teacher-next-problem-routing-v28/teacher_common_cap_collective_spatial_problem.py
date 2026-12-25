"""Frozen 1242-scalar teacher next PROBLEM replay, no training. Author: Uncle Ted.
Run with isolated previously audited inputs and frozen registry commit:
OPENBLAS_NUM_THREADS=1 python3 -B teacher_common_cap_collective_spatial_problem.py <frozen-registry-commit>
Only definitions from archived training source are AST-selected; never execute training.
"""
import ast,base64,hashlib,io,json,pathlib,math,re,gzip,sys,numpy as np
p=pathlib.Path("."); H=lambda b:hashlib.sha256(b).hexdigest()
load=lambda f:json.loads((p/f).read_text())
raw=lambda f:base64.b64decode((p/f).read_bytes())
learn=raw("worker.npz.b64"); teach=raw("teacher.npz.b64")
rb=(p/"common-cap-collective-spatial-problem-registry.json").read_bytes(); reg=json.loads(rb)
old=load("old_state.json"); aft=load("after_state.json"); before=load("published-v27.json")
prior=load("collective-marked-endpoint-problem-registry.json")
assert H(learn)==reg["learner_checkpoint_sha256"]==aft["after_checkpoint_file_sha256"]
assert H(teach)==reg["teacher_checkpoint_sha256"]
assert H((p/"old_state.json").read_bytes())==aft["decision_file_sha256"]
w=np.load(io.BytesIO(learn),allow_pickle=False)["weights"]
assert H(w.tobytes())==aft["after_worker_weight_sha256"]
cp=np.load(io.BytesIO(teach),allow_pickle=False)
assert sum(cp[k].size for k in ["E","eb","P","pb","D","db","emaE","emaeb"])==1242
mapping={x["id"]:x["eligible_course_ids"] for x in reg["problems"]}
assert mapping=={x["id"]:x["eligible_course_ids"] for x in prior["problems"]}
assert {x["id"]:x["statement"] for x in reg["problems"] if x["id"]!="R-FORCE-AT"}=={x["id"]:x["statement"] for x in prior["problems"] if x["id"]!="R-FORCE-AT"}
ns={"np":np,"math":math,"re":re}
tree=ast.parse((p/"million.py").read_text())
nodes=[x for x in tree.body if isinstance(x,ast.FunctionDef) and x.name in {"goal","oldfeat","abstract","feat"} or isinstance(x,ast.Assign) and any(isinstance(t,ast.Name) and t.id=="names" for t in x.targets)]
exec(compile(ast.Module(body=nodes,type_ignores=[]),"pinned-finite-definitions","exec"),ns)
pn={"env":{"goal":ns["goal"]},"re":re}
tree=ast.parse((p/"prepare.py").read_text())
nodes=[x for x in tree.body if isinstance(x,ast.FunctionDef) and x.name=="make" or isinstance(x,ast.Assign) and any(isinstance(t,ast.Name) and t.id in {"BOUND","SEM","CAL_IDS"} for t in x.targets)]
exec(compile(ast.Module(body=nodes,type_ignores=[]),"pinned-calibration-definitions","exec"),pn)
cal=[pn["make"](i,0,"calibration") for i in pn["CAL_IDS"]]
CX=np.array([ns["feat"](t["statement"],t["n"]) for t in cal])
native=load("native-grades.json"); manifest=json.loads(gzip.decompress(raw("manifest.gz.b64")))
assert native["source_sha256"]==manifest["source_sha256"]==H((p/"acceptance-pilot.lean").read_bytes())
assert native["log_sha256"]==H((p/"native.log").read_bytes())
lookup={r["name"].split(".")[-1]:r for r in native["rows"]}
assert len(lookup)==144 and set(lookup)=={r["name"] for r in manifest["manifest"]}
z=CX@w; rr=np.argsort(-z,axis=1,kind="stable"); top=rr[:,0].tolist()
flags=[float(lookup[f"pilot_cal_{i}_act_{a}"]["pass"]) for i,a in enumerate(top)]
assert top==aft["after_top1"] and flags==aft["after_native_flags"]==before["actual_native_acceptance_flags"]
assert all(set(lookup[f"pilot_cal_{i}_act_{a}"]["axioms"])<={"propext","Classical.choice","Quot.sound"} for i,a in enumerate(top) if flags[i])
history=np.zeros(18)
for i in old["warmup_action_ids"]+[old["source_trial_last_action"],aft["selected_global_native_course"]]:history[i]+=1
margin=np.tanh(z[np.arange(len(top)),rr[:,0]]-z[np.arange(len(top)),rr[:,1]])
state=np.r_[flags,margin,history/8.,1.,sum(history)/8.]
assert state.tolist()==aft["after_state"]==before["measured_state"]
enc=np.tanh(((state-cp["state_center"])/cp["state_scale"])@cp["E"]+cp["eb"])
lat=np.tanh(np.c_[np.tile(enc,(18,1)),np.eye(18)]@cp["P"]+cp["pb"])
pr=1/(1+np.exp(-np.clip(lat@cp["D"]+cp["db"],-30,30))); sc=pr.mean(1)
ref=np.zeros_like(pr)
for r in before["all_course_scores"]:ref[r["course_id"]]=r["predicted_per_calibration_acceptance"]
assert np.array_equal(pr,ref), "Unchanged state/checkpoint should yield identical predictions"
ranked=[]
for row in reg["problems"]:
    ids=row["eligible_course_ids"]
    ranked.append({"problem_id":row["id"],"problem_statement":row["statement"],"score":float(max(sc[i] for i in ids)),"proxy_course_scores":[{"id":i,"family":ns["names"][i],"predicted_mean_native_acceptance":float(sc[i])} for i in ids]})
ranked.sort(key=lambda x:(-x["score"],x["problem_id"])); selected=ranked[0]
directive={"problem_id":selected["problem_id"],"problem_statement":selected["problem_statement"],"scope":"Independently choose and test any rigorous method for this exact open problem. Return proof, exact obstruction, or explicitly unresolved result; preserve true physical Wilson law, physical time, gauge quotient, normalization, and assumptions. No proof tactic, intermediate lemma or answer prescribed. No mass-gap claim without independent verification."}
out={"teacher_checkpoint_sha256":H(teach),"learner_checkpoint_sha256":H(learn),"learner_raw_weights_sha256":H(w.tobytes()),"registry_sha256":H(rb),"registry_frozen_commit":sys.argv[1],"measured_state":state.tolist(),"actual_native_acceptance_flags":flags,"actual_native_fraction":float(np.mean(flags)),"all_course_scores":[{"course_id":int(i),"family":ns["names"][i],"predicted_mean_native_acceptance":float(sc[i]),"predicted_per_calibration_acceptance":pr[i].tolist()} for i in np.argsort(-sc,kind="stable")],"ranked_open_problems":ranked,"machine_directive":directive,"max_abs_prediction_change_vs_previous":float(np.max(np.abs(pr-ref))),"learner_state_changed":False,"negative_predicted_proxy_gain":float(selected["score"]-np.mean(flags)),"score_scope":"Exact fixed conditional curriculum native-acceptance proxy; not probability of physical proof. Owner permits highest compatible problem despite negative expected native gain; no post-inference technique assignment."}
(p/"teacher-common-cap-collective-spatial-problem-decision.json").write_text(json.dumps(out,indent=2,allow_nan=False)+"\n")
print(json.dumps({"registry_sha256":out["registry_sha256"],"ranking":[(x["problem_id"],x["score"]) for x in ranked],"actual_native_fraction":out["actual_native_fraction"],"max_abs_prediction_change":out["max_abs_prediction_change_vs_previous"],"negative_predicted_proxy_gain":out["negative_predicted_proxy_gain"],"machine_directive":directive},indent=2))
