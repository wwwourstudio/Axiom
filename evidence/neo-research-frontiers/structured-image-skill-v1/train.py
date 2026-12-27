# Author: Uncle Ted. Original bounded synthetic structured-image training/evaluation.
import itertools,json,io,base64,hashlib,time,numpy as np
from PIL import Image,ImageDraw
seed=27122026
rng=np.random.default_rng(seed)
S=32
shape_names=("circle","square","diamond","triangle")
color_names=("red","blue","green","gold","purple")
pos_names=("center","left","right","top","bottom")
size_names=("small","large")
bg_names=("night","cream","slate")
sizes=[4,5,5,2,3]
D=sum(sizes)
P=np.array(list(itertools.product(*(range(n) for n in sizes))),dtype=np.int64)
def label(p):return " ".join((size_names[p[3]],color_names[p[1]],shape_names[p[0]],pos_names[p[2]],"on",bg_names[p[4]]))
def encode(P):
 return np.concatenate([np.eye(n,dtype=np.float32)[P[:,j]] for j,n in enumerate(sizes)],axis=1)
# Frozen before training; full combinations, geometry groups and metrics fixed.
split=[]
for s,c,p,z,b in P:
 color_holdout=(c+s)%5==0
 geom_holdout=(p+2*s+3*z)%7==0
 split.append("test_both" if color_holdout and geom_holdout else "test_color" if color_holdout else "test_geometry" if geom_holdout else "validation" if (c+s)%5==1 else "train")
split=np.array(split); tr=np.flatnonzero(split=="train"); va=np.flatnonzero(split=="validation"); te=np.flatnonzero(np.char.startswith(split,"test_"))
assert set(tr).isdisjoint(te) and set(va).isdisjoint(te)
fg0=np.array([[.92,.15,.19],[.10,.45,.95],[.18,.82,.34],[.96,.71,.14],[.67,.29,.91]],np.float32)
bg0=np.array([[.05,.07,.12],[.94,.91,.83],[.31,.37,.44]],np.float32)
cent0=np.array([[0,0],[-.43,0],[.43,0],[0,-.43],[0,.43]],np.float32)
rad0=np.array([.23,.36],np.float32)
# Teacher is a synthetic target generator, never called for prediction.
sx=(np.arange(S,dtype=np.float32)+.5)/S*2-1
xx,yy=np.meshgrid(sx,sx);grid=np.stack([xx,yy],axis=-1)
def target(p):
 s,c,q,z,b=p
 # Four deterministic subpixels per axis for original anti-aliased geometric targets.
 alpha=np.zeros((S,S),np.float32)
 for ox in [-.75,-.25,.25,.75]:
  for oy in [-.75,-.25,.25,.75]:
   x=(xx+ox/S-cent0[q,0])/rad0[z];y=(yy+oy/S-cent0[q,1])/rad0[z]
   if s==0:m=x*x+y*y<=1
   elif s==1:m=np.maximum(abs(x),abs(y))<=1
   elif s==2:m=abs(x)+abs(y)<=1
   else:m=(y>=-1)&(y<=1)&(abs(x)<=(y+1)/2)
   alpha+=m/16
 rgb=alpha[...,None]*fg0[c]+(1-alpha[...,None])*bg0[b]
 return alpha,rgb
# Generate only training targets before training; heldout targets after frozen prediction.
A=[];Y=[]
for p in P[tr]:
 a,y=target(p);A.append(a);Y.append(y)
A=np.array(A);Y=np.array(Y);X=encode(P[tr])
# Learn all palette rows directly from training pixels, using alpha supervision only during fit.
C=np.eye(5,dtype=np.float32)[P[tr,1]]
B=np.eye(3,dtype=np.float32)[P[tr,4]]
pf=np.concatenate([A[...,None]*C[:,None,None,:],(1-A[...,None])*B[:,None,None,:]],axis=-1).reshape(-1,8)
palette=np.linalg.solve(pf.T@pf+1e-4*np.eye(8),pf.T@Y.reshape(-1,3)).astype(np.float32)
# Spatial alignment parameters learned from actual mask bounding boxes, not copied from teacher.
unique={}
for i,p in enumerate(P[tr]):
 key=(int(p[0]),int(p[2]),int(p[3]));unique.setdefault(key,A[i])
cent=np.zeros((5,2),np.float32);rad=np.zeros(2,np.float32);nc=np.zeros(5,np.int64);nr=np.zeros(2,np.int64)
for (s,q,z),a in unique.items():
 loc=grid[a>=.5]
 lo=loc.min(0);hi=loc.max(0)
 cent[q]+=(lo+hi)*.5;nc[q]+=1
 rad[z]+=np.max((hi-lo)*.5)+1/S;nr[z]+=1
