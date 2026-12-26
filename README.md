# The Matrix · Dojo · Neo

> **Naming transition:** The Matrix is the universal coordinator, Dojo is the site-level brain and user interface, and Neo is the internal worker. The existing private GitHub repository/package name `Axiom`, the technical JEPA identifiers, source paths, checkpoint hashes and historical research titles are retained for compatibility. This documentation change does not rename the repository, imports or model artifacts.

A private, Lean-first research platform for **one canonical runtime, verified learning, and cost-aware task coordination**. The aim is to reason from explicit evidence, reuse verified work, and learn the next smallest unresolved obligation rather than repeat an entire task.

> **Research status:** This system is not a general-purpose production AI, a trained universal language or speech model, or a proof of Yang–Mills existence and mass gap. Specialized learned choices and deterministic infrastructure are separately qualified. Native Lean and independent domain checks remain the release authority. See the [qualification correction](QUALIFICATION_STATUS.md) and [verified frontier doctrine](docs/verified-frontier-training.md).

## Architecture and authority

- **The Matrix (universal coordinator):** one shared, versioned coordination and learning layer. It receives permissioned, transferable verified lessons and aggregate resource/health signals; it suggests priorities and resource allocations. It does not remotely dictate or rewrite site Dojos, and it does not receive raw private site data.
- **Dojo (site-level brain):** one isolated logical controller per authorized site/owner (legacy technical identifier: JEPA). It is the only interface that converses with that site's users, proposes work, constructs the dependency graph, reads and combines worker notes, and maintains the owner-scoped verified library. An owner may authorize a scoped request; another site's approval cannot be inferred.
- **Neo:** one canonical Neo inside each site Dojo. Neo instances itself temporarily as work requires; the Dojo coordinates scoped instances on specific ready obligations or distinct approaches. They return typed evidence and failure notes immediately; they do not speak to users or retain a permanent duplicate of the full knowledge library.
- **Independent verifier and permission gate:** verify every claim and actual input/output version, enforce site/owner scope, budgets, allowed operations and approval. A proposal is not execution. A verified local proof may be reusable without promoting model weights. Mandatory gates are not counted as learned model decisions.
- **Thin integrations:** sites use a versioned, approved private connection to the canonical runtime, not separate model copies or hidden external inference fallbacks. Keep manual tools usable when Dojo lacks a qualified capability. No unverified site changes, publishing, payment, biometric or device access, or cross-site private-data sharing. Endpoint integration and production queue qualification are ongoing, not implied by this design.

## Follow the energy: verified dependency frontier

1. Start with a goal and a directed acyclic dependency graph (DAG) of atomic obligations. Name every assumption explicitly; unresolved premises remain open. The site Dojo is intended to construct and revise this graph itself; present learned experiments select typed candidate relations, not unrestricted natural-language graph generation.
2. Read the library first. Reuse an exact verified statement or proof receipt only when its statement, hypotheses, scope, version and checker are compatible. Distinguish duplicate proof content from a genuinely novel proof of an existing statement.
3. Merge shared blockers across failure graphs, deduplicate work and prioritize the prerequisite that unlocks the greatest verified frontier. Solve and verify bottom-up. Independent ready branches may run in parallel; blocked dependent branches wait rather than waste compute.
4. **Ten-second rule:** after ten seconds without meaningful progress, checkpoint the actual diagnostic and current state. Continue useful work when justified; otherwise split the first failing obligation, inherit exact receipt/note IDs and use genuinely different approaches. Stop redundant branches when independent evidence succeeds.
5. Verify independently. For formal math, compile the exact proof with pinned native Lean and audit transitive axioms. Do not accept `sorryAx`, unapproved trusted axioms, silently added hypotheses or teacher-authored answers as independent learner success. For other domains, use explicit independent domain-specific checkers.
6. Neo immediately pushes the verified receipt, source/model/checker versions, hypotheses and relevant failure evidence upward. Site Dojo owns novelty, deduplication, note placement and dependent unlocks. Keep worker caches scoped and small. Preserve important unresolved lessons without keeping all raw conversation, media, credentials or redundant artifacts.
7. Recheck only affected nodes, record receipts and normal versioned changes, and preserve rollback. Review qualification, permissions, retention and health periodically; compare against simple strong rules rather than only weak baselines.
8. Train the first failed atomic skill on 100 distinct independently checked practice examples, then retry the original and an untouched fresh set. If needed, expand to 200 total, then branch by the actual failure rather than blindly raising volume. Preserve earlier qualified checkpoints. Pause or reject regressions and keep heldout answers out of training.

