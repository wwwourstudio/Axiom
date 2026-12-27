# Axiom structured image skill v1 — frozen holdout pass
Author: Uncle Ted.

**Scope:** original learned single-shape renderer given fixed grammar of size/color/shape/position/background. No free-text semantic encoder, photorealism, diffusion or general-purpose image synthesis. The model is separate from prior Axiom checkpoints and no external weights/providers, media or paid hardware were used.

Frozen preregistration and exact training source: `ba139c47945e656f34a09bd5ba7fad8cdb717eb1` (before first execution). 600 synthetic structured descriptions split into train 306, validation 102, test 192 (102 unseen shape-color pairs, 72 unseen shape-position-size groups, 18 both). Heldout reference images created only after frozen prediction; no tuning on heldouts. The learned 4,901-scalar model uses a nonlinear coordinate mask predictor, learned pose/size from training mask bounds and learned foreground/background palette from training pixels. Explicit compositing and fixed vocabulary are intentional; teacher procedural geometry is evaluation/training only.

| All 192 unseen | RGB MAE (0–1) | mask IoU | all five attributes recovered from pixels |
|---|---:|---:|---:|
| Learned additive linear RGB | .0415555 | .0011914 | 1/192 |
| Nearest training image | .0187299 | .4598486 | 0/192 |
| New factored learned mask | .0011574 | .9777159 | 192/192 |

Prespecified gate passed; 93.82% lower MAE than best baseline. Shape, position, size, color and background recovered using a separate image-only nearest reference raster evaluator. This evaluator is an in-domain synthetic oracle, not a generic vision system. The procedural reference itself is an oracle, not a rival learned baseline. Actual NumPy CPU 1800 Adam updates in 1.916 s, predictions for all 294 validation/test inputs across all three models in .213 s. Full per-image records in readout. Learned checkpoint SHA256 7286756a2933dd898079a1cdb7807c6fe852181af314ff307af466fc68f7ee86; contact sheet SHA256 2569b39d51185959413ea97547097ac4a0a52434e84d0ac8537153e4e5d4137d; sheet examples fixed first two per heldout group, not selected by quality. Existing models untouched.

## Primary implementation study (research only)
- [Apple MLX Stable Diffusion README](https://github.com/ml-explore/mlx-examples/blob/main/stable_diffusion/README.md) explicitly uses pretrained checkpoint downloads. [MLX inference source](https://github.com/ml-explore/mlx-examples/blob/main/stable_diffusion/stable_diffusion/__init__.py): text token features, seeded latent prior, repeated U-Net noise predictions and sampler, positive/negative conditioning for guidance, autoencoder decoding. [MLX CLI](https://github.com/ml-explore/mlx-examples/blob/main/stable_diffusion/txt2image.py): memory-oriented execution/quantization options. [Apple Core ML Stable Diffusion](https://github.com/apple-aiml-research/ml-stable-diffusion): device-specific conversion, compression benchmarks. These are deployment/architecture lessons, not Axiom training results or Apple's own trained Stable Diffusion foundation model.
- [CompVis latent diffusion](https://github.com/CompVis/stable-diffusion) separates compressed latent denoising and text conditioning; [Diffusers training guide](https://huggingface.co/docs/diffusers/training/text2image) highlights dataset/overfit risk and substantial hardware demands. No vendor source or pretrained weights executed/downloaded.
- Axiom next: only after actual learned representation passes a strong direct comparator, evaluate a real learned latent residual/noise process on its own disjoint split; benchmark memory/quantization and device-specific performance separately. This experiment makes a direct learned representation meaningful first. It is not a Stable Diffusion replacement.

![Fixed synthetic examples: reference, linear, nearest, learned](contact-sheet.png)
