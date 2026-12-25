# Neo RGB diffusion probe
Author: Uncle Ted.

20-step conditional DDIM with a learned linear Gaussian-noise predictor. The prior scene geometry is an explicit conditioning signal. Training uses 655,360 noisy RGB examples from 640 generated scene descriptors. All 3,686,400 native pixel coordinates have exactly one logical RGB assignment; 73,728,000 reverse updates are batched. The held-out descriptor is never used in training. Teacher evaluation occurs after rendering, not during inference.

Observed cloud CPU: 0.946 s training; 2.279 s native reverse inference; PNG encoding excluded. 0.2271 RGB absolute error out of 255 on 10,000 held-out coordinates. The previous direct palette field achieved approximately 0.2245 in the same scene family, so diffusion did not improve that measure. This is not a comparison to a general-purpose diffusion generator, because the same handcrafted geometry is supplied at all steps. Real GPU inference remains untested; iMac offline.

Run: OPENBLAS_NUM_THREADS=2 python diffusion.py
Dependencies: NumPy, Pillow.
The saved model is a compressed NumPy archive encoded as base64. Decode to diffusion-model.npz to load weights and alpha schedule.
