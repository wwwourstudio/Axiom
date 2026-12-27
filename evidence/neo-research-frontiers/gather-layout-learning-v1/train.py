# Author: Uncle Ted. Original synthetic real-raster layout proposal learning.
import os
os.environ['OPENBLAS_NUM_THREADS']='1';os.environ['OMP_NUM_THREADS']='1'
import numpy as np, json, hashlib, time, math
from PIL import Image,ImageDraw,ImageFont
from pathlib import Path
cfg=json.loads(Path('protocol.json').read_text()); seed=cfg['seed']; rng=np.random.default_rng(seed)
targets=cfg['split']['targets']
fontpaths={
 'DejaVuSans':('/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf','/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf'),
 'LiberationSans':('/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf','/usr/share/fonts/truetype/liberation/LiberationSans-Regular.ttf'),
 'OpenSans':('/usr/share/fonts/truetype/open-sans/OpenSans-Bold.ttf','/usr/share/fonts/truetype/open-sans/OpenSans-Regular.ttf'),
 'NotoSans':('/usr/share/fonts/truetype/noto/NotoSans-Bold.ttf','/usr/share/fonts/truetype/noto/NotoSans-Regular.ttf'),
 'LiberationSerif':('/usr/share/fonts/truetype/liberation/LiberationSerif-Bold.ttf','/usr/share/fonts/truetype/liberation/LiberationSerif-Regular.ttf')}
# Distinct synthetic thematic families and palettes; titles are authored, never copied sites.
titles={'train':['FIELD NOTES','OPEN STUDIO','MAKER NIGHT','CITY STORIES','BLUE HORIZON','AFTER HOURS','BIG IDEAS','THE DAILY','LIVE MARKET','FRAME LAB','MUSIC ROOM','FRESH START','BUILD CLUB','THE WORKSHOP','BRIGHT TALKS','STUDIO NOW'],
 'validation':['FOUR CORNERS','NEW PERSPECTIVE','QUIET SIGNAL','TALK BACK'],
 'test':['CLOUD GARDEN','COPPER LANTERN','PAPER TRAIL','THE GREEN ROOM','WINTER ORBIT','SUNSET ARCHIVE','MIDNIGHT RADIO','RIVER STUDIO']}
palettes={'train':[(71,135,245),(202,66,133),(123,85,211),(75,181,142),(218,180,62),(84,194,214),(217,101,74),(98,117,226)],
 'validation':[(194,125,214),(103,184,162),(206,153,99),(78,145,176)],
 'test':[(236,126,42),(37,169,168),(227,194,153),(240,91,108),(159,205,82),(101,131,158),(210,163,205),(254,225,112)]}
subtitles={'train':'Original live conversation','validation':'A fresh independent session','test':'An original local programme'}
briefs={split:[dict(id=f'{split}-{target}-{i:02d}',target=target,title=title,sub= subtitles[split],accent=palettes[split][i%len(palettes[split])],font=cfg['split'][split+'_fonts'][i%len(cfg['split'][split+'_fonts'])],density=(i%3)/2) for target in targets for i,title in enumerate(titles[split])] for split in titles}
def font(b,size,bold):return ImageFont.truetype(fontpaths[b['font']][0 if bold else 1],max(5,int(size)))
def textwidth(text,f):return f.getbbox(text)[2]-f.getbbox(text)[0]
def lum(rgb):
 v=np.asarray(rgb,np.float32)/255;v=np.where(v<=.04045,v/12.92,((v+.055)/1.055)**2.4);return v@np.array([.2126,.7152,.0722])
def fit(b,title,limit,preferred):
 for size in range(preferred,7,-1):
  if textwidth(title,font(b,size,True))<=limit:return size
 return 7
