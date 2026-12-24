# Axiom: single-JEPA training plan

Project direction: Uncle Ted. Version 0.1 (design, not completed training).

## Goal
One JEPA models how agents learn, predicts the next learner state after a lesson, then selects the most useful next exercise. Train the teacher continuously; teacher trains agent cohorts. Fresh initialized model and learner weights, no pretrained model for the Lean-only foundation.

## Curriculum
1. Lean core and Mathlib: arithmetic, algebra, logic, proofs, geometry, probability, calculus; use pinned, actual compiled declarations; audit allowed transitive axioms, exact statements, dependencies, no sorryAx/custom unapproved axioms. Synthetic stress separately labeled.
2. Physics/mechanics: introductory dynamics, conservation, units, model assumptions, numerical reference and uncertainty; authorized demonstrations and lawful, separately curated educational material.
3. Business: accounting identities, resource allocation, unit economics, operational tradeoffs using non-sensitive examples; separate facts from forecasts.
4. Driving theory: road-rule study and general risk awareness; jurisdiction/source versions, virtual/synthetic tasks only; no live vehicle control.
5. Engineering: ordinary civilian design concepts, unit consistency, reliability, reproducibility, human professional approval; avoid weapon-specific or unsafe applications.
6. Languages: grammar, vocabulary, translation accuracy, multilingual ambiguity; licensed texts or permissioned materials; benchmark with held-out examples.
7. Comparative religion: descriptive and respectful history, beliefs and primary sources; distinguish theological claims, interpretations, and historical evidence, no ranking or universal truth certificate.
8. Cosmology: mathematical models, observation-vs-theory, uncertainty, citations, and bounded numerical comparisons; express mathematical assumptions in Lean, not claims that a theorem proves an empirical theory.
9. Proposed specialist studies: jazz theory/audio analysis and ballet movement/balance; licensed or user-authorized media only, no direct music composition or unauthorized protected audio use.

Preserve Lean-only base corpus. Broader JEPA teaching knowledge is an explicitly separate, versioned curriculum; no indiscriminate ingest of YouTube or other web data. Authorized image/video lessons allow observations and feature extraction, not proof of facts or arbitrary media reproduction.

## Axiom Academy — mastery-based teacher factory (owner direction Dec 24)
The primary optimization target is the single JEPA teacher, not uncontrolled changes to agent code or customer models. Keep agents' initial state and budget fixed when comparing teacher versions. Train, measure and version the JEPA; it chooses exercises and teaches agent cohorts from a shared from-scratch mathematical foundation. Axiom research candidates must not be promoted merely because they finish a cycle. External licensed model outputs may be studied as teaching-method hypotheses or proposed exercises only after specific authorization and independent checking; they are not imported weights or unverified training material for the strict Lean/Mathlib agent foundation.

| School | Learning objective | Graduation evidence |
|---|---|---|
| Elementary | Core arithmetic, definitions and exact symbolic structure | Verified basic proofs, low error on new instances |
| Middle | Logic, equalities, algebra, proof dependencies | Premise selection and composition on fresh families |
| High school | Tactic selection, construction and repair | Exact requested statement compiled with allowed axioms; no sorryAx |
| College | Advanced Mathlib, multi-step reasoning and dependency graphs | Family-separated unseen problems and retention of earlier skills |
| Master's | Defined specialty with identified prerequisites | Independently scored task performance, cost and rollback |
| Doctorate | Difficult research problems and proof bottlenecks | Independent scientific and formal verification, known limitations, no claims of qualification based on time alone |

Use the half-hour clock for lessons and 90-minute cohort review cycles. One actual JEPA remains default, with instructor roles for each school (multi-teacher variants only controlled experiments); no promise of automatic graduation. A student moves on only after passing a fixed independent mastery threshold, can receive review if forgetting is measured, and has bounded attempts/compute. Record the exact state, data version, learner weights and teacher checkpoint in every handoff. Optimize time and CPU/compile cost to verified mastery, with retention and false-success risk constraints. Compare days 1/7/14/30, fresh theorem-family splits, equal compute, and controlled rule baselines. Distribute only individually qualified, versioned kits; keep local specialist/customer data separate from global training and never allow autonomous rewriting of safeguards. First demonstrate on the narrow Lean tactic kit; commercial grade and broad curriculum remain unproven.

## Build order
| Gate | Work | Acceptance |
|---|---|---|
| 0 | Reproduce the source-only neural retrieval baseline on pinned Lean/Mathlib | Deterministic run, existing tests, exact hashes |
| 1 | Kernel-backed lesson extractor | Actual proof terms, resolved dependencies, axiom audit, no placeholders; family-disjoint dev/test |
| 2 | Trial episodes | Agents attempt exact statements. Record before state, selected exercise, budget, result, diagnostics, after state. Only verified outcomes become positive labels; independent audit. |
| 3 | Train one JEPA | Context encoder E(s), action/exercise embedding A(a), predictor P(E(s), A(a)), slowly updated target encoder E_target(s_next). Minimize latent prediction error plus noncollapse monitoring on train transitions. Start small CPU model, seeded random weights and fixed budget. Track target variance and holdout predictive error; no production promotion from mere low loss. |
| 4 | Curriculum policy | Rank permitted exercises by predicted skill improvement per cost, use spaced replay, prerequisite coverage and exploration. Compare random, fixed and simple frontier policies before claiming learned advantage. No uncontrolled self-modification. |
| 5 | Qualification | Same held-out theorem families, learner starting versions, attempts and compute budget; actual Lean exact-statement proof success, calibration, time/cost, regressions. Independent fresh test after tuning; holdout not used to choose lessons or repeatedly optimize. |
| 6 | Broader domains | Only after baseline gates: add isolated permitted lessons, source/rights manifests, empirical reference tests, domain-specific correctness assessment; no unsupported claims. |
| 7 | Release | Immutable model/version manifest, source+dataset hashes, benchmark, permissions, local resource cap, rollback; audited approval. |

## Every 30 minutes, 24/7
Read latest handoff, select exactly one controlled intervention to improve teacher (objective, lesson choice, representation, optimizer, training size or architecture; do not alter safeguards). Record baseline and candidate, exact code revision, train/dev/holdout counts, seeds, runtime/compute, passed/failed tests, predictive and proof metrics. Reject regression; retain incumbent, even when no improvement. Publish paper-style readout in handoffs/ and tested non-force commit to main; verify pushed SHA. Keep private, no paid or live hardware actions. Every Central day rewrite prioritized queue from actual results. Never invent completion or call a simulation proof. Single JEPA, no extra trainer JEPAs.

## First measured result
See handoffs/0001.md. The first model is a fresh-weight neural ranker, not JEPA. Next advance is verified transitions and then training the predictive teacher itself.
