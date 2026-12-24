# Actual Axiom curriculum JEPA experiment on checked math-school lessons
Author: Uncle Ted. Dec 24 2026 UTC.

**Real neural training, not a student-population simulation.** Uses harder exam 24 exact tasks / 120 actual isolated Lean compiler outcomes from 0022, no other training material. Train Nat/Int/Bool only, each family three practice tasks and one separate training probe; List dev, Option/Array/Fin test never used for learning or teacher choice. Students are fresh seeded 160-feature action-conditioned logistic proof-tactic classifiers; each lesson performs 15 actual SGD updates with genuine compiler labels. Actual before/after probe loss/first-choice results produce transitions. 64 independent seeded training learner trajectories × 12 classes = 768 real weight-update transitions, 16 independent validation trajectories × 12 = 192. Sequential tiny learners, no unbounded agents.

Train 6→8 context encoder, 11→8 action-conditioned latent predictor, EMA target encoder, 8→6 measured-state decoder, with predictive embedding error + auxiliary reconstruction/state supervision to anchor noncollapse. 18,432 actual teacher updates (24 epochs); no pretrained weights, password, external model or simulated student gains. Candidate prediction MSE 0.0352609 vs persistence 0.0773702 (~54.4% lower); mean target latent variance 0.056345 (not proof against all collapse). This is a small research JEPA-style teacher, not general language or visual intelligence.

24 fresh learner initializations for each policy; equal 12 classes and 180 actual student updates each. Teacher training/selection has extra compute, not equal total cost. Dev and test labels are cached actual Lean outcomes, not new compiler invocations. 
|Student curriculum|Dev first choice/4|Test first choice/8|Eventually solved/8|Test attempts|Cached checker milliseconds|
|---|---:|---:|---:|---:|---:|
|random|2.67|3.50|8.00|16.50|3064.1|
|rotation|2.00|3.00|8.00|17.00|3115.0|
|weakest|2.00|2.00|8.00|20.88|3763.3|
|jepa|3.00|4.00|8.00|14.00|2642.0|

Teacher reduced average test attempts vs random, rotation and weakest policies under this tiny benchmark, but chose **Nat every class (288/288 lessons)**, violating balanced education, and first-choice test 4/8 is worse than strongest fixed simp_all; omega (6/8). Prediction improvement ≠ better teaching. **Reject promotion**, preserve independent fixed baseline and checkpoint for research. The candidate needs a hard curriculum coverage/retention constraint, new proof families and actual live proof replay; test split becomes diagnostic after this run, no repeated tuning on it. Code 84a6f499b9e360b249e29fe5168f1298815ba35e, actual teacher weights c0c708ec0963d8f834f5c1d9fe4d227702834bb5. Actual Node execution reproduced metrics; no GPU/no user-device changes. Reproduce `node kits/math-school/train-curriculum-jepa.mjs`. Keep 24 research cap. Next compare coverage-constrained teacher on genuinely new verified tasks and prove no false reward signals.
