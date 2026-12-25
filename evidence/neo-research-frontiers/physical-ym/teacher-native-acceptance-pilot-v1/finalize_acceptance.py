"""Native acceptance teacher pilot finalization. Author: Uncle Ted.
Consumes independent exact Lean results on fresh registered conditional variants.
No confidence-only outcome substitution; no original or final-holdout tasks.
"""
import hashlib,json,pathlib,sys
import numpy as np
from prepare_acceptance import P,WEAK,BASE,PRACTICE,CAL,CX,names,actions,update,ranks,proposals
H=lambda b:hashlib.sha256(b).hexdigest()
ALLOW={'propext','Classical.choice','Quot.sound'}
def before_hash(w):return H(w.tobytes().hex().encode())
manifest=json.loads((P/'acceptance-pilot-manifest.json').read_text())
source=(P/'acceptance-pilot.lean').read_bytes();assert H(source)==manifest['source_sha256']
def parse_grade(path):
    obj=json.loads(path.read_text())
    assert obj['source_sha256']==manifest['source_sha256']
    rr=obj.get('records',obj.get('rows'))
    assert isinstance(rr,list) and len(rr)==len(manifest['manifest'])==144
    by={r['name'].split('.')[-1]:r for r in rr}
    assert set(by)=={r['name'] for r in manifest['manifest']}
    for r in by.values():
        assert isinstance(r['pass'],bool)
        if r['pass']:assert isinstance(r['axioms'],list) and set(r['axioms'])<=ALLOW
    assert all(by['pilot_'+x['id']]['pass'] for x in PRACTICE), 'Practice not all native accepted; no provisional training may count'
    assert all(by[f'pilot_cal_{i}_act_{t["family"]}']['pass'] for i,t in enumerate(CAL)), 'Calibration control failed; no silent adjustment'
    return obj,by
def learner_state(w,kind,history,lookup):
    z=CX@w;rr=np.argsort(-z,axis=1,kind='stable');top=rr[:,0].tolist();native=[float(lookup[f'pilot_cal_{i}_act_{a}']['pass']) for i,a in enumerate(top)]
    margin=np.tanh(z[np.arange(len(top)),rr[:,0]]-z[np.arange(len(top)),rr[:,1]])
    encoded=np.r_[native,margin,np.asarray(history)/8.,float(kind=='strong_saved_million'),sum(history)/8.]
    return encoded,top,native
def make_rows(lookup):
    out=[]
    original=manifest['provisional_trajectories'];i=0
    for j,kind in enumerate(['weak_seeded_initial','strong_saved_million']):
        for split,start,count in [('train',31000,6),('validation',32000,2),('test',33000,2)]:
            for seed in range(start+j*100,start+j*100+count):
                w=(WEAK if kind=='weak_seeded_initial' else BASE).copy();history=np.zeros(18);order=np.random.default_rng(seed).permutation(18)[:8].tolist()
                for step,a in enumerate(order):
                    prev,top,accepted=learner_state(w,kind,history,lookup)
                    h=before_hash(w);n=update(w,a);history[a]+=1
                    nxt,aftertop,after=learner_state(n,kind,history,lookup);ref=original[i];i+=1
                    assert (kind,seed,split,step,a,top,aftertop,h,before_hash(n))==(ref['base_kind'],ref['seed'],ref['split'],ref['step'],ref['action'],ref['before_top1'],ref['after_top1'],ref['before_weight_hash_hex'],ref['after_weight_hash_hex'])
                    out.append({'base_kind':kind,'episode':seed,'split':split,'step':step,'action':a,'action_name':names[a],'before_native':accepted,'after_native':after,'before_top1':top,'after_top1':aftertop,'state':prev.tolist(),'next_state':nxt.tolist(),'before_worker_sha256':H(w.tobytes()),'after_worker_sha256':H(n.tobytes())})
                    w=n
    assert i==len(original)==160
    return out
def arr(rows):
    return np.array([r['state'] for r in rows]),np.array([r['action'] for r in rows]),np.array([r['next_state'] for r in rows]),np.array([r['after_native'] for r in rows])
