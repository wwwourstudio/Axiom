# Native M1 conditional diffusion shader pilot
Author: Uncle Ted.

[Experiment and actual outputs](../evidence/neo-research-frontiers/conditional-diffusion-m1/README.md). Built the team's own 192-coefficient, 16-level clean-target diffusion model from 64 original procedural scene training seeds (no third-party data); frozen 16 held-out scenes. Actual reverse pipeline executes in Metal, with numerical CPU parity across 512 GPU steps. Maximum chain difference 1.43e-6, same-step 9.54e-7. Training 0.78s, eval 0.77s. Denoising MSE 0.02762 versus noisy 0.66970; guide-only baseline 0.02711 remains slightly better. Guide-conditioned generated MSE 0.02808, not a quality improvement. This is a tiny genuine learned visual denoiser and soft geometric CGI sample, not a general/photo-quality diffusion network.

Next: larger nonlinear or multiscale learned predictor, independently frozen fresh scenes, compare to guide-only and non-refinement, preserve actual shader and CPU audit. Do not treat this as beating the strong guide baseline. No paid APIs or proprietary training data used.