assert nc.min()>0 and nr.min()>0
cent/=nc[:,None];rad/=nr
# Reusable learned field conditioned only by prompt shape token and learned pose/size.
def feat(s,q,z):
 xy=np.clip((grid-cent[q])/rad[z],-3,3)
 x=xy[...,0];y=xy[...,1]
 one=np.broadcast_to(np.eye(4,dtype=np.float32)[s],(S,S,4))
 return np.concatenate([one,x[...,None],y[...,None],(x*x)[...,None],(y*y)[...,None],(x*y)[...,None]],axis=-1).reshape(-1,9)
F=np.concatenate([feat(s,q,z) for s,q,z in unique],axis=0)
Q=np.concatenate([a.reshape(-1,1) for a in unique.values()],axis=0)
def init(a,b):return (rng.standard_normal((a,b))*np.sqrt(2/a)).astype(np.float32)
W=[init(9,64),np.zeros((1,64),np.float32),init(64,64),np.zeros((1,64),np.float32),init(64,1),np.zeros((1,1),np.float32)]
m=[np.zeros_like(w) for w in W];v=[np.zeros_like(w) for w in W]
def forward(f):
 z1=f@W[0]+W[1];h1=np.maximum(z1,0)
 z2=h1@W[2]+W[3];h2=np.maximum(z2,0)
 raw=h2@W[4]+W[5];out=1/(1+np.exp(-np.clip(raw,-30,30)))
 return z1,h1,z2,h2,out
t=time.perf_counter()
losses=[]
for step in range(1,1801):
 ix=rng.integers(0,len(F),768)
 f=F[ix];q=Q[ix]
 z1,h1,z2,h2,out=forward(f)
 d=(out-q)/len(q)
 d2=(d@W[4].T)*(z2>0)
 d1=(d2@W[2].T)*(z1>0)
 grads=[f.T@d1,d1.sum(0,keepdims=True),h1.T@d2,d2.sum(0,keepdims=True),h2.T@d,d.sum(0,keepdims=True)]
 for j,g in enumerate(grads):
  m[j]=.9*m[j]+.1*g;v[j]=.999*v[j]+.001*g*g
  W[j]-=.002*(m[j]/(1-.9**step))/(np.sqrt(v[j]/(1-.999**step))+1e-8)
 if step in (1,300,600,900,1200,1500,1800):
  losses.append(float(np.mean(-q*np.log(np.clip(out,1e-7,1))-(1-q)*np.log(np.clip(1-out,1e-7,1)))))
train_seconds=time.perf_counter()-t
# Learned linear raster and nearest-neighbor baselines fit on identical image examples.
R=np.linalg.solve(X.T@X+.1*np.eye(D),X.T@Y.reshape(len(tr),-1)).astype(np.float32)
def render_model(p):
 s,c,q,z,b=p
 a=forward(feat(s,q,z))[-1].reshape(S,S,1)
 return np.clip(a*palette[c]+(1-a)*palette[5+b],0,1)
