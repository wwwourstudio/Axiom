# Axiom local-first model instancing experiment
Author: Uncle Ted. 2026-12-24 UTC.

Actual run on owner's iMac: Apple M1, eight GPU cores, 8 GB unified memory; Node v22.14.0 arm64 Darwin, CPU only, no installation, no files modified on Mac, no paid compute. Used 520 previously kernel-audited Lean core declarations as source. 440 training positive/negative pairs across 110 train-family queries and 172 sampled test pairs across 43 unseen-family queries (Array/Fin). Four random negatives per query, not full-index retrieval or proof solving; held-out query metadata indexed but proof labels only for evaluation. Same fresh-weight 7→64 trunk, 18 epochs base training, freeze; ten independently allocated 64-element head residuals, 8 epochs each, trained sequentially on identical training pairs with rotated order. Byte-for-byte base comparison before/after ensures no shared mutation. Not a trained JEPA or ten distinct qualified agents; these are tiny mathematical ranking instances.

Results:
- Base train 133.6 ms, ten adapter trainings 122.6 ms on actual M1 CPU.
- Shared base 2304 bytes; 10 adapters 2560 bytes; total 4864 bytes vs 23040 bytes for ten independent full weight copies, reduction 78.9% in parameter storage only. RSS 51.6 MiB includes runtime, data and activations; not a 79% total memory or compute-speed claim.
- Base and average/leading adapter test pair accuracy 98.26%. No benefit shown; easy sampled negatives saturate. Do not promote; next compare difficult negatives and exact Lean-checked proof attempts with real held-out tasks, measure actual memory and GPU later.
- Source commit ad25d0a6c98e559bc3f76ac37f11be5414a416fc; run `node experiments/local-shared-model.mjs` from private Axiom checkout. CPU test via inline equivalent code using exact derived data, no user data access. Local architecture possible; customer hardware requirements and commercial suitability remain unproven.

Raw measured result:
```json
{
  "arch": "arm64",
  "platform": "darwin",
  "node": "v22.14.0",
  "trainPairs": 440,
  "testPairs": 172,
  "baseMs": 133.60058299999997,
  "adapterMs": 122.572292,
  "baseBytes": 2304,
  "adapterBytes": 2560,
  "sharedWeightBytes": 4864,
  "tenFullWeightBytes": 23040,
  "weightSavings": 0.7888888888888889,
  "baseline": 0.9825581395348837,
  "mean": 0.9825581395348839,
  "best": 0.9825581395348837,
  "baseUnchanged": true,
  "rssBytes": 54116352
}
```
