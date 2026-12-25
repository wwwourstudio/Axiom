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

inputs=json.loads((r/'red_research_packets.json').read_text());direct=json.loads((r/'red_research_directives.json').read_text());frozen=hashlib.sha256((r/'red_research_packets.json').read_bytes()).hexdigest();assert len(inputs['packets'])==len(direct)==4
maxerr=0;summary=[]
for j,(p,q) in enumerate(zip(inputs['packets'],direct)):
 n=23000001+100*j; scores=feat(p['proxy'],n)@W;allowed=sorted(int(k) for k in p['registry']);rank=sorted(allowed,key=lambda k:(-scores[k],k));chosen=rank[0];globaltop=int(np.argmax(scores))
 assert q['checkpoint_sha256']==sha and q['frozen_input_sha256']==frozen and q['proxy_statement']==p['proxy'] and q['proxy_n']==n and q['id']==p['id'] and q['actual_red']==p['actual_red'] and q['selected_action']==chosen and q['global_top_action']==globaltop and q['worker_instruction']==p['registry'][str(chosen)]
 assert [x['action_id'] for x in q['compatible_rank']]==rank and q['selected_family']==spec['labels'][chosen-99]
 for y in q['compatible_rank']:maxerr=max(maxerr,abs(y['score']-float(scores[y['action_id']])));assert y['family_label']==spec['labels'][y['action_id']-99]
 assert chosen!=globaltop
 summary.append({'id':q['id'],'chosen':chosen,'global':globaltop,'score':float(scores[chosen]),'worker_instruction':q['worker_instruction']})
assert maxerr<1e-10
print('RED_AUDIT',json.dumps(summary,ensure_ascii=False), 'max score diff',maxerr,'registry SHA',frozen)
