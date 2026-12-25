"""Author: Uncle Ted. Bounded *conditional proof-skill* JEPA-style teacher experiment.
Actual frozen 18-action worker head; exact archived native representative checks;
measured next-state loss after real SGD. No final-holdout use, no new gap labels."""
import ast,base64,hashlib,json,math,pathlib,re,sys,io
import numpy as np
P=pathlib.Path(__file__).parent
H=lambda b:hashlib.sha256(b).hexdigest()
ALLOWED={'propext','Classical.choice','Quot.sound'}
def digest(p):return H(p.read_bytes())
def recover_original():
    # Execute *only* the pinned literal definitions, never original million run.
    old=ast.parse((P/'phys-old-lesson.py').read_text())
    oldactions=next(x for x in old.body if isinstance(x,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='actions' for t in x.targets))
    first=ast.literal_eval(oldactions.value)
    src=ast.parse((P/'phys-million_structural.py').read_text())
    wanted={'names','actions','samples','pre'}
    funcs={'goal','oldfeat','abstract','feat'}
    nodes=[x for x in src.body if (isinstance(x,ast.Assign) and any(isinstance(t,ast.Name) and t.id in wanted for t in x.targets)) or (isinstance(x,ast.FunctionDef) and x.name in funcs)]
    env={'spec':{'actions':first},'np':np,'math':math,'re':re}
    exec(compile(ast.Module(body=nodes,type_ignores=[]),'pinned-definitions','exec'),env)
    native=env['pre']
    for x in env['samples']:
        native+='theorem '+x['name']+' : '+x['statement']+' := by '+env['actions'][x['family']]+'\n#print axioms '+x['name']+'\n'
    native+='end WilsonMillion\n'
    expected=json.loads((P/'phys-artifact-digests.json').read_text())['schema-samples.lean']['sha256']
    assert H(native.encode())==expected=='58b97a3a9e57a8d243e0a82e45209551ea2c0c64563aeb376d0ae39173f4f894'
    archived=json.loads((P/'phys-readout-compact.json').read_text())['schema_native_checks']
    assert len(archived)==len(env['samples'])==54
    for x,r in zip(env['samples'],archived):
        assert (x['name'],x['family'],x['n'])==(r['name'],r['family'],r['n']) and r['pass'] and set(r['axioms'])<=ALLOWED
    raw=base64.b64decode(b''.join((P/'phys-million-selector.npz.b64').read_bytes().split()),validate=True)
    assert H(raw)=='aae83dab00a3525d58d9f335a72d91790cd33e5ebdf206472ed0b0569f95ffc4'
    base=np.load(io.BytesIO(raw),allow_pickle=False)['weights'];assert base.shape==(260,18)
    return env,base,native,archived
env,BASE,NATIVE,ARCHIVE=recover_original()
names=env['names'];F=env['feat'];actions=env['actions'];S=env['samples']
assert len(names)==len(actions)==18
# The original base was trained on these structural families and possibly these
# same indexed values. The frozen calibration samples are excluded ONLY from
# this new update corpus. Final 36 structural and six exact source goals unused.
practice=np.array([[F(S[3*i+j]['statement'],S[3*i+j]['n']) for j in [0,1]] for i in range(18)])
calibration=np.array([F(S[3*i+2]['statement'],S[3*i+2]['n']) for i in range(18)])
def probs(X,w):
    z=X@w;z-=z.max(axis=1,keepdims=True);r=np.exp(z);return r/r.sum(axis=1,keepdims=True)
def measure(w):
    q=probs(calibration,w);return -np.log(np.maximum(q[np.arange(18),np.arange(18)],1e-15))
def match(w):
    return int((np.argmax(calibration@w,axis=1)==np.arange(18)).sum())
def update(w,a):
    x=practice[a];w=w.copy()
    for _ in range(6):
        p=probs(x,w);p[:,a]-=1;w-=.35*(x.T@p/len(x)+.0001*w)
    return w
def wsha(w):return H(w.tobytes())
def episode(seed,split):
    rng=np.random.default_rng(seed);w=BASE.copy();order=rng.permutation(18)[:12].tolist();rows=[]
    for step,a in enumerate(order):
        s=measure(w);h=wsha(w);c=match(w);n=update(w,a);t=measure(n)
        rows.append({'episode':seed,'split':split,'step':step,'state':s.tolist(),'action':a,'action_name':names[a],'next_state':t.tolist(),'before_worker_sha':h,'after_worker_sha':wsha(n),'before_match':c,'after_match':match(n),'practice_ids':[S[3*a+j]['name'] for j in [0,1]],'update_count':6})
        w=n
    return rows
