"""Private, from-scratch character CTC research model. No pretrained data or network."""
import os
for name in ("OPENBLAS_NUM_THREADS","MKL_NUM_THREADS","OMP_NUM_THREADS","NUMEXPR_NUM_THREADS"):
    os.environ[name]="1"
import math, re, hashlib, subprocess, time, unicodedata
from pathlib import Path
import numpy as np
from scipy.fft import dct
from scipy.special import logsumexp

ALPHABET="_abcdefghijklmnopqrstuvwxyz0123456789' "
SYMBOL={c:i for i,c in enumerate(ALPHABET)}
SR=16000
MAX_AUDIO_S=25
SEED=271828
EPOCHS=24
PATIENCE=6
HIDDEN=48

def normalize(text):
    text=unicodedata.normalize("NFKC", text).lower().replace("’","'")
    text=re.sub(r"[^a-z0-9' ]"," ",text)
    return " ".join(text.split())

def dist(a,b):
    row=list(range(len(b)+1))
    for i,x in enumerate(a,1):
        new=[i]
        for j,y in enumerate(b,1):
            new.append(min(new[-1]+1,row[j]+1,row[j-1]+(x!=y)))
        row=new
    return row[-1]

def metrics(pred,truth):
    chars=sum(len(r) for r in truth); words=sum(len(r.split()) for r in truth)
    ce=sum(dist(p,r) for p,r in zip(pred,truth)); we=sum(dist(p.split(),r.split()) for p,r in zip(pred,truth))
    return {"utterances":len(truth),"characters":chars,"words":words,"character_edits":ce,"word_edits":we,
        "CER":ce/chars if chars else None,"WER":we/words if words else None,
        "exact_normalized_sentences":sum(p==r for p,r in zip(pred,truth)),"empty_predictions":sum(not p for p in pred)}

