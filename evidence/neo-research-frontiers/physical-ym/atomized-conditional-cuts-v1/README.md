# Atomized conditional Wilson cut learning — v1
Author: Uncle Ted.

Native Lean 4.37.0-rc2 and Mathlib commit 0c200c9b54fe785fbaeea52be8f47c60245788bc, on Apple M1 Mac. This is conditional mathematics, not evidence of a positive Wilson mass gap. Actual source-linked cut predicate uses the already independently compiled Shabir–Gunara–Faizal reference module `CoarseProjection` (see [reference handoff](../../../../handoffs/0078-neo-wilson-reference-ready.md)). No third-party implementation or private notebook data copied.

The six original source-linked goals were frozen before inference (SHA-256 9c92c65f209c84c5feeff6c98aa58cefd0d4d4821d85835b45c2f8382f10bbef). Existing compact Neo selected grind for all. First attempt: four type-admission checks timed out before proof, two admitted and failed. Direct native Lean with one shared import admitted the remaining four; every grind attempt failed. Hence 0/6 actual original proof attempts accepted.

Six generic scalar proof-action primitives and 600 distinct indexed scalar lesson variants were predeclared. Two independent-index batches 1–100 and 101–200 each passed 600/600 in a single native Lean compilation with 100 per family. The families are monotonicity of cut rate, product minorization, relative mass-scaled flow transfer, obstruction witness, rate division normalization, and within/coarse absorption. The fixed proof actions were supplied; the learned task is selection, not autonomous discovery. Two initial prototype runs found missing Real imports and were not counted. Pinned Mathlib.Basic.Real.Basic + Mathlib.Tactic.Linarith prototype and each 600 batch compiled without errors, with standard axioms only.

The same seeded 1,542-scalar action selector was fit on 600 or pooled 1,200 verified records with 400 fixed gradient updates. No original source goal or heldout numeric variants appeared in fitting. The training feature map replaces numeric tokens; repeated indexed variants within each shape have identical features. Doubling generated checked evidence but did not improve the model.

| Evaluation | Stock compact Neo | Untrained new action selector | 600 lessons | 1,200 lessons |
|---|---:|---:|---:|---:|
| Frozen scalar variants, real Lean | 2/6 | 1/6 | 6/6 | 6/6 |
| Original source-level statements, real Lean | 0/6 | not run | 1/6 | 1/6 |

Both fitted heads independently selected a supplied scalar action that passed the original within/coarse absorption inequality, standard axioms only. All five actual quantified projected-conductance tasks failed the source retake. The gain is **one of six**, not a physical Wilson bound. Loss 1.7848022748→0.06787558036 for both 600 and 1200 (training accuracy 1/6→1). Exact native proof records and checkpoint SHA in readout. No reason to extrapolate from these six templates to general mathematical ability.

## Reproduce
Run on a preserved compatible NeoRuntime containing the pinned original compact Axiom package, mathlib and the local reference objects. Scripts write separate exclusive checkpoint folders under `~/NeoRuntime`; use a clean isolated copy if folders already exist, never delete existing research. Python 3.12.16, NumPy 2.5.5, OPENBLAS_NUM_THREADS=1.
1. `python -B frozen_source.py` (records question digest, one model action per type-checked statement; the original attempted timeouts on the first four).
2. `python -B direct_source_retry.py` (only admits/proves previously unattempted originals via exact direct compiler).
3. `python -B lesson_batch_600.py`, then `python -B lesson_batch_second_600.py` (complete of both required for training).
4. `python -B train_and_retake.py` (checks training labels, same seed/budget, emits frozen models then scalar and source retakes).
5. Decode the two compact model archives using base64 -d, verify SHA-256 matching readout. Generated lesson lists, full logs and raw notes stay local; digests recorded here for replay. The code generates all parameterized examples deterministically, with no external data or services.

Next step: teach genuine structural action composition for quantifier introduction, unfolding cut predicate, positivity, mass/flow rewrite, exact application and obstruction. Increase distinct proof shapes instead of repeating numeric variants. Transfer grade still fails five source tasks. Do not replace the existing math teacher or production checkpoint until independently verified broader evidence.
