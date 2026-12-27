# Author: Uncle Ted. Frozen synthetic layout grammar evaluation, no model training.
import os, io, json, hashlib, math
from pathlib import Path
os.environ['OPENBLAS_NUM_THREADS']='1';os.environ['OMP_NUM_THREADS']='1'
import numpy as np
from PIL import Image,ImageDraw,ImageFont
here=Path(__file__).resolve().parent
base=here.parent/'gather-layout-learning-v1'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(here/'protocol.json')=='c2f9fd4908154ae047cf545d7c023bc08489a0fe6ab5f630f6dc286a176f62a9'
assert sha(base/'candidate-weights.npz')=='be8fea0a8ec0722eb0966fe9e9ade4b211854b1bc40add8557e37fea9f522299'
# Reuse exact prior evaluator/functions but never run its training or rendering.
oldsource=(base/'train.py').read_text().split('# Generate train and validation only;')[0]
os.chdir(base)
exec(compile(oldsource,str(base/'train.py'),'exec'))
os.chdir(here)
cfg=json.loads((here/'protocol.json').read_text());rng=np.random.default_rng(cfg['seed']);targets=cfg['targets']
fontpaths.update({'Lato':('/usr/share/fonts/truetype/artifacts/lato/Lato_700Bold.ttf','/usr/share/fonts/truetype/artifacts/lato/Lato_400Regular.ttf'), 'DejaVuSerif':('/usr/share/fonts/truetype/dejavu/DejaVuSerif-Bold.ttf','/usr/share/fonts/truetype/dejavu/DejaVuSerif.ttf'),'LiberationMono':('/usr/share/fonts/truetype/liberation/LiberationMono-Bold.ttf','/usr/share/fonts/truetype/liberation/LiberationMono-Regular.ttf')})
weights=np.load(base/'candidate-weights.npz'); W=[weights[f'w{i}'] for i in range(4)];mean=weights['mean'];std=weights['std']
def scorer(b,img):
 pix=np.asarray(img.resize((16,16),Image.Resampling.BILINEAR),np.float32).reshape(-1)/255
 typed=np.array([*(int(b['target']==t) for t in targets),*np.array(b['accent'])/255,len(b['title'])/24,b['density']],np.float32)
 f=(np.concatenate((pix,typed))-mean)/std
 return float((np.maximum(f@W[0]+W[1],0)@W[2]+W[3]).item())
def wrap(text,f,limit):
 lines=[]; line=''
 for word in text.split():
  t=(line+' '+word).strip()
  if line and textwidth(t,f)>limit:lines.append(line);line=word
  else:line=t
 lines.append(line)
 return lines
def inkheight(t,f):return f.getbbox(t)[3]-f.getbbox(t)[1]
def lineslayer(lines,f,x,y,w,h,col,spacing=2,center=False):
 masks=[];a=Image.new('RGBA',(w,h));vis=1; yy=y
 for line in lines:
  xx=(w-textwidth(line,f))//2 if center else x
  l,m,v=text_layer(line,f,xx,yy,w,h,col)
  a=Image.alpha_composite(a,l);masks.append(m);vis=min(vis,v)
  yy+=inkheight(line,f)+spacing
 return a,np.maximum.reduce(masks),vis,yy-spacing
def metrics(b,img,under,tm,sm,vis,col,decor,sub):
 tb=bbox(tm);sb=bbox(sm);mm=np.maximum(tm,sm);x0,y0,x1,y1=bbox(mm);w,h=img.size
 margin=min(x0,y0,w-x1,h-y1);contrast=min(metric_contrast(tm,under,col),metric_contrast(sm,under,col) if sub else 99)
 overlap=float(np.sum((mm>20)&(np.asarray(decor)>20))/max(1,np.sum(mm>20)))
 th=tb[3]-tb[1];hierarchy=th/max(1,sb[3]-sb[1]) if sub else 2
 center=float(np.count_nonzero(np.asarray(img)[15:115,26:230,3])) if b['target']=='overlay' else 0
 mreq=2 if b['target']=='overlay' else 8;minh={'cover':16,'logo':27,'overlay':7}[b['target']]
 hard=vis>=.99 and margin>=mreq and contrast>=4.5 and overlap<=.02 and hierarchy>=1.2 and th>=minh and center==0
 terms=[min(1,vis),max(0,min(1,margin/mreq)),min(1,contrast/4.5),max(0,1-3*overlap),min(1,hierarchy/1.3),min(1,th/minh),1. if center==0 else 0.]
 return dict(visibility=vis,margin=margin,contrast=contrast,overlap=overlap,hierarchy=hierarchy,title_height=th,center_occupied=center,full_title=True),float(np.dot(terms,[.18,.10,.22,.12,.10,.12,.16])),bool(hard)
