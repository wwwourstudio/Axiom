"""Original relative spectral-envelope forecasting, no rendering or identity target.

This tests one local acoustic primitive on consented audio, not text generation, TTS,
vocoder, voice conversion, or identifying voice replication. No weights emitted.
"""
import pathlib,hashlib,json,re,subprocess,time,argparse
import numpy as np
RATE=16000;FRAME=400;HOP=160;FFT=512
EDGES=np.array([80,160,240,360,520,740,1050,1450,1950,2600,3400,4400,5600,7600])
FREQ=np.fft.rfftfreq(FFT,1/RATE)
MASKS=np.array([(FREQ>=a)&(FREQ<b) for a,b in zip(EDGES[:-1],EDGES[1:])],float)
MASKS/=MASKS.sum(1)[:,None]
WIN=np.hanning(FRAME)
def spectra(audio):
 if audio.ndim!=1 or len(audio)<FRAME or not np.isfinite(audio).all():raise ValueError('invalid audio')
 frames=np.lib.stride_tricks.sliding_window_view(audio,FRAME)[::HOP]
 spec=abs(np.fft.rfft(frames*WIN,n=FFT,axis=1))**2
 bands=spec@MASKS.T
 # Relative band energy per frame, no absolute amplitude or speaker representation.
 logs=10*np.log10(np.maximum(bands,1e-12))
 relative=logs-logs.mean(1,keepdims=True)
 rms=np.sqrt(np.mean(frames**2,axis=1))
 return relative,rms
def samples(audio):
 z,rms=spectra(audio);cur=z[2:-1];prev=z[1:-2];prev2=z[:-3];target=z[3:]
 ok=(rms[2:-1]>.001)&(rms[1:-2]>.001)&(rms[:-3]>.001)&(rms[3:]>.001)
 # Conditioning on only current and two prior relative envelope frames.
 X=np.column_stack((cur,cur-prev,prev-prev2))[ok]
 return X,cur[ok],(cur-prev)[ok],target[ok]
def load(root,records):
 out=[]
 for r in records:
  name=r['id'];assert re.fullmatch(r'[a-z][a-z0-9_-]{0,60}',name)
  p=root/(name+'.flac');b=p.read_bytes();assert len(b)==r['bytes'] and b.startswith(b'fLaC') and hashlib.sha256(b).hexdigest()==r['sha256']
  pcm=subprocess.run(['ffmpeg','-nostdin','-v','error','-i',str(p),'-f','f32le','-ac','1','-ar',str(RATE),'-'],capture_output=True,check=True,timeout=20).stdout
  assert len(pcm)<=6.2*RATE*4 and len(pcm)%4==0
  x=samples(np.frombuffer(pcm,dtype='<f4').astype(float))
  if len(x[0])<30:raise ValueError('insufficient active frame evidence')
  out.append(x)
 return out
def clip_metric(clips,predict):
 losses=[];frames=0;maes=[]
 for X,c,v,y in clips:
  err=predict(X,c,v)-y
  losses.append(float(np.mean(err**2)));maes.append(float(np.mean(abs(err))));frames+=len(y)
 return {'clip_equal_mse_db2':float(np.mean(losses)),'clip_equal_rmse_db':float(np.sqrt(np.mean(losses))),
         'clip_equal_mae_db':float(np.mean(maes)),'frames':frames,'clips':len(clips)},np.array(losses)
