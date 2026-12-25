import numpy as np,pathlib,json,time,hashlib
from PIL import Image
root=pathlib.Path('/tmp/neo-rgb-1920');root.mkdir(exist_ok=True)
rng=np.random.default_rng(66123);N=1920;M=640;SAMPLES=1024;D=16
# Each coordinate is bound to a compact vector of geometric layer weights.
# This contains no RGB channel values; the actual palette map is learned.
def geometry(p,x,y):
 sx,sy,sr,mh,phase,water,hue,light=p
 n=len(x);f=np.zeros((n,D),np.float32)
 def blend(index,a):
  a=np.asarray(a,dtype=np.float32).reshape(-1);f[:]*=(1-a[:,None]);f[:,index]+=a
 # sky
 upper=y<=.33
 t=np.clip(y/.36,0,1);u=np.clip((y-.33)/.25,0,1)
 f[:,0]=np.where(upper,1-t,0);f[:,1]=np.where(upper,t,1-u);f[:,2]=np.where(upper,0,u)
 dist=np.sqrt((x-sx)**2+(y-sy)**2)
 blend(3,np.clip(1-dist/(sr*2.7),0,1)**2*.48)
 disk=dist<sr;sun_t=np.clip((y-(sy-sr))/(2*sr),0,1)
 f[disk]=0; f[disk,4]=1-sun_t[disk];f[disk,5]=sun_t[disk]
 for yy,seed in [(0.18,.73),(0.29,.11)]:
  stripe=(np.abs(y-yy-.012*np.sin(22*x+seed+phase))<.008)&(np.sin(14*x+seed+phase)>.35)
  blend(6,stripe*.34)
 horizon=.61+.025*(water-.5)
 r1=.46-mh*(.65*np.sin(7*x+phase)+.28*np.sin(18*x+.6*phase)+.20*np.sin(32*x))
 r2=.54-.06*np.sin(10*x+2.1+phase)-.034*np.sin(27*x+1.3)
 far=(y>=r1)&(y<horizon);t=np.clip((y-r1)/.22,0,1)*.22
 f[far]=0;f[far,7]=1-t[far];f[far,8]=t[far]
 near=(y>=r2)&(y<horizon);t=np.clip((y-r2)*2,0,1)
 f[near]=0;f[near,9]=1-t[near];f[near,10]=t[near]
 lake=y>=horizon;t=np.clip((y-horizon)/(1-horizon),0,1)
 f[lake]=0;f[lake,11]=1-t[lake];f[lake,12]=t[lake]
 ripple=np.sin(y*190+np.sin(x*22)*1.8)>.72
 blend(13,lake*ripple*.17)
 # use safe positive denominator on lake pixels only
 den=np.maximum(.001,.045+.22*(y-horizon))
 path=np.exp(-((x-sx)/den)**2)*np.clip(1-(y-horizon)*1.6,0,1)
 blend(14,lake*path*np.where(ripple,.76,.27))
 shore=(y>.88+.055*np.cos(9*x+1.4))&((x<.26)|(x>.74))
 f[shore]=0;f[shore,15]=1
 # one geometry packet expands to a feature vector with style parameters
 return np.concatenate([f,f*hue,f*light,f*water],axis=1)
def teacher(p,x,y):
 # The teacher defines the palette used ONLY to form enrolled targets.
 sx,sy,sr,mh,phase,water,hue,light=p
 g=geometry(p,x,y)
 palette=np.array([[29+40*hue,35+12*hue,83-18*hue],[132+61*hue,85+26*hue,133-45*hue],[249,138+42*light,88+38*hue],[255,192+20*light,100],[255,249,189],[255,200,110],[251,178,173],[111-28*hue,71+10*hue,115-5*hue],[191,111,123],[48-9*hue,52+7*hue,88+5*hue],[90,75,118],[120+25*hue,88+12*light,132],[22,51+15*water,78+18*water],[178,145,162],[255,190,112],[19,30,50]],np.float32)
 return g[:,:D]@palette/255
def params(n):
 return np.column_stack([rng.uniform(.30,.70,n),rng.uniform(.19,.33,n),rng.uniform(.08,.125,n),rng.uniform(.07,.14,n),rng.uniform(-.7,.7,n),rng.uniform(0,1,n),rng.uniform(0,1,n),rng.uniform(0,1,n)]).astype(np.float32)
start=time.perf_counter();P=params(M);F=4*D;xx=np.zeros((F,F),np.float64);xy=np.zeros((F,3),np.float64)
for p in P:
 x=rng.random(SAMPLES).astype(np.float32);y=rng.random(SAMPLES).astype(np.float32)
 f=geometry(p,x,y);t=teacher(p,x,y)
 xx+=f.T@f;xy+=f.T@t
W=np.linalg.solve(xx+.0005*np.eye(F),xy).astype(np.float32)
# No source image loaded: held-out descriptor + native continuous coordinates only.
scene=np.array([.52,.245,.108,.105,.16,.67,.82,.73],np.float32)
assert not np.any(np.all(P==scene,axis=1))
count=N*N;pixels=np.empty((count,3),np.uint8);batch=65536
seen=np.zeros(count,np.bool_)
for offset in range(0,count,batch):
 ids=np.arange(offset,min(offset+batch,count),dtype=np.int64)
 assert not seen[ids].any(); seen[ids]=True
 x=(ids%N).astype(np.float32)/(N-1);y=(ids//N).astype(np.float32)/(N-1)
 # Every row is one unique logical coordinate assignment with one 3-channel response.
 rgb=geometry(scene,x,y)@W
 pixels[ids]=np.rint(np.clip(rgb,0,1)*255).astype(np.uint8)
assert seen.all() and pixels.shape==(3686400,3)
im=Image.fromarray(pixels.reshape(N,N,3),'RGB');im.save(root/'neo-sunset-1920.png',optimize=True)
assert Image.open(root/'neo-sunset-1920.png').size==(1920,1920)
# Independent random-coordinate check only; reference is not used in rendering.
ids=rng.choice(count,10000,replace=False);x=(ids%N).astype(np.float32)/(N-1);y=(ids//N).astype(np.float32)/(N-1)
truth=teacher(scene,x,y)*255;error=float(np.mean(np.abs(pixels[ids].astype(np.float32)-truth)))
np.savez_compressed(root/'rgb-field-model.npz',weights=W,scene=scene,training_parameters=P)
report={'resolution':[N,N],'logical_pixel_assignments':count,'rgb_triplets':count,'channels':3,'rgb_bytes':pixels.nbytes,'unique_coordinates':int(seen.sum()),'training_scenes':M,'training_pixel_samples':M*SAMPLES,'shared_weights':int(W.size),'batch_size':batch,'heldout_coordinate_samples':len(ids),'validation_mae_rgb_255':error,'png_sha256':hashlib.sha256((root/'neo-sunset-1920.png').read_bytes()).hexdigest(),'wall_seconds':time.perf_counter()-start,'note':'native coordinate-conditioned learned RGB palette field; no raster upscaling, no independent full reasoning agents, geometric teacher domain only.'}
(root/'readout.json').write_text(json.dumps(report,indent=2));print(json.dumps(report,indent=2))

