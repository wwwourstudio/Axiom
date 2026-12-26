# Experimental Voice Dojo — independent synthetic qualification

Additive review candidate only; audited Axiom main `8f08a8ca2a8b91d8c695d6eb2cf5b67e7971b06b`.
The existing Axiom code, tests, model weights, runtime, deployment and repository are not modified.
This is a Python 3 standard-library reference experiment, not a Rust port and not a natural TTS or ASR system.
No human recordings (licensed or otherwise), donor corpora, public transcripts, pretrained weights,
third-party speech engines, provider calls, music, or actual voice/audio assets are included.
Generated artificial PCM fixtures exist only in ephemeral test directories.

## Components (original sources kept byte-for-byte)

- `original_tts_frontend.py`: bounded explicit US-English typed normalization; 139
  manually authored phone entries plus A–Z, lexical stress and punctuation boundary hints.
  It abstains on any unknown/ambiguous token. Do not render partial unresolved output.
  No human pronunciation or natural-speech quality validation. `test_original_tts_frontend.py`
  contains authored fixture cases, not a natural corpus.
- `original_toy_asr.py`: isolated two-syllable invented acoustic-pattern recognizer.
  Original synthetic waveform generator and frequency features, per-label learned centroids,
  disjoint train/calibration/held-out parameter families from the same synthetic generator.
  Not English speech recognition, general transcription, microphone capture or streaming.
- `voice_track_v0.py`: learned linear timing/F0 heads fitted to artificial generating
  law; hand-entered tiny abstract phone sequence, deterministic artificial oscillator/noise PCM.
  Not a vocoder, natural voice, human prosody or text-to-speech. It does not accept text.

No integration is claimed. The front-end uses ARPABET-like tags, while the prosody experiment
uses different abstract phone names; a reviewed, independently validated bridge and real acoustic
model are missing. Do not silently approximate, invent a phoneme mapping, or pass synthetic
benchmark output as trained human voice. JEPA/Neo and production runtime are untouched.

## Run

From this directory, `python3 -B qualify_voice_dojo.py`. Python standard library only.
It verifies exact original source digests; runs each component's actual CLI and frontend tests;
checks positive/negative gates; generates artificial WAV files in an isolated temp directory,
validates actual headers/PCM decoding/render digest, then removes the temp directory.
The stable metrics from the three previous private source receipts are pinned in
`expected_metrics.json`; machine timing values are intentionally omitted. It fails loudly if
source or stable evidence drifts. Exact numeric/PCM reproducibility qualifies this tested
environment; other Python/libm/platform versions may differ and require independent review.

## Verified reference measurements (synthetic only)

| Component | Result |
|---|---|
| Text front-end | 41/41 exact authored valid utterances vs 4/41 trivial casefold+split baseline; 45/45 negative fixtures abstain, 6 test groups |
| Acoustic-pattern ASR | 126 train / 60 calibration / 180 held-out; 179/180 correct, 1 abstention, 0 wrong among in-dictionary toy clips; top1 180/180 vs 94/180 order-agnostic baseline; 62/65 negative controls abstain (3 false accepts) |
| Synthetic duration | 660 train / 180 development / 300 held-out; RMSE 15.1555 → 4.5293 ms |
| Synthetic pitch | 198 voiced held-out; RMSE 13.0610 → 1.1762 Hz |
| Artificial acoustic fixture | 24 kHz mono PCM, 21,434 samples, 7/7 pitch probes detected, no clipping, mean pitch error .3116 Hz |

These are toy/synthetic metrics, **not** natural speech intelligibility, WER, MOS, speaker imitation,
production latency or quality claims. The tests do not establish superior speech models or
generalization beyond the synthetic generator. No raw audio is committed or distributed here.

## Next independently verifiable parts (not built)

1. Licensed or explicitly consented, original human English recordings and accurate transcripts
   with deletion/access/usage rights, isolated from customer calls. Speaker/session/family-disjoint
   train, development and locked test. Real word-error rate = (S+D+I)/reference words, plus
   coverage, abstention, silence/noise and accent breakdowns; no rejected clip counted as a correct transcription.
2. Independently reviewed larger pronunciation lexicon and context-dependent disambiguation.
   Implement and verify an explicit mapping between the front-end phones and acoustic units.
3. Train original acoustic/sequence model and waveform decoder from consented data; compare against
   clear baselines on held-out recordings. Evaluate naturalness and intelligibility with consented
   listeners, audio artifacts, pitch/duration, latency and cancellation.
4. Rust/WebGPU port only after parity, platform readiness and model-size bounds; no fallback to a
   third-party speech model. No automatic microphone listening, client-call ingestion or publication.
5. Keep the original experimental sources separate from the existing Axiom production model.
   Promote only separately reviewed, evidence-qualified changes; no claims of general natural voice
   until measured and no autonomous training or deployment from this bundle.

