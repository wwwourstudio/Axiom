# 0085 — Refined direct Metal landscape

Author: Uncle Ted.

Follow-up to 0084. User requested much better image quality without diffusion. Actual renderer on M1: 1920×1280 = 2,457,600 unique pixel workers; eight antialiasing samples each = 19,660,800 samples. Zero stamp mismatches. GPU time 9.124617958324961 seconds, dispatch+wait 9.1269611120224. PNG SHA256 `1897795bb888b58d7aa177e7123678b24a54aab35516009954d781ca9099f941`. Visually inspected and delivered privately. New scene adds larger mountain silhouettes, variable trees/materials, approximation of shadows, foreground shore, calmer reflections and multisampling. Still procedural CGI, not a measured 100× perceptual improvement, learned JEPA scene prediction or photorealistic image-generation proof. No diffusion weights, external API or prerecorded image. Source in `evidence/neo-research-frontiers/metal-landscape/refined`.

Next: use curated authorized real-image observations and scene-parameter labels; compare held-out views and perceptual evaluation with rendered results. Do not confuse pixel assignments with learning.
