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
def load(p):return json.loads((r/p).read_text())
def digest(x):return hashlib.sha256(json.dumps(x,ensure_ascii=False,sort_keys=True,separators=(',',':')).encode()).hexdigest()
expected=[{'name':x['name'],'statement':x['statement'],'n':x['n'],'branch':'teacher_dispatch'} for x in spec['fresh_holdout']]
inp=load('teacher_inputs.json');assert inp==expected and len(inp)==60 and all(set(x)=={'name','statement','n','branch'} for x in inp)
reqs=load('dispatch_1.json');grades=load('dispatch_grades_1.json');st0=load('teacher_state_initial.json');st1=load('teacher_state_1.json');st2=load('teacher_state_2.json');src=(r/'dispatch_worker_1.lean').read_text();log=(r/'dispatch_worker_1.log').read_text()
assert len(reqs)==len(grades)==60 and not load('dispatch_2.json') and not load('dispatch_grades_2.json')
actions=set();max_error=0
for a,q,g in zip(inp,reqs,grades):
 scores=feat(a['statement'],a['n'])@W;k=int(np.argmax(scores));max_error=max(max_error,abs(float(scores[k])-q['score']));assert q['problem']==a and q['action_id']==k and q['rank_original']==1 and q['attempted']==[] and q['checkpoint_sha256']==sha and q['problem_sha256']==digest(a)
 assert st0[a['name']]=={'attempted':[],'solved':False,'grades':[]} and st1[a['name']]=={'attempted':[k],'solved':True,'grades':[g]} and st2[a['name']]==st1[a['name']]
 t=spec['actions'][k];assert g['action_id']==k and g['name']==a['name'] and g['statement_unchanged'] and g['proof_pass'] and g['compiler_returncode_batch']==0 and g['proof_action_sha256']==hashlib.sha256(t.encode()).hexdigest() and set(g['axioms'])<={'propext','Classical.choice','Quot.sound'}
 theorem='dispatch_worker_1_'+a['name'];assert 'theorem '+theorem+' : '+a['statement']+' := by '+t+'\n#print axioms '+theorem in src
 assert ("'DualMillion."+theorem+"'") in log
 actions.add(k)
assert max_error<1e-10 and not re.search('sorryAx|error:',log)
print('AUDIT_OK',len(reqs),len(grades),len(actions),sorted(actions),'max score recompute abs error',max_error,'round2',len(load('dispatch_2.json')), 'checkpoint SHA',sha)
print('selected tactics',[(k,spec['labels'][k-99]) for k in sorted(actions) if k>=99])
