#!/usr/bin/env python3
"""Original, toy synthetic acoustic-pattern recognition. NOT English ASR.
Python standard library only; no recordings, pretrained weights, models, or network.
"""
import argparse, json, math, random, statistics, struct, wave
from collections import Counter
from pathlib import Path
RATE = 8000
VOCAB = {"pati":("pa","ti"),"tipa":("ti","pa"),"masu":("ma","su"),"suma":("su","ma"),"kena":("ke","na"),"nake":("na","ke")}
VOWELS = {"a":(720,1250),"i":(310,2250),"u":(350,950),"e":(470,1750)}
BURSTS = {"p":(300,.25),"t":(2800,.35),"m":(140,.30),"s":(3200,.42),"k":(1550,.35),"n":(650,.28)}
# Independent generator settings; no test examples or labels used in fitting/rejection.
FAMILIES = {
 "train":[("T1",105,.93,.115,.022),("T2",132,1.02,.138,.030),("T3",168,1.10,.155,.036)],
 "calibration":[("C1",119,.98,.125,.025),("C2",149,1.05,.145,.034)],
 "heldout":[("H1",94,.89,.108,.032),("H2",183,1.15,.165,.042),("H3",155,.955,.182,.048)],
}
# Broad neighboring bands, not a token-specific feature dictionary.
BANDS = (200,350,500,650,800,1000,1250,1500,1800,2100,2450,2800,3200,3600)
def synth_syllable(token,family,rng):
    _,pitch,scale,dur,onset=family
    c,v=token
    f0=pitch*rng.uniform(.96,1.04)
    f1,f2=(x*scale*rng.uniform(.97,1.03) for x in VOWELS[v])
    burst,level=BURSTS[c]
    n_on=int(RATE*onset*rng.uniform(.86,1.14))
    n_v=int(RATE*dur*rng.uniform(.85,1.15))
    phase=rng.uniform(0,math.tau)
    result=[]
    for i in range(n_on):
        t=i/RATE
        env=math.sin(math.pi*min(1,(i+1)/(n_on+1)))**.6
        # A short, damped broadband onset; no real human audio is used.
        x=math.sin(math.tau*burst*t+phase)+.60*rng.uniform(-1,1)
        result.append(level*x*env)
    harmonics=[]
    for h in range(1, min(40,int(3600/f0))+1):
        f=h*f0
        weight=(math.exp(-.5*((f-f1)/130)**2)+.75*math.exp(-.5*((f-f2)/185)**2)+.12*math.exp(-.5*((f-2700*scale)/250)**2)) / math.sqrt(h)
        harmonics.append((math.tau*f/RATE, weight, rng.uniform(0,math.tau)))
    scale_h=sum(w for _,w,_ in harmonics)
    for i in range(n_v):
        env=min(1,(i+1)/(RATE*.012),(n_v-i)/(RATE*.022))
        x=sum(w*math.sin(step*i+phase) for step,w,phase in harmonics)/max(scale_h,.01)
        result.append(.58*x*env)
    return result
def synth(tokens,family,seed):
    rng=random.Random(seed)
    samples=[0.0]*int(RATE*rng.uniform(.019,.044))
    for j,token in enumerate(tokens):
        if j: samples += [0.0]*int(RATE*rng.uniform(.043,.077))
        samples += synth_syllable(token,family,rng)
    samples += [0.0]*int(RATE*rng.uniform(.019,.044))
    gain=rng.uniform(.70,1.0)
    noise=rng.uniform(.001,.009)
    return [max(-1,min(1,gain*x+noise*rng.uniform(-1,1))) for x in samples]

def spectrum(block):
    # Goertzel local spectral energy, window and normalize against all bands.
    if len(block)<32: return None
    windowed=[x*(.5-.5*math.cos(math.tau*i/(len(block)-1))) for i,x in enumerate(block)]
    energies=[]
    for f in BANDS:
        coeff=2*math.cos(math.tau*f/RATE)
        q1=q2=0.0
        for x in windowed: q0=x+coeff*q1-q2; q2=q1;q1=q0
        energies.append(max(0,q1*q1+q2*q2-coeff*q1*q2))
    total=sum(energies)
    if total<=1e-14:return None
    return [math.sqrt(x/total) for x in energies]

