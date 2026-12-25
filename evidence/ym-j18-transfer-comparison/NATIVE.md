# Native Lean checkpoint

Author: Uncle Ted.

Lean 4.37.0-rc2, arm64-apple-darwin24.6.0, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, existing pinned Mathlib and CoarseProjection dependency. The actual source `TwoHopComparison.lean` compiled on the owner's M1 Mac; no errors, no sorryAx, only standard axioms:

- `YMTransfer.finite_mediator_bound`: [propext, Classical.choice, Quot.sound]
- `YMTransfer.r2_energy_bound`: [propext, Classical.choice, Quot.sound]

First theorem proves the full finite summed mediator comparison with explicitly supplied nonnegative path masses and their endpoint/edge marginal identities/inequalities. It does not assume direct reference density domination. Second proves the scalar identity inequality underlying the self-adjoint two-step comparison. The overlap construction satisfying the first theorem's hypotheses is shown by finite algebra in README; a uniform such construction for the actual blocked Wilson transfer remains open.

## Stronger native overlap construction

`OverlapConstruction.lean` compiled successfully after building `TwoHopComparison.olean` from the checked source. Both new theorems have exactly [propext, Classical.choice, Quot.sound], no sorryAx:

- `YMTransfer.overlap_mediator_exists`: constructs nonnegative finite two-hop mediators from `min(K x z,K y z)`, using the positive overlap bound on reference-positive edges and stationarity of the reference coupling. Proves exact endpoint marginal and both edge-loading inequalities.
- `YMTransfer.finite_overlap_comparison`: composes that construction with the fully native path inequality; E_R ≤ (4/α) E_K (finite unnormalized energy sums equally scaled).

The remaining explicit physical assumption is a uniform common row-overlap on the actual matching-scale Wilson compression and the corresponding full conditional stationary reference law. These native algebra results close the finite mediation step, not the model-specific Wilson comparison or mass gap.
