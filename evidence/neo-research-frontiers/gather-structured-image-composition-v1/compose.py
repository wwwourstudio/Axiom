# Author: Uncle Ted. Original synthetic typed scene composition probe.
import base64,hashlib,io,json,sys,numpy as np
from PIL import Image
from pathlib import Path
raw=base64.b64decode(sys.stdin.read())
cfg=json.loads(Path('prereg.json').read_text())
assert hashlib.sha256(raw).hexdigest()==cfg['checkpoint_sha256']
m=np.load(io.BytesIO(raw),allow_pickle=False)
W=[m[f'w{i}'] for i in range(6)];pal=m['palette'];cent=m['centers'];rad=m['radii'];N=32
gx=(np.arange(N,dtype=np.float32)+.5)/N*2-1;xx,yy=np.meshgrid(gx,gx);grid=np.stack([xx,yy],axis=-1)
targets=cfg['fixtures']['targets'];cases=[]
def learned(s,q,z):
 xy=np.clip((grid-cent[q])/rad[z],-3,3);x,y=xy[...,0],xy[...,1];one=np.broadcast_to(np.eye(4,dtype=np.float32)[s],(N,N,4))
 f=np.concatenate([one,x[...,None],y[...,None],(x*x)[...,None],(y*y)[...,None],(x*y)[...,None]],-1).reshape(-1,9)
 h=np.maximum(f@W[0]+W[1],0);h=np.maximum(h@W[2]+W[3],0)
 return (1/(1+np.exp(-np.clip(h@W[4]+W[5],-30,30)))).reshape(N,N)
def png(alpha,color):
 data=np.zeros((N,N,4),np.uint8);data[:,:,:3]=np.rint(np.clip(color,0,1)*255).astype(np.uint8);data[:,:,3]=np.rint(np.clip(alpha,0,1)*255).astype(np.uint8)
 b=io.BytesIO();Image.fromarray(data,'RGBA').save(b,format='PNG');return base64.b64encode(b.getvalue()).decode()
# All actual frozen-model predictions before evaluation/reference rendering.
for i in range(12):
 s=i%4;c=(-s)%5;q=(i//4+s)%5;z=(i//2)%2;target=targets[i//4]
 a=learned(s,q,z);assert np.isfinite(a).all() and a.min()>=0 and a.max()<=1
 cases.append(dict(id=f'{target}-{s}',target=target,style=cfg['fixtures']['localStyles'][target][s],shape=s,color=c,pose=q,size=z,slot=cfg['fixtures']['slot'][target],accent='#'+''.join(f'{v:02x}' for v in np.rint(np.clip(pal[c],0,1)*255).astype(int)),learned=png(a,pal[c]),predicted_alpha=a))
# Deterministic source-grammar reference used only after all predictions exist.
cent0=np.array([[0,0],[-.43,0],[.43,0],[0,-.43],[0,.43]],np.float32);rad0=np.array([.23,.36],np.float32)
fg0=np.array([[.92,.15,.19],[.10,.45,.95],[.18,.82,.34],[.96,.71,.14],[.67,.29,.91]],np.float32)
def truth(s,q,z):
 a=np.zeros((N,N),np.float32)
 for ox in [-.75,-.25,.25,.75]:
  for oy in [-.75,-.25,.25,.75]:
   x=(xx+ox/N-cent0[q,0])/rad0[z];y=(yy+oy/N-cent0[q,1])/rad0[z]
   if s==0:v=x*x+y*y<=1
   elif s==1:v=np.maximum(abs(x),abs(y))<=1
   elif s==2:v=abs(x)+abs(y)<=1
   else:v=(y>=-1)&(y<=1)&(abs(x)<=(y+1)/2)
   a+=v/16
 return a
def iou(a,b):
 x,y=a>=.5,b>=.5;return float(np.sum(x&y)/max(1,np.sum(x|y)))
for k in cases:
 s,c,q,z=[k[x] for x in ('shape','color','pose','size')]
 a=k.pop('predicted_alpha');t=truth(s,q,z);circle=truth(0,q,z)
 k.update(reference=png(t,fg0[c]),fixed_circle=png(circle,fg0[c]),learned_iou=iou(a,t),fixed_circle_iou=iou(circle,t),analytic_oracle_iou=iou(t,t),alpha_mae=float(np.mean(np.abs(a-t))),palette_max_error=float(np.max(np.abs(pal[c]-fg0[c]))))
# No external storage or model modification. Output exact typed requests + actual component PNG bytes.
Path('sprites.json').write_text(json.dumps(cases,sort_keys=True))
report={k:float(fn([r[k] for r in cases])) for k in ['learned_iou','fixed_circle_iou','analytic_oracle_iou','alpha_mae','palette_max_error'] for fn in [np.mean]}
report.update(minimum_learned_iou=min(r['learned_iou'] for r in cases),checkpoint_sha256=cfg['checkpoint_sha256'],prereg_sha256=hashlib.sha256(Path('prereg.json').read_bytes()).hexdigest(),cases=[{k:v for k,v in r.items() if k not in ['learned','reference','fixed_circle']} for r in cases])
report['shape_scope_pass']=report['learned_iou']>=cfg['gates']['mean_mask_iou_min'] and report['minimum_learned_iou']>=cfg['gates']['minimum_mask_iou'] and report['palette_max_error']<=cfg['gates']['mean_palette_max_error']
Path('model-readout.json').write_text(json.dumps(report,indent=2));print(json.dumps({k:v for k,v in report.items() if k!='cases'}))
