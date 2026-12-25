import pathlib,hashlib,json,gzip,re,math,numpy as np
P=pathlib.Path.cwd();H=lambda b:hashlib.sha256(b).hexdigest()
def load(f):return json.loads((P/f).read_text())
reg=load('current-registry.json');ref=load('new-decision.json');state_ref=load('prior-native-result.json');prior=load('prior-decision.json');oldreg=load('older-registry.json')
assert (P/'pre-registered.json').read_bytes()==(P/'current-registry.json').read_bytes() and H((P/'current-registry.json').read_bytes())==ref['registry_sha256']=='231597b076ab5cdbafd32f83721c12055679faefd1a6018147f9da160517ff7f'
assert H((P/'candidate.npz').read_bytes())==reg['teacher_checkpoint_sha256']==ref['teacher_checkpoint_sha256']=='6283fb56115887e94f116c4ee466210d65c328b6c4e03137c5150f39cfa2bc18'
assert H((P/'worker.npz').read_bytes())==reg['learner_checkpoint_sha256']==ref['learner_checkpoint_sha256']=='f44abf5f5316212319b29ec4b4dd5a94c5402cb421235d035180d81ddb1373e9'
w=np.load(P/'worker.npz',allow_pickle=False)['weights'];assert w.shape==(260,18) and H(w.tobytes())==ref['learner_raw_weights_sha256']==state_ref['after_worker_weight_sha256']
m=json.loads(gzip.decompress((P/'manifest.json.gz').read_bytes()));grade=load('native-grades.json');lookup={x['name'].split('.')[-1]:x for x in grade['rows']}
log=(P/'native.log').read_text()
assert H((P/'native.log').read_bytes())==grade['log_sha256'] and grade['source_sha256']==m['source_sha256'] and len(lookup)==144 and len(m['calibration'])==6 and len(m['manifest'])==144
for x in grade['rows']:
 if x['pass']:
  assert set(x['axioms'])<={'propext','Classical.choice','Quot.sound'} and ("'"+x['qualified']+"'") in log
def feature(s,n):
 s=s.replace('C.ProjectedConductance K0','Rate mass ref (1/2)').replace('C.ProjectedConductance K','Rate mass flow (1/2)').replace('cutMass C','mass').replace('cutFlow C K0','ref').replace('cutFlow C K','flow')
 s=re.sub(r'\d+','#',s.lower());v=np.zeros(256,np.float64)
 for i in range(len(s)-2):
  h=2166136261
  for c in s[i:i+3]:h=((h^ord(c))*16777619)&0xffffffff
  v[h%256]+=1
 return np.r_[v/max(1,np.linalg.norm(v)),1.,math.log1p(n)/math.log1p(2000000),(n+1)/(2*(n+2)),(n+1)/(10000*(n+2))]
X=np.array([feature(t['statement'],t['n']) for t in m['calibration']]);z=X@w;rank=np.argsort(-z,axis=1,kind='stable');top=rank[:,0].tolist();flags=[float(lookup[f'pilot_cal_{i}_act_{a}']['pass']) for i,a in enumerate(top)]
margin=np.tanh(z[np.arange(6),rank[:,0]]-z[np.arange(6),rank[:,1]])
history=np.zeros(18)
for a in prior['warmup_action_ids']+[prior['source_trial_last_action'],state_ref['selected_global_native_course']]:history[a]+=1
state=np.r_[flags,margin,history/8,1.,sum(history)/8]
assert top==state_ref['after_top1'] and flags==ref['actual_native_acceptance_flags']==state_ref['after_native_flags'] and sum(flags)==2
state_error=float(np.max(np.abs(state-np.array(ref['measured_state']))));assert state_error<1e-12
cp=np.load(P/'candidate.npz',allow_pickle=False)
e=np.tanh(((state-cp['state_center'])/cp['state_scale'])@cp['E']+cp['eb']);p=np.tanh(np.concatenate([np.repeat(e[None,:],18,axis=0),np.eye(18)],axis=1)@cp['P']+cp['pb']);predict=1/(1+np.exp(-np.clip(p@cp['D']+cp['db'],-30,30)));scores=predict.mean(1)
err=float(max(np.max(np.abs(predict[x['course_id']]-x['predicted_per_calibration_acceptance'])) for x in ref['all_course_scores']));assert err<1e-12
assert np.argsort(-scores,kind='stable').tolist()==[x['course_id'] for x in ref['all_course_scores']]
for p in reg['problems']:
 assert p['eligible_course_ids']==[x['course'] for x in oldreg['eligible'] if x['packet']==p['id']]
ranked=sorted([(p['id'],float(max(scores[i] for i in p['eligible_course_ids'])),p['statement']) for p in reg['problems']],key=lambda x:(-x[1],x[0]))
assert [x[0] for x in ranked]==[x['problem_id'] for x in ref['ranked_open_problems']] and all(abs(a[1]-b['score'])<1e-12 for a,b in zip(ranked,ref['ranked_open_problems']))
directive=ref['machine_directive'];assert set(directive)=={'problem_id','problem_statement','scope'} and directive['problem_id']==ranked[0][0] and directive['problem_statement']==ranked[0][2] and ranked[0][1]<sum(flags)/6
counts={k:int(cp[k].size) for k in cp.files}
print('TEACHER_AUDIT_OK',json.dumps({'scores':[(x[0],x[1]) for x in ranked],'top1_calibration':top,'flags':flags,'history':history.tolist(),'state_abs_error':state_error,'prediction_abs_error':err,'active_inference_scalars':sum(counts[k] for k in ['E','eb','P','pb','D','db']),'ema_scalars':counts['emaE']+counts['emaeb'],'normalization_scalars':counts['state_center']+counts['state_scale'],'directive':directive},ensure_ascii=False))
