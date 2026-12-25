import pathlib,json,hashlib,datetime,copy
base=pathlib.Path.home()/'NeoRuntime/neo-wilson-backward-20-million-v1';instances=base/'doubled_instances';frozen=json.loads((base/'red_doubled_frozen.json').read_text());direct=json.loads((base/'red_doubled_directives.json').read_text());registry={p['id']:{int(k):v for k,v in p['registry'].items()} for p in json.loads((base/'red_research_packets.json').read_text())['packets']}
checkpoint=base/'checkpoint.npz';sha=hashlib.sha256(checkpoint.read_bytes()).hexdigest();assert sha==frozen['checkpoint_sha256']=='835165a7088de4a6236f6bb8d33e7ccd11458e2a3d8f59a9ea30bdeeb4f89d81'
def write(p,x):p.write_text(json.dumps(x,ensure_ascii=False,indent=2)+'\n')
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
used={}
for d in direct:used.setdefault(d['packet_id'],set()).update([d['prior_selected_action'],d['selected_action']])
snapshots=[]
for d in direct:
 parent=instances/d['id'];state=json.loads((parent/'state.json').read_text());pdir=json.loads((parent/'directive.json').read_text());assert pdir==d
 snapshots.append({'id':d['id'],'state_sha256':digest(parent/'state.json'),'directive_sha256':digest(parent/'directive.json'),'attempt_log_sha256':digest(parent/'attempt.jsonl'),'parent_state_snapshot':state,'parent_log_snapshot':(parent/'attempt.jsonl').read_text()})
manifest={'policy':'User-authorized fork existing 8 into 16 while preserving originals. Each sibling takes highest previously unused compatible saved-model rank, if any; otherwise same parent technique as independent variant. No invented technique, no human action override. Actual model rank fixed; prior result snapshots context only. No additional training; shared immutable weights. User uniform decay priority applies queue only. Seed serves distinct attempt identity, not model stochastic inference.','checkpoint_sha256':sha,'previous_doubled_frozen_sha256':digest(base/'red_doubled_frozen.json'),'previous_doubled_directives_sha256':digest(base/'red_doubled_directives.json'),'original_snapshot_count':len(snapshots),'original_snapshots':snapshots}
write(base/'sibling_fork_frozen.json',manifest);manifest_sha=digest(base/'sibling_fork_frozen.json')
out=[]
for d,s in zip(direct,snapshots):
 assert s['id']==d['id'];id=d['id']+'-S1';rank=d['all_compatible_rank'];untried=[x for x in rank if x['id'] not in used[d['packet_id']]]
 selected=untried[0] if untried else next(x for x in rank if x['id']==d['selected_action']);used[d['packet_id']].add(selected['id'])
 seed=hashlib.sha256((sha+id).encode()).hexdigest()[:16]
 x={**d,'id':id,'parent_instance':d['id'],'parent_snapshot_sha256':s['state_sha256'],'inherited_manifest_sha256':manifest_sha,'attempt_seed':seed,'selection_policy':'highest unused compatible rank' if untried else 'same-technique independent sibling (no unused compatible rank)','selected_action':selected['id'],'selected_family':selected['family'],'score':selected['score'],'compatible_rank':next(i+1 for i,y in enumerate(rank) if y['id']==selected['id']),'worker_instruction':registry[d['packet_id']][selected['id']],'fixed_worker_scope':'Independent new proof/obstruction or explicitly unresolved; do not copy prior result. Preserve actual measure, physical time, gauge quotient, normalization. User asks common physical-time uniform decay; if not proved identify exact missing input. No paid compute, no prewritten tactic answer/assumed target.','inherited_results_context':s['parent_state_snapshot']['results']}
 p=instances/id;p.mkdir(exist_ok=False);write(p/'directive.json',x);write(p/'inherited-snapshot.json',s)
 state={'instance_id':id,'parent_instance':d['id'],'attempt_seed':seed,'status':'queued','checkpoint_sha256':sha,'directive_sha256':digest(p/'directive.json'),'parent_packet':d['packet_id'],'shared_immutable_weights':str(checkpoint),'prior_note':x['prior_note'],'parent_snapshot_sha256':s['state_sha256'],'selected_action':x['selected_action'],'selected_rank':x['compatible_rank'],'worker':None,'results':[]}
 write(p/'state.json',state);(p/'attempt.jsonl').write_text(json.dumps({'utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'status':'queued','directive_sha256':state['directive_sha256'],'seed':seed,'parent_instance':d['id'],'selected_action':x['selected_action']})+'\n')
 out.append(x)
write(base/'sibling_fork_directives.json',out)
assert len(out)==8 and len(list(instances.glob('*/state.json')))==16
# Verify original states and logs remain byte-identical during fork.
for s in snapshots:
 p=instances/s['id'];assert digest(p/'state.json')==s['state_sha256'] and digest(p/'attempt.jsonl')==s['attempt_log_sha256'] and digest(p/'directive.json')==s['directive_sha256']
for x in out:print(x['id'],x['selected_action'],x['compatible_rank'],x['selection_policy'],x['attempt_seed'])