def clip_features(samples):
    # Reject wrong signal types before classifying. Not a universal VAD.
    if not isinstance(samples,(list,tuple)) or not RATE//8<=len(samples)<=RATE*2:return None,"length"
    if any(not isinstance(x,(int,float)) or not math.isfinite(x) or abs(x)>1 for x in samples):return None,"invalid samples"
    if sum(abs(x)>.985 for x in samples)/len(samples)>.005:return None,"clipped"
    stride=RATE//100
    rms=[math.sqrt(sum(x*x for x in samples[i:i+stride])/max(1,len(samples[i:i+stride]))) for i in range(0,len(samples),stride)]
    peak=max(rms,default=0)
    if peak<.035:return None,"silence"
    threshold=max(.018,.15*peak)
    voiced=[r>=threshold for r in rms]
    # Bridge single isolated frame dropout, not the inter-syllable gap.
    for i in range(1,len(voiced)-1):
        if voiced[i-1] and voiced[i+1]:voiced[i]=True
    groups=[];start=None
    for i,on in enumerate(voiced+[False]):
        if on and start is None:start=i
        if not on and start is not None:
            if i-start>=5:groups.append((start*stride,min(i*stride,len(samples))))
            start=None
    if len(groups)!=2:return None,"expected two separated patterns"
    feats=[]
    for lo,hi in groups:
        duration=hi-lo
        if duration<RATE*.07 or duration>RATE*.35:return None,"pattern duration"
        # Position normalized onset + sustained syllable, using only waveform frames.
        onset=spectrum(samples[lo:lo+min(int(duration*.22),RATE//25)])
        vowel=spectrum(samples[lo+int(duration*.50):lo+int(duration*.75)])
        if onset is None or vowel is None:return None,"no spectral evidence"
        feats.append(onset+vowel)
    return feats,None

def average(a,b):return [(x+y)/2 for x,y in zip(a,b)]
def mean(vectors):return [statistics.fmean(col) for col in zip(*vectors)]
def ordered(features):return features[0]+features[1]
def unordered(features):return average(features[0],features[1])
def distance(a,b):return math.sqrt(sum((x-y)**2 for x,y in zip(a,b))/len(a))
def scores(vector,centroids):return sorted((distance(vector,ref),label) for label,ref in centroids.items())
def ranking(vector,centroids):
    s=scores(vector,centroids)
    best,label=s[0]; second=s[1][0]
    return label,best,second-best

def dataset(split,n):
    # Disjoint family namespaces and deterministic independent seed bases.
    bases={"train":110000,"calibration":230000,"heldout":370000}
    for fi,family in enumerate(FAMILIES[split]):
        for li,(label,tokens) in enumerate(VOCAB.items()):
            for k in range(n):
                seed=bases[split]+fi*10000+li*1000+k
                yield label,family[0],synth(tokens,family,seed)

def fit():
    vectors={label:[] for label in VOCAB}; base={label:[] for label in VOCAB}
    for label,_,samples in dataset("train",7):
        features,error=clip_features(samples)
        if error:raise RuntimeError("train segmentation: "+error)
        vectors[label].append(ordered(features));base[label].append(unordered(features))
    model={label:mean(rows) for label,rows in vectors.items()}
    baseline={label:mean(rows) for label,rows in base.items()}
    # Calibration uses a different family and no held-out data. Only true
    # correct calibration examples set the fixed distance/margin operating point.
    distances=[]; margins=[]; accepted=0; calibration_total=0
    for label,_,samples in dataset("calibration",5):
        calibration_total+=1
        feat,e=clip_features(samples)
        if e:continue
        predicted,d,m=ranking(ordered(feat),model)
        if predicted==label:distances.append(d);margins.append(m)
    if not distances:raise RuntimeError("empty calibration")
    # Conservative thresholds; retain exact provenance in benchmark.
    thresholds={"max_distance":max(distances)*1.25,"min_margin":max(.006,min(margins)*.50)}
    return model,baseline,thresholds,{"total":calibration_total,"correct_before_abstention":len(distances)}

def recognize(samples,model,thresholds):
    feat,error=clip_features(samples)
    if error:return {"label":None,"reason":error}
    label,d,m=ranking(ordered(feat),model)
    if d>thresholds["max_distance"] or m<thresholds["min_margin"]:
        return {"label":None,"reason":"uncertain or outside toy dictionary","distance":d,"margin":m}
    return {"label":label,"reason":"toy pattern match only","distance":d,"margin":m}

def negative_cases():
    rng=random.Random(99171)
    for i in range(5):
        yield "silence",[0.0]*(RATE//3)
        yield "clipping",[1.0 if j%2 else -1.0 for j in range(RATE//2)]
        yield "noise",[rng.uniform(-.4,.4) for j in range(RATE//2)]
    for j,fam in enumerate(FAMILIES["heldout"]):
        for i in range(4):
            yield "one-syllable",synth(("pa",),fam,600000+j*100+i)
            yield "three-syllable",synth(("pa","ti","ma"),fam,610000+j*100+i)
            yield "unknown-pair",synth(("ti","na"),fam,620000+j*100+i)
            # Average two equally aligned but different valid acoustic patterns.
            a=synth(VOCAB["pati"],fam,630000+j*100+i)
            b=synth(VOCAB["tipa"],fam,630000+j*100+i)
            yield "ambiguous-mixture",[(x+y)/2 for x,y in zip(a,b)]
    yield "malformed",[float("nan")]*RATE
    yield "too-short",[.2]*20

def benchmark(model,base,thresholds,cal):
    counts=Counter(); per_family={}; negatives={}
    for true,fam,samples in dataset("heldout",10):
        f,e=clip_features(samples); result=recognize(samples,model,thresholds)
        counts["total"]+=1
        if f:
            counts["sequence_top1"]+=ranking(ordered(f),model)[0]==true
            counts["baseline_top1"]+=ranking(unordered(f),base)[0]==true
        else:counts["unsegmentable"]+=1
        group=per_family.setdefault(fam,Counter());group["total"]+=1
        if result["label"] is None:counts["abstained"]+=1;group["abstained"]+=1
        elif result["label"]==true:counts["correct"]+=1;group["correct"]+=1
        else:counts["wrong"]+=1;group["wrong"]+=1
    for kind,samples in negative_cases():
        r=recognize(samples,model,thresholds)
        n=negatives.setdefault(kind,Counter());n["total"]+=1;n["abstained"]+=r["label"] is None
    total=counts["total"];answered=total-counts["abstained"]
    return {"scope":"invented isolated two-syllable synthetic acoustic patterns; NOT English or realistic recordings","train_count":3*6*7,"calibration":cal,"heldout":dict(counts),"heldout_exact_match":counts["correct"]/total,"heldout_answered_accuracy":counts["correct"]/max(1,answered),"coverage":answered/total,"sequence_top1":counts["sequence_top1"]/total,"order_agnostic_baseline_top1":counts["baseline_top1"]/total,"families":{k:dict(v) for k,v in per_family.items()},"negative_cases":{k:dict(v) for k,v in negatives.items()},"thresholds":thresholds}

def read_pcm(path):
    with wave.open(str(path),"rb") as wav:
        if wav.getnchannels()!=1 or wav.getsampwidth()!=2 or wav.getframerate()!=RATE or wav.getcomptype()!="NONE" or wav.getnframes()>2*RATE:
            raise ValueError("expected 8 kHz, mono, signed 16-bit PCM, maximum two seconds")
        raw=wav.readframes(wav.getnframes())
        return [x[0]/32768 for x in struct.iter_unpack("<h",raw)]
def write_pcm(path,samples):
    with wave.open(str(path),"wb") as wav:
        wav.setparams((1,2,RATE,len(samples),"NONE","not compressed"))
        wav.writeframes(b"".join(struct.pack("<h",max(-32768,min(32767,round(x*32768)))) for x in samples))

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--benchmark",action="store_true")
    parser.add_argument("--make-fixture",choices=VOCAB)
    parser.add_argument("--wav",type=Path,help="Output path with --make-fixture; input with --decode-fixture.")
    parser.add_argument("--decode-fixture",action="store_true")
    args=parser.parse_args()
    if sum([args.benchmark,bool(args.make_fixture),args.decode_fixture])!=1:parser.error("choose exactly one mode")
    if args.make_fixture:
        if not args.wav:parser.error("--wav required")
        if args.wav.exists():parser.error("refuse replacing existing file")
        write_pcm(args.wav,synth(VOCAB[args.make_fixture],FAMILIES["heldout"][0],981122))
        print("Wrote artificial acoustic pattern, not a spoken voice.")
    else:
        model,base,thresholds,cal=fit()
        if args.benchmark: print(json.dumps(benchmark(model,base,thresholds,cal),indent=2,sort_keys=True))
        else:
            if not args.wav:parser.error("--wav required")
            try:print(json.dumps(recognize(read_pcm(args.wav),model,thresholds),indent=2))
            except (OSError,ValueError,wave.Error,EOFError,struct.error) as e:print(json.dumps({"label":None,"reason":"invalid WAV"}));return 2
    return 0
if __name__=="__main__":raise SystemExit(main())

