import pathlib,sys,json,hashlib,subprocess,os,re,math,numpy as np
root=pathlib.Path.home()/'NeoRuntime';p=root/'neo-wilson-atomized-0428-checked';spec=json.loads((p/'spec.json').read_text());lessons=json.loads((p/'lessons.json').read_text())
assert len(lessons)==600 and all(x['pass'] for x in lessons)
second_path=root/'neo-wilson-atomized-0430-double';spec2=json.loads((second_path/'spec.json').read_text());lessons2=json.loads((second_path/'lessons.json').read_text());assert len(lessons2)==600 and all(x['pass'] for x in lessons2);assert spec2['heldout']==spec['heldout'] and spec2['actions']==spec['actions'];assert {x['statement'] for x in lessons}.isdisjoint({x['statement'] for x in lessons2});assert {x['statement'] for x in lessons2}.isdisjoint({x['statement'] for x in spec['heldout']})
assert all(x['axioms']==[] or set(x['axioms'])<={'propext','Classical.choice','Quot.sound'} for x in lessons)
assert {x['statement'] for x in lessons}.isdisjoint({x['statement'] for x in spec['heldout']})
sys.path.insert(0,str(root/'axiom-core-v1'));from axiom_core import Core,FILES
core=Core(root/'axiom-core-v1')
def features(s):
 s=re.sub(r'\d+','#',s.lower());v=np.zeros(256,dtype=np.float64)
 for i in range(len(s)-2):
  h=2166136261
  for c in s[i:i+3]: h=((h^ord(c))*16777619)&0xffffffff
  v[h%256]+=1
 return np.r_[v/max(1,np.linalg.norm(v)),1.]
X=np.array([features(x['statement']) for x in lessons]);Y=np.array([x['family'] for x in lessons]);T=np.array([features(x['statement']) for x in spec['heldout']])
rng=np.random.default_rng(44201);W=rng.normal(0,.02,(257,6));initial=W.copy()
def metrics(w,X,Y):
 z=X@w;z-=z.max(axis=1,keepdims=True);pr=np.exp(z);pr/=pr.sum(axis=1,keepdims=True)
 return {'loss':float(-np.log(pr[np.arange(len(Y)),Y]).mean()),'accuracy':float((pr.argmax(1)==Y).mean())},pr
before,_=metrics(W,X,Y);base=np.argmax(T@W,axis=1)
def fit(data):
 xx=np.array([features(x['statement']) for x in data]);yy=np.array([x['family'] for x in data]);w=initial.copy();pre,_=metrics(w,xx,yy)
 for step in range(400):
  _,pr=metrics(w,xx,yy);pr[np.arange(len(yy)),yy]-=1;w-=.8*(xx.T@pr/len(yy)+.0001*w)
 post,_=metrics(w,xx,yy);return w,pre,post
W,pre600,after=fit(lessons);W2,pre1200,post1200=fit(lessons+lessons2);trained=np.argmax(T@W,axis=1);trained2=np.argmax(T@W2,axis=1)
np.savez(p/'learned_action_selector.npz',weights=W);np.savez(p/'learned_action_selector_1200.npz',weights=W2)
modelsha=hashlib.sha256((p/'learned_action_selector.npz').read_bytes()).hexdigest();modelsha2=hashlib.sha256((p/'learned_action_selector_1200.npz').read_bytes()).hexdigest()
print('MODEL',W.size,'600',pre600,after,'1200',pre1200,post1200,'baseline selected',base.tolist(),'trained selected',trained.tolist(),'pooled',trained2.tolist(),'SHA',modelsha,modelsha2,flush=True)
# pre-existing frozen Neo stock tactic baseline, newly initialized action
# selector baseline, and frozen fitted selector on same untouched heldouts.
stock=[core.dispatch({'kind':'math_proposal','goal':x['statement']})['tactic'] for x in spec['heldout']]
preds={'stock':stock,'untrained':[spec['actions'][i] for i in base],'trained600':[spec['actions'][i] for i in trained],'trained1200':[spec['actions'][i] for i in trained2]}
b=root/'lean'/'lean-4.37.0-rc2-darwin_aarch64'/'bin';ml=root/'mathlib4'
env={**os.environ,'LEAN_PATH':':'.join(map(str,[ml/'.lake/build/lib/lean',*sorted((ml/'.lake/packages').glob('*/.lake/build/lib/lean'))]))}
def audit(src,filename,rows):
 (p/(filename+'.lean')).write_text(src)
 proc=subprocess.run([str(b/'lean'),'--stdin'],input=src,text=True,cwd=ml,env=env,capture_output=True,timeout=160)
 output=proc.stdout+'\n'+proc.stderr;(p/(filename+'.log')).write_text(output)
 result=[]
 # Every theorem is on its own line and checked by name. Require an admitted
 # well-formed type, no local errors or warning for that theorem, standard axioms.
 for row in rows:
  full=row['qualified'];name=row['name'];line=row['line']
  match=re.search(r"'"+re.escape(full)+r"' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",output)
  ax=[] if not match or match.group(1) is None else [s.strip() for s in match.group(1).split(',')]
  local_error=re.search(r'<stdin>:'+str(line)+r':[^\n]*(?:error|warning)',output)
  result.append({**row,'axioms':ax,'pass':bool(match) and not local_error and set(ax)<={'propext','Classical.choice','Quot.sound'}})
 return result
