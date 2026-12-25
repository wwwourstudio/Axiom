# Native Lean checkpoint

Author: Uncle Ted.

Lean 4.37.0-rc2, arm64-apple-darwin24.6.0, commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, existing pinned Mathlib and CoarseProjection dependency. The actual source `TwoHopComparison.lean` compiled on the owner's M1 Mac; no errors, no sorryAx, only standard axioms:

- `YMTransfer.finite_mediator_bound`: [propext, Classical.choice, Quot.sound]
- `YMTransfer.r2_energy_bound`: [propext, Classical.choice, Quot.sound]

First theorem proves the full finite summed mediator comparison with explicitly supplied nonnegative path masses and their endpoint/edge marginal identities/inequalities. It does not assume direct reference density domination. Second proves the scalar identity inequality underlying the self-adjoint two-step comparison. The overlap construction satisfying the first theorem's hypotheses is shown by finite algebra in README; a uniform such construction for the actual blocked Wilson transfer remains open.
