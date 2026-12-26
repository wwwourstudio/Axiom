"""Original private AlephTTS text-conditioned aggregate prosody research.
CC0 speaker-published data. No voice reconstruction, no identifiable outputs or waveform exports.
Single speaker, only disjoint sentence groups, no phoneme alignment or natural voice qualification.
"""
import argparse, hashlib, json, re, subprocess, time
from pathlib import Path
import numpy as np
RATE=8000;FRAME=320;HOP=160;MIN_LAG=RATE//300;MAX_LAG=RATE//75;NFFT=1024
def extract(x):
    frames=np.lib.stride_tricks.sliding_window_view(x,FRAME)[::HOP]
    f0=np.full(len(frames),np.nan,np.float64)
    energy=np.empty(len(frames),np.float64)
    confidence=np.zeros(len(frames),np.float64)
    lags=np.arange(MIN_LAG,MAX_LAG+1)
    for start in range(0,len(frames),512):
        raw=frames[start:start+512].astype(np.float64)
        raw-=raw.mean(axis=1,keepdims=True)
        es=np.mean(raw*raw,axis=1)
        energy[start:start+len(raw)]=np.sqrt(es)
        fft=np.fft.rfft(raw,n=NFFT,axis=1)
        ac=np.fft.irfft(fft*np.conjugate(fft),n=NFFT,axis=1)[:,lags]
        cs=np.column_stack((np.zeros(len(raw)),np.cumsum(raw*raw,axis=1)))
        denom=np.sqrt(np.maximum(1e-18,cs[:,FRAME-lags]*(cs[:,FRAME,None]-cs[:,lags])))
        corr=np.clip(ac/denom,-1,1)
        # Choose earliest sufficiently strong local periodicity peak. This is a
        # heuristic, not a verified transcription or ground-truth pitch label.
        peaks=np.zeros_like(corr,dtype=bool)
        peaks[:,1:-1]=(corr[:,1:-1]>=corr[:,:-2])&(corr[:,1:-1]>=corr[:,2:])
        maxcorr=np.max(np.where(peaks,corr,-1),axis=1)
        ok=peaks&(corr>=np.maximum(.80,maxcorr[:,None]-.04))
        found=ok.any(axis=1)&(es>=.003**2)
        col=np.argmax(ok,axis=1); row=np.arange(len(raw))
        c=corr[row,col]; lag=lags[col].astype(float)
        # Interpolate only when neighbors exist; bounded sub-frame pitch refinement.
        good=found&(col>0)&(col<len(lags)-1)
        for j in np.flatnonzero(good):
            a,b,d=corr[j,col[j]-1:col[j]+2];den=a-2*b+d
            if abs(den)>1e-9:lag[j]+=np.clip(.5*(a-d)/den,-.5,.5)
        f0[start:start+len(raw)]=np.where(found,RATE/lag,np.nan)
        confidence[start:start+len(raw)]=np.where(found,c,0)
    return f0,energy,confidence


TARGETS=["clip_duration_seconds","relative_pitch_tail_minus_head_cents","relative_energy_tail_minus_head_db","periodic_frame_fraction"]
def decode(path):
    raw=subprocess.run(["ffmpeg","-v","error","-i",str(path),"-vn","-ar",str(RATE),"-ac","1","-f","f32le","-"],check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE).stdout
    a=np.frombuffer(raw,dtype="<f4")
    if not RATE<=len(a)<=RATE*7 or not np.isfinite(a).all():raise ValueError("invalid decoded clip")
    return a
def text_features(text):
    words=re.findall(r"[A-Za-z]+(?:'[A-Za-z]+)?",text.lower())
    syllables=sum(max(1,len(re.findall(r"[aeiouy]+",w))) for w in words)
    letters=sum(len(w) for w in words)
    return np.array([len(words),letters,syllables,text.count(","),text.count(";")+text.count(":"),text.count("?"),text.count("!"),text.count("."),letters/max(1,len(words)),sum(len(w)>=6 for w in words)],float)
