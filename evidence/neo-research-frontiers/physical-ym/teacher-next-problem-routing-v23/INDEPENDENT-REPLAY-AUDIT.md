# Independent v23 actual frozen teacher inference replay

Author: Uncle Ted.

Exact pre-inference registry and source 7d8707809d18700cba8d27e926d0174cb5a6fb72, published decision 40b0f7e5c927a8e03caac4153bd79a5d6521f764. Reused independently restored and checked v21/v22 frozen runtime (audits 958bb0f5 and ec110739) with exact v22 decision and v23 preregistered source. Actual OPENBLAS_NUM_THREADS=1 python3 -B teacher_collapsed_spatial_problem.py 7d8707809d18700cba8d27e926d0174cb5a6fb72, isolated NumPy 2.3.5 exit 0. The replay checks exact native source/log/manifest and 144 historical grade rows, checkpoints and raw worker weights, recomputes the measured 32-coordinate worker state and all 18×6 predictions; no training or new native Lean.

- Registry SHA256 37e650dc0aff84dba0a9a95c6e4abb41623947e020284b2c5371b158510f1bea.
- Exact complete replay JSON SHA256 7dc3208a2295b28badc2ab4c82292d854fadcf89b070daf50e360f790b44a6b7, Git blob 3330eff457e65e5886cddc55dc996c309f94d978 matches published exactly.
- Teacher checkpoint SHA256 6283fb56115887e94f116c4ee466210d65c328b6c4e03137c5150f39cfa2bc18, learner f44abf5f5316212319b29ec4b4dd5a94c5402cb421235d035180d81ddb1373e9, same underlying worker weights. Measured flags [0,0,1,0,0,1], actual 2/6. All108 predictions unchanged, maximum absolute change 0.
- Actual rank FORCE .2811744920025052 > MARKED .19179949586774944 > THICK .09438409469081072 > CENTER .036901263781222285.

Fixed eligible-course compatibility and other three statements preserved, selected FORCE problem text revised before inference from accepted evidence to stronger actual collapsed spatial posterior/collective weighted dissipation. Exact problem only, no manually prescribed technique or post-ranking override. Negative difference from measured native fraction −.0521588413308281, selection explicitly permitted by owner. This conditional-native calibration proxy is **not** a physical proof probability or evidence of newly learned physical competence. No training, deployment, proof or mass gap claim.