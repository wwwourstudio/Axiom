"""Original Axiom voice-track v0: synthetic phoneme duration/pitch and acoustic fixture.
No pretrained models, recordings, text-to-phoneme service, network, music or voice cloning.
Python standard library only. All labels, acoustic targets and waveform rules are artificial.
"""
import argparse
import hashlib
import json
import math
import random
import statistics
import struct
import time
import wave
from pathlib import Path

RATE = 24000
# Artificial source/filter bands, not measured from a speaker.
PHONES = {
    "ah": (106, True, (740, 1210, 2550)),
    "eh": (100, True, (550, 1820, 2470)),
    "ee": (92, True, (310, 2140, 2920)),
    "oh": (118, True, (480, 900, 2380)),
    "m": (78, True, (280, 960, 2200)),
    "n": (71, True, (340, 1550, 2450)),
    "l": (73, True, (400, 1280, 2600)),
    "w": (61, True, (330, 760, 2100)),
    "s": (79, False, ()),
    "h": (56, False, ()),
    "t": (45, False, ()),
    "k": (50, False, ()),
    "sil": (85, False, ()),
}
NAMES = tuple(PHONES)
FEATURES = 1 + len(NAMES) + 4
TRAIN_FAMILIES = ("declarative-short", "stressed-word", "medial-clause")
DEV_FAMILIES = ("mixed-pause",)
HOLDOUT_FAMILIES = ("rising-question", "final-emphasis", "rapid-clause")
SEEDS = (1827, 1828, 1829)
CLAMP = lambda x, lo, hi: min(hi, max(lo, x))

def feature(phone, stress, question, final, speed):
    if phone not in PHONES or any(type(v) is not int or v not in (0, 1) for v in (stress, question, final)):
        raise ValueError("invalid typed unit")
    if not isinstance(speed, (int,float)) or isinstance(speed, bool) or not math.isfinite(speed) or not .6 <= speed <= 1.4:
        raise ValueError("invalid speed")
    return [1.0] + [float(phone == name) for name in NAMES] + [stress, question, final, speed-1.0]

def synthetic_rows(families, seed, count):
    rng = random.Random(seed)
    rows=[]
    settings={
        "declarative-short": (.35,.25,.3,.82,1.12),
        "stressed-word": (.68,.35,.4,.84,1.18),
        "medial-clause": (.45,.45,.4,.87,1.23),
        "mixed-pause": (.52,.48,.45,.8,1.2),
        "rising-question": (.5,.90,.62,.75,1.23),
        "final-emphasis": (.77,.24,.83,.76,1.18),
        "rapid-clause": (.34,.48,.2,1.05,1.35),
    }
    for family in families:
        ps,pq,pf,lo,hi=settings[family]
        for i in range(count):
            phone=rng.choice(NAMES)
            stress=int(rng.random()<ps); question=int(rng.random()<pq); final=int(rng.random()<pf)
            speed=rng.uniform(lo,hi)
            x=feature(phone,stress,question,final,speed)
            base,voiced,_=PHONES[phone]
            # Deliberately explicit toy generating law; jitter is synthetic.
            dur=base+12*stress+7*question+16*final-48*(speed-1)+rng.uniform(-3,3)
            hz=145+20*stress+14*question+8*final+5*(speed-1)+rng.uniform(-2,2) if voiced else 0
            rows.append((family,phone,x,dur,hz))
    return rows

def dot(a,b): return sum(u*v for u,v in zip(a,b))

def fit(train,dev,target):
    # Tiny learned linear head, gradient descent, dev-only epoch selection.
    use=lambda rows:[r for r in rows if target==3 or PHONES[r[1]][1]]
    train=use(train); dev=use(dev)
    w=[0.0]*FEATURES
    best=None
    for epoch in range(1,241):
        g=[0.0]*FEATURES
        for r in train:
            err=dot(w,r[2])-r[target]/200
            for i,x in enumerate(r[2]):g[i]+=2*err*x/len(train)
        for i in range(FEATURES):w[i]-=.14*g[i]
        mse=sum((dot(w,r[2])*200-r[target])**2 for r in dev)/len(dev)
        if best is None or mse<best[0]:best=(mse,w[:],epoch)
    return best

def baselines(train,target):
    return {p:statistics.mean(r[target] for r in train if r[1]==p) for p in NAMES if any(r[1]==p for r in train)}