def arrays(rows):
    s=np.array([r['state'] for r in rows]);a=np.array([r['action'] for r in rows]);t=np.array([r['next_state'] for r in rows]);return s,a,t
def fit(train,val,test):
    s,a,t=arrays(train);sv,av,tv=arrays(val);st,at,tt=arrays(test)
    center=s.mean(0);scale=np.maximum(s.std(0),1e-6);ds=max(float((t-s).std()),1e-7)
    d=18;latent=16;rng=np.random.default_rng(77219)
    weights={'E':rng.normal(0,.06,(d,latent)),'eb':np.zeros(latent),'P':rng.normal(0,.06,(latent+d,latent)),'pb':np.zeros(latent),'D':rng.normal(0,.06,(latent,d)),'db':np.zeros(d)}
    emaE=weights['E'].copy();emaeb=weights['eb'].copy();m={k:np.zeros_like(v) for k,v in weights.items()};v={k:np.zeros_like(v) for k,v in weights.items()}
    def predict(x,act,w):
        z=np.tanh(((x-center)/scale)@w['E']+w['eb']);inp=np.c_[z,np.eye(d)[act]];pred=np.tanh(inp@w['P']+w['pb']);return x+ds*(pred@w['D']+w['db'])
    def mae(p,y):return float(np.mean(np.abs(p-y)))
    init=mae(predict(sv,av,weights),tv);best=None;bestloss=float('inf');step=0
    for ep in range(220):
        for ids in np.array_split(rng.permutation(len(s)),9):
            step+=1;n=len(ids);x=(s[ids]-center)/scale;y=(t[ids]-center)/scale;delta=(t[ids]-s[ids])/ds;z=np.tanh(x@weights['E']+weights['eb']);inp=np.c_[z,np.eye(d)[a[ids]]];pred=np.tanh(inp@weights['P']+weights['pb']);out=pred@weights['D']+weights['db'];target=np.tanh(y@emaE+emaeb)
            go=2*(out-delta)/(n*d);gz=(go@weights['D'].T+.05*2*(pred-target)/(n*latent))*(1-pred*pred);gz0=(gz@weights['P'].T)[:,:latent]*(1-z*z)
            grad={'D':pred.T@go,'db':go.sum(0),'P':inp.T@gz,'pb':gz.sum(0),'E':x.T@gz0,'eb':gz0.sum(0)}
            for k in weights:
                m[k]=.9*m[k]+.1*grad[k];v[k]=.999*v[k]+.001*grad[k]**2;weights[k]-=.003*(m[k]/(1-.9**step))/(np.sqrt(v[k]/(1-.999**step))+1e-8)
            emaE=.99*emaE+.01*weights['E'];emaeb=.99*emaeb+.01*weights['eb']
        loss=mae(predict(sv,av,weights),tv)
        if loss<bestloss:bestloss=loss;best={k:x.copy() for k,x in weights.items()};best_ema=(emaE.copy(),emaeb.copy());bestep=ep+1
    means=np.array([(t-s)[a==i].mean(0) for i in range(d)])
    simple=st+means[at]
    # Strong linear comparator with state/action interactions, same train only.
    def design(x,ac):
        z=(x-center)/scale;hot=np.eye(d)[ac];return np.c_[np.ones(len(x)),z,hot,(z[:,:,None]*hot[:,None,:]).reshape(len(x),-1)]
    X=design(s,a);Y=(t-s)/ds;ridge=np.linalg.solve(X.T@X+np.eye(X.shape[1])*.1,X.T@Y)
    pred=predict(st,at,best)
    res={'train_transitions':len(train),'validation_transitions':len(val),'heldout_episode_transitions':len(test),'init_val_mae':init,'best_epoch':bestep,'best_val_mae':bestloss,'test_identity_mae':mae(st,tt),'test_per_action_mean_mae':mae(simple,tt),'test_ridge_mae':mae(st+ds*(design(st,at)@ridge),tt),'test_learned_mae':mae(pred,tt),'test_learned_rmse':float(np.sqrt(np.mean((pred-tt)**2))),'model_parameters':sum(x.size for x in best.values())+best_ema[0].size+best_ema[1].size}
    checkpoint={**best,'emaE':best_ema[0],'emaeb':best_ema[1],'state_center':center,'state_scale':scale,'delta_scale':np.array(ds)}
    return res,checkpoint,lambda s,a:predict(s,a,best)