src='import Mathlib.Basic.Real.Basic\nimport Mathlib.Tactic.Linarith\nset_option maxHeartbeats 120000\n';rows=[]
for mode,tactics in preds.items():
 src+='namespace '+mode+'\n'
 for x,t in zip(spec['heldout'],tactics):
  line=src.count('\n')+1;src+='theorem '+x['name']+' : '+x['statement']+' := by '+t+'\n#print axioms '+x['name']+'\n';rows.append({**x,'mode':mode,'tactic':t,'line':line,'qualified':mode+'.'+x['name']})
 src+='end '+mode+'\n'
r=audit(src,'heldout-pre-post',rows)
counts={mode:sum(row['pass'] for row in r if row['mode']==mode) for mode in preds}
print('NATIVE_SCALAR_PRE_POST',counts,flush=True)
result={'model_parameters':int(W.size),'updates':400,'seed':44201,'model_sha256':modelsha,'train_before':before,'train_after':after,'train_before_1200':pre1200,'train_after_1200':post1200,'model_sha256_1200':modelsha2,'second_lesson_count':len(lessons2),'heldout_initial_action_labels':base.tolist(),'heldout_trained_labels':trained.tolist(),'heldout_trained_labels_1200':trained2.tolist(),'native_counts':counts,'native_records':r,'lesson_count':len(lessons),'scope':'Learned selector over six supplied scalar tactic primitives; no autonomous theorem discovery or physical Wilson bound. Heldout numeric variants structurally match training families, source-level transfer separate.'}
(p/'readout.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n')
# Exact source-level original questions DO NOT inform fitting. Retake with
# only action chosen by fitted head, no new wrapper/hints/tactic repair.
original=json.loads((root/'neo-wilson-heldout-0420/questions.json').read_text());q=original['tasks'];pred=np.argmax(np.array([features(t[1]) for t in q])@W,axis=1);pred2=np.argmax(np.array([features(t[1]) for t in q])@W2,axis=1)
# Use one namespace and distinct names so both frozen selectors are tried
# against the exact same unmodified source statements.
src=original['preamble'];rows=[]
for label,indices in [('trained600',pred),('trained1200',pred2)]:
 for (original_name,g,why),idx in zip(q,indices):
  n=label+'_'+original_name
  line=src.count('\n')+2;t=spec['actions'][idx];src+='\ntheorem '+n+' : '+g+' := by '+t+'\n#print axioms '+n+'\n';rows.append({'name':n,'statement':g,'mode':label,'action':int(idx),'tactic':t,'line':line,'qualified':'NeoHeldoutWilson.'+n})
src+='end NeoHeldoutWilson\n'
env['LEAN_PATH']=str(root/'ym-reference/minimal-objects')+':'+env['LEAN_PATH']
r2=audit(src,'source-retake',rows)
result['source_retake']=r2;result['source_retake_counts']={label:sum(x['pass'] for x in r2 if x['mode']==label) for label in ['trained600','trained1200']}
(p/'readout.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n');print('SOURCE_RETAKE',result['source_retake_counts'], 'chosen',pred.tolist(),pred2.tolist(),flush=True)