def evaluate(rows, learned, baseline, target):
    rows=[r for r in rows if target==3 or PHONES[r[1]][1]]
    mae=lambda preds:statistics.mean(abs(pred-r[target]) for pred,r in zip(preds,rows))
    rmse=lambda preds:math.sqrt(statistics.mean((pred-r[target])**2 for pred,r in zip(preds,rows)))
    b=[baseline[r[1]] for r in rows]; p=[dot(learned,r[2])*200 for r in rows]
    return {"count":len(rows),"baseline_rmse":rmse(b),"learner_rmse":rmse(p),
            "baseline_mae":mae(b),"learner_mae":mae(p)}

def typed_unit(phone,stress=0,question=0,final=0,speed=1.0):
    return {"phone":phone,"stress":stress,"question":question,"final":final,"speed":speed}

def plan(units,w_d,w_f):
    if not isinstance(units,list) or not 1<=len(units)<=40:raise ValueError("bounded typed sequence required")
    out=[]
    for u in units:
        if not isinstance(u,dict) or set(u)!={"phone","stress","question","final","speed"}:raise ValueError("invalid unit fields")
        x=feature(u["phone"],u["stress"],u["question"],u["final"],u["speed"])
        d=CLAMP(dot(w_d,x)*200,25,210)
        hz=CLAMP(dot(w_f,x)*200,90,220) if PHONES[u["phone"]][1] else 0
        out.append({"phone":u["phone"],"duration_ms":round(d,3),"pitch_hz":round(hz,3),"samples":round(d*RATE/1000)})
    if sum(u["samples"] for u in out)>RATE*8:raise ValueError("fixture duration exceeds cap")
    return out

def render(planned,seed=541):
    rng=random.Random(seed)
    samples=[]
    spans=[]
    phase=0.0
    previous_noise=0.0
    for u in planned:
        name=u["phone"]; count=u["samples"]; hz=u["pitch_hz"]; _,voiced,bands=PHONES[name]
        start=len(samples)
        if voiced:
            # Simple harmonic excitation with broad artificial resonance weighting.
            # No sample/recording, no learned vocoder. Normalize to bounded envelope.
            harmonics=range(1,min(30,int(RATE/(2*hz)))+1)
            weights=[(.38+sum(math.exp(-.5*((k*hz-f)/180)**2) for f in bands))/k for k in harmonics]
            scale=.24/sum(weights)
        for i in range(count):
            attack=min(1,i/(RATE*.012)); release=min(1,(count-1-i)/(RATE*.018))
            envelope=max(0,min(attack,release))
            if name=="sil":v=0.0
            elif voiced:
                # Subtle *nonmusical* rising/falling within-unit variation; no tune.
                phase+=2*math.pi*hz/RATE
                v=scale*sum(a*math.sin(k*phase) for k,a in zip(harmonics,weights))
            else:
                raw=rng.uniform(-1,1); high=raw-previous_noise; previous_noise=raw
                v=(high*.075 if name=="s" else raw*.045)
                if name in ("t","k"):v*=math.exp(-5*i/max(1,count))
            v*=envelope
            samples.append(int(round(CLAMP(v,-.95,.95)*32767)))
        spans.append((start,len(samples),u))
    return samples,spans

