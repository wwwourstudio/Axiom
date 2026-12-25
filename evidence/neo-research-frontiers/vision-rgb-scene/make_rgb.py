import numpy as np, pathlib, json,time
from PIL import Image
root=pathlib.Path('/tmp/neo-rgb-pixels');root.mkdir(exist_ok=True)
rng=np.random.default_rng(66123);N=64;M=640
Y,X=np.mgrid[0:N,0:N].astype(np.float32);X/=N-1;Y/=N-1
def mix(a,b,t):
  t=np.clip(t,0,1)[...,None];return np.asarray(a)*(1-t)+np.asarray(b)*t
# Teacher scenes are geometric, parameterized sunset landscape fixtures.
# Each team's own learned target is exactly RGB at its assigned coordinate.
def teacher(p):
 s_x,s_y,s_r,m_h,m_phase,water,hue,light=p
 sky_top=np.array([29+40*hue,35+12*hue,83-18*hue])
 sky_mid=np.array([132+61*hue,85+26*hue,133-45*hue])
 sky_low=np.array([249,138+42*light,88+38*hue])
 c=mix(sky_top,sky_mid,np.clip(Y/.36,0,1));c=np.where((Y>.33)[...,None],mix(sky_mid,sky_low,(Y-.33)/.25),c)
 sun_dist=np.sqrt((X-s_x)**2+(Y-s_y)**2);glow=np.clip(1-sun_dist/(s_r*2.7),0,1)**2
 c=mix(c,[255,192+20*light,100],glow*.48)
 disk=sun_dist<s_r;c=np.where(disk[...,None],mix([255,249,189],[255,200,110],(Y-(s_y-s_r))/(2*s_r)),c)
 # Long high clouds.
 for yy,seed in [(0.18,.73),(0.29,.11)]:
  stripe=(np.abs(Y-yy-.012*np.sin(22*X+seed+m_phase))<.008)&(np.sin(14*X+seed+m_phase)>.35)
  c=np.where(stripe[...,None],mix(c,[251,178,173],np.full(X.shape,.34)),c)
 horizon=.61+.025*(water-.5)
 ridge1=.46-m_h*(.65*np.sin(7*X+m_phase)+.28*np.sin(18*X+.6*m_phase)+.20*np.sin(32*X))
 ridge2=.54-.06*np.sin(10*X+2.1+m_phase)-.034*np.sin(27*X+1.3)
 far=np.array([111-28*hue,71+10*hue,115-5*hue]);near=np.array([48-9*hue,52+7*hue,88+5*hue])
 c=np.where(((Y>=ridge1)&(Y<horizon))[...,None],mix(far,[191,111,123],np.clip((Y-ridge1)/.22,0,1)*.22),c)
 c=np.where(((Y>=ridge2)&(Y<horizon))[...,None],mix(near,[90,75,118],(Y-ridge2)*2),c)
 # Lake gradient, ripples and sun reflection.
 lake=mix([120+25*hue,88+12*light,132],[22,51+15*water,78+18*water],(Y-horizon)/(1-horizon))
 ripple=(np.sin(Y*190+np.sin(X*22)*1.8)>.72)
 lake=mix(lake,[178,145,162],ripple*.17)
 path=np.exp(-((X-s_x)/(.045+.22*(Y-horizon)))**2)*np.clip(1-(Y-horizon)*1.6,0,1)
 lake=mix(lake,[255,190,112],path*np.where(ripple,.76,.27))
 c=np.where((Y>=horizon)[...,None],lake,c)
 # Dark shoreline silhouettes from sides, tightly constrained to lower edge.
 shore=(Y>.88+.055*np.cos(9*X+1.4))&((X<.26)|(X>.74))
 c=np.where(shore[...,None],np.array([19,30,50]),c)
 return np.clip(c/255,0,1).astype(np.float32)
def params(n):
 return np.column_stack([rng.uniform(.30,.70,n),rng.uniform(.19,.33,n),rng.uniform(.08,.125,n),
     rng.uniform(.07,.14,n),rng.uniform(-.7,.7,n),rng.uniform(0,1,n),rng.uniform(0,1,n),rng.uniform(0,1,n)]).astype(np.float32)
start=time.perf_counter()
P=params(M);target=np.stack([teacher(p) for p in P]).reshape(M,-1).astype(np.float32)
lo=np.min(P,axis=0);hi=np.max(P,axis=0);Pnorm=(P-lo)/(hi-lo)
# Shared scene description only; no reference pixels from the held-out scene enter this model.
centers=Pnorm[rng.choice(M,216,replace=False)]
def features(p):
 x=(p-lo)/(hi-lo);dist=np.sum((x[:,None,:]-centers[None,:,:])**2,axis=2)
 return np.column_stack([np.ones(len(x),np.float32),x,x*x,np.exp(-dist/0.30)]).astype(np.float32)
F=features(P);ridge=.04*np.eye(F.shape[1]);ridge[0,0]=0.0001
# Independent per-coordinate least squares, vectorized in one shared execution.
# Every output column is optimized only using that pixel/channel's training values.
heads=np.linalg.solve(F.T@F+ridge,F.T@target).astype(np.float32)
held=np.array([[.52,.245,.108,.105,.16,.67,.82,.73]],np.float32)
assert not np.any(np.all(P==held[0],axis=1))
rgb=np.clip((features(held)@heads).reshape(N,N,3),0,1)
# Explicit RGB-only worker packets, sorted coordinate index. No whole-image output from any worker.
packets=np.rint(rgb.reshape(-1,3)*255).astype(np.uint8)
assert packets.shape==(N*N,3)
assembled=packets.reshape(N,N,3)
image=Image.fromarray(assembled,'RGB')
image.resize((768,768),Image.Resampling.NEAREST).save(root/'neo-rgb-sunset.png')
ref=teacher(held[0]);mae=float(np.mean(np.abs(rgb-ref))*255);rmse=float(np.sqrt(np.mean((rgb-ref)**2))*255)
np.savez_compressed(root/'rgb-team-adapter.npz',heads=heads,lo=lo,hi=hi,centers=centers,scene=held,pixel_packets=packets)
report={'image':'new sunset scene','resolution':[N,N],'pixel_specialists':N*N,'channels_per_specialist':3,'teacher_scenes':M,'pixel_lesson_targets':M*N*N,'shared_feature_count':F.shape[1],'retained_packet_bytes':int(packets.nbytes),'holdout_mae_rgb_0_255':mae,'holdout_rmse_rgb_0_255':rmse,'seconds':time.perf_counter()-start,'note':'Conditional geometric-scene RGB model, not photoreal image generator. Output uses learned per-pixel RGB estimates, not teacher output.'}
(root/'rgb-readout.json').write_text(json.dumps(report,indent=2));print(json.dumps(report,indent=2))

