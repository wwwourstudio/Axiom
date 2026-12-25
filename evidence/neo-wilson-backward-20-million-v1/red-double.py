import importlib.util,pathlib,json,hashlib,numpy as np
sp=importlib.util.spec_from_file_location('packet20','/tmp/neo-packet20-v1.py');m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m)
out=m.out;checkpoint=out/'checkpoint.npz';W=np.load(checkpoint)['weights'];sha=hashlib.sha256(checkpoint.read_bytes()).hexdigest()
assert W.shape==(268,119) and sha=='835165a7088de4a6236f6bb8d33e7ccd11458e2a3d8f59a9ea30bdeeb4f89d81'
old=json.loads((out/'red_research_directives.json').read_text());raw=json.loads((out/'red_research_packets.json').read_text());packets=raw['packets'];spec=json.loads((out/'spec.json').read_text())
notes={
'R-THICK-RECOVERY':{'commit':'eb575a7cbc77473ba534070be28de3fd99d7d8ff','path':'evidence/ym-j18-transfer-comparison/R-THICK-CARDINALITY-FREE-RECOVERY.md','outcome':'uniform O(sqrt(a)) recovery from extensive finite thick labels, sparse local physical detection red'},
'R-FORCE-AT':{'commit':'e1e463f153d5b497d2cf293a145d395f9f43f072','path':'evidence/ym-thin-path-score-variance/CONDITIONAL-ROW-OSCILLATION-FORCE.md','outcome':'actual subspace score covariance bound for bounded/support-controlled M, uncontrolled long-range residual cross covariance red'},
'R-MARKED-TRANSPORT':{'commit':'0919254ab66c88752159e2d662d7a1054e27af4c','path':'evidence/neo-research-frontiers/physical-ym/w3-soft-modes/DECAY-A-D5-LARGE-FIELD-OBSTRUCTION.md','outcome':'actual local cancellation exterior yields beta²/4 mixed derivative, weighted large-field/multiscale source summation red'},
'R-HIDDEN-CENTER':{'commit':'66c55e6e28d7c9190f4d985a6137720cda07b1de','path':'evidence/neo-research-frontiers/physical-ym/w3-soft-modes/R-HIDDEN-CENTER-OVERLAP.md','outcome':'odd-sector true transfer Schur bound via center-twisted row overlap, regulator-uniform physical overlap and finite charged frame red; published worker note, independent mathematical review pending'}
}
def save(p,x):p.write_text(json.dumps(x,ensure_ascii=False,indent=2)+'\n')
frozen={'policy':'User-authorized doubling: for each packet, exclude its prior selected compatible action, then select next two distinct compatible actions by descending actual checkpoint rank; no human override. Prior notes passed as context to workers, not input feature training or learned feedback. If fewer than two available, abstain missing slot. No claim simultaneous live agent count.','checkpoint_sha256':sha,'original_frozen_input_sha256':hashlib.sha256((out/'red_research_packets.json').read_bytes()).hexdigest(),'prior_dispatch_sha256':hashlib.sha256((out/'red_research_directives.json').read_bytes()).hexdigest(),'notes':notes,'packet_ids':[p['id'] for p in packets]}
save(out/'red_doubled_frozen.json',frozen);frozen_sha=hashlib.sha256((out/'red_doubled_frozen.json').read_bytes()).hexdigest()
result=[]
for i,p in enumerate(packets):
 first=old[i];assert p['id']==first['id'] and first['checkpoint_sha256']==sha
 logits=m.d.feat(p['proxy'],first['proxy_n'])@W
 reg={int(k):v for k,v in p['registry'].items()}
 rank=sorted(reg,key=lambda k:(-logits[k],k))
 assert rank[0]==first['selected_action']
 for slot,k in enumerate(rank[1:3],start=1):
  result.append({'id':p['id']+'-D'+str(slot),'packet_id':p['id'],'instance':slot,'checkpoint_sha256':sha,'frozen_sha256':frozen_sha,'prior_selected_action':rank[0],'prior_note':notes[p['id']],'global_top_action':int(np.argmax(logits)),'all_compatible_rank':[{'id':int(i0),'score':float(logits[i0]),'family':spec['labels'][i0-99]} for i0 in rank],'selected_action':k,'compatible_rank':rank.index(k)+1,'score':float(logits[k]),'selected_family':spec['labels'][k-99],'actual_red':p['actual_red'],'worker_instruction':reg[k],'fixed_worker_scope':'Independent new proof/obstruction or explicitly unresolved, not repetition of prior note. No prewritten tactic/answer, no assuming red claim. Preserve actual physical measure, gauge quotient, normalization and time; no paid compute.','limitations':'Actual learned scalar proxy rank, human registered technique scopes; prior worker notes contextual only. No general model creativity claim.'})
 if len(rank)<3:result.append({'id':p['id']+'-ABSTAIN','reason':'fewer than two distinct compatible alternatives'})
save(out/'red_doubled_directives.json',result)
for x in result:print(json.dumps(x,ensure_ascii=False))