def normalize_text(text):return re.sub(r"\W+"," ",text.lower()).strip()
def load(root):
    rows=json.loads((root/"private-pairs.json").read_text());seen=set();parts={p:[] for p in ("train","development","heldout")};skips={p:0 for p in parts}
    if len(rows)!=60 or sum(r["bytes"] for r in rows)>40_000_000:raise ValueError("wrong data budget")
    for r in rows:
        if r["source"] not in ("conversational","stream_lines") or r["split"] not in parts:raise ValueError("inadmissible data")
        k=normalize_text(r["text"])
        if k in seen:raise ValueError("sentence collision"); 
        seen.add(k)
        clip=root/(r["id"]+".flac");raw=clip.read_bytes()
        if hashlib.sha256(raw).hexdigest()!=r["sha256"] or len(raw)!=r["bytes"]:raise ValueError("source digest mismatch")
        y=decode(clip);duration=len(y)/RATE
        if abs(duration-r["duration"])>.12:raise ValueError("duration metadata mismatch")
        f0,energy,conf=extract(y)
        # Relative contour only, not donor identity/timbre. Robust medians from
        # early/late voiced frames; no assumed phoneme alignment.
        valid=np.flatnonzero(np.isfinite(f0))
        if len(valid)<20:
            skips[r["split"]]+=1;continue
        cut=max(3,len(valid)//3);first=valid[:cut];last=valid[-cut:]
        pitch=1200*np.log2(np.median(f0[last])/np.median(f0[first]))
        energy_db=20*np.log10(max(1e-6,np.median(energy[last]))/max(1e-6,np.median(energy[first])))
        target=np.array([duration,pitch,energy_db,len(valid)/len(f0)])
        parts[r["split"]].append((text_features(r["text"]),target,r["source"]))
    if min(len(v) for v in parts.values())<8:raise ValueError("too few usable sentence-level pairs")
    return {k:(np.stack([x[0] for x in v]),np.stack([x[1] for x in v])) for k,v in parts.items()},skips
def scores(y,p,scale):
    error=y-p
    return {"rmse":[float(x) for x in np.sqrt(np.mean(error**2,axis=0))],
            "mae":[float(x) for x in np.mean(abs(error),axis=0)],
            "normalized_mse":float(np.mean((error/scale)**2))}
def learn(X,Y,D,Dy,H,Hy):
    xm=X.mean(0);xs=np.maximum(X.std(0),.5);ym=Y.mean(0);ys=np.maximum(Y.std(0),1e-6)
    a=(X-xm)/xs;b=(D-xm)/xs;c=(H-xm)/xs;t=(Y-ym)/ys
    # Baseline: simple utterance length regression, train mean for relative
    # contour features; stronger than a constant duration for varying sentences.
    matrix=np.column_stack((np.ones(len(X)),X[:,2]))
    duration_coef=np.linalg.lstsq(matrix,Y[:,0],rcond=None)[0]
    def baseline(z):
        q=np.broadcast_to(ym,(len(z),len(ym))).copy()
        q[:,0]=np.column_stack((np.ones(len(z)),z[:,2]))@duration_coef
        return q
    def linear(z):
        v=np.column_stack((np.ones(len(a)),a))
        reg=np.eye(v.shape[1])*2;reg[0,0]=0
        w=np.linalg.solve(v.T@v+reg,v.T@t)
        return (np.column_stack((np.ones(len(z)),z))@w)*ys+ym
    # Distinct branch: nonlinear RBF kernel with fixed bandwidth and regularizer.
    def kernel(x,z):
        return np.exp(-np.sum((x[:,None,:]-z[None,:,:])**2,axis=2)/(2*a.shape[1]))
    alpha=np.linalg.solve(kernel(a,a)+np.eye(len(a))*.6,t)
    nonlinear=lambda z:kernel(z,a)@alpha*ys+ym
    # Distinct branch: small from-scratch tanh MLP, fixed budget, no external model.
    rng=np.random.default_rng(311);w1=rng.normal(0,.15,(a.shape[1],12));b1=np.zeros(12);w2=rng.normal(0,.1,(12,t.shape[1]));b2=np.zeros(t.shape[1])
    for _ in range(200):
        hidden=np.tanh(a@w1+b1);pred=hidden@w2+b2
        g=(pred-t)*2/(len(a)*t.shape[1]);gh=(g@w2.T)*(1-hidden**2)
        dw2=hidden.T@g;db2=g.sum(0);dw1=a.T@gh;db1=gh.sum(0)
        w1-=.025*(dw1+.01*w1);b1-=.025*db1;w2-=.025*(dw2+.01*w2);b2-=.025*db2
    neural=lambda z:(np.tanh(z@w1+b1)@w2+b2)*ys+ym
    branches={"linear_ridge":linear,"rbf_kernel":nonlinear,"small_tanh_network":neural}
    # Freeze branch policies before any heldout scoring.
    dev_pred=np.stack([fn(b) for fn in branches.values()])
    dev_scores={name:scores(Dy,dev_pred[i],ys) for i,name in enumerate(branches)}
    chosen=min(dev_scores,key=lambda k:dev_scores[k]["normalized_mse"])
    # Tiny offline contextual bandit: action is choosing a branch; reward is
    # negative observed normalized squared prediction error on DEVELOPMENT only.
    # This learns action values, not supervised regression. Repeated dev data
    # are tiny and the policy is research-only, not voice synthesis or RLHF.
    threshold=float(np.median(X[:,0]))
    def context(x):return int(x[0]>threshold)*2+int(x[5]>0 or x[6]>0)
    q=np.zeros((4,3));visits=np.zeros((4,3),int);reward_rng=np.random.default_rng(312)
    for step in range(240):
        i=int(reward_rng.integers(len(D)));c_id=context(D[i])
        # Round-robin unseen action, then epsilon-greedy from learned estimates.
        unseen=np.flatnonzero(visits[c_id]==0)
        act=int(unseen[0] if len(unseen) else (reward_rng.integers(3) if reward_rng.random()<.2 else np.argmax(q[c_id])))
        reward=-float(np.mean(((dev_pred[act,i]-Dy[i])/ys)**2))
        visits[c_id,act]+=1;q[c_id,act]+=(reward-q[c_id,act])/visits[c_id,act]
    # Now score sealed heldout labels; no post-holdout changes.
    held_pred=np.stack([fn(c) for fn in branches.values()])
    bandit=[]
    for i,row in enumerate(H):
        cid=context(row);act=int(np.argmax(q[cid])) if np.all(visits[cid]>0) else list(branches).index(chosen)
        bandit.append(held_pred[act,i])
    return {"baseline":scores(Hy,baseline(H),ys),"development":dev_scores,
        "fixed_branch_selection_on_development":chosen,"heldout":{name:scores(Hy,held_pred[i],ys) for i,name in enumerate(branches)},
        "selected_branch_heldout":scores(Hy,held_pred[list(branches).index(chosen)],ys),
        "contextual_bandit":{"actions":list(branches),"training_steps":240,"reward":"negative normalized squared feature error on dev only","development_reward_visits":visits.tolist(),"heldout":scores(Hy,np.asarray(bandit),ys),"not_production_rl":True},
        "candidate_weights_persisted":False,"target_order":TARGETS}
def run(root):
    start=time.perf_counter()
    for hz in (117,173,239):
        fixture=.1*np.sin(2*np.pi*hz*np.arange(RATE)/RATE);sample,*_=extract(fixture)
        assert np.isfinite(sample).sum()>30 and abs(np.nanmedian(sample)-hz)<2
    parts,skips=load(root);X,Y=parts["train"];D,Dy=parts["development"];H,Hy=parts["heldout"]
    result=learn(X,Y,D,Dy,H,Hy)
    return {"status":"single-speaker-general-relative-prosody-research-only","source":"https://huggingface.co/datasets/alejandro-hp/AlephTTS-data",
      "licence":"Speaker-published CC0 conversational/stream_lines spoken transcripts and recordings; no impersonation, no identifiable replica, synthetic outputs must be labelled.",
      "counts":{k:len(v[0]) for k,v in parts.items()},"skipped_due_to_periodicity":skips,
      "split":"exact normalized sentence hashes grouped before audio download; 36/12/12 selected, no repeated normalized sentence. Same speaker, not speaker-disjoint or phoneme-aligned.",
      "features":"text length, heuristic vowel-group syllable proxy, punctuation and word-length counts; no learned identity representation or raw transcript export",
      "metrics":result,"synthetic_calibration":3,"wall_seconds":time.perf_counter()-start,"numpy_version":np.__version__,
      "audio_generated":False,"limitations":"Clip-level duration and relative acoustic proxies from one speaker; no phoneme alignment, arbitrary G2P, acoustic decoder/vocoder, naturalness, speaker identity distinction, or human intelligibility test. Tiny test set. Bandit chooses among regression predictions, not actions in real speech environment."}
if __name__=="__main__":
    parser=argparse.ArgumentParser();parser.add_argument("--root",required=True,type=Path);args=parser.parse_args()
    out=run(args.root);(args.root/"text-prosody-metrics.json").write_text(json.dumps(out,indent=2)+"\n");print(json.dumps(out,indent=2))