**Energy discipline:** report verified work per unit of measured resources. A model's latent prediction error, toy compute unit, elapsed time, monetary cost, power and physical energy (joules) are different quantities. Do not convert one into another without measurements. Optimize correctness first, then cost at comparable coverage and confidence. No uncontrolled autonomous tool expansion or externally funded work.

## What is actually qualified

| Area | Verified result or observed limit |
| --- | --- |
| Original premise ranker | Fresh random weights, CPU-only exploratory Mathlib source matching, not kernel-audited proof solving. See [first handoff](handoffs/0001.md). |
| Native narrow proof-action learner | Independent divisibility retake accepted 25/25 native Lean proofs; that does not establish general reasoning. See [qualification ledger](QUALIFICATION_STATUS.md). |
| Binder-aware action6/17 specialty | 100 fresh selected native proofs and 3 previously qualified original retakes; 103 native audits. 100 controlled alpha-name tests matched normalized input and decision, compared with 50/100 correct for lexical aliases; those alias tests are numerical, not separately native-compiled proofs. Exact lexical baseline on unrenamed inputs was 100/100. [Isolated qualification](experiments/neo-binder-aware-action6-17/README.md); no shared weight promotion. |
| Structured worker-note selection | Actual pinned numerical teacher selected 100/100 fresh, 72/72 complete contrast and 120/120 aggregation cases (20 checked references retained, 20 supplied-prerequisite requests, 80 irrelevant/duplicate omitted). Five-note pool: one checked fact, two requests, two omissions. A typed adapter records actual selected actions and evidence IDs; no general language or prose decoder, new proof or production storage. Strong exact baseline also perfect. [Reproducible experiment](experiments/jepa-structured-worker-notes/README.md). |
| Dependency and receipt coordination | Synthetic graph relation 106/112 raw, 112/112 after independent relevance guard (80 learned, 32 forced); scheduler fixture 20/20, five redundant attempts avoided. Novelty/receipt routing and ephemeral cache handoff tested in bounded synthetic rehearsals. Strong deterministic baseline is competitive; do not equate typed relation selection with general graph generation, actual durable proof library or real dispatch. [Evidence and limits](docs/verified-frontier-training.md). |
| Compact canonical inference | Pin-preserving research package, typed math/Rust proposals and 8×8 vision estimates; separate heads, not a unified general model. The compact package cannot train. [Build and verify](kits/axiom-core-v1/README.md). |
| Native verifier | Native Lean 4.37.0-rc2 with pinned Mathlib, on Mac and cloud in bounded tests. Selective import rehearsal restored 176 artifacts; missing or mismatched prerequisites still block verification. No claim of arbitrary environments or production continuous service. |
| Bounded queue | Core two-worker synthetic queue fixture elapsed 1.36 s; actual receipt-gated Mac/cloud native rehearsals passed. This is not a persistent production queue or proof of general throughput. Durable recovery, leases, ownership, atomic receipt persistence, cancellation, retries and restart safety remain under implementation/qualification. |
| Stock incremental proof snapshot | One stock incremental comparison: 0.747 s reuse vs 0.992 s rebuild; save cost 2.336 s, snapshot about 25 MB. Saving and loading costs must be included in end-to-end comparisons. No broad speedup or production snapshot integration established. |
| Compact image memory | 25/25 synthetic CPU lossless checks; about 75–82% PNG storage savings on repeated, sparse-edit and scrolling fixtures, nearly zero gain on random data. Actual M1 WebGPU reconstruction: 507,083 pixels across five synthetic fixtures, zero mismatches. Keep an original-file fallback. No live/private site capture, production deployment or image-generation claim. |

## Yang–Mills research: open obligations, not a solved prize

[YangMills.lean](YangMills.lean) is the consolidated conditional research source. Its stock-Mathlib portable qualification recorded 480 active theorem audits with no compile errors or `sorryAx`; the older separately restored reference-enabled 699-theorem version is preserved in history. External-dependent archive material remains inactive where not independently supported. These are conditional results and prerequisite tools, not the full continuum theorem.

[YangMillsDependencies.json](YangMillsDependencies.json) retains the source DAG and its expanded **110-node** physical dependency graph. **24 primary and 7 alternative physical child obligations remain open**; seven ready physical nodes are identified. The separate 52 continuum interfaces include 33 open components; these ledgers overlap and cannot be converted into a meaningful completion percentage. 