def improved(b,j):
 t=b['target'];w,h=(192,192) if t=='logo' else (256,144);accent=tuple(b['accent']);col=(246,247,250)
 bg=[(13,17,28),(21,27,39),(32,24,34),(10,28,30)][j%4];img=Image.new('RGBA',(w,h),bg+(255,) if t=='cover' else (0,0,0,0)); d=ImageDraw.Draw(img)
 decor=Image.new('L',(w,h));dd=ImageDraw.Draw(decor);title=b['title'];sub=b['sub'];center=False
 if t=='cover':
  x=14+2*(j%3);y=14+4*(j//4);limit=w-2*x;maxbottom=109;preferred=31-j%4
  # Word wrapping retains full title; rank max size subject to measured ink.
  for sz in range(preferred,10,-1):
   f=font(b,sz,True);ls=wrap(title,f,limit)
   if max(textwidth(l,f) for l in ls)<=limit and sum(inkheight(l,f) for l in ls)+3*(len(ls)-1)+y<=maxbottom:break
  ss=12 if j%2 else 11;sy=120
  d.rounded_rectangle((x,115,w-x,117),1,fill=accent+(255,))
 elif t=='overlay':
  x=9+j%3;y=117;limit=w-x-9;preferred=15-j%3;maxbottom=132;sub='LOCAL SHOW'
  for sz in range(preferred,6,-1):
   f=font(b,sz,True);natural=wrap(title,f,limit);words=title.split()
   choices=[natural]+[[' '.join(words[:k]),' '.join(words[k:])] for k in range(1,len(words))]
   valid=[]
   for choice in choices:
    if max(textwidth(l,f) for l in choice)>limit or min(inkheight(l,f) for l in choice)<7:continue
    _,trial_mask,trial_vis,trial_end=lineslayer(choice,f,x,y,w,h,col,spacing=1)
    bb=bbox(trial_mask);th=bb[3]-bb[1]
    if trial_vis>=.99 and trial_end<=maxbottom and th>=9:valid.append(choice)
   if valid:
    ls=min(valid,key=lambda c:(len(c),max(textwidth(l,f) for l in c)));break
   ls=natural
  # Fully opaque text backing covers actual glyph ink; all overlay content below center.
  d.rounded_rectangle((3,115,w-3,143),3,fill=bg+(255,));d.rectangle((3,118,6,140),fill=accent+(255,))
  ss=9;sy=133
 else:
  title=''.join(t[0] for t in title.split()[:2]);sub='';x=0;y=66;sz=56+j%4*3;ls=[title];f=font(b,sz,True);ss=0;sy=0;center=True
  d.rounded_rectangle((17,17,175,175),30+j,fill=bg+(255,),outline=accent+(255,),width=5)
  d.ellipse((86,32,106,52),fill=accent+(255,));dd.ellipse((86,32,106,52),fill=255)
 under=img.copy()
 tl,tm,tv,end=lineslayer(ls,f,x,y,w,h,col,spacing=1 if t=='overlay' else 3,center=center)
 if sub:
  sl,sm,sv=text_layer(sub,font(b,ss,t=='overlay'),x,sy,w,h,col)
 else:sl=Image.new('RGBA',(w,h));sm=np.zeros((h,w),np.uint8);sv=1.
 img=Image.alpha_composite(Image.alpha_composite(img,tl),sl)
 m,s,hard=metrics(b,img,under,tm,sm,min(tv,sv),col,decor,sub)
 # No overlap of title and subtitle ink and no omitted words.
 m['full_title']=' '.join(ls)==title;m['text_collision']=int(np.sum((tm>20)&(sm>20)))
 hard=hard and m['full_title'] and m['text_collision']==0
 return img,m,s,hard
rows=[]; images=[]
for t in targets:
 for i,title in enumerate(cfg['titles']):
  b=dict(id=f'{t}-{i}',target=t,title=title,sub=cfg['subtitle'],accent=cfg['palettes'][i],font=cfg['fonts'][i%3],density=(i%3)/2)
  def prep(r,new):
   img,m,s,h=r
   if not new:
    m['full_title']=t!='overlay' or len(title)<=20;h=h and m['full_title']
   return dict(image=img,metrics=m,score=s,hard=bool(h),prediction=scorer(b,img))
  old=[prep(render(b,options(b,j)),False) for j in range(8)]
  new=[prep(improved(b,j),True) for j in range(8)]
  oracle=lambda r:max(range(len(r)),key=lambda i:(r[i]['hard'],r[i]['score']))
  learned=lambda r:max(range(len(r)),key=lambda i:r[i]['prediction'])
  oi,om,ni,nm=oracle(old),learned(old),oracle(new),learned(new)
  # Explicit hard checker gating; not autonomous model success.
  passing=[j for j,r in enumerate(new) if r['hard']]
  gate=max(passing,key=lambda j:new[j]['prediction']) if passing else None
  pick=lambda r,j:{k:v for k,v in r[j].items() if k!='image'} if j is not None else None
  rows.append(dict(brief=b,old_oracle=pick(old,oi),old_model=pick(old,om),new_oracle=pick(new,ni),new_model=pick(new,nm),new_gated=pick(new,gate),indices=[oi,om,ni,nm,gate],old=[pick(old,j) for j in range(8)],new=[pick(new,j) for j in range(8)]))
  images.append([old[oi]['image'],new[nm]['image'],new[ni]['image']])
keys=['old_oracle','old_model','new_oracle','new_model','new_gated']
summary={k:dict(pass_count=sum(bool(r[k] and r[k]['hard']) for r in rows),mean_score=float(np.mean([r[k]['score'] if r[k] else 0 for r in rows])),n=len(rows)) for k in keys}
per_target={t:{k:sum(bool(r[k] and r[k]['hard']) for r in rows if r['brief']['target']==t) for k in keys} for t in targets}
sheet=Image.new('RGB',(800,6*166+30),'#20252d');sd=ImageDraw.Draw(sheet)
for j,s in enumerate(['Old strongest','New frozen scorer','New exact oracle']):sd.text((8+j*264,7),s,fill='white')
for n,i in enumerate([0,1,12,13,24,25]):
 for j,a in enumerate(images[i]):
  a=a.copy();a.thumbnail((250,139));back=Image.new('RGBA',(250,139),'#485163');back.alpha_composite(a,((250-a.width)//2,(139-a.height)//2));sheet.paste(back.convert('RGB'),(8+j*264,26+n*166))
 sd.text((8,168+n*166),rows[i]['brief']['target']+' '+rows[i]['brief']['title'],fill='white')
sheet.save('contact-sheet.png')
report=dict(protocol_sha256=sha(here/'protocol.json'),source_sha256=sha(here/'evaluate.py'),prior_source_sha256=sha(base/'train.py'),weights_sha256=sha(base/'candidate-weights.npz'),font_sha256={p:sha(Path(p)) for n in cfg['fonts'] for p in fontpaths[n]},summary=summary,per_target=per_target,rows=rows,actual_renders=len(rows)*16,contact_sha256=sha(here/'contact-sheet.png'),new_training=False,release_gate=False)
Path('readout.json').write_text(json.dumps(report,indent=2));print(json.dumps({k:v for k,v in report.items() if k!='rows'},indent=2))
