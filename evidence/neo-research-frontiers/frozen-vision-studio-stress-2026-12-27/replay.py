import json,sys,io,base64,hashlib,time,numpy as np
d=json.load(sys.stdin)
exec(d["geometry"],globals())
raw_d=base64.b64decode(d["diffusion"],validate=False); raw_r=base64.b64decode(d["rgb"],validate=False)
md=np.load(io.BytesIO(raw_d),allow_pickle=False); mr=np.load(io.BytesIO(raw_r),allow_pickle=False)
w=md["weights"]; a=md["alpha_bar"]; wr=mr["weights"]
assert w.shape==(20,67,3) and wr.shape==(64,3) and a.shape==(21,)
assert np.all(np.isfinite(w)) and np.all(np.isfinite(wr))
N=128; ids=np.arange(N*N); x=(ids%N).astype(np.float32)/(N-1);y=(ids//N).astype(np.float32)/(N-1)
rng=np.random.default_rng(27122026)
low=np.array([.30,.19,.08,.07,-.7,0.,0.,0.]);hi=np.array([.70,.33,.125,.14,.7,1.,1.,1.])
in_domain=rng.uniform(low,hi,(12,8)).astype(np.float32)
ood=np.array([[.10,.25,.1,.1,.0,.5,.5,.5],[.90,.25,.1,.1,.0,.5,.5,.5],[.50,.08,.1,.1,.0,.5,.5,.5],[.50,.48,.1,.1,.0,.5,.5,.5],[.50,.25,.055,.1,.0,.5,.5,.5],[.50,.25,.20,.1,.0,.5,.5,.5],[.50,.25,.10,.02,1.7,.5,.5,.5],[.50,.25,.10,.22,-1.7,.5,.5,.5]],np.float32)
P=np.vstack([in_domain,ood])
assert not any(np.any(np.all(m["training_parameters"] == p,axis=1)) or np.all(m["scene"]==p) for p in P for m in [md,mr])
def quantize(v):return np.rint(np.clip(v,0,1)*255).astype(np.uint8)
def reverse(g,seed):
 state=np.random.default_rng(seed).standard_normal((len(g),3),dtype=np.float32)
 for k in range(20,0,-1):
  eps=g@w[k-1,:64]+state@w[k-1,64:]
  clean=np.clip((state-np.sqrt(1-a[k])*eps)/np.sqrt(a[k]),-1,1)
  state=np.sqrt(a[k-1])*clean+np.sqrt(1-a[k-1])*eps
 return quantize((state+1)*.5)
records=[]
t=time.perf_counter()
for i,p in enumerate(P):
 g=geometry(p,x,y)
 straight=quantize(g@wr)
 diff=reverse(g,41000+i);other=reverse(g,51000+i)
 # Teacher is evaluation only, never used to compute either prediction.
 target=teacher(p,x,y)*255
 mae=lambda v:float(np.abs(v.astype(np.float32)-target).mean())
 records.append(dict(group="in_domain" if i<12 else "extrapolation",parameters=p.tolist(),seed1=41000+i,seed2=51000+i,direct_mae=mae(straight),diffusion_mae=mae(diff),noise_change_mae=float(np.abs(diff.astype(np.float32)-other.astype(np.float32)).mean()),pixel_triplets=int(len(ids)),direct_sha256=hashlib.sha256(straight.tobytes()).hexdigest(),diffusion_sha256=hashlib.sha256(diff.tobytes()).hexdigest()))
agg={}
for key in ["in_domain","extrapolation"]:
 rows=[r for r in records if r["group"]==key]
 agg[key]={k:float(np.mean([r[k] for r in rows])) for k in ["direct_mae","diffusion_mae","noise_change_mae"]}
 agg[key]["diffusion_better_count"]=sum(r["diffusion_mae"]<r["direct_mae"] for r in rows)
print(json.dumps(dict(scope="Frozen synthetic landscape coordinate conditioner: no text input, no prompt interpretation or real image generator",seed=27122026,resolution=[N,N],source_model_sha256={"diffusion":hashlib.sha256(raw_d).hexdigest(),"rgb":hashlib.sha256(raw_r).hexdigest()},weights={"diffusion":w.size,"rgb":wr.size},unique_heldout_descriptors=len(P),training_scene_count=int(len(md["training_parameters"])),all_holdouts_disjoint=True,elapsed_seconds=time.perf_counter()-t,device="cloud CPU NumPy "+np.__version__,aggregates=agg,records=records),indent=2))