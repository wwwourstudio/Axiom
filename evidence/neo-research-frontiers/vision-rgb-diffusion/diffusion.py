"""Uncle Ted. Neo coordinate-conditioned diffusion experiment.
Train epsilon prediction from Gaussian-corrupted RGB then DDIM from noise.
One coordinate = one RGB state throughout all reverse steps.
"""
import os
os.environ.setdefault("OPENBLAS_NUM_THREADS","2")
import numpy as np, pathlib, json, time, hashlib
from PIL import Image
# Reuse the previous scene geometry and teacher, without executing its renderer.
from scene_geometry import geometry, teacher
root=pathlib.Path(__file__).resolve().parent
N=1920; STEPS=20; M=640; SAMPLES=1024; F=64; B=65536
rng=np.random.default_rng(414222)
# Discrete Gaussian diffusion with cosine cumulative signal schedule.
ts=np.arange(STEPS+1,dtype=np.float64)/STEPS
abar=np.cos((ts+.008)/1.008*np.pi/2)**2
abar/=abar[0]; abar=np.maximum(abar,1e-5).astype(np.float32); abar[0]=1.
P=np.column_stack([rng.uniform(.30,.70,M),rng.uniform(.19,.33,M),rng.uniform(.08,.125,M),rng.uniform(.07,.14,M),rng.uniform(-.7,.7,M),rng.uniform(0,1,M),rng.uniform(0,1,M),rng.uniform(0,1,M)]).astype(np.float32)
xx=np.zeros((STEPS,F+3,F+3),np.float64)
xy=np.zeros((STEPS,F+3,3),np.float64)
counts=np.zeros(STEPS,np.int64)
t0=time.perf_counter()
for p in P:
 x=rng.random(SAMPLES).astype(np.float32); y=rng.random(SAMPLES).astype(np.float32)
 g=geometry(p,x,y); clean=teacher(p,x,y)*2-1
 eps=rng.standard_normal((SAMPLES,3),dtype=np.float32)
 t=rng.integers(1,STEPS+1,SAMPLES)
 noisy=np.sqrt(abar[t,None])*clean+np.sqrt(1-abar[t,None])*eps
 z=np.column_stack([g,noisy])
 for k in range(STEPS):
  mask=t==k+1; q=z[mask]; e=eps[mask]
  xx[k]+=q.T@q; xy[k]+=q.T@e; counts[k]+=len(q)
W=np.stack([np.linalg.solve(xx[k]+1e-4*np.eye(F+3),xy[k]) for k in range(STEPS)]).astype(np.float32)
train_seconds=time.perf_counter()-t0
scene=np.array([.52,.245,.108,.105,.16,.67,.82,.73],np.float32)
assert not np.any(np.all(P==scene,axis=1))
def denoise(ids,size,record=False):
 x=(ids%size).astype(np.float32)/(size-1); y=(ids//size).astype(np.float32)/(size-1)
 g=geometry(scene,x,y)
 state=rng.standard_normal((len(ids),3),dtype=np.float32)
 snapshots={}
 if record: snapshots[STEPS]=state.copy()
 for k in range(STEPS,0,-1):
  # epsilon network is learned from noisy RGB targets; never calls teacher here.
  eps=g@W[k-1,:F]+state@W[k-1,F:]
  x0=(state-np.sqrt(1-abar[k])*eps)/np.sqrt(abar[k])
  x0=np.clip(x0,-1,1)
  # Deterministic DDIM reverse transition.
  state=np.sqrt(abar[k-1])*x0+np.sqrt(1-abar[k-1])*eps
  if record and k-1 in (15,10,5,0): snapshots[k-1]=state.copy()
 return np.rint(np.clip((state+1)*.5,0,1)*255).astype(np.uint8),snapshots
# Warm benchmark 256px and capture the actual trajectory, with no source image.
t=time.perf_counter()
small,frames=denoise(np.arange(256**2),256,True)
small_seconds=time.perf_counter()-t
panel=Image.new('RGB',(5*256,256+25),'#161d2b')
from PIL import ImageDraw
d=ImageDraw.Draw(panel)
for i,k in enumerate([20,15,10,5,0]):
 pix=np.rint(np.clip((frames[k]+1)*.5,0,1)*255).astype(np.uint8)
 panel.paste(Image.fromarray(pix.reshape(256,256,3)),(i*256,25))
 d.text((i*256+10,6),f'{20-k}/20 reverse steps',fill='white')
panel.save(root/'diffusion-progress.png')
# True native 1920x1920, each logical worker completes its RGB state independently.
t=time.perf_counter(); out=np.empty((N*N,3),np.uint8); seen=np.zeros(N*N,bool)
for off in range(0,len(out),B):
 ids=np.arange(off,min(off+B,len(out)))
 assert not seen[ids].any();seen[ids]=True
 out[ids],_=denoise(ids,N)
render_seconds=time.perf_counter()-t
assert seen.all()
Image.fromarray(out.reshape(N,N,3)).save(root/'neo-diffusion-1920.png',optimize=True)
# Fixed held-out reference coordinates only for post-hoc evaluation.
ids=rng.choice(N*N,10000,replace=False)
x=(ids%N).astype(np.float32)/(N-1);y=(ids//N).astype(np.float32)/(N-1)
truth=teacher(scene,x,y)*255
mae=float(np.abs(out[ids].astype(np.float32)-truth).mean())
# Separate held-out epsilon prediction validation at selected noise levels.
g=geometry(scene,x,y); clean=truth/255*2-1; noise_scores={}
for k in (1,5,10,15,20):
 e=rng.standard_normal(clean.shape,dtype=np.float32)
 z=np.sqrt(abar[k])*clean+np.sqrt(1-abar[k])*e
 pred=g@W[k-1,:F]+z@W[k-1,F:]
 noise_scores[str(k)]=float(np.mean((pred-e)**2))
np.savez_compressed(root/'diffusion-model.npz',weights=W,alpha_bar=abar,scene=scene,training_parameters=P)
report=dict(author='Uncle Ted.',resolution=[N,N],pixel_instances=int(seen.sum()),reverse_steps=STEPS,pixel_updates=int(seen.sum())*STEPS,training_examples=int(counts.sum()),training_scenes=M,unique_pixel_ids=int(seen.sum()),weights=int(W.size),training_seconds=train_seconds,render_seconds=render_seconds,preview_256_seconds=small_seconds,heldout_mae_rgb_255=mae,epsilon_mse_by_step=noise_scores,device='cloud CPU',png_sha256=hashlib.sha256((root/'neo-diffusion-1920.png').read_bytes()).hexdigest(),scope='learned conditional linear Gaussian denoiser, DDIM from random noise; handcrafted shared scene geometry. Not general text-to-image or comparable to SDXL.')
(root/'readout.json').write_text(json.dumps(report,indent=2));print(json.dumps(report,indent=2))
