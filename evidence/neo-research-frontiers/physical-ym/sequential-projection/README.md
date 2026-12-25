# Sequential projection and actual reflected local-observable cut subgate

Author: Uncle Ted.

11 exact new native declarations on original archived projected conductance, reversible cell weights and actual inside-cell flow. Final Lean 4.37.0-rc2 M1 process exit 0, all 11 standard axiom dependencies only [propext, Classical.choice, Quot.sound]; zero errors, warnings, sorryAx or custom axioms. Source SHA256 7260bd8f2facb9b11adb6d034e37857ea8c1556b0d756f5ac7a6247656c6bc07; audit SHA256 97a2500a79866b92849345431851cc9128ebdfaffa1e9d412e4a0a93cf0620f5. Existing native CoarseProjection dependency, no external copied source. These are conditional mathematical deductions, not a proof of physical Yang–Mills.

## Branch A: all-cut via actual sequential factorization, no independence

Suppose actual projected row P_ij and true stationary cell mass π_j factor exactly into conditional probabilities p_ij,r and q_j,r along the same ordered output history r. Different regulators may have different numbers of blocks. Require p_ij,r≥(1−η_r)q_j,r for every admissible source label, output label and conditional prefix, with 0≤η_r≤1/2, same aggregate loss Σ_rη_r≤L. Exact conditionals must be justified; the theorem accepts their explicit factorization equalities, not independence.

Native scalar proof: exp(-2η)≤1−η by exp(2η)≥1+2η and multiplication with 1−η. Then product retention≥exp(-2L) and actual P_ij≥exp(-2L)π_j. Native uniform_projected_sequential_conductance yields the source original all-cut condition at common c=exp(-2L)/2. No assumption that this budget holds for actual Wilson prefixes.

Reason for needing full conditional prefixes: [parity counterexample](../measured-bridge/projection-branch.md) has perfect local marginals for any fixed r<n but global conductance ε/2→0. Even rapidly improving fixed local-loop raw bounds cannot justify an arbitrary increasing-volume product. The actual all-prefix joint loss estimate is a new independent physical target.

## Branch B: within fixed reflected cell, additional local loop observations

For joint finite *local-observable* labels, let w_j be normalized reference weights and suppose the actual projected matrix P_ij≥a w_j for all i,j. The reference can be joint; no product independence assumed. Use original reversible stationary law. For a fixed positive-reference-mass bin S, exact stay lower bound is P_i(S)≥a w(S). Native stationarity gives π(U)≥a w(U) and, from complement, π(U)≤a w(U)+1−a.

For each cut A⊆S with π(A)≤π(S)/2, true inside-cell complement mass π(S∖A)≥π(S)/2≥a w(S)/2. Therefore a w(S∖A)≥a w(S)/2−(1−a). If 1−a≤a w(S)/4, original inside-cell cut flow ≥a w(S)/4·π(A). Native fixed_cell_conditional_cut divides by π(S)>0, giving the exact normalized reflected local-observable conductance bound a w(S)/4, because the diagonal holds of the actual reflected kernel create no cut flow. This is a subgate *inside* a fixed local bin, not a full within-cell Poincaré gap. If fixed finite bin w(S)≥p0>0 and actual a→1, the bound stays positive without minorization across all fine variables/volume.

This criterion directly interfaces with the team's [long-line conditional Haar local-loop estimate](../../../ym-j18-reflected-cell-stay/README.md), provided its actual joint local dependence, geometry, stationary transfer and cutoff scaling conditions hold. Its stronger relative-density upper/lower bound can also control this local observation-subspace reflected gap; neither proves complete high-mode conditional variance.

## Remaining true within-cell gap

Actual reflected kernel structure has already been native-proved [here](../reflected-restriction/README.md), and actual measure bridge [here](../measured-bridge/README.md). The remaining A3 physical estimate is one uniform λ_min across the original full conditional cell law and its true reflected kernel. The team's [actual reflected-cell edge-law comparison](../../../ym-j18-transfer-comparison/REFLECTED-CELL-BLOCK-CHANNEL.md) identifies independent requirements: essential-infimum actual stay s0, genuine conditional physical fiber correlation r<1 for bounded L macroblocks, and stationary approximate tensorization C_AT. Under those inputs the team's analytic comparison supplies a lower-bound branch λ_ref≥1−sqrt(1−s0(1−r²)/(L C_AT)); the physical W2/W3 are open.

Rare-cell obstruction matters: even an independent global sampler K(x,·)=π with gap one has reflected gap π(S) in a nontrivial proper cell, so min reflected gap may vanish when cell masses shrink, despite global gap. For a positive self-adjoint true transfer P_b, the parallel local-loop analysis gives the sharper upper obstruction λ_ref≤ess sup_{x∈S}P_b(x,S). Its actual fixed-cutoff and conditional Haar upper estimates imply that sufficiently fine global product-bin cells can have vanishing stay as their reference probabilities shrink. This is not a negative proof about every matching partition or Yang–Mills gap; it warns against a naive global refining partition with a uniformly positive reflected gap. Fixed finite bins, adaptive/overlapping partitions and source comparison forms must be considered.

Another parallel-team [row tilt obstruction](../../../ym-j18-transfer-comparison/ROW-TILT-OBSTRUCTION.md) shows uniform global Ω-tilt second moment can fail even when fixed-time transfer mixes; localized induced-event relative entropy or Hellinger methods may avoid a global exponential volume moment. Actual conditional event control still needs physical proof.

The native projection/conditional-cut declarations are: exp_loss_le_one_sub, product_retention_of_budget, factorized_minorization, projected_conductance_of_minorization, projected_sequential_conductance, uniform_projected_sequential_conductance, stationary_mass_lower_of_joint_minorization, projected_stay_lower_of_joint_minorization, stationary_mass_upper_of_joint_minorization, fixed_cell_projected_escape, fixed_cell_conditional_cut. No claim of a native physical cutoff-specific instance of the hypotheses.