def text_layer(text,f,x,y,w,h,color):
 # Actual padded raster captures out-of-frame glyph ink, not guessed bbox.
 p=96; a=Image.new('L',(w+2*p,h+2*p));d=ImageDraw.Draw(a);d.text((int(x)+p,int(y)+p),text,font=f,fill=255,anchor='lt');m=np.asarray(a);visible=m[p:p+h,p:p+w].copy();full=int(np.count_nonzero(m));vis=int(np.count_nonzero(visible));layer=Image.new('RGBA',(w,h),tuple(color)+(0,));layer.putalpha(Image.fromarray(visible));return layer,visible,vis/max(1,full)
def bbox(m):
 y,x=np.where(m>20)
 return (int(x.min()),int(y.min()),int(x.max())+1,int(y.max())+1) if len(x) else (0,0,0,0)
def metric_contrast(mask,under,col):
 pix=np.asarray(under);sel=mask>200
 if not np.any(sel):return 1.
 L=lum(pix[:,:,:3][sel]);c=lum(col);rat=(np.maximum(c,L)+.05)/(np.minimum(c,L)+.05)
 # Transparent underlay cannot guarantee legibility; conservative.
 rat=np.where(pix[:,:,3][sel]<240,1.,rat)
 return float(np.quantile(rat,.1))
def options(b,mode):
 # Candidate 0 explicitly poor. Other variants sample diverse good/poor choices.
 bad=mode<4
 if b['target']=='cover':
  size=fit(b,b['title'],150,24)
  if mode==0:return (-12,10,34,25,(76,81,90), (42,22,170,128),False)
  return (int(rng.integers(-6,22)) if bad else int(rng.integers(16,24)),int(rng.integers(4,100)) if bad else int(rng.integers(26,53)),int(rng.integers(size,39)) if bad else size,int(rng.integers(6,30)) if bad else 11,(75,78,92) if mode==1 else (243,245,250),(int(rng.integers(20,130)),15,216,132) if bad else (176,22,239,122),not bad)
 if b['target']=='logo':
  if mode==0:return (-15,8,97,0,(40,44,50),(45,12,152,150),False)
  return (int(rng.integers(-12,45)) if bad else 96,int(rng.integers(5,145)) if bad else 96,int(rng.integers(15,105)) if bad else int(rng.integers(44,66)),0,(58,64,70) if mode==1 else (246,247,250),(35,22,155,122) if bad else (86,23,106,43),not bad)
 if mode==0:return (2,58,21,17,(92,97,109),(5,48,225,105),False)
 return (int(rng.integers(-4,16)) if bad else 13,int(rng.integers(30,105)) if bad else 118,int(rng.integers(10,26)) if bad else 10,int(rng.integers(8,20)) if bad else 7,(91,96,108) if mode==1 else (246,247,250),(5,int(rng.integers(20,90)),229,140) if bad else (6,115,174,143),not bad)
