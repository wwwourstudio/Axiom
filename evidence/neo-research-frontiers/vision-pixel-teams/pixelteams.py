import json,time,numpy as np,pathlib
from sklearn.datasets import load_digits
from sklearn.model_selection import train_test_split
root=pathlib.Path('/tmp/neo-vision-digits');z=np.load(root/'million-visual-adapter.npz')
D=load_digits();X=D.data.astype(np.float32)/16;y=D.target
tr,te=train_test_split(np.arange(len(y)),test_size=.25,random_state=8127,stratify=y)
assert np.array_equal(te,z['test_ids'])
enrolled=np.concatenate([tr[y[tr]<8],z['lesson_ids']]);assert not set(enrolled)&set(te)
W=[z[f'w{i}'] for i in range(4)];b=[z[f'b{i}'] for i in range(4)]
def global_predict(x):
 h=x
 for i in range(4):
  q=h@W[i]+b[i];h=1/(1+np.exp(-np.clip(q,-30,30))) if i==3 else np.tanh(q)
 return h
rng=np.random.default_rng(61991)
M=1000;D=64
def feat(inp,mask,g):return np.concatenate([inp,mask.astype(np.float32),g,np.ones((len(inp),1),np.float32)],axis=1)
def metric(a,b,mask):
 i=((a>=.5)&(b>=.5)).sum(1);u=((a>=.5)|(b>=.5)).sum(1)
 return {'full_mse':float(np.mean((a-b)**2)),'missing_mse':float(np.mean((a-b)[~mask]**2)),'foreground_iou':float(np.mean(i/np.maximum(1,u)))}
ridge=20;heads=[];direct=[];train_start=time.perf_counter();note_id=[];note_src=[];note_masks=[];note_target=[]
for p in range(D):
 ids=rng.choice(enrolled,M);target=X[ids];rate=rng.uniform(.3,.75,(M,1));mask=rng.random(target.shape)>rate;mask[:,p]=False
 inp=target*mask;g=global_predict(inp);f=feat(inp,mask,g);f0=f[:,:128];f0=np.concatenate([f0,np.ones((M,1),np.float32)],axis=1)
 h=np.linalg.solve(f.T@f+ridge*np.eye(f.shape[1]),f.T@(target[:,p]-g[:,p]))
 h0=np.linalg.solve(f0.T@f0+ridge*np.eye(f0.shape[1]),f0.T@target[:,p])
 heads.append(h);direct.append(h0);note_id.extend([p]*M);note_src.extend(ids.tolist());note_masks.extend(np.packbits(mask,axis=1).tolist());note_target.extend(target[:,p].tolist())
heads=np.asarray(heads).T;direct=np.asarray(direct).T
def eval_mask(mask):
 a=X[te];m=mask[te];inp=a*m;g=global_predict(inp);f=feat(inp,m,g);f0=np.concatenate([inp,m.astype(np.float32),np.ones((len(inp),1),np.float32)],axis=1)
 baseline=np.where(m,a,g);pixel=np.where(m,a,np.clip(f0@direct,0,1));hybrid=np.where(m,a,np.clip(g+f@heads,0,1))
 return {'global_preserve_known':metric(a,baseline,m),'independent_pixel':metric(a,pixel,m),'context_pixel_hybrid':metric(a,hybrid,m)}
report={}
for rate in [.3,.5,.7,.85]:
 R=np.random.default_rng(int(rate*1000)+11999)
 report[str(rate)]=eval_mask(R.random(X.shape)>rate)
block=np.ones(X.shape,dtype=bool);block[:,16:48]=False;report['middle_half_occluded']=eval_mask(block)
out={'pixel_teams':64,'examples_per_team':M,'total_examples':64*M,'shared_context':'frozen global visual adapter + observed mask; local specialist residual ridge','seconds':time.perf_counter()-train_start,'results':report}
np.savez_compressed(root/'pixel-team-adapter.npz',context_heads=heads,direct_heads=direct,test_ids=te)
np.savez_compressed(root/'pixel-team-notes.npz',pixel_id=np.array(note_id,np.uint8),source_id=np.array(note_src,np.uint16),mask_bits=np.array(note_masks,np.uint8),target=np.array(note_target,np.float32))
(root/'pixel-team-readout.json').write_text(json.dumps(out,indent=2));print(json.dumps(out,indent=2))

