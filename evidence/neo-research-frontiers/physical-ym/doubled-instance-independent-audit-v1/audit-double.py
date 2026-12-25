import pathlib,json,hashlib,re,math,numpy as np
r=pathlib.Path.home()/'NeoRuntime/neo-wilson-backward-20-million-v1'
spec=json.loads((r/'spec.json').read_text());W=np.load(r/'checkpoint.npz')['weights'];sha=hashlib.sha256((r/'checkpoint.npz').read_bytes()).hexdigest()
def feat(s,n):
 x=s.replace('C.ProjectedConductance K0','Rate mass ref (1/2)').replace('C.ProjectedConductance K','Rate mass flow (1/2)').replace('cutMass C','AM mass').replace('cutFlow C K0','AF ref').replace('cutFlow C K','AF flow');norm=re.sub(r'\d+','#',x.lower());v=np.zeros(256)
 for i in range(len(norm)-2):
  h=2166136261
  for c in norm[i:i+3]:h=((h^ord(c))*16777619)&0xffffffff
  v[h%256]+=1
 z=np.r_[v/max(1,np.linalg.norm(v)),1.];tail=norm.split('→')[-1]
 return np.r_[z,math.log1p(n)/math.log1p(2000000),(n+1)/(2*(n+2)),(n+1)/(10000*(n+2)),float('¬' in tail),float(bool(re.search(r'af flow [^→]{0,30}/\s*am mass',norm))),float('∧' in tail),float('rate ' in tail),float('= #' in norm),float('∀ i' in norm),float('ref ' in norm),float('∑' in norm)]

packets=json.loads((r/'red_research_packets.json').read_text())['packets'];prior=json.loads((r/'red_research_directives.json').read_text());frozen=json.loads((r/'red_doubled_frozen.json').read_text());direct=json.loads((r/'red_doubled_directives.json').read_text());fh=hashlib.sha256((r/'red_doubled_frozen.json').read_bytes()).hexdigest()
assert frozen['checkpoint_sha256']==sha and frozen['original_frozen_input_sha256']==hashlib.sha256((r/'red_research_packets.json').read_bytes()).hexdigest() and frozen['prior_dispatch_sha256']==hashlib.sha256((r/'red_research_directives.json').read_bytes()).hexdigest() and len(direct)==8
maxerr=0;states=[]
for i,(p,old) in enumerate(zip(packets,prior)):
 scores=feat(p['proxy'],old['proxy_n'])@W;allowed=sorted(map(int,p['registry']));rank=sorted(allowed,key=lambda k:(-scores[k],k));assert old['selected_action']==rank[0]
 for k,x in enumerate(direct[2*i:2*i+2],1):
  chosen=rank[k];assert x['instance']==k and x['packet_id']==p['id'] and x['id']==p['id']+'-D'+str(k) and x['checkpoint_sha256']==sha and x['frozen_sha256']==fh and x['prior_selected_action']==rank[0] and x['selected_action']==chosen and x['compatible_rank']==k+1 and x['selected_family']==spec['labels'][chosen-99] and x['global_top_action']==int(np.argmax(scores)) and x['worker_instruction']==p['registry'][str(chosen)] and x['actual_red']==p['actual_red'] and x['prior_note']==frozen['notes'][p['id']]
  assert [y['id'] for y in x['all_compatible_rank']]==rank
  for y in x['all_compatible_rank']:maxerr=max(maxerr,abs(y['score']-float(scores[y['id']])))
  maxerr=max(maxerr,abs(x['score']-float(scores[chosen])))
  z=r/'doubled_instances'/x['id'];dfile=z/'directive.json';assert json.loads(dfile.read_text())==x;st=json.loads((z/'state.json').read_text());ev=[json.loads(l) for l in (z/'attempt.jsonl').read_text().splitlines()]
  assert st['directive_sha256']==hashlib.sha256(dfile.read_bytes()).hexdigest() and st['instance_id']==x['id'] and st['checkpoint_sha256']==sha and st['parent_packet']==p['id'] and st['prior_note']==x['prior_note'] and st['selected_action']==chosen and st['selected_rank']==k+1 and pathlib.Path(st['shared_immutable_weights']).resolve()==(r/'checkpoint.npz').resolve() and ev[0]['status']=='queued' and ev[0]['selected_action']==chosen and ev[0]['directive_sha256']==st['directive_sha256']
  assert ev[-1]['status']==st['status']
  if st['status']!='queued':assert ev[1]['status']=='dispatched' and ev[1]['worker']==st['worker'] and ev[1]['action']==chosen
  states.append((x['id'],chosen,x['compatible_rank'],st['status'],st['worker'],len(ev),st['results']))
assert maxerr==0
print('DOUBLE_AUDIT',json.dumps(states), 'score_error',maxerr,'manifest',fh)
