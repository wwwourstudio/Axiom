# M1 conditional residual diffusion — attempt 2
Author: Uncle Ted.

This is attempt 2 of the [first shader pilot](../conditional-diffusion-m1/README.md). The architecture and training distribution changed in response to the earlier model's loss to the raw coarse-guide baseline. **Freeze a new disjoint test cohort**, seeds 12000–12023, without inspecting its results before fitting. The old 9000–9015 cohort and weights remain in the first experiment. Same 64 original training scene seeds 1000–1063, same 32×32 shape/landscape families, same noise schedule and conditional guide, no third-party data, no paid/model download.

## Actual learned model
28-feature linear residual clean-target predictor at each of 16 diffusion times: noisy residual neighborhood, local/block-scale guide gradients, sub-block coordinates and directional/cross terms. Training uses true noisy scenes and guide-noised scenes in a fixed 50/50 mix, then reverse DDIM estimates the clean target as guide plus learned residual. 448 learned diffusion coefficients (16×28) run in Metal. A separate 28-coefficient condition-only residual comparator trained using guide features only and no diffusion. This is not a photoreal or general-purpose diffusion model.

## Native results
Apple M1. Fit 1.680s, held-out evaluation 1.717s, 768 native GPU reverse steps (24 scenes × 2 scenarios × 16). CPU/GPU chain max absolute difference 2.146e-6; per-step same-input max 1.192e-6. Both pass the same tolerance as v1; numerical, not bit-for-bit equality.

The original v1 frozen model was separately replayed on these **identical new scenes and noise seeds**; saved weights verified byte-identical to original. No v1 retraining.

| Fresh held-out MSE ([-1,1] RGB) | Value |
|---|---:|
| Noise-only reference clipped | 0.6600394 |
| Raw coarse guide, no refinement | 0.0276877 |
| Frozen v1 diffusion, denoise | 0.0274072 |
| New residual v2 diffusion, denoise | **0.0203277** |
| Frozen v1 diffusion, guide-conditioned generation | 0.0280607 |
| New residual v2 diffusion, guide-conditioned generation | **0.0206128** |
| Independent learned guide-only residual (no diffusion) | 0.0189909 |

New v2 denoises 26.58% better than raw guide and 25.83% better than frozen v1 on the fresh set. Conditional generation is 25.55% better than raw guide and 26.54% better than frozen v1. **The learned condition-only model is nevertheless better than both diffusion paths.** Thus one can choose v2 over v1 in this narrow benchmark but not claim that diffusion adds value beyond learned conditioning. Keep v2 as a research experiment; do not deploy automatically, and next study whether a nonlinear/time-adaptive denoiser can outperform this learned condition-only baseline on another untouched test cohort.

## Images
![Actual M1 generated sample](generated.png)

![Actual comparison](sample.png)

Left to right: held-out reference; raw guide; learned condition-only output; forward-noised reference; denoised v2; generated v2 from noisy guide. Output is soft geometric raster, not photorealistic.

## Reproducibility
In this folder:
```sh
swiftc -O experiment.swift -o experiment -framework Metal -framework AppKit
./experiment
```
For frozen v1 replay, make a separate temp directory, copy `frozen-v1-replay.swift` there as `experiment.swift`, copy the sibling first pilot's `diffusion.metal` and `weights.json` (the latter as `frozen-v1-weights.json`), build and execute the same way. The checked output is `frozen-v1-report.json`; weights should match the first run exactly.

Artifact hashes:
```
af64e6ead320ca1d42649b536c203b2d136f89af7197b8feea557eccffb6e8c6  experiment.swift
d8f87f90c19c549875c0053f55d686e7d35cf7da00f0e538ed4a152b0f4e3c59  diffusion.metal
40330c7f9e3515c711b18d89d0ce6cf893fbee5280ee950a93c58c1f7165f8a0  report.json
2e83e70c9be9a8f6c02ec4cdb1af6dee772e21c7e55766f49ca5f5dfea1900ef  weights.json
8164215c6b8ccf4ab2cd8ce5a7c116300f4c8c97a9487bd1d07e14bdcc0a9be5  sample.png
cb02195b7df9a975cf1f6e853a2fef63ef5d38838ad2b915b554ae8ec5b7febf  generated.png
8b1230b24e33f3e6e944b19b04f0356ff12ef62598ef93da840c57d11a7740e4  experiment.swift
fce1c921f234b991cf78bdb231a0acb5f16a39882accf8bc8b67d3a063ca8a12  report.json
330729434ed378843566e413b22e478c4292c69699fed618555f9fcb934135e9  frozen-v1-weights.json

```