def acoustic(path):
    # Local FLAC only; no source modification or raw PCM export.
    p=Path(path)
    if not p.is_file() or p.suffix.lower()!=".flac": raise ValueError("Expected verified local FLAC")
    data=subprocess.run(["ffmpeg","-nostdin","-v","error","-protocol_whitelist","file,pipe","-i",str(p),
        "-t",str(MAX_AUDIO_S+1),"-ac","1","-ar",str(SR),"-f","f32le","pipe:1"],
        capture_output=True, timeout=30, check=True).stdout
    x=np.frombuffer(data,dtype="<f4").astype(np.float64)
    if not 1600<=x.size<=MAX_AUDIO_S*SR or not np.isfinite(x).all() or np.max(np.abs(x))<1e-5:
        raise ValueError("Invalid admitted waveform length/amplitude")
    duration=len(x)/SR
    x=np.concatenate((x[:1],x[1:]-.97*x[:-1]))
    n=400; hop=320; nfft=512
    x=np.pad(x,(n//2,n//2))
    frames=np.lib.stride_tricks.sliding_window_view(x,n)[::hop]*np.hanning(n)
    power=np.abs(np.fft.rfft(frames,n=nfft))**2
    hz=np.linspace(0,SR/2,power.shape[1])
    mel=lambda f:2595*np.log10(1+f/700)
    inv=lambda m:700*(10**(m/2595)-1)
    knots=inv(np.linspace(mel(60),mel(7600),42))
    bank=np.array([np.maximum(0,np.minimum((hz-a)/(b-a),(c-hz)/(c-b))) for a,b,c in zip(knots[:-2],knots[1:-1],knots[2:])])
    energies=np.log(np.maximum(power@bank.T,1e-8))
    mfcc=dct(energies,type=2,norm="ortho",axis=1)[:,:16]
    delta=np.pad(mfcc,((1,1),(0,0)),mode="edge")[2:]-np.pad(mfcc,((1,1),(0,0)),mode="edge")[:-2]
    feat=np.concatenate((mfcc,delta),axis=1)
    # Symmetric finite context, no sequence transcript or test text used.
    pad=np.pad(feat,((2,2),(0,0)),mode="edge")
    context=np.concatenate([pad[i:i+len(feat)] for i in range(5)],axis=1)
    pooled=np.concatenate((mfcc.mean(0),mfcc.std(0),delta.std(0),[math.log(duration)]))
    return context.astype(np.float32), pooled.astype(np.float32), duration

def ctc(logits,target,gradient=False):
    T,K=logits.shape
    extended=np.zeros(2*len(target)+1,dtype=np.int64); extended[1::2]=target
    S=len(extended)
    if not len(target) or T<len(target)+sum(a==b for a,b in zip(target,target[1:])):
        raise ValueError("CTC alignment length impossible")
    skip=np.zeros(S,dtype=bool); skip[2:]=(extended[2:]!=0)&(extended[2:]!=extended[:-2])
    lp=logits-logsumexp(logits,axis=1,keepdims=True)
    a=np.full((T,S),-np.inf); a[0,0]=lp[0,0]; a[0,1]=lp[0,extended[1]]
    for t in range(1,T):
        prev=a[t-1]
        step1=np.concatenate(([-np.inf],prev[:-1]))
        step2=np.concatenate(([-np.inf,-np.inf],prev[:-2])); step2=np.where(skip,step2,-np.inf)
        a[t]=np.logaddexp(np.logaddexp(prev,step1),step2)+lp[t,extended]
    ll=np.logaddexp(a[-1,-1],a[-1,-2])
    if not np.isfinite(ll): raise ValueError("CTC path unavailable")
    loss=-ll/len(target)
    if not gradient:return loss
    b=np.full((T,S),-np.inf); b[-1,-1]=b[-1,-2]=0
    for t in range(T-2,-1,-1):
        next_=b[t+1]+lp[t+1,extended]
        step1=np.concatenate((next_[1:],[-np.inf]))
        step2=np.concatenate((np.where(skip[2:],next_[2:],-np.inf),[-np.inf,-np.inf]))
        b[t]=np.logaddexp(np.logaddexp(next_,step1),step2)
    posterior=np.exp(a+b-ll)
    g=np.exp(lp)
    for i,c in enumerate(extended):g[:,c]-=posterior[:,i]
    return loss,g/len(target)

def decode(logits):
    ids=np.argmax(logits,axis=1); out=[]; prev=-1
    for i in ids:
        if i and i!=prev:out.append(ALPHABET[i])
        prev=i
    return " ".join("".join(out).split())

class Model:
    def __init__(self,D):
        rng=np.random.default_rng(SEED)
        self.p=[rng.normal(0,math.sqrt(2/(D+HIDDEN)),(D,HIDDEN)),np.zeros(HIDDEN),
                rng.normal(0,math.sqrt(2/(HIDDEN+len(ALPHABET))),(HIDDEN,len(ALPHABET))),np.zeros(len(ALPHABET))]
        self.m=[np.zeros_like(v) for v in self.p]; self.v=[np.zeros_like(v) for v in self.p]
        self.step=0
    def forward(self,x):
        w,b,u,c=self.p; hidden=np.tanh(x@w+b); return hidden@u+c,hidden
    def train(self,x,y):
        logits,h=self.forward(x)
        loss,g=ctc(logits,y,True)
        dh=(g@self.p[2].T)*(1-h*h)
        grads=[x.T@dh,dh.sum(0),h.T@g,g.sum(0)]
        norm=math.sqrt(sum(float(np.sum(v*v)) for v in grads))
        if not np.isfinite(norm):raise ValueError("Nonfinite gradient")
        self.step+=1
        for p,m,v,g in zip(self.p,self.m,self.v,grads):
            g=g*min(1,5/max(norm,1e-12))
            m[:]=.9*m+.1*g; v[:]=.999*v+.001*g*g
            p-=.0015*(m/(1-.9**self.step))/(np.sqrt(v/(1-.999**self.step))+1e-8)
        return float(loss)
    def evaluate(self,records):
        preds=[]; losses=[]
        for r in records:
            z,_=self.forward(r["x"]);preds.append(decode(z));losses.append(ctc(z,r["y"]))
        return metrics(preds,[r["text"] for r in records]),float(np.mean(losses))

def family_audit(groups):
    # Exact prompted sentence identity + conservative normalized word multiset/normalized edit proximity.
    def fam(text):return tuple(sorted(text.split()))
    pairs=[]; exact=near=0
    keys=list(groups)
    for i,a in enumerate(keys):
        for b in keys[i+1:]:
            for x in groups[a]:
                for y in groups[b]:
                    sa,sb=x["text"],y["text"]
                    if sa==sb or fam(sa)==fam(sb):exact+=1
                    elif max(len(sa),len(sb))>=12 and dist(sa,sb)/max(len(sa),len(sb))<=.15:near+=1
    return {"exact_or_word_multiset_cross_split":exact,"near_edit_distance_cross_split":near,
            "family_definition":"normalized exact or word multiset, or <=15% character edit distance for >=12 chars; semantic families not established"}

def qualify(groups):
    train=groups["train"];dev=groups["development"];test=groups["heldout"]
    if [len(train),len(dev),len(test)] != [36,12,12]:raise ValueError("Exact admitted 36/12/12 split needed")
    audit=family_audit(groups)
    if audit["exact_or_word_multiset_cross_split"] or audit["near_edit_distance_cross_split"]:
        raise ValueError("Cross-split prompt family overlap; stop before fitting")
    tr=np.concatenate([r["x"] for r in train],axis=0)
    mean=tr.mean(0); std=np.maximum(tr.std(0),.05)
    pool=np.stack([r["pool"] for r in train]); pm=pool.mean(0); ps=np.maximum(pool.std(0),.05)
    for r in train+dev+test:
        r["x"]=np.clip((r["x"]-mean)/std,-6,6).astype(np.float64)
    rng=np.random.default_rng(SEED); model=Model(tr.shape[1]); best=None; stale=0; history=[]
    started=time.monotonic()
    for epoch in range(1,EPOCHS+1):
        losses=[model.train(train[i]["x"],train[i]["y"]) for i in rng.permutation(len(train))]
        devm,loss=model.evaluate(dev)
        key=(devm["CER"],loss)
        history.append({"epoch":epoch,"train_CTC":float(np.mean(losses)),"development_CTC":loss,
                        "development_CER":devm["CER"],"development_WER":devm["WER"]})
        if best is None or key<best[0]:
            best=(key,[p.copy() for p in model.p],epoch);stale=0
        else:stale+=1
        if stale>=PATIENCE or time.monotonic()-started>1200:break
    model.p=best[1]
    heldout,heldout_ctc=model.evaluate(test)
    normpool=(pool-pm)/ps
    nearest=[]
    for r in test:
        q=(r["pool"]-pm)/ps; ix=np.argmin(np.sum((normpool-q)**2,axis=1));nearest.append(train[ix]["text"])
    texts=[r["text"] for r in test]
    baseline=metrics(nearest,texts);blank=metrics([""]*len(test),texts)
    return {"kind":"single-donor clip-level original character CTC research prototype", "seed":SEED,"parameters":sum(p.size for p in model.p),
       "split":{"train":len(train),"development":len(dev),"heldout":len(test)},"family_audit":audit,
       "epochs_completed":len(history),"selected_epoch":best[2],"history":history,"fit_seconds":round(time.monotonic()-started,3),
       "heldout_ctc":heldout_ctc,"heldout":heldout,"nearest_training_utterance_baseline":baseline,"empty_baseline":blank,
       "beats_both_heldout_CER_and_WER":all(heldout[k]<baseline[k] and heldout[k]<blank[k] for k in ["CER","WER"]),
       "qualification":"research only; no speaker diversity, semantic family or independently collected test evidence; no general ASR claim",
       "no_weights_or_raw_data_saved":True}