def machine_trial(seed,predict,write_native=None):
    # Entire new clone trajectory, unseen by teacher train/validation/test.
    rng=np.random.default_rng(seed);warm=rng.permutation(18)[:6].tolist();w=BASE.copy()
    for a in warm:w=update(w,a)
    before=measure(w);pred=predict(np.tile(before,(18,1)),np.arange(18));scores=-pred.mean(1);order=np.argsort(-scores,kind='stable').tolist()
    chosen=order[0];directive={'action_id':chosen,'family':names[chosen],'scores':[{'action_id':i,'family':names[i],'predicted_mean_next_loss':float(-scores[i])} for i in order],'state':before.tolist(),'selected_training_ids':[S[3*chosen+j]['name'] for j in [0,1]],'warmup_action_ids':warm}
    # Commit the learned choice in trace and actually execute it before evaluating
    # independent posthoc comparator clones (not used to choose the course).
    afterW=update(w,chosen);after=measure(afterW)
    oracle=[float(measure(update(w,a)).mean()) for a in range(18)]
    observed=float(after.mean());assert np.isclose(observed,oracle[chosen])
    assert chosen==int(np.argmax(scores))
    # Fresh conditional proof request to specialist: independent unseen n outside
    # indexed training and original final frozen holdouts. Choose worker's actual
    # top existing action, do not hand supply a new proof or assume validity.
    n=3000001+seed;statement=env['goal'](chosen,n);x=F(statement,n);q=x@afterW;rank=np.argsort(-q,kind='stable').tolist();selected=int(rank[0]);name='teacher_dispatch_'+str(seed);native=env['pre']+'theorem '+name+' : '+statement+' := by '+actions[selected]+'\n#print axioms '+name+'\nend WilsonMillion\n'
    if write_native is not None:write_native.write_text(native)
    return {'seed':seed,'directive':directive,'before_mean_loss':float(before.mean()),'actual_next_state':after.tolist(),'actual_next_mean_loss':observed,'oracle_action':int(np.argmin(oracle)),'oracle_mean_loss':min(oracle),'oracle_all_action_means':oracle,'regret':observed-min(oracle),'before_known_match':match(w),'after_known_match':match(afterW),'actual_worker_sha_before':wsha(w),'actual_worker_sha_after':wsha(afterW),'native_request':{'goal':statement,'worker_ranking':[{'action_id':int(i),'family':names[i],'score':float(q[i])} for i in rank],'selected_action_id':selected,'selected_tactic':actions[selected],'source_sha256':H(native.encode()),'status':'unverified-new-request'}}
def run():
    before={p.name:digest(p) for p in P.iterdir() if p.name.startswith('phys-')};assert len(before)>=5
    boundaries={'train':list(range(17000,17036)),'validation':list(range(18000,18008)),'test':list(range(19000,19008))}
    rows={k:[r for seed in seeds for r in episode(seed,k)] for k,seeds in boundaries.items()}
    res,cp,predict=fit(rows['train'],rows['validation'],rows['test']);np.savez(P/'conditional-teacher-adapter.npz',**cp)
    native_dir=P/'teacher-native-requests';native_dir.mkdir(exist_ok=True)
    trials=[machine_trial(seed,predict,native_dir/f'task-{seed}.lean') for seed in [20070,20071,20072]]
    for p,h in before.items():assert digest(P/p)==h
    record={'author':'Uncle Ted.','source_sample_sha':H(NATIVE.encode()),'archived_schema_count':len(ARCHIVE),'base_worker_checkpoint_sha':'aae83dab00a3525d58d9f335a72d91790cd33e5ebdf206472ed0b0569f95ffc4','original_teacher_unchanged':True,'registered_actions':names,'state_definition':'18 separate archived-calibration cross-entropy losses (known previously accepted action), not physical theorem skill or new native validity','calibration_ids':[S[3*i+2]['name'] for i in range(18)],'practice_ids':[S[3*i+j]['name'] for i in range(18) for j in [0,1]],'episode_seed_boundaries':boundaries,'base_known_match':match(BASE),'base_mean_loss':float(measure(BASE).mean()),'metrics':res,'machine_trials':trials,'adapter_file_sha256':digest(P/'conditional-teacher-adapter.npz'),'scope':'Real local SGD state transitions, new teacher latent prediction adapter trained on exact archive action labels; no final assessment statements used; no claim physical gap, novel reason/proof creativity or generalized teacher. Calibration examples numeric siblings and initial base trained on indexed families; not an unseen theorem exam.'}
    (P/'teacher-transition-readout.json').write_text(json.dumps({'summary':record,'transitions':rows},allow_nan=False)+'\n')
    (P/'teacher-summary.json').write_text(json.dumps(record,indent=2,allow_nan=False)+'\n')
    print(json.dumps({k:v for k,v in record.items() if k!='machine_trials'},indent=2))
    for x in trials:print('MACHINE',x['seed'],x['directive']['action_id'],x['directive']['family'],x['before_mean_loss'],x['actual_next_mean_loss'],x['oracle_action'],x['regret'],x['native_request']['selected_action_id'])
if __name__=='__main__':run()
