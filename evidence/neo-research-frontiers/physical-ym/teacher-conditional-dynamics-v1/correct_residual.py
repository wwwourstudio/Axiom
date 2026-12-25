"""One bounded corrective residual-latent teacher experiment. Author: Uncle Ted.
Same frozen transition split, ridge skip; select residual blend using validation
only; run previously frozen episode test once. No model promotion."""
import json,pathlib,hashlib
import numpy as np
P=pathlib.Path(__file__).parent
H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
r=json.loads((P/'teacher-transition-readout.json').read_text());rows=r['transitions']
def arrays(rows):return np.array([r['state'] for r in rows]),np.array([r['action'] for r in rows]),np.array([r['next_state'] for r in rows])
s,a,t=arrays(rows['train']);sv,av,tv=arrays(rows['validation']);st,at,tt=arrays(rows['test'])
assert len(s)==432 and len(sv)==len(st)==96
assert set(r['episode'] for r in rows['train']).isdisjoint(r['episode'] for r in rows['test']+rows['validation'])
center=s.mean(0);scale=np.maximum(s.std(0),1e-6);ds=max(float((t-s).std()),1e-7);d=18;h=16
def design(x,ac):
    z=(x-center)/scale;hot=np.eye(d)[ac];return np.c_[np.ones(len(x)),z,hot,(z[:,:,None]*hot[:,None,:]).reshape(len(x),-1)]
X=design(s,a);Y=(t-s)/ds;ridge=np.linalg.solve(X.T@X+np.eye(X.shape[1])*.1,X.T@Y)
def base(x,ac):return x+ds*(design(x,ac)@ridge)
train_base=base(s,a);val_base=base(sv,av);test_base=base(st,at)
rs=max(float((t-train_base).std()),1e-8)
rng=np.random.default_rng(940773);w={'E':rng.normal(0,.06,(d,h)),'eb':np.zeros(h),'P':rng.normal(0,.06,(h+d,h)),'pb':np.zeros(h),'D':rng.normal(0,.06,(h,d)),'db':np.zeros(d)}
emaE=w['E'].copy();emaeb=w['eb'].copy();m={k:np.zeros_like(z) for k,z in w.items()};v={k:np.zeros_like(z) for k,z in w.items()}
def resid(x,ac,w):
    z=np.tanh(((x-center)/scale)@w['E']+w['eb']);pred=np.tanh(np.c_[z,np.eye(d)[ac]]@w['P']+w['pb']);return rs*(pred@w['D']+w['db'])
mae=lambda x,y:float(np.mean(np.abs(x-y)))
base_val=mae(val_base,tv);best_val=base_val;best=None;best_weight=0.;bestep=0;step=0;history=[]
for ep in range(140):
    for ids in np.array_split(rng.permutation(len(s)),9):
        step+=1;n=len(ids);x=(s[ids]-center)/scale;y=(t[ids]-center)/scale;delta=(t[ids]-train_base[ids])/rs
        z=np.tanh(x@w['E']+w['eb']);inp=np.c_[z,np.eye(d)[a[ids]]];pred=np.tanh(inp@w['P']+w['pb']);out=pred@w['D']+w['db'];target=np.tanh(y@emaE+emaeb)
        go=2*(out-delta)/(n*d);gz=(go@w['D'].T+.05*2*(pred-target)/(n*h))*(1-pred*pred);gz0=(gz@w['P'].T)[:,:h]*(1-z*z)
        grad={'D':pred.T@go,'db':go.sum(0),'P':inp.T@gz,'pb':gz.sum(0),'E':x.T@gz0,'eb':gz0.sum(0)}
        for k in w:
            m[k]=.9*m[k]+.1*grad[k];v[k]=.999*v[k]+.001*grad[k]**2;w[k]-=.003*(m[k]/(1-.9**step))/(np.sqrt(v[k]/(1-.999**step))+1e-8)
        emaE=.99*emaE+.01*w['E'];emaeb=.99*emaeb+.01*w['eb']
    z=resid(sv,av,w);vals={str(blend):mae(val_base+blend*z,tv) for blend in [.25,.5,1.]}
    history.append({'epoch':ep+1,'validation_mae':vals})
    for blend in [.25,.5,1.]:
        loss=vals[str(blend)]
        # Predeclared min 1% improvement over ridge on validation.
        if loss<best_val and loss<=.99*base_val:best_val=loss;best_weight=blend;best={k:x.copy() for k,x in w.items()};best_ema=(emaE.copy(),emaeb.copy());bestep=ep+1
# Final test not accessed by model selection. If val refuses residual, use pure
# ridge and report no residual candidate instead of trying test alternatives.
base_test=mae(test_base,tt);test=base_test if best is None else mae(test_base+best_weight*resid(st,at,best),tt)
promote=False # Research-only; even beating ridge does not establish physical skill.
result={'author':'Uncle Ted.','training_transition_sha256':H(P/'teacher-transition-readout.json'),'baseline_validation_ridge_mae':base_val,'selected_validation_mae':best_val,'validation_selected_blend':best_weight,'selected_epoch':bestep,'heldout_ridge_mae':base_test,'heldout_selected_mae':test,'improved_on_heldout':bool(best is not None and test<base_test),'promote':promote,'validation_history':history,'scope':'One residual-latent correction on frozen original real transition split; one final test evaluation, no physical theorem labels or proof invention. No final original6/structural36 use.'}
if best is not None:
    np.savez(P/'conditional-residual-experimental.npz',**best,emaE=best_ema[0],emaeb=best_ema[1],state_center=center,state_scale=scale,delta_scale=np.array(ds),residual_scale=np.array(rs),ridge=ridge,blend=np.array(best_weight))
    result['candidate_sha256']=H(P/'conditional-residual-experimental.npz')
(P/'corrective-readout.json').write_text(json.dumps(result,indent=2,allow_nan=False)+'\n')
print(json.dumps({k:v for k,v in result.items() if k!='validation_history'},indent=2))
