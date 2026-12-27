# Author: Uncle Ted. Deterministic evidence pooling for Dojo; not learned prose or autonomous proof.
import argparse,collections,hashlib,json,pathlib
p=argparse.ArgumentParser();p.add_argument('curriculum');p.add_argument('report');p.add_argument('out');args=p.parse_args()
cp=pathlib.Path(args.curriculum);rp=pathlib.Path(args.report);p0=json.loads(cp.read_text());report=json.loads(rp.read_text())
assert hashlib.sha256(cp.read_bytes()).hexdigest()==report['curriculum_sha256']
rows=p0['rows'];actions=p0['actions'];assert len(actions)==7
def split(k):return {'heldout':'test','holdout':'test','negative-control':'negative','negative_control':'negative'}.get(k,k)
by_split=collections.defaultdict(list)
for i,r in enumerate(rows):by_split[split(r['split'])].append((i,r))
notes=[];seen=set();fails=[];verified_selected=0
for k,group in by_split.items():
 before=report['summary'][k]['baseline']['predictions'];after=report['summary'][k]['dev_selected']['predictions'];assert len(group)==len(before)==len(after)
 for (i,r),a0,a1 in zip(group,before,after):
  key=hashlib.sha256(r['goal'].encode()).hexdigest();native=r['nativeAccepted'];receipt=r['nativeReceipt']
  for j,ok in enumerate(native):
   if ok is True:
    ident=key+':'+str(j)
    assert ident not in seen;seen.add(ident)
    selected=(j==a1)
    if selected:verified_selected+=1
    notes.append(dict(worker_note_id=ident,goal_id=r['id'],goal_sha256=key,statement=r['goal'],family=r['family'],split=k,action_id=j,tactic=actions[j],native_receipt=receipt,native_test=r['tests'][j],evidence_scope='Native-accepted exact fixed goal and action, no theorem generalization',candidate_selected=selected,baseline_selected=(j==a0),provenance='Teacher/worker-enumerated matrix; selected flag from actual frozen model score, not autonomous tactic invention'))
  if native[a1] is not True:
   fails.append(dict(goal_id=r['id'],family=r['family'],split=k,goal_sha256=key,candidate_action=actions[a1],candidate_native_outcome='rejected' if native[a1] is False else 'unknown',native_detail=r.get('nativeDetails',[None]*7)[a1],accepted_alternatives=[actions[j] for j,v in enumerate(native) if v is True],receipt=receipt))
out=dict(scope='Internal Neo notes for Dojo, exact verified matrix only; deterministic dedup, no user-facing automatic proof, no raw customer data. Candidate remains unpromoted.',model_sha256=report['model_sha256'],candidate_sha256=report['candidate_sha256'],curriculum_sha256=report['curriculum_sha256'],report_sha256=hashlib.sha256(rp.read_bytes()).hexdigest(),logical_exposures=report['total_logical_exposures'],unique_exact_accepted_goal_action_notes=len(notes),candidate_selected_native_matches=verified_selected,notes=notes,failed_or_unknown_selected=fails,failure_group_counts=[{'split':k[0],'family':k[1],'selected_action':k[2],'outcome':k[3],'count':v} for k,v in collections.Counter((x['split'],x['family'],x['candidate_action'],x['candidate_native_outcome']) for x in fails).items()])
pathlib.Path(args.out).write_text(json.dumps(out,indent=2,ensure_ascii=False));print('EXACT DEDUP NOTES',len(notes),'candidate verified selected',verified_selected,'failed/unknown',len(fails))
