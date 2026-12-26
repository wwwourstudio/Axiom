"""Original CTC v2 controlled comparison. Two fixed recipes, dev-only selection."""
import os
for n in ("OPENBLAS_NUM_THREADS","MKL_NUM_THREADS","OMP_NUM_THREADS","NUMEXPR_NUM_THREADS"):os.environ[n]="1"
import json,sys,hashlib,re,time,math
from pathlib import Path
import numpy as np
from scipy.special import logsumexp
from original_stt_v1 import acoustic, normalize, SYMBOL, ALPHABET, Model, ctc, decode, metrics, family_audit
OLD="8b6f6a931c4e2e173e9598ff49e7ac6b5a82d5574fd72ce4f1f43991ba39dfeb"
FRESH="e190e3bb901c2d0437b106b14df424b0c1e554fea97dbd177d94fec4e4c47b3d"
MAX_EPOCHS=24; PATIENCE=6; SEED=271828
NEG=-math.inf

def read_manifest(p,expected,seen,hashes):
    raw=p.read_bytes()
    if len(raw)>200000 or hashlib.sha256(raw).hexdigest()!=expected:raise ValueError("Manifest mismatch")
    out=[]
    for v in json.loads(raw):
        if set(v)!={"id","source","style","split","text","duration","sha256","bytes"} or not re.fullmatch(r"[a-z][a-z0-9_-]{0,60}",v["id"]):raise ValueError("Invalid row")
        if v["id"] in seen or v["sha256"] in hashes:raise ValueError("Duplicate identity")
        seen.add(v["id"]);hashes.add(v["sha256"])
        if v["source"] not in ["conversational","stream_lines"] or not 1.5<=v["duration"]<=6:raise ValueError("Source out of scope")
        text=normalize(v["text"]); y=[SYMBOL[c] for c in text]
        if len(text.split())<4:raise ValueError("Invalid transcript")
        f=p.parent/(v["id"]+".flac")
        if f.is_symlink() or not f.is_file() or f.stat().st_size!=v["bytes"] or v["bytes"]>500000:raise ValueError("Invalid local file")
        b=f.read_bytes()
        if not b.startswith(b"fLaC") or hashlib.sha256(b).hexdigest()!=v["sha256"]:raise ValueError("Audio hash mismatch")
        out.append({"text":text,"y":y,"file":f,"duration":v["duration"],"original_split":v["split"]})
    return out

def widened_context(x):
    # x is v1 concatenation of five 32-dim MFCC/delta frames. Recover exact center.
    core=x[:,64:96].astype(np.float64)
    core=np.clip((core-core.mean(0))/np.maximum(core.std(0),.1),-6,6)
    offsets=[-10,-6,-3,-1,0,1,3,6,10]
    pad=np.pad(core,((10,10),(0,0)),mode="edge")
    return np.concatenate([pad[10+d:10+d+len(core)] for d in offsets],axis=1)

def tune_input(groups,wide):
    # CMVN is per clip, no labels; normalization parameters learned strictly on training frames.
    f=lambda r:widened_context(r["x"]) if wide else r["x"].astype(np.float64)
    t=np.concatenate([f(r) for r in groups["train"]],axis=0)
    mu=t.mean(0); sd=np.maximum(t.std(0),.05)
    return {k:[{**r,"x":np.clip((f(r)-mu)/sd,-6,6)} for r in rows] for k,rows in groups.items()}

def fit(train,dev,wide):
    model=Model(train[0]["x"].shape[1]); rng=np.random.default_rng(SEED)
    best=None;stale=0;history=[];started=time.monotonic()
    for epoch in range(1,MAX_EPOCHS+1):
        losses=[]
        for i in rng.permutation(len(train)):
            r=train[i];losses.append(model.train(r["x"],r["y"]))
            if wide:
                # modest decoupled weight decay; no test data or words.
                model.p[0]*=(1-0.0015*.01);model.p[2]*=(1-0.0015*.01)
        dm,dl=model.evaluate(dev)
        key=(dm["WER"],dm["CER"],dl)
        history.append({"epoch":epoch,"train_ctc":float(np.mean(losses)),"dev_ctc":dl,"dev_WER":dm["WER"],"dev_CER":dm["CER"]})
        if best is None or key<best[0]:
            best=(key,[p.copy() for p in model.p],epoch);stale=0
        else:stale+=1
        if stale>=PATIENCE or time.monotonic()-started>600:break
    model.p=best[1]
    return model,{"parameters":sum(p.size for p in model.p),"epochs_completed":len(history),"selected_epoch":best[2],
                  "fit_seconds":round(time.monotonic()-started,3),"dev_history":history}

def logadd(a,b):
    if a==NEG:return b
    if b==NEG:return a
    return max(a,b)+math.log1p(math.exp(-abs(a-b)))

def char_bigram(train):
    K=len(ALPHABET)
    counts=np.ones((K,K),dtype=float)*.5
    for r in train:
        prev=0
        for c in r["y"]:counts[prev,c]+=1;prev=c
    counts[:,0]=0
    result=np.full((K,K),NEG)
    result[:,1:]=np.log(counts[:,1:]/counts[:,1:].sum(1,keepdims=True))
    return result

