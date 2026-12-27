# Axiom scene-object notes v1 — bounded composition test
Author: Uncle Ted.

Exact frozen before execution prereg source: `10fda903fe461367baa6b50d629fb1701abb062a`; previous learned image model `12e46a9b752b9d4d030c32dd18405b343588ef03`, same 4,901-scalar weights SHA256 7286756a2933dd898079a1cdb7807c6fe852181af314ff307af466fc68f7ee86. No retraining, external model/source, paid compute, credentials or live deployment.

24 fresh multi-object graphs (eight each with 2, 3, 4 objects), 72 actual distinct logical inference records, each passed its own object descriptor and shared scene coordinate/frame/light contract; shared immutable weights. These are logical instances, not 72 separate learned models or live LLMs. Each produces a structured note with explicit ID, depth, RGB, frozen checkpoint identity, frame and shared flat light gain, compressed learned alpha raster and SHA256. A deterministic typed compositor validates all notes then sorts depth and uses alpha compositing. It is a transparent composition procedure, not proof of actual learned Dojo routing or 3D lighting. At least the first object in every scene is a heldout single-model shape/color pair. Multi-object compositions unseen entirely. The independent synthetic oracle was computed only after predictions. 22 scenes had genuine mask overlap (1,030 aggregate overlapping reference pixels).

| RGB MAE (0–1), all 24 | Value |
|---|---:|
|Same learned notes, top only|.0252476|
|Same notes in incorrect arrival order|.0131126|
|Same notes with depth but thresholded hard masks|.00658455|
|Validated depth + learned soft alpha composition|.00249344|

Prespecified gate PASSED: 81.0% lower error than incorrect arrival order, 62.1% below hard masks. Correct composition was byte-invariant to reversed note arrival in 24/24 scenes. All ten deliberate invalid note cases rejected (missing, duplicate, wrong scene/frame/light/depth, ambiguous equal depths, wrong model, altered mask hash, RGB mismatch). Actual CPU 0.113s inference + validated joins and baseline comparisons. Notes and reference image are synthetic geometric domain only; no arbitrary prompts, occlusion learning, photorealism, physics or animation claims.

`worker-notes.json.zlib` contains zlib-compressed exact JSON with all scene graphs and 72 alpha notes (decompressed SHA256 5dc1f04579a7a5326c5f64c9f7c2b7f21c19665c7e53fb016c698f5b0a09faef); `readout.json` records per-scene measured errors, oracle overlap and output raster digests. `contact-sheet.png` is deterministic first two scenes per count, not cherry-picked (SHA256 82599499b7847ac4c831bb5a043a3942b7d3872c4d51bbcd787bcbff9c20b6f1). Replay `run.py` accepts base64 original `weights.npz` from structured-image-skill-v1 on stdin; no new training. 

![Oracle, wrong order, hard masks, learned note composition](contact-sheet.png)