def render(b,opt):
 x,y,sz,ss,col,rect,good=opt;target=b['target'];w,h=(192,192) if target=='logo' else (256,144)
 img=Image.new('RGBA',(w,h),(13,17,28,255) if target!='overlay' else (0,0,0,0));d=ImageDraw.Draw(img)
 decor=Image.new('L',(w,h));dd=ImageDraw.Draw(decor);accent=tuple(b['accent']);title=b['title'];sub=b['sub']
 if target=='cover':
  d.rounded_rectangle(rect,12,fill=accent+(255,));dd.rounded_rectangle(rect,12,fill=255)
  if good:d.line((12,112,132,112),fill=accent+(255,),width=3)
 elif target=='logo':
  d.rounded_rectangle((17,17,175,175),36,fill=(13,17,28,255),outline=accent+(255,),width=6)
  # Transparent logo exterior, not a full opaque box.
  plate=Image.new('RGBA',(w,h));pd=ImageDraw.Draw(plate);pd.rounded_rectangle((17,17,175,175),36,fill=(13,17,28,255),outline=accent+(255,),width=6);img=plate;d=ImageDraw.Draw(img)
  d.ellipse(rect,fill=accent+(255,));dd.ellipse(rect,fill=255)
  title=''.join(t[0] for t in title.split()[:2]);sub='';f=font(b,sz,True)
  if good:x=(w-textwidth(title,f))//2;y=(h-(f.getbbox(title)[3]-f.getbbox(title)[1]))//2
 else:
  d.rounded_rectangle(rect,5,fill=(13,17,28,255));d.rectangle((rect[0],rect[1],rect[0]+4,rect[3]),fill=accent+(255,))
  # Decorative stripe excluded as intentional plate background; separate accent mark at right.
  d.ellipse((231,5,242,16),fill=accent+(255,));dd.ellipse((231,5,242,16),fill=255)
  title=title[:20];sub='LOCAL SHOW'
 under=img.copy();tl,tm,tvis=text_layer(title,font(b,sz,True),x,y,w,h,col)
 if sub:
  sb=font(b,ss,False);suby=y+sz+5 if target=='cover' else y+sz+2
  sl,sm,svis=text_layer(sub,sb,x,suby,w,h,col)
 else:sl=Image.new('RGBA',(w,h));sm=np.zeros((h,w),np.uint8);svis=1.
 img=Image.alpha_composite(Image.alpha_composite(img,tl),sl);tb=bbox(tm);sb=bbox(sm);allmask=np.maximum(tm,sm)
 x0,y0,x1,y1=bbox(allmask);margin=min(x0,y0,w-x1,h-y1)
 clip=min(tvis,svis);contrast=min(metric_contrast(tm,under,col),metric_contrast(sm,under,col) if sub else 99)
 overlap=float(np.sum((allmask>20)&(np.asarray(decor)>20))/max(1,np.sum(allmask>20)))
 hierarchy=(tb[3]-tb[1])/max(1,sb[3]-sb[1]) if sub else 2
 minheight={'cover':16,'logo':27,'overlay':7}[target];th=tb[3]-tb[1]
 center=float(np.count_nonzero(np.asarray(img)[15:115,26:230,3])) if target=='overlay' else 0
 margin_req=2 if target=='overlay' else 8
 metrics=dict(visibility=clip,margin=margin,contrast=contrast,overlap=overlap,hierarchy=hierarchy,title_height=th,center_occupied=center)
 hard=clip>=.99 and margin>=margin_req and contrast>=4.5 and overlap<=.02 and hierarchy>=1.2 and th>=minheight and center==0
 terms=[min(1,clip),max(0,min(1,margin/margin_req)),min(1,contrast/4.5),max(0,1-3*overlap),min(1,hierarchy/1.3),min(1,th/minheight),1. if center==0 else 0.]
 score=float(np.dot(terms,[.18,.10,.22,.12,.10,.12,.16]));return img,metrics,score,hard
def example(b,opt):
 img,metrics,score,hard=render(b,opt);pix=np.asarray(img.resize((16,16),Image.Resampling.BILINEAR),np.float32).reshape(-1)/255
 typed=np.array([*(int(b['target']==t) for t in targets),*np.array(b['accent'])/255,len(b['title'])/24,b['density']],np.float32)
 return dict(x=np.concatenate([pix,typed]).astype(np.float32),image=img,metrics=metrics,score=score,hard=bool(hard),option=opt)
def build(split):
 return [(b,[example(b,options(b,j)) for j in range(8)]) for b in briefs[split]]
# Generate train and validation only; sealed test images are rendered after model fit.
train=build('train');val=build('validation')
X=np.stack([v['x'] for b,row in train for v in row]);Y=np.array([v['score'] for b,row in train for v in row],np.float32)[:,None];mean=X.mean(0);std=X.std(0);std[std<.04]=.04;X=(X-mean)/std
D=X.shape[1];H=32;W=[(rng.standard_normal((D,H))*np.sqrt(2/D)).astype(np.float32),np.zeros((1,H),np.float32),(rng.standard_normal((H,1))*.05).astype(np.float32),np.zeros((1,1),np.float32)]
mom=[np.zeros_like(w) for w in W];var=[np.zeros_like(w) for w in W];loss=[];t=time.perf_counter()
for step in range(1,1201):
 ix=rng.integers(len(X),size=32);f=X[ix];z=f@W[0]+W[1];h=np.maximum(z,0);p=h@W[2]+W[3];d=2*(p-Y[ix])/len(ix);dz=(d@W[2].T)*(z>0);gr=[f.T@dz,dz.sum(0,keepdims=True),h.T@d,d.sum(0,keepdims=True)]
 for i,g in enumerate(gr):
  mom[i]=.9*mom[i]+.1*g;var[i]=.999*var[i]+.001*g*g;W[i]-=.003*(mom[i]/(1-.9**step))/(np.sqrt(var[i]/(1-.999**step))+1e-8)
 if step in [1,300,600,900,1200]:loss.append(float(np.mean((p-Y[ix])**2)))