def beam_decode(logits,lm,alpha,width=12,k=8):
    # Restricted approximate CTC prefix beam; new-prefix character prior only, never reference text.
    lp=logits-logsumexp(logits,axis=1,keepdims=True)
    beams={(): (0.,NEG)}
    for row in lp:
        top=np.argsort(row[1:])[-k:]+1
        next_={}
        def update(prefix,blank=NEG,nonblank=NEG):
            b,n=next_.get(prefix,(NEG,NEG));next_[prefix]=(logadd(b,blank),logadd(n,nonblank))
        for prefix,(b,n) in beams.items():
            total=logadd(b,n);last=prefix[-1] if prefix else 0
            update(prefix,blank=total+float(row[0]))
            options=set(int(c) for c in top)
            if last:options.add(last)
            for c in options:
                q=float(row[c])
                bonus=alpha*float(lm[last,c]) if alpha else 0.
                if c==last:
                    update(prefix,nonblank=n+q)
                    update(prefix+(c,),nonblank=b+q+bonus)
                else:update(prefix+(c,),nonblank=total+q+bonus)
        beams=dict(sorted(next_.items(),key=lambda t:logadd(*t[1]),reverse=True)[:width])
    best=max(beams,key=lambda p:logadd(*beams[p]))
    return " ".join("".join(ALPHABET[i] for i in best).split())

def select_decoder(model,dev,lm):
    z=[model.forward(r["x"])[0] for r in dev]; refs=[r["text"] for r in dev]
    options=[("greedy",None),("beam",0.),("beam",.15),("beam",.35)]
    scores=[]
    for method,alpha in options:
        preds=[decode(w) if method=="greedy" else beam_decode(w,lm,alpha) for w in z]
        result=metrics(preds,refs);scores.append({"method":method,"alpha":alpha,"development":result})
    winner=min(scores,key=lambda t:(t["development"]["WER"],t["development"]["CER"]))
    return winner,scores

def evaluate(model,rows,lm,selected):
    y=[]
    for r in rows:
        z,_=model.forward(r["x"])
        y.append(decode(z) if selected["method"]=="greedy" else beam_decode(z,lm,selected["alpha"]))
    return metrics(y,[r["text"] for r in rows])

def main():
    if len(sys.argv)!=3:raise SystemExit("Provide only the approved old and fresh manifest local paths")
    seen=set();hashes=set()
    old=read_manifest(Path(sys.argv[1]).resolve(),OLD,seen,hashes)
    fresh=read_manifest(Path(sys.argv[2]).resolve(),FRESH,seen,hashes)
    if len(old)!=60 or len(fresh)!=12 or any(r["original_split"]!="heldout" for r in fresh):raise ValueError("Exact old/fresh scope required")
    groups={"train":[r for r in old if r["original_split"] in ["train","heldout"]],
            "development":[r for r in old if r["original_split"]=="development"],"heldout":fresh}
    if [len(g) for g in groups.values()]!=[48,12,12]:raise ValueError("Unexpected split")
    family=family_audit(groups)
    if family["exact_or_word_multiset_cross_split"] or family["near_edit_distance_cross_split"]:
        print(json.dumps({"status":"blocked before training due to family overlap","family_audit":family}));return
    durations={}
    for k,rows in groups.items():
        durations[k]=0
        for r in rows:
            x,pool,seconds=acoustic(r["file"])
            if abs(seconds-r["duration"])>.4 or len(x)<len(r["y"])+sum(a==b for a,b in zip(r["y"],r["y"][1:])):raise ValueError("Alignment unavailable")
            r["x"],r["pool"]=x,pool;durations[k]+=seconds
    lm=char_bigram(groups["train"])
    alternatives=[];sealed=[]
    for recipe,wide in [("original_5_frame",False),("wider_DTDNN_9_offset_CMVN_decay",True)]:
        rows=tune_input(groups,wide)
        model,stats=fit(rows["train"],rows["development"],wide)
        winner,dev_scores=select_decoder(model,rows["development"],lm)
        alternatives.append({"recipe":recipe,"model":stats,"decoder":winner,"all_dev_decoders":dev_scores})
        sealed.append((model,rows["heldout"],winner))
    winner=min(range(len(alternatives)),key=lambda i:(alternatives[i]["decoder"]["development"]["WER"],alternatives[i]["decoder"]["development"]["CER"]))
    # Both frozen recipe choices measured once on the fresh cohort, no retuning.
    for a,(m,rows,d) in zip(alternatives,sealed):a["fresh_heldout"]=evaluate(m,rows,lm,d)
    train=groups["train"];test=groups["heldout"]
    pool=np.stack([r["pool"] for r in train]);mean=pool.mean(0);std=np.maximum(pool.std(0),.05);po=(pool-mean)/std
    near=[train[np.argmin(((po-(r["pool"]-mean)/std)**2).sum(1))]["text"] for r in test]
    refs=[r["text"] for r in test]
    baseline=metrics(near,refs);empty=metrics([""]*len(test),refs)
    selected=alternatives[winner]["fresh_heldout"]
    print(json.dumps({"status":"completed","source":"consented local single-donor paired clips; no raw data/weights export",
      "old_manifest_sha256":OLD,"fresh_manifest_sha256":FRESH,"split":{k:len(v) for k,v in groups.items()},
      "old_consumed_test_now_train":12,"fresh_sealed_evaluated_once":True,"family_audit":family,
      "decoded_seconds":{k:round(v,3) for k,v in durations.items()},"recipes":alternatives,
      "selected_by_dev_only":alternatives[winner]["recipe"],"selected_heldout":selected,
      "nearest_training_baseline":baseline,"empty_baseline":empty,
      "beats_both_CER_WER":all(selected[k]<baseline[k] and selected[k]<empty[k] for k in ["CER","WER"]),
      "natural_transcription_qualification":False,"source_and_aggregate_only":True},indent=2,allow_nan=False))
if __name__=="__main__":main()