def run(root):
 start=time.perf_counter()
 # Synthetic acoustic invariance sanity: source amplitude changes should not alter
 # relative band shape in non-floor bands. Test deterministic finite feature path.
 t=np.arange(16000)/RATE
 a=np.random.default_rng(962).normal(0,.05,t.shape)
 za,ra=spectra(a);zb,rb=spectra(a*.5)
 assert np.max(abs(za-zb))<1e-8 and np.max(abs(ra*.5-rb))<1e-12
 old=json.loads((root/'private-pairs.json').read_text());fresh=json.loads((root/'private-envelope-fresh.json').read_text())
 norm=lambda s:re.sub(r'\W+',' ',s.lower()).strip()
 assert len(old)==60 and len(fresh)==12 and len({norm(r['text']) for r in old+fresh})==72
 assert len({r['id'] for r in old+fresh})==72 and all(r['split']=='heldout' for r in fresh)
 train=load(root,[r for r in old if r['split']=='train']);dev=load(root,[r for r in old if r['split']=='development'])
 # Equal clip weighting during fit; frame windows overlap and are not independent.
 X=np.concatenate([r[0] for r in train]);Y=np.concatenate([r[3]-r[1] for r in train])
 weights=np.concatenate([np.repeat(1/len(r[0]),len(r[0])) for r in train]);weights*=len(weights)/weights.sum()
 mu=np.average(X,axis=0,weights=weights);sd=np.maximum(np.sqrt(np.average((X-mu)**2,axis=0,weights=weights)),.25)
 A=np.column_stack((np.ones(len(X)),(X-mu)/sd))
 bases={f'velocity_{v:g}':(lambda X,c,d,v=v:c+v*d) for v in (0.,.25,.5,.75,1.)}
 baseline_scores={k:clip_metric(dev,p)[0] for k,p in bases.items()}
 bname=min(baseline_scores,key=lambda k:baseline_scores[k]['clip_equal_mse_db2'])
 # Original ridge residual, conservative clipping to keep outliers bounded.
 cand={}
 for reg in (.05,.5,5,50):
  R=np.eye(A.shape[1])*reg*len(X);R[0,0]=0
  w=np.linalg.solve(A.T@(weights[:,None]*A)+R,A.T@(weights[:,None]*Y))
  for scale in (.5,1.):
   def f(X,c,d,w=w,scale=scale):
    delta=np.clip(np.column_stack((np.ones(len(X)),(X-mu)/sd))@w,-20,20)*scale
    return c+delta-delta.mean(1,keepdims=True)
   cand[f'ridge_{reg:g}_scale_{scale:g}']=f
 scores={k:clip_metric(dev,p)[0] for k,p in cand.items()}
 cname=min(scores,key=lambda k:scores[k]['clip_equal_mse_db2'])
 # Freeze best baseline and model by dev only, before loading fresh audio.
 held=load(root,fresh)
 bm,bl=clip_metric(held,bases[bname]);cm,cl=clip_metric(held,cand[cname])
 delta=cl-bl
 rng=np.random.default_rng(971);boot=delta[rng.integers(0,len(delta),size=(2000,len(delta)))].mean(1)
 # Exploratory clip-resampled CI, not speaker or independent-human CI.
 ci=np.quantile(boot,[.025,.975])
 return {'scope':'forecast next 10ms relative broad-band spectral shape from 3 past/current audio frames only; no speech generation',
 'source':'https://huggingface.co/datasets/alejandro-hp/AlephTTS-data','consent':'speaker-published CC0 conversational/stream_lines, no identity reproduction',
 'split':'36 original train /12 original development; original 12 test excluded; 12 additional distinct exact-normalized sentences held out until fixed candidate chosen. Same speaker, not family/speaker separated.',
 'train_clips':len(train),'dev_clips':len(dev),'train_frames':len(X),
 'heldout_baseline_selected_on_dev':bname,'candidate_selected_on_dev':cname,
 'development_baselines':baseline_scores,'development_candidates':scores,
 'heldout_baseline':bm,'heldout_candidate':cm,'paired_clip_mse_delta_ci95_db2':[float(x) for x in ci],
 'promotion':False,'credible_improvement_observed':bool(ci[1]<0 and cm['clip_equal_mse_db2']<bm['clip_equal_mse_db2']),
 'relative_mse_reduction':float(1-cm['clip_equal_mse_db2']/bm['clip_equal_mse_db2']),
 'synthetic_amplitude_invariance_check':'PASS','audio_or_weights_exported':False,'original_audio_generated':False,
 'wall_seconds':time.perf_counter()-start,'numpy_version':np.__version__,
 'limits':'One consented speaker, 12 fresh clips not speaker independent, aggregate coarse spectral dynamics only, correlated frames. Cannot infer intelligibility, text-conditioned synthesis, naturalness, or identity distinctness.'}
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--root',type=pathlib.Path,required=True);args=p.parse_args()
 result=run(args.root);(args.root/'acoustic-envelope-metrics.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
