# Independent v26 frozen teacher decision replay

Author: Uncle Ted.

Exact pre-inference registry/source 55a05879277f921079b734a86c0ba9d8e06f10ee, published decision d7c94c981b61359c43d054f8900d637d75f91a54. Independently restored frozen runtime from prior audited v21–v25 exact inputs, copied previous exact v25 decision, and ran OPENBLAS_NUM_THREADS=1 python3 -B teacher_lateral_marked_numerator_problem.py 55a05879277f921079b734a86c0ba9d8e06f10ee. Actual isolated NumPy 2.3.5 exit 0; verifies archive/native source/log/manifest/144 indexed grade rows, exact teacher and worker hashes, recomputes measured worker state and all course predictions, no native compilation or training.

- Registry SHA256 4f605e595ea5b450d0157f99250304016ca0f6de1b33afc31eae1ec9e28d55c2.
- Exact complete output SHA256 799e21a2090fa6fa38d7eba76f736aea84c0f885e1d16fc57e24ec7db12ad296, Git blob bd83191ae71c0f1a95cc15bb9ec31b5ecb7fee38, matches published.
- Frozen teacher SHA256 6283fb56115887e94f116c4ee466210d65c328b6c4e03137c5150f39cfa2bc18, worker f44abf5f5316212319b29ec4b4dd5a94c5402cb421235d035180d81ddb1373e9. Actual six flags [0,0,1,0,0,1], native acceptance 2/6 unchanged; 108 predictions identical to v25, maximum absolute difference 0.
- Actual max-eligible ranking FORCE .2811744920025052 > MARKED .19179949586774944 > THICK .09438409469081072 > CENTER .036901263781222285.

Exact selected problem-only text R-FORCE-AT: cutoff/volume-compatible actual lateral predictor and/or marked cap numerator. The FORCE statement revised before ranking from accepted evidence, six eligible IDs and other three physical texts unchanged. No post-inference technique selection. Forecast proxy less than current measured acceptance by .0521588413308281; owner explicitly authorizes highest compatible problem despite negative proxy. These are finite conditional-native acceptance scores, not probabilities of physical proof or new learning.