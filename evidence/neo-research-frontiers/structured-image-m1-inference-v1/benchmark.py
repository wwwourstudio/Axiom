import base64,io,time,hashlib,statistics,platform,json,itertools,sys
import numpy as np
import mlx.core as mx
raw=base64.b64decode(sys.stdin.read())
assert hashlib.sha256(raw).hexdigest()=="7286756a2933dd898079a1cdb7807c6fe852181af314ff307af466fc68f7ee86"
assert mx.metal.is_available()
m=np.load(io.BytesIO(raw),allow_pickle=False)
W=[m["w"+str(i)] for i in range(6)];pal=m["palette"];cent=m["centers"];rad=m["radii"]
P=np.array([p for p in itertools.product(range(4),range(5),range(5),range(2),range(3)) if (p[1]+p[0])%5==0 or (p[2]+2*p[0]+3*p[3])%7==0])
assert len(P)==192
sx=(np.arange(32,dtype=np.float32)+.5)/32*2-1
xx,yy=np.meshgrid(sx,sx);grid=np.stack([xx,yy],axis=-1)
def feat(s,q,z):
 xy=np.clip((grid-cent[q])/rad[z],-3,3);x=xy[...,0];y=xy[...,1];one=np.broadcast_to(np.eye(4,dtype=np.float32)[s],(32,32,4))
 return np.concatenate([one,x[...,None],y[...,None],(x*x)[...,None],(y*y)[...,None],(x*y)[...,None]],axis=-1).reshape(-1,9)
chunks=[]
for pp in np.array_split(P,12):
 f=np.concatenate([feat(s,q,z) for s,c,q,z,b in pp]);fg=pal[pp[:,1]][:,None,None,:];bg=pal[5+pp[:,4]][:,None,None,:];chunks.append((f,fg,bg))
def cpu():
 out=[]
 for f,fg,bg in chunks:
  h=np.maximum(f@W[0]+W[1],0);h=np.maximum(h@W[2]+W[3],0);a=(1/(1+np.exp(-np.clip(h@W[4]+W[5],-30,30)))).reshape(-1,32,32,1)
  out.append(np.clip(a*fg+(1-a)*bg,0,1))
 return out
mx.set_default_device(mx.gpu);mw=[mx.array(w) for w in W];mc=[tuple(mx.array(v) for v in c) for c in chunks]
mx.eval(*mw,*[x for c in mc for x in c]);mx.synchronize()
def gpu():
 out=[]
 for f,fg,bg in mc:
  h=mx.maximum(f@mw[0]+mw[1],0);h=mx.maximum(h@mw[2]+mw[3],0);a=(1/(1+mx.exp(-mx.clip(h@mw[4]+mw[5],-30,30)))).reshape(-1,32,32,1)
  p=mx.clip(a*fg+(1-a)*bg,0,1);mx.eval(p);out.append(p)
 mx.synchronize()
 return out
c=cpu();g=gpu();cn=np.concatenate(c);gn=np.concatenate([np.array(x) for x in g])
delta=float(np.max(np.abs(cn-gn)));mean=float(np.mean(np.abs(cn-gn)))
assert delta<1e-4
ct=[];gt=[]
for k in range(3):
 t=time.perf_counter();c=cpu();ct.append(time.perf_counter()-t)
 t=time.perf_counter();g=gpu();gt.append(time.perf_counter()-t)
device=mx.device_info() if hasattr(mx,"device_info") else str(mx.gpu)
print(json.dumps(dict(machine=platform.machine(),metal_available=mx.metal.is_available(),device=str(device),default_device=str(mx.default_device()),numpy=np.__version__,heldout=192,batch=16,passes=3,cpu_seconds=ct,gpu_seconds=gt,speedup=statistics.median(ct)/statistics.median(gt),max_rgb_delta=delta,mean_rgb_delta=mean,sync="mx.eval each batch and mx.synchronize; resident inputs/matrices; CPU and GPU exact same math; excludes feature creation/transfers",checkpoint_sha256=hashlib.sha256(raw).hexdigest())))