def fit(rows):
    tr=[r for r in rows if r['split']=='train'];va=[r for r in rows if r['split']=='validation'];te=[r for r in rows if r['split']=='test'];s,a,t,y=arr(tr);sv,av,tv,yv=arr(va);st,at,tt,yt=arr(te)
    width=s.shape[1];k=6;h=12;actionsN=18
    center=s.mean(0);scale=np.maximum(s.std(0),.05)
    rng=np.random.default_rng(227740)
    w={'E':rng.normal(0,.05,(width,h)),'eb':np.zeros(h),'P':rng.normal(0,.05,(h+actionsN,h)),'pb':np.zeros(h),'D':rng.normal(0,.05,(h,k)),'db':np.zeros(k)}
    emaE=w['E'].copy();emaeb=w['eb'].copy();m={k:np.zeros_like(v) for k,v in w.items()};v={k:np.zeros_like(v) for k,v in w.items()};step=0
    sig=lambda x:1/(1+np.exp(-np.clip(x,-30,30)))
    def pred(state,act,w):
        z=np.tanh(((state-center)/scale)@w['E']+w['eb']);p=np.tanh(np.c_[z,np.eye(actionsN)[act]]@w['P']+w['pb']);return sig(p@w['D']+w['db'])
    brier=lambda x,y:float(np.mean((x-y)**2))
    bestloss=float('inf');best=None;bestep=0
    for ep in range(180):
        for ids in np.array_split(rng.permutation(len(s)),6):
            step+=1;n=len(ids);z0=(s[ids]-center)/scale;z=np.tanh(z0@w['E']+w['eb']);inp=np.c_[z,np.eye(actionsN)[a[ids]]];latent=np.tanh(inp@w['P']+w['pb']);out=sig(latent@w['D']+w['db']);target=np.tanh(((t[ids]-center)/scale)@emaE+emaeb)
            go=(out-y[ids])/(n*k);gz=(go@w['D'].T+.05*2*(latent-target)/(n*h))*(1-latent**2);gz0=(gz@w['P'].T)[:,:h]*(1-z*z)
            gr={'D':latent.T@go,'db':go.sum(0),'P':inp.T@gz,'pb':gz.sum(0),'E':z0.T@gz0,'eb':gz0.sum(0)}
            for key in w:
                m[key]=.9*m[key]+.1*gr[key];v[key]=.999*v[key]+.001*gr[key]**2;w[key]-=.003*(m[key]/(1-.9**step))/(np.sqrt(v[key]/(1-.999**step))+1e-8)
            emaE=.99*emaE+.01*w['E'];emaeb=.99*emaeb+.01*w['eb']
        loss=brier(pred(sv,av,w),yv)
        if loss<bestloss:bestloss=loss;best={key:x.copy()for key,x in w.items()};best_ema=(emaE.copy(),emaeb.copy());bestep=ep+1
    delta=y-s[:,:k]
    means={};overall=delta.mean(0)
    for a0 in range(actionsN):
        for kind in [0,1]:
            keep=(a==a0)&(s[:,-2]==kind);fallback=(a==a0)
            means[a0,kind]=delta[keep].mean(0) if keep.any() else (delta[fallback].mean(0) if fallback.any() else overall)
    meanpred=np.clip(st[:,:k]+np.array([means[int(a0),int(x[-2])] for x,a0 in zip(st,at)]),0,1)
    def design(x,a0):
        z=(x-center)/scale;hot=np.eye(actionsN)[a0]
        return np.c_[np.ones(len(x)),z,hot,(z[:,:,None]*hot[:,None,:]).reshape(len(x),-1)]
    X=design(s,a);ridge=np.linalg.solve(X.T@X+np.eye(X.shape[1])*1.,X.T@delta)
    ridgepred=np.clip(st[:,:k]+design(st,at)@ridge,0,1);net=pred(st,at,best)
    metrics={'train':len(tr),'validation':len(va),'test':len(te),'val_selected_epoch':bestep,'validation_brier':bestloss,'heldout_brier_no_change':brier(st[:,:k],yt),'heldout_brier_action_mean':brier(meanpred,yt),'heldout_brier_ridge':brier(ridgepred,yt),'heldout_brier_latent_teacher':brier(net,yt),'heldout_teacher_threshold_accuracy':float(((net>=.5)==yt).mean()),'heldout_native_acceptance_rate':float(yt.mean()),'parameters':sum(x.size for x in best.values())+best_ema[0].size+best_ema[1].size}
    eligible=metrics['heldout_brier_latent_teacher']<min(metrics['heldout_brier_no_change'],metrics['heldout_brier_action_mean'],metrics['heldout_brier_ridge'])
    cp={**best,'emaE':best_ema[0],'emaeb':best_ema[1],'state_center':center,'state_scale':scale}
    return metrics,eligible,cp,lambda x,a:pred(x,a,best)