def render_linear(p):return np.clip(encode(p[None,:])@R,0,1).reshape(S,S,3)
def render_nn(p):return Y[np.argmax(X@encode(p[None,:]).ravel())]
# Freeze inference output for all validation/heldout inputs before creating their teacher images.
t=time.perf_counter()
eval_ix=np.concatenate([va,te])
preds={name:np.array([fn(P[i]) for i in eval_ix]) for name,fn in [("factored_mask",render_model),("linear_rgb",render_linear),("nearest_train",render_nn)]}
eval_seconds=time.perf_counter()-t
# Independent image-space attribute recovery: nearest of all 600 synthetic reference rasters,
# using only rendered pixels in matcher, not target label or learned model internals.
T=np.array([target(p)[1] for p in P],np.float32)
Tf=T.reshape(len(P),-1)
Tnorm=np.sum(Tf*Tf,axis=1)
At=np.array([target(P[i])[0] for i in eval_ix])
refs=T[eval_ix]
groups={}
rows=[]
for name,pred in preds.items():
 vf=pred.reshape(len(eval_ix),-1)
 match=np.argmin(np.sum(vf*vf,axis=1)[:,None]+Tnorm[None,:]-2*vf@Tf.T,axis=1)
 correct=P[match]==P[eval_ix]
 errors=np.mean(np.abs(pred-refs),axis=(1,2,3))
 # True palette labels are used only in evaluation to estimate predicted mask from RGB projection.
 fg=fg0[P[eval_ix,1]];bg=bg0[P[eval_ix,4]];ch=fg-bg
 estimate=np.sum((pred-bg[:,None,None,:])*ch[:,None,None,:],axis=-1)/np.sum(ch*ch,axis=-1)[:,None,None]
 p_mask=estimate>=.5;t_mask=At>=.5
 iou=np.sum(p_mask&t_mask,axis=(1,2))/np.maximum(1,np.sum(p_mask|t_mask,axis=(1,2)))
 for group in ["validation","test_color","test_geometry","test_both","all_test"]:
  mask=np.char.startswith(split[eval_ix],"test_") if group=="all_test" else split[eval_ix]==group
  groups.setdefault(group,{})[name]={"n":int(mask.sum()),"mae":float(errors[mask].mean()),"mask_iou":float(iou[mask].mean()),"all_attributes_exact":float(correct[mask].all(1).mean()),"attribute_accuracies":dict(zip(["shape","color","position","size","background"],correct[mask].mean(0).tolist()))}
 for k,i in enumerate(eval_ix):
  rows.append({"model":name,"index":int(i),"split":str(split[i]),"prompt":label(P[i]),"mae":float(errors[k]),"mask_iou":float(iou[k]),"predicted_prompt":label(P[match[k]]),"all_attributes_exact":bool(correct[k].all())})
a=groups["all_test"];cand=a["factored_mask"];best_mae=min(a[x]["mae"] for x in ["linear_rgb","nearest_train"]);best_exact=max(a[x]["all_attributes_exact"] for x in ["linear_rgb","nearest_train"])
qualified=bool(cand["mae"]<=.8*best_mae and cand["all_attributes_exact"]>=best_exact+.1)
# Separate actual checkpoint, all arrays needed for fixed-grammar inference. No prior model overwrite.
out=io.BytesIO();np.savez_compressed(out,**{f"w{i}":w for i,w in enumerate(W)},palette=palette,centers=cent,radii=rad,shape_names=shape_names,color_names=color_names,pos_names=pos_names,size_names=size_names,bg_names=bg_names)
checkpoint=out.getvalue()
# Contact sheet uses fixed first two examples per heldout group, no cherry-picking.
selected=np.concatenate([np.flatnonzero(split[eval_ix]==g)[:2] for g in ["test_color","test_geometry","test_both"]])
scale=3;sz=S*scale
panel=Image.new("RGB",(4*sz+16, len(selected)*(sz+16)+24),"#20252d")
draw=ImageDraw.Draw(panel)
for j,name in enumerate(["reference","linear","nearest","learned"]):draw.text((4+j*(sz+4),4),name,fill="white")
for row,k in enumerate(selected):
 for j,pix in enumerate([refs[k],preds["linear_rgb"][k],preds["nearest_train"][k],preds["factored_mask"][k]]):
  im=Image.fromarray(np.rint(pix*255).astype(np.uint8),"RGB").resize((sz,sz),Image.Resampling.NEAREST)
  panel.paste(im,(4+j*(sz+4),24+row*(sz+16)))
 draw.text((4,24+row*(sz+16)+sz),label(P[eval_ix[k]]),fill="white")
buf=io.BytesIO();panel.save(buf,format="PNG")
report=dict(scope="Fixed structured grammar renderer only; synthetic geometric target domain; no natural-language generalization, no diffusion, no external weights/provider",seed=seed,resolution=[S,S],counts={k:int((split==k).sum()) for k in np.unique(split)},parameters=int(sum(w.size for w in W)+palette.size+cent.size+rad.size),train_updates=1800,train_seconds=train_seconds,inference_seconds=eval_seconds,train_batch_bce=losses,device="cloud CPU NumPy "+np.__version__,holdout_qualified=qualified,acceptance_gate="all_test MAE <= 0.8*best baseline and exact-attribute recovery >= best baseline + 0.10",groups=groups,checkpoint_sha256=hashlib.sha256(checkpoint).hexdigest(),contact_sheet_sha256=hashlib.sha256(buf.getvalue()).hexdigest(),rows=rows,split_sha256=hashlib.sha256("\n".join(f"{i},{split[i]},{label(p)}" for i,p in enumerate(P)).encode()).hexdigest())
print(json.dumps({"report":report,"checkpoint_b64":base64.b64encode(checkpoint).decode(),"contact_sheet_b64":base64.b64encode(buf.getvalue()).decode()}))