The next physical task is exact source binding: H00.04 must establish the actual branch-specific identification of V, W and Q and prove V = W + Q without interchanging distinct source quantities. G14 is an accepted analytic paid-decrement reference in the source graph, not automatic proof of the missing physical binding or of compatible uniform constants. A native negative-control diagnostic for the pinned root's `PhysicalOpenStatements` / `PhysicalOpenProofs` leaves `p.h00_actualAbsorptionBinding ∨ p.g14_actualPaidDecrementIdentification` as its first unsolved constructor goal. The positive conditional interface compiles, while the incomplete constructor is rejected. Its abstract proposition fields are not physical estimates. Neither actual source route is proved by this diagnostic. Actual source-specific proof routes, cutoff-compatible comparison, uniform positive margin and continuum construction remain unresolved. Conditional scalar or spectral lemmas cannot substitute for physical source estimates. The current [v65 frozen teacher decision](evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v65/README.md) retains native 2/6; its scores choose a registered problem, not a physical probability or a proof. No mass-gap solution, physical execution or prize claim.

## Reproduce and audit

Use the exact source revision, pinned compiler, pinned Mathlib, and independently reviewed receipts; never fetch or train on unidentified material. Original source-derived premise ranker (Node and Git, no package install or network required once Mathlib is local):

```sh
node src/run.mjs /path/to/mathlib4 EXACT_COMMIT_SHA
node --test
```

The report includes source hashes, seeds, sample counts, metrics and candidate weights. The exploratory labels are noisy premise matches, not audited Lean proofs. Development selects the candidate; a fresh independent theorem-family final split is for reporting, not repeated tuning.

Reproduce the isolated structured-note experiment (no network):

```sh
node experiments/jepa-structured-worker-notes/run.mjs
```

For the compact original model package, pinned Python/NumPy, native Lean and exact artifact instructions see [core v1](kits/axiom-core-v1/README.md) and [original frozen package](evidence/neo-research-frontiers/jepa-neo-package/README.md). The compact core only accepts typed inference; use the full reviewed curriculum package for learning and native Lean as final checker. Binder-aware numerical replay and exact native qualification commands live in [the specialist README](experiments/neo-binder-aware-action6-17/README.md).

## Research references and implementation direction

- [LEVER: Adaptive Cost-Aware Proof Search Over AND/OR Graphs](https://arxiv.org/abs/2610.11862). The authors report 34% lower benchmark cost with solve rate increasing from 80% to 96% under matched budgets on PutnamBench; the design motivates objective-aware graph selection and Lean-checked correctness, not a measured project result.
- [Optimizing the Cost-Quality Tradeoff of Agentic Theorem Provers in Lean (v4)](https://arxiv.org/abs/2606.04883v4). The authors report 28.2% average benchmark cost reduction against a fixed-step baseline on a PutnamBench subset; motivates using failed trajectories to guide continue-or-redecompose choices.
- [Keep the Proof State Live: Snapshotting for Efficient Tactic Search in Lean 4](https://arxiv.org/abs/2605.25556). The authors report 5.6–50× wall-time improvements on their benchmark with a Lean language-server extension; this project's small stock snapshot rehearsal above is different and not a replication.
- [Verified frontier research references and next work](docs/verified-frontier-training.md).

External papers are attributed reference material, not automatically accepted proofs, training labels, licensed code or measured physical energy. Check premises, licenses and hardware/resource conditions independently.

## Operating record and safeguards

Every qualified research session records exact parent revision, frozen teacher/worker checkpoint, input/output hashes, checker/version, named hypotheses, fixture splits, resource limits, failure and independent retest. Use the [handoff template](handoffs/TEMPLATE.md). Separate practice answers, actual model outputs, deterministic checking/assembly and human/assistant changes. Admit only independently verified, authorized and sanitized learning; raw private site files, user chat, credentials, protected recordings or unapproved training corpora never join the universal library. Retention policies, consent, deduplication, and approval must be enforceable outside the model.

Research directions include formal math and civilian introductory physics, owner-approved typed software/media metadata, and scoped voice/image experiments with independent provenance; do not infer full speech, video, music generation, unrestricted coding or general conversation from narrow tests. No unauthorized recording, corpus use, live crypto deployment, financial dispatch, silent self-modification, or unreviewed update. Keep manual workflows and original data recoverable.

**Repository policy:** normal tested non-force main commits only; checkpoint qualified research artifacts without automatically replacing shared weights. Durable queue, real site connectors and production-grade owner-scoped receipt storage are next implementation gates, not deployed capabilities.

Author: Uncle Ted (project direction).
