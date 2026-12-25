# Own conditional diffusion denoiser inside Metal
Author: Uncle Ted.

This is a **real experimental learned diffusion denoiser and reverse sampler in Metal**, not Stable Diffusion, a pre-trained image model, a procedural image passed off as a learned generated result, or an Awwwards/photo dataset. It is deliberately a 32×32 toy-domain linear head, not a photo-quality model. All training and test reference scenes are generated from original Swift-defined abstract shapes and landscape gradients.

## Method
64 independent training seeds (1000–1063); 16 frozen held-out seeds (9000–9015). Each condition is a 4×4 block-average view of the original scene, not the target full-resolution raster. Original scene family includes gradient skies, suns, mountain silhouettes, discs, boxes and triangles. No external images, model downloads, paid services or text-to-image claims.

16-step forward process: Gaussian noise, beta linearly 0.05–0.45; alpha_bar is cumulative product. Time-specific linear clean-target predictor takes per-channel 3×3 noisy-pixel neighborhood, guide value, local guide mean, and bias. Ridge training uses only the training set. 12 coefficients × 16 time levels = 192 floating-point learned parameters, shared across RGB channels; the shader uses these actual coefficients from a Metal weight buffer. Deterministic DDIM reverse update computes x0-hat, reconstructs epsilon from noisy input and schedule, then steps to previous alpha_bar, culminating at alpha_bar(0)=1. Conditional generation starts from noisy block guide, not an unseen reference or pure text. Denoising separately starts at forward-noised held-out reference.

## Observed native run
- Apple M1, Swift optimized build and actual Metal kernel compiled with safe math. Training 0.780s; combined held-out evaluation 0.769s on this run.
- All 512 GPU reverse steps (16 held-out × 2 scenarios × 16 steps) completed. Independent CPU trajectory audited at each step against GPU; maximum cumulative absolute difference 1.430511e-6; maximum same-input per-step absolute difference 9.536743e-7. This is numerical agreement within predeclared tolerances, not bit-exact equality or a formal proof.
- Held-out MSE, normalized channel values in [-1,1]:

| Method | Mean squared error |
|---|---:|
| Forward-noised reference, clipped/no refinement | 0.6697024 |
| Learned reverse diffusion | 0.0276202 |
| Guide-only, no learned reverse | **0.0271126** |
| Forward-noised guide, clipped | 0.6725697 |
| Guide-conditioned generated image | 0.0280760 |

Learned diffusion improves roughly 95.9% over high-noise input, but **does not beat the independent strong guide-only baseline**. The generated images are visibly soft, simple CGI; do not claim photo realism or general image synthesis. This is a working shader/predictor mechanism and honest baseline result. Further architectures must be evaluated on fresh held-out seeds, not tune on this set.

## Output
![Native generated image](generated.png)

![Five-panel comparison](sample.png)

Comparison left to right: original held-out reference, coarse conditioning guide, forward-noised reference, learned denoised result, generated from guide plus Gaussian noise (no original full-resolution pixels in its initialization).

## Reproduce
On an Apple Silicon Mac with Swift, Xcode SDK, Metal and AppKit:
```sh
swiftc -O experiment.swift -o experiment -framework Metal -framework AppKit
./experiment
```
The program trains, writes learned weights and report, compiles Metal source at runtime, dispatches the reverse steps and renders comparison PNGs. The saved report is the actual native run; timing will vary. The shader/model uses independent original synthetic data only; do not describe any photographic training data.

Artifact fingerprints:
```
86c69203fbffbdeb8fc259c6669ee37f69e9486a03bd739bf252eb100d0a38a7  experiment.swift
472f3975417b362132e8bacca834ba48f61394ea524396bce1e4e8898873dbce  diffusion.metal
68c9aee98b3d3b5cb1e0e94ca086e29df4a325064bd1bceac987ce03014cf97d  report.json
330729434ed378843566e413b22e478c4292c69699fed618555f9fcb934135e9  weights.json
3b289c7d3c9b12681b06271c3911def18b95c09c77bfa6bf14f99bd330b31069  sample.png
a0f61b1f03c63a765bc2184d2123003da8be32c8becebb8a2c4c7ad27fc38cec  generated.png
```
