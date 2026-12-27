# Frozen Axiom visual studio capability stress test
Author: Uncle Ted.

## Actual bounded test
Cloud CPU, NumPy 2.3.5. No training, external model, provider, fresh media, credentials, deployment or spend. Two saved Axiom NPZ artifacts were loaded with allow_pickle=False; learned direct 64×3 RGB palette field (192 scalars) and 20×67×3 linear noise predictors (4020 scalars) with frozen alpha schedule. Source geometry is the exact previously archived public synthetic landscape function, no raster source. No text/prompt input. Twelve fresh in-domain geometry descriptors (seed 27122026) and eight explicit out-of-range geometry descriptors, none of the twenty appears in either frozen model's 640 training descriptors or original heldout scene. Each rendered 128×128 native coordinates, DDIM generated from two independent fixed noise seeds. Reference teacher used only after prediction.

| Set | Direct RGB MAE (0–255) | 20-step DDIM MAE | DDIM wins |
|---|---:|---:|---:|
|12 fresh within declared ranges|0.225993124|0.225993125|0/12|
|8 fresh geometric extrapolations|0.224461583|0.224461585|0/8|

Quantization almost identical. 9/20 generated pixel byte rasters bit-identical between direct and DDIM; maximum per-scene MAE difference 1.49e-8. Changing reverse noise seed produces average RGB-byte MAE ~0.000027 in-domain and ~0.000031 extrapolation. Runtime 1.34 s for all direct plus two DDIM streams on this machine, no GPU claim. This narrowly tests fidelity to existing handcrafted synthetic geometry/palette, not arbitrary visual semantics, photorealism, logos, prompt-conditioned design or external generalization. Extrapolation retains same geometry family. No production recommendation for DDIM, since there is no measurable advantage here.

Frozen input references and exact blobs:
- `evidence/neo-research-frontiers/vision-rgb-diffusion/scene_geometry.py` 106c6cd4038a02e27a33b3681273715da10b19e8
- `vision-rgb-diffusion/diffusion-model.npz.b64` 46a573d4441918cceac6d149b5b818582cc8913c; decoded SHA256 465412634ae1bcfa54eb47c426ffece28f7e3f5d3b1ea6cc3b8146a6c2c3885c.
- `vision-rgb-1920/rgb-field-model.npz.b64` 7d6d60aba14a26ef656095834d9981b8e4ebb403; decoded SHA256 4ce341638df857ca8ab96ce1e8d1932d83adce89ec0256561c0a849e7a1dc8cb.

Replay script expects stdin JSON keys geometry (source text), diffusion and rgb (base64 unchanged); it only executes inspected pure geometry/teacher definitions and never original archived training programs. Exact per-scene source hashes, descriptors, seed pairs and output-byte digests in readout.json. No rendered image delivered here because this is capability benchmarking, not image creation for the user.

## Actual Gather image interface inspected, not live generation
`wwwourstudio/Gather-18-1`: public/designer.js blob 1740bc9c8b24e7b2c46e679878b85333fd13887d lines 37,70–77,132,176–182: aiImageSource() returns null; designImage explicitly throws Dojo visual generation is not connected; manual template or upload remains. lib/ai.js blob f7b0d1398776dfb945fb18824d1d0435f3be9024 lines 1–12: only Dojo AI boundary, houseImages null and handleAI returns unavailable. This is a source-level availability check, not a test against a live service or credentials. No external model fallback.

## Other evidence, not rerun
Archived conditional-diffusion-m1-v2 has 448 Metal-learned coefficients. Its original heldout report on 24 32×32 synthetic scenes gave conditional generation MSE .020613 vs independent learned guide-only .018991 (the latter superior). Native Mac offline, not replayed on this cloud. Vision-handwriting archive is masked digit reconstruction, not a generator. RGB shader/video archive is authored geometry/renderer, not general text-to-video. Original performance reports cannot establish a production AI image maker.
