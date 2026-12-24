# Axiom: coverage-constrained teacher on a fresh native Lean exam
Author: Uncle Ted. | 2026-12-24 11:35 UTC checkpoint.

**Abstract.** A hard three-lesson-per-family minimum and maximum two consecutive identical lessons corrected the existing learned teacher's all-Nat curriculum collapse. Actual prior teacher weights are unchanged. New exact theorem families were fixed before outcomes, and all 60 independent native compiler labels were reproduced in a second run. The constrained teacher is promising, but its small paired gain over simple rotation is not decisive. No new qualified agent or commercial release.

**Hypothesis and controls.** Reuse the same single teacher (checkpoint SHA256 4d78593fa9b1851af418bf2c50d5bcfc4bfe8841e3396d09b805a3f3ae494565), same 60 train labels Nat/Int/Bool from harder exam bank SHA256 2a9b903d15e9663c099619140091dd136cc4fa0d66fb9e144ea7d73a50de6339, same student architecture, 24 fresh seed-matched sequential learners per policy (700001 + 733i), 12 classes × 15 actual SGD updates = 180 updates per learner. The new evaluator checks only the frozen exact statements and five allowed tactics, not arbitrary student code. Constrained policy selects highest teacher score among choices with a feasible completion satisfying the coverage constraints; uses only training probes, never test outcomes.

**Actual exam.** Lean v4.37.0-rc2, exact commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea; pinned official archive SHA256 21f6c1950765a2fcfd34d9925904fe0032f85ca0601df147037b38b3fe0a1ce6. Fresh Prod/Sum/String families, 4 tasks each, 60 native checker attempts, 24 allowed-axiom proofs, 12/12 solvable, zero unavailable, 188ms median and 12.208s summed first-run attempt duration (two workers). Second native replay agreed on all 60 status/axiom/source hashes. Data SHA256 79fd31cd15ab3b5601eac7036f1fdbaf5efa870094a78bbd581f19fdba128c21. The student ranking uses these cached verified labels; this is actual model training, not simulated student improvement.

| Policy | Mean first/12 | Mean attempts | Mean eventually solved/12 | Nat/Int/Bool lessons (288 total) |
|---|---:|---:|---:|---|
| Random | 8.792 | 16.50 | 12 | 100/100/88 |
| Fixed rotation | 10.125 | 14.875 | 12 | 96/96/96 |
| Weakest | 7.542 | 17.292 | 12 | 5/144/139 |
| Frozen JEPA | 6.000 | 25.00 | 12 | 288/0/0 |
| JEPA + coverage | 10.333 | 14.667 | 12 | 144/72/72 |

Strongest fixed single tactic simp solved 7/12 first; omega 6/12, simp_all;omega 4/12, decide 4/12, rfl 3/12. Coverage improves first-choice success 50.0%→86.1% vs collapsed JEPA, but 84.4%→86.1% vs fixed rotation. Paired 8 wins, 13 ties, 3 losses, +0.208/12, approximate 95% t interval [-0.070,+0.486] tasks across seeds, not independent theorem-family uncertainty. Test attempts 25→14.667; 14.875→14.667 vs rotation. Policy-selection CPU timing per learner ~0.417ms for coverage vs ~0.002ms rotation (tiny run, noisy); cached checker times are not execution costs. Probe first-choice retention change Nat/Int/Bool +0.667/+0.583/+0.542, equal rotation. Bool probe loss utility still worsens by .0321 vs rotation .0237; selection cannot be promoted solely by averages.

**Reproduction.** `node --test kits/math-school/coverage.test.mjs` 4/4 passes, including original teacher regression, unchanged weights, coverage and malformed evidence rejection. `AXIOM_LEAN_BIN=/path/to/pinned/lean node kits/math-school/evaluate-coverage.mjs --live` verified both exact evidence hashes and all native labels. Actual Linux cloud CPU, owner Mac offline; no installation, GPU, spending, or user-data changes. Tested artifact revision 5b68efe91c5a9f34b033414ac4b58eabe7282e99; code revision 1a38137346e87893707e8eb3afd67bffd3b5d79d; results models/math-school-v1/coverage-readout.json.

**Decision.** Retain fixed rotation as the fair stronger measured curriculum baseline, coverage policy as experimental. No promotion, no clone, no physics advancement. Fresh exam now used once and retired to diagnostic evidence. Next build a larger genuinely audited curriculum with diverse difficulty and theorem-family split, train the single teacher on measured multi-lesson skill gains and forgetting rather than next-state means, and compare under equal student and teacher cost accounting on another untouched exam. Do not optimize this test bank again. Maintain fixed coverage/retention gates and one immutable baseline.
