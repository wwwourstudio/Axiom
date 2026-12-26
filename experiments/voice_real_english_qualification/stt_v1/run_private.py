"""Run one private admitted-corpus qualification. Writes aggregate JSON to stdout only."""
import sys,json,hashlib,re,collections
from pathlib import Path
from original_stt import normalize,acoustic,qualify,ALPHABET,SYMBOL,family_audit

def main():
    if len(sys.argv)!=3:raise SystemExit("Supply admitted private manifest path and exact expected digest")
    p=Path(sys.argv[1]).resolve()
    if p.name!="private-pairs.json" or not p.is_file() or p.stat().st_size>200000:raise ValueError("Missing bounded admitted manifest")
    raw=p.read_bytes(); digest=hashlib.sha256(raw).hexdigest()
    if digest!=sys.argv[2]:raise ValueError("Manifest digest mismatch")
    records=json.loads(raw)
    if not isinstance(records,list) or len(records)!=60:raise ValueError("Exact 60 pairs required")
    groups={"train":[],"development":[],"heldout":[]}; seen=set(); hashes=set()
    for v in records:
        if set(v)!={"id","source","style","split","text","duration","sha256","bytes"}:raise ValueError("Invalid pair schema")
        if not re.fullmatch(r"[a-z][a-z0-9_-]{0,60}",v["id"]) or v["id"] in seen or v["sha256"] in hashes:raise ValueError("Duplicate or malformed record identity")
        seen.add(v["id"]); hashes.add(v["sha256"])
        if v["split"] not in groups or v["source"] not in ["conversational","stream_lines"] or not isinstance(v["text"],str) or not 1.5<=v["duration"]<=6:raise ValueError("Unadmitted pair")
        n=normalize(v["text"])
        if len(n.split())<4 or not set(n)<=set(ALPHABET[1:]):raise ValueError("Invalid normalized transcript")
        f=p.parent/(v["id"]+".flac")
        if f.is_symlink() or not f.is_file() or f.stat().st_size!=v["bytes"] or v["bytes"]>500000:raise ValueError("Invalid local pair bytes")
        b=f.read_bytes()
        if not b.startswith(b"fLaC") or hashlib.sha256(b).hexdigest()!=v["sha256"]:raise ValueError("Audio hash mismatch")
        groups[v["split"]].append({"text":n,"file":f,"duration_declared":v["duration"],"y":[SYMBOL[c] for c in n]})
    if {k:len(v) for k,v in groups.items()}!={"train":36,"development":12,"heldout":12}:raise ValueError("Unexpected split")
    audit=family_audit(groups)
    if audit["exact_or_word_multiset_cross_split"] or audit["near_edit_distance_cross_split"]:
        print(json.dumps({"status":"blocked before feature extraction/training", "manifest_sha256":digest,"family_audit":audit},indent=2));return
    durations=collections.defaultdict(float); frame_counts=collections.defaultdict(int)
    for split,rows in groups.items():
        for row in rows:
            x,pool,seconds=acoustic(row["file"])
            if abs(seconds-row["duration_declared"])>.4:raise ValueError("Audio duration mismatch")
            if len(x)<len(row["y"])+sum(a==b for a,b in zip(row["y"],row["y"][1:])):raise ValueError("CTC infeasible clip")
            row["x"],row["pool"]=x,pool
            durations[split]+=seconds; frame_counts[split]+=len(x)
    result=qualify(groups)
    result.update({"status":"completed","manifest_sha256":digest,
        "audio_seconds_by_split":{k:round(v,3) for k,v in durations.items()},
        "acoustic_frames_by_split":dict(frame_counts),
        "original_audio_transcript_export":False,"model_weight_export":False})
    print(json.dumps(result,indent=2,allow_nan=False))
if __name__=="__main__":main()
