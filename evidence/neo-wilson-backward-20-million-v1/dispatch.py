import importlib.util,pathlib,sys,json,hashlib,subprocess,time
import numpy as np
p=pathlib.Path('/tmp/neo-packet20-v1.py')
sp=importlib.util.spec_from_file_location('packet20',p);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m)
out=m.out
spec=json.loads((out/'spec.json').read_text());W=np.load(out/'checkpoint.npz')['weights'];sha=hashlib.sha256((out/'checkpoint.npz').read_bytes()).hexdigest();assert sha==json.loads((out/'result.json').read_text())['checkpoint_sha256']
# Labels, expected proofs, and family IDs are deliberately excluded from the teacher input.
desc={x['name']:{'name':x['name'],'statement':x['statement'],'n':x['n'],'branch':'teacher_dispatch'} for x in spec['fresh_holdout']}
def save(p,x):p.write_text(json.dumps(x,ensure_ascii=False,indent=2)+'\n')
def digest(x):return hashlib.sha256(json.dumps(x,ensure_ascii=False,sort_keys=True,separators=(',',':')).encode()).hexdigest()
def teach(state,round):
 directives=[]
 for k,x in desc.items():
  s=state[k]
  if s['solved']:continue
  scores=m.d.feat(x['statement'],x['n'])@W
  candidates=np.argsort(scores)[::-1]
  tried=set(s['attempted']);action=next((int(i) for i in candidates if int(i) not in tried),None)
  if action is None:continue
  directives.append({'problem':x,'problem_sha256':digest(x),'policy':'frozen learned action selector; rank unchecked candidate; native compiler decides','checkpoint_sha256':sha,'round':round,'action_id':action,'rank_original':int(np.where(candidates==action)[0][0])+1,'score':float(scores[action]),'attempted':list(s['attempted']),'scope':{'worker':'local native Lean process','max_candidates':1,'no_network':True,'no_edit_statement':True,'no_new_axioms':True}})
 return directives
if sys.argv[1]=='worker':
 inp=out/sys.argv[2];directives=json.loads(inp.read_text())
 assert all(x['checkpoint_sha256']==sha and x['problem_sha256']==digest(x['problem']) and x['problem']==desc[x['problem']['name']] and x['action_id'] not in x['attempted'] for x in directives)
 if not directives:save(out/sys.argv[3],[]);sys.exit(0)
 rounds={x['round'] for x in directives};assert len(rounds)==1;tag='dispatch_worker_'+str(next(iter(rounds)))
 # Native worker can look up only the machine-selected fixed tactic; never expected labels.
 rc,rows,_=m.verify([x['problem'] for x in directives],tag,[x['action_id'] for x in directives],preamble=m.w.pre(),library=spec['actions'])
 result=[{'name':x['name'],'action_id':x['selected'],'proof_pass':x['pass'],'axioms':x['axioms'],'statement_unchanged':x['statement']==desc[x['name']]['statement'],'proof_action_sha256':hashlib.sha256(x['action'].encode()).hexdigest(),'compiler_returncode_batch':rc} for x in rows]
 save(out/sys.argv[3],result)
 sys.exit(0)
state={k:{'attempted':[],'solved':False,'grades':[]} for k in desc}
save(out/'teacher_inputs.json',list(desc.values()));save(out/'teacher_state_initial.json',state)
for r in (1,2):
 directives=teach(state,r);save(out/f'dispatch_{r}.json',directives)
 print('DIRECTIVES',r,len(directives),flush=True)
 proc=subprocess.run([sys.executable,__file__,'worker',f'dispatch_{r}.json',f'dispatch_grades_{r}.json'],check=True,timeout=260)
 grades=json.loads((out/f'dispatch_grades_{r}.json').read_text());assert len(grades)==len(directives)
 for req,grade in zip(directives,grades):
  k=req['problem']['name'];assert grade['name']==k and grade['action_id']==req['action_id'] and grade['statement_unchanged'];state[k]['attempted'].append(grade['action_id']);state[k]['grades'].append(grade);state[k]['solved']=bool(grade['proof_pass'])
 save(out/f'teacher_state_{r}.json',state);print('TEACHER_GRADED',r,sum(x['solved'] for x in state.values()),len(state),flush=True)
save(out/'dispatch_summary.json',{'checkpoint_sha256':sha,'actual_model':'268x119 linear learned action-ranking specialist; not compact JEPA world model or general strategy generator','input_count':len(desc),'rounds':[{ 'round':r,'issued':len(json.loads((out/f'dispatch_{r}.json').read_text())),'passed':sum(x['proof_pass'] for x in json.loads((out/f'dispatch_grades_{r}.json').read_text()))} for r in (1,2)],'resolved':sum(x['solved'] for x in state.values()),'weights_unchanged':hashlib.sha256((out/'checkpoint.npz').read_bytes()).hexdigest()==sha,'feedback_rule':'exclude previously compiler-failed IDs; completed tasks stop; no training on frozen exam','human_action_override':False})

