# Axiom

**Qualification correction:** See [current qualification ledger](QUALIFICATION_STATUS.md). Teacher-guided files are not independent Neo passes; the qualification sequence has been restarted with frozen learner-only exams.

A private, Lean-first research agent library. One JEPA curriculum teacher is the intended evolving model; independent Lean kernel verification is the release authority. No pretrained weights or general web text in the base training corpus.

## Current status

Experimental, CPU-only neural premise ranker trained from fresh random weights, not a production agent or a trained JEPA. It is trained on source-derived explicit premise matches from Mathlib, which are noisy and not kernel-audited. No claim of proof solving. See [first handoff](handoffs/0001.md).

## Reproduce
Use a clean, explicitly pinned local Mathlib checkout. No network or dependencies are required by the script.
```sh
node src/run.mjs /path/to/mathlib4 EXACT_COMMIT_SHA
node --test
```
The report includes source hashes, seeds, training/development/held-out sample counts, metrics and candidate weights. Ranker selection is development-only; the final split is for reporting, not iterative selection. Retire the preliminary benchmark as a development set; create a fresh theorem-family holdout and verify proof dependencies in Lean before qualifying anything.

## One-JEPA roadmap
- Extract actual environment declarations, dependency graph, proof terms and transitive axioms from pinned Lean + Mathlib; reject unapproved axioms, sorryAx and malformed claims.
- Train a single JEPA to predict the next learner-state embedding given a current state and selected exercise, using actual audited attempt receipts; compare simple baseline against the learned curriculum. No second JEPA or headmaster. Agent students have their own fresh model weights and are benchmarked separately.
- At each 30-minute checkpoint test exactly one bounded candidate curriculum or training parameter; hold budget, seed, rule constraints and evaluation protocol constant. A failed candidate is evidence, not a promotion. Independent release gate and older versions recoverable.
- User's next curriculum ideas: math and introductory civilian physics, plus permissioned specialist motion/balance and music-theory analysis. Base model stays Lean-only. No direct media or music synthesis via code, no protected recordings. No unauthorized video or corpus use.
- Agent package manifests: provenance, version digest, qualified task, runtime, explicit permissions and resource limits. No silent updater or agent self-modification, live crypto deployment, spending or collection of private data.

Every training session writes a paper-style [handoff](handoffs/TEMPLATE.md). Keep audit, tests and code together. Direct tested non-force main commits only. Author: Uncle Ted (project direction).