train_s=time.perf_counter()-t
# Freeze exact weights before generating test images.
import io
buf=io.BytesIO();np.savez_compressed(buf,**{f'w{i}':w for i,w in enumerate(W)},mean=mean,std=std);weight=buf.getvalue();Path('candidate-weights.npz').write_bytes(weight);wsha=hashlib.sha256(weight).hexdigest()
test=build('test')
def predict(row):
 f=(np.stack([v['x'] for v in row])-mean)/std;return (np.maximum(f@W[0]+W[1],0)@W[2]+W[3]).ravel()
def evalset(data):
 out=[]
 for b,row in data:
  scores=predict(row);sel=int(np.argmax(scores));oracle=max(range(len(row)),key=lambda i:(row[i]['hard'],row[i]['score']))
  out.append(dict(brief=b,model_index=sel,oracle_index=oracle,poor=dict(score=row[0]['score'],hard=row[0]['hard'],metrics=row[0]['metrics']),model=dict(score=row[sel]['score'],hard=row[sel]['hard'],metrics=row[sel]['metrics']),oracle=dict(score=row[oracle]['score'],hard=row[oracle]['hard'],metrics=row[oracle]['metrics']),model_scores=[float(v) for v in scores],candidates=[dict(score=v['score'],hard=v['hard'],metrics=v['metrics'],option=v['option']) for v in row]))
 return out
def summary(out):
 return {k:{'mean_quality':float(np.mean([r[k]['score'] for r in out])),'hard_pass_count':sum(r[k]['hard'] for r in out),'n':len(out)} for k in ['poor','model','oracle']}
vout=evalset(val);tout=evalset(test);s=summary(tout)
# Fixed first two held-out briefs per target.
sheet=Image.new('RGB',(800,6*166+30),'#20252d');sd=ImageDraw.Draw(sheet)
for j,label in enumerate(['Initial poor','Learned proposal','Analytic best']):sd.text((8+j*264,7),label,fill='white')
for n,i in enumerate([0,1,8,9,16,17]):
 b,row=test[i];r=tout[i]
 for j,k in enumerate([0,r['model_index'],r['oracle_index']]):
  a=row[k]['image'].copy();a.thumbnail((250,139));back=Image.new('RGBA',(250,139),'#485163');back.alpha_composite(a,((250-a.width)//2,(139-a.height)//2));sheet.paste(back.convert('RGB'),(8+j*264,26+n*166))
 sd.text((8,168+n*166),b['target']+' '+b['title'],fill='white')
sheet.save('contact-sheet.png')
report=dict(scope=cfg['scope'],protocol_sha256=hashlib.sha256(Path('protocol.json').read_bytes()).hexdigest(),weights_sha256=wsha,train_count=len(X),dev_count=sum(len(row) for _,row in val),test_count=sum(len(row) for _,row in test),train_seconds=train_s,loss=loss,validation=summary(vout),heldout=s,passes_release_gate=s['model']['mean_quality']>=s['oracle']['mean_quality'] and s['model']['hard_pass_count']>=s['oracle']['hard_pass_count'],test_rows=tout,contact_sha256=hashlib.sha256(Path('contact-sheet.png').read_bytes()).hexdigest())
Path('readout.json').write_text(json.dumps(report,indent=2));print(json.dumps({k:v for k,v in report.items() if k!='test_rows'}))