def machine_trials(predict,lookup):
    trials=[]
    for j,kind in enumerate(['weak_seeded_initial','strong_saved_million']):
        for seed in [34000+j*100,34001+j*100]:
            w=(WEAK if kind=='weak_seeded_initial' else BASE).copy();history=np.zeros(18);warm=np.random.default_rng(seed).permutation(18)[:6].tolist()
            for a in warm:w=update(w,a);history[a]+=1
            state,top,before=learner_state(w,kind,history,lookup)
            q=predict(np.tile(state,(18,1)),np.arange(18));scores=q.mean(1);rank=np.argsort(-scores,kind='stable').tolist()
            # Two distinct machine-selected courses, evaluated on independent clones.
            choices=rank[:2];out=[]
            for a in choices:
                n=update(w,a);hh=history.copy();hh[a]+=1;nxt,top_after,after=learner_state(n,kind,hh,lookup)
                out.append({'action':a,'family':names[a],'predicted_acceptance':float(scores[a]),'actual_native_acceptance_before':before,'actual_native_acceptance_after':after,'top1_after':top_after,'worker_sha_after':H(n.tobytes())})
            oracle=[]
            for a in range(18):
                hh=history.copy();hh[a]+=1;n=update(w,a);oracle.append(float(np.mean(learner_state(n,kind,hh,lookup)[2])))
            trials.append({'kind':kind,'seed':seed,'ranked_actions':[{'id':a,'family':names[a],'predicted_native_acceptance':float(scores[a])} for a in rank],'two_experimental_directives':out,'oracle_action':int(np.argmax(oracle)),'oracle_rate':max(oracle),'oracle_rates':oracle})
    return trials
def main():
    grade,lookup=parse_grade(pathlib.Path(sys.argv[1]));rows=make_rows(lookup)
    counts={}
    for split in ['train','validation','test']:
        rr=[r for r in rows if r['split']==split];changed=sum(r['before_native']!=r['after_native'] for r in rr);acc=[v for r in rr for v in r['after_native']];gain=sum(sum(r['after_native'])>sum(r['before_native']) for r in rr);loss=sum(sum(r['after_native'])<sum(r['before_native']) for r in rr)
        counts[split]={'transitions':len(rr),'changed':changed,'gain':gain,'loss':loss,'accepted':int(sum(acc)),'total':len(acc)}
    eligible_data=counts['train']['changed']>=10 and all(0<x['accepted']<x['total'] and x['changed']>0 for x in counts.values())
    out={'author':'Uncle Ted.','scope':'Actual native conditional proof top1 acceptance transitions, alpha-renamed numerical variants; no physical gap claim, no original/frozen final assessment use','source_sha256':manifest['source_sha256'],'native_grade_file_sha256':H(pathlib.Path(sys.argv[1]).read_bytes()),'native_outcome_counts':counts,'sufficient_transition_data':eligible_data,'state_definition':'6 exact native-acceptance bits, 6 worker top1 margin signals, registered practice-history counts, base kind and step; target 6 actual next-acceptance bits','strong_base_sha':H(BASE.tobytes()),'weak_initial_sha':H(WEAK.tobytes()),'transitions':rows}
    if eligible_data:
        metrics,eligible,cp,predict=fit(rows);out['metrics']=metrics;out['beats_all_baselines']=eligible
        np.savez(P/'native-acceptance-teacher-candidate.npz',**cp);out['candidate_sha256']=H((P/'native-acceptance-teacher-candidate.npz').read_bytes())
        out['experimental_machine_trials']=machine_trials(predict,lookup);out['promote']=False
    else:out['reason']='Too few actual changed states or no native success/failure variation; no teacher fit or directive';out['promote']=False
    (P/'native-acceptance-teacher-readout.json').write_text(json.dumps(out,indent=2,allow_nan=False)+'\n')
    print(json.dumps({k:v for k,v in out.items()if k!='transitions' and k!='experimental_machine_trials'},indent=2))
    if 'experimental_machine_trials' in out:
        for r in out['experimental_machine_trials']:print('MACHINE',r['kind'],r['seed'],[(x['action'],sum(x['actual_native_acceptance_before']),sum(x['actual_native_acceptance_after']))for x in r['two_experimental_directives']],r['oracle_action'],r['oracle_rate'])
if __name__=='__main__':main()