def autocorrelation_pitch(samples,start,end):
    segment=samples[start+(end-start)//4:end-(end-start)//4]
    if len(segment)<300:return None
    x=[float(v) for v in segment]; mean=statistics.mean(x); x=[v-mean for v in x]
    lo=int(RATE/240);hi=min(int(RATE/80),len(x)//3)
    best=(-1.0,lo)
    for lag in range(lo,hi+1):
        a=x[:-lag];b=x[lag:];den=math.sqrt(sum(v*v for v in a)*sum(v*v for v in b))
        corr=sum(u*v for u,v in zip(a,b))/den if den else -1
        if corr>best[0]:best=(corr,lag)
    # Restrict to first near-max positive peak to avoid subharmonic octave errors.
    threshold=max(.80,best[0]-.02)
    for lag in range(lo+1,hi):
        def corr(k):
            a=x[:-k];b=x[k:];den=math.sqrt(sum(v*v for v in a)*sum(v*v for v in b))
            return sum(u*v for u,v in zip(a,b))/den if den else -1
        c=corr(lag)
        if c>=threshold and c>=corr(lag-1) and c>=corr(lag+1):return RATE/lag
    return RATE/best[1] if best[0]>.7 else None

def wave_metrics(samples,spans,elapsed):
    voiced=[(u["pitch_hz"],autocorrelation_pitch(samples,a,b)) for a,b,u in spans if u["pitch_hz"]>0]
    errs=[abs(a-b) for a,b in voiced if b is not None]
    duration=len(samples)/RATE
    return {"duration_s":duration,"sample_rate_hz":RATE,"samples":len(samples),
            "peak_normalized":max(abs(x) for x in samples)/32767,
            "rms_normalized":math.sqrt(sum(x*x for x in samples)/len(samples))/32767,
            "clipped_samples":sum(abs(x)>=32767 for x in samples),
            "voiced_pitch_probes":len(voiced),"pitch_detected":len(errs),
            "mean_abs_pitch_error_hz":statistics.mean(errs) if errs else None,
            "render_wall_s":elapsed,"render_real_time_factor":elapsed/duration,
            "pcm_sha256":hashlib.sha256(struct.pack("<"+"h"*len(samples),*samples)).hexdigest()}

def run(output):
    started=time.perf_counter()
    train=synthetic_rows(TRAIN_FAMILIES,SEEDS[0],220)
    dev=synthetic_rows(DEV_FAMILIES,SEEDS[1],180)
    held=synthetic_rows(HOLDOUT_FAMILIES,SEEDS[2],100)
    d=fit(train,dev,3); f=fit(train,dev,4)
    train_elapsed=time.perf_counter()-started
    score_d=evaluate(held,d[1],baselines(train,3),3)
    score_f=evaluate(held,f[1],baselines(train,4),4)
    # Original hand-entered abstract phone sequence; not a text-to-phoneme result.
    units=[typed_unit("h"),typed_unit("eh",1),typed_unit("l"),typed_unit("oh",final=1),
           typed_unit("sil"),typed_unit("w"),typed_unit("ee",1,question=1),typed_unit("k",question=1),
           typed_unit("ah",question=1),typed_unit("n",question=1,final=1)]
    planned=plan(units,d[1],f[1]);t=time.perf_counter()
    samples,spans=render(planned);elapsed=time.perf_counter()-t
    duplicate,_=render(planned)
    assert samples==duplicate
    assert len(samples)==sum(r["samples"] for r in planned)
    assert set(TRAIN_FAMILIES).isdisjoint(DEV_FAMILIES+HOLDOUT_FAMILIES)
    assert set(DEV_FAMILIES).isdisjoint(HOLDOUT_FAMILIES)
    assert score_d["learner_rmse"]<score_d["baseline_rmse"]
    assert score_f["learner_rmse"]<score_f["baseline_rmse"]
    assert all(25<=u["duration_ms"]<=210 and (90<=u["pitch_hz"]<=220 if PHONES[u["phone"]][1] else u["pitch_hz"]==0) for u in planned)
    controls=0
    for bad in ([],[typed_unit("unknown")],[typed_unit("ah",stress=2)],[typed_unit("ah",speed=float("nan"))],[dict(typed_unit("ah"),unexpected=1)],[typed_unit("ah")]*41):
        try:plan(bad,d[1],f[1])
        except ValueError:controls+=1
        else:raise AssertionError("bad request accepted")
    acoustic=wave_metrics(samples,spans,elapsed)
    assert acoustic["clipped_samples"]==0 and acoustic["rms_normalized"]>0
    assert acoustic["pitch_detected"]==acoustic["voiced_pitch_probes"]
    assert acoustic["mean_abs_pitch_error_hz"]<3.0
    output.mkdir(parents=True,exist_ok=True)
    with wave.open(str(output/"synthetic-phoneme-fixture.wav"),"wb") as w:
        w.setnchannels(1);w.setsampwidth(2);w.setframerate(RATE)
        w.writeframes(struct.pack("<"+"h"*len(samples),*samples))
    with wave.open(str(output/"synthetic-phoneme-fixture.wav"),"rb") as w:
        assert (w.getnchannels(),w.getsampwidth(),w.getframerate(),w.getnframes())==(1,2,RATE,len(samples))
    metrics={"status":"synthetic-research-only","model":"original linear timing/pitch heads; no JEPA integration or natural TTS",
             "seeds":SEEDS,"train_families":TRAIN_FAMILIES,"development_families":DEV_FAMILIES,
             "heldout_families":HOLDOUT_FAMILIES,"counts":{"train":len(train),"development":len(dev),"heldout":len(held)},
             "duration_ms":score_d,"pitch_hz":score_f,"selected_epochs":{"duration":d[2],"pitch":f[2]},
             "train_wall_s":train_elapsed,"input_controls_rejected":controls,"planned_units":planned,"acoustic":acoustic,
             "deterministic_pcm":True,"network_calls":0,"pretrained_weights":False,"production_changes":False,
             "limits":"Synthetic teacher labels generated by hand-written law; heldout families share deliberately overlapping toy physics. No real speaker quality, intelligibility, TTS conversion, streaming latency, or learned real-world prosody established."}
    (output/"metrics.json").write_text(json.dumps(metrics,indent=2)+"\n",encoding="utf8")
    print(json.dumps(metrics,indent=2))

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--out",required=True,type=Path)
    args=parser.parse_args()
    run(args.out)
