#!/usr/bin/env python3
"""Reproduce qualified synthetic Voice Dojo components; no language/audio product."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import wave

ROOT = Path(__file__).resolve().parent
EXPECTED = json.loads((ROOT / "expected_metrics.json").read_text(encoding="utf8"))

def run(name, *args, fail=0):
    result = subprocess.run([sys.executable, "-B", str(ROOT / name), *map(str,args)],
                            cwd=ROOT, capture_output=True, text=True, timeout=180)
    if result.returncode != fail:
        raise RuntimeError(f"{name}: expected exit {fail}; got {result.returncode}\n{result.stderr}")
    return json.loads(result.stdout)

def verify_sources():
    for name, digest in EXPECTED["source_sha256"].items():
        if hashlib.sha256((ROOT / name).read_bytes()).hexdigest() != digest:
            raise RuntimeError(f"Source hash mismatch: {name}")

def comparable_prosody(report):
    # Wall times are intentionally excluded; synthetic scores and PCM stay pinned.
    value={k:report[k] for k in ("counts","duration_ms","pitch_hz","selected_epochs",
             "input_controls_rejected","deterministic_pcm","network_calls","pretrained_weights")}
    value["acoustic"]={k:report["acoustic"][k] for k in ("samples","sample_rate_hz",
          "clipped_samples","voiced_pitch_probes","pitch_detected","mean_abs_pitch_error_hz","pcm_sha256")}
    return value

def qualify():
    verify_sources()
    frontend=run("test_original_tts_frontend.py")
    if frontend != EXPECTED["frontend"]: raise RuntimeError("frontend metrics drift")
    ready=run("original_tts_frontend.py","Hello, API. The total is $2.05.")
    unresolved=run("original_tts_frontend.py","Please read the invoice.",fail=2)
    if ready["status"] != "ready" or unresolved["status"] != "unresolved":
        raise RuntimeError("frontend CLI gating drift")
    asr=run("original_toy_asr.py","--benchmark")
    if asr != EXPECTED["toy_asr"]: raise RuntimeError("ASR benchmark metrics drift")
    # All generated waveforms remain in an ephemeral temp directory.
    with tempfile.TemporaryDirectory(prefix="axiom-voice-dojo-") as tmp:
        path=Path(tmp)
        fixture=path/"synthetic_kena.wav"
        # Fixture writer prints a simple status line not JSON.
        result=subprocess.run([sys.executable,"-B",str(ROOT/"original_toy_asr.py"),
                               "--make-fixture","kena","--wav",str(fixture)],
                              cwd=ROOT,capture_output=True,text=True,timeout=180)
        if result.returncode != 0: raise RuntimeError(result.stderr)
        with wave.open(str(fixture),"rb") as w:
            if (w.getnchannels(),w.getsampwidth(),w.getframerate()) != (1,2,8000):
                raise RuntimeError("ASR fixture format")
        decoded=run("original_toy_asr.py","--decode-fixture","--wav",fixture)
        if decoded != EXPECTED["asr_pcm_decode"]: raise RuntimeError("ASR PCM decoding drift")
        malformed=path/"not-a-wav.txt";malformed.write_text("synthetic malformed fixture",encoding="ascii")
        invalid=run("original_toy_asr.py","--decode-fixture","--wav",malformed,fail=2)
        if invalid != {"label":None,"reason":"invalid WAV"}: raise RuntimeError("bad WAV not rejected")
        prosody=run("voice_track_v0.py","--out",path/"prosody")
        measured=comparable_prosody(prosody)
        if measured != EXPECTED["synthetic_prosody"]: raise RuntimeError("prosody stable metrics drift")
        with wave.open(str(path/"prosody"/"synthetic-phoneme-fixture.wav"),"rb") as w:
            header=(w.getnchannels(),w.getsampwidth(),w.getframerate(),w.getnframes())
            if header!=(1,2,24000,measured["acoustic"]["samples"]): raise RuntimeError("prosody fixture format")
            if hashlib.sha256(w.readframes(w.getnframes())).hexdigest()!=measured["acoustic"]["pcm_sha256"]:
                raise RuntimeError("prosody PCM hash mismatch")
    return {"status":"synthetic-only qualification passed","source_hashes":EXPECTED["source_sha256"],
            "frontend":frontend,"toy_asr":asr,"asr_pcm_decode":decoded,
            "synthetic_prosody":measured,
            "note":"No human recordings, natural speech WER, naturalness, runtime deployment, model promotion or pretrained models."}
if __name__=="__main__":
    print(json.dumps(qualify(),indent=2,sort_keys=True))

