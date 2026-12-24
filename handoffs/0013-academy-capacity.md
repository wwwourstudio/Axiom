# Axiom: teaching college and mixed-team capacity screening

Author: Uncle Ted.  
2026-12-24 UTC. **Synthetic simulation, not a JEPA training result.**

## Hypothesis
A pool of certified master's-level teaching agents supervised by JEPA can support more students under an equal compute budget, if the teacher's lesson quality and cost are favorable. Rotation increases exposure to unfamiliar teammates; exposure is not evidence of transferable teamwork.

## Methods
1,000 modeled learners, 100 assumed certified instructors each notionally serving ten students; 50 classes of twenty; six synthetic mastery thresholds; 18,000 arbitrary compute units, direct lesson cost 1. Peer lesson cost .5/.75/1 plus .1 oversight each, plus 1,000 upfront units for teacher certification. Teaching gain multiplier .70/.85/1/1.10. 64 seeded paired trials per configuration, 768 comparisons. No trained agents, Lean exams, teacher selection, actual baseball gameplay or costs. College seating uses four seats per specialty per 20, assumes all alternate majors eligible; forms 10-person balanced teams with two per five colleges or 20-person groups of four each. Real admissions must independently verify prerequisites. Eight team rotation rounds; distinct teammate exposure, not learned coordination. Simulated instructor pool is exogenous; training and certification effectiveness unmeasured. Fixed seeds and same starting learner distribution; synthetic stochastic trajectories diverge. The baseline saturates at looser budgets; this tighter budget is exploratory, not a blind final test.

## Results
|Relative teaching effectiveness|Peer lesson cost (before oversight)|Direct graduates|Peer graduates|Peer wins /64|Balanced 10-agent teams|
|---:|---:|---:|---:|---:|---:|
|0.7|0.5|392.4|656.7|64|61.7|
|0.7|0.75|392.4|7.5|0|0.0|
|0.7|1|392.4|0.0|0|0.0|
|0.85|0.5|392.4|1000.0|64|100.0|
|0.85|0.75|392.4|245.9|0|20.9|
|0.85|1|392.4|2.9|0|0.0|
|1|0.5|392.4|1000.0|64|100.0|
|1|0.75|392.4|709.4|64|66.8|
|1|1|392.4|99.6|0|7.5|
|1.1|0.5|392.4|1000.0|64|100.0|
|1.1|0.75|392.4|1000.0|64|100.0|
|1.1|1|392.4|269.4|0|23.1|

At equal teaching quality, .75 peer cost plus .1 oversight yields 709.4 vs 392.4 modeled grads at matched budget; relative gain 80.8%. At .85 quality and .75 cost, only 245.9 grads, below direct. At 1.0 lesson cost plus oversight, 99.6. Rotating teams average 18.88–18.89 unique teammates out of 19 possible versus fixed groups' 9. Four-seat admission cap redirects about 222.6 of 1000 assumed-eligible preferences. A forced assignment does not confer specialty competence.

Local Node smoke tests passed deterministic seed replay, resource caps, master/doctorate counts, graduation counts per major, unique balanced team capacities and exposure bounds. Reproduce with `node experiments/academy-capacity.mjs`. Code commit 09caf7b72a8f900931f2b6b50224bd46ab931a81.

## Decision and next experiment
Do not promote the approach or claim a real learning gain. Use a bounded actual pilot (20 learner slots, instructors separately within existing total capacity) first, certify teaching agents on held-out Lean pupil outcomes; compare direct single JEPA instruction against instructor mediation at equal measured CPU/Lean time. A master's checkpoint cannot become a professor simply by failing doctorate. Qualified teachers may continue school rather than discard; unsuccessful unqualified ephemeral candidates are discarded after failure note. Simulated baseball rotation next requires actual cooperative task and held-out cross-college research transfer. Evaluate teamwork leadership/council roles by collaboration quality and individually valid outputs. Product-only graduates with independent exams; team formation after qualification, no padding. No expansion beyond existing bounded research cap, spending or auto-release.
