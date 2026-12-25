# Actual Wilson Doob row disintegration and gauge-invariant escape criteria

**Author: Uncle Ted.**

Native conditional deductions on the source archive's genuine `Cells.projected`, `YM.Doob.transition`, `transitionDensity`, `edgeDensity`, `plaquetteTrace`, and link-gauge transformations. This develops the physical return-to-good hypothesis in [the verified mixed-cut criterion](../mixed-cuts/README.md), not a general solution of J.18 or Yang–Mills. The calibrated physical family, uniform constants, and continuum reconstruction remain unproved.

## Exact source row formula

Let ν be the source base measure (Haar in the physical Wilson construction), Ω the normalized positive ground amplitude, k the normalized source transfer kernel, π the original Doob stationary law `law ν Ω`, and K the source Markov kernel. For the original finite measurable cells C and a selected subset G let U_G=union of their configurations. The actual projected matrix obeys, **exactly**:

```
mass_i ⋅ Σ_{j∈G} P_ij = (π ⊗ K)(cell_i × U_G)
Σ_{j∈G} P_ij = (∫_{cell_i} K(x,U_G)dπ(x))/mass_i
```

These real-valued statements are proved with the reference's `union_flow` and `Measure.compProd_apply_prod`; C.mass_pos ensures nonzero mass. The equivalent exact density formula replaces π⊗K by the source `(ν.prod ν).withDensity (edgeDensity Ω k)`; nested Doob integrals follow from source `transition_ae` and `law_ac`. In particular, fallback rows are irrelevant π-almost everywhere, not required to satisfy a fabricated physical bound.

The most general directly sufficient bad-cell premise we use is the cell-averaged inequality

```
ε π(cell_i) ≤ ∫_{cell_i} K(x,U_G)dπ(x),   i∉G.
```

Its pointwise-a.e. sufficient version is K(x,U_G)≥ε on the conditional cell. This admits estimates averaged over a rare cell; no minimum cell mass is imposed.

## Exact Doob relative-row cancellation

For source Ω(x)>0, define W_x(D)=∫_D ENNReal.ofReal(Ω(y) k(x,y))dν(y). Then the original row integral over D equals `ENNReal.ofReal (1/Ω(x)) * W_x(D)`. Where the actual row has mass one, W_x(U_G)≥εW_x(univ) implies K(x,U_G)≥ε and hence the actual projected escape bound. The native theorem cancels **source Ω(x) only**. Destination Ω(y) still weights the transition. It cannot be removed by a scalar normalization claim, generic strict positivity, or local Gibbs finite-energy bounds on bare links alone.

An additional analytic route to the remaining open estimate, **not yet native-formalized or physically verified**: if the raw normalized conditional probability r_x has density k(x,y)/∫k(x,z)dν(z) (true nonnegative kernel, finite nonzero row), then
K(x,B)=E_{r_x}[Ω·1_B]/E_{r_x}[Ω].
Cauchy–Schwarz bounds this by sqrt(r_x(B)·M_x), M_x=E_{r_x}[Ω²]/E_{r_x}[Ω]² when moments are finite and denominator positive. A uniform *row-relative* ground-state second-moment M_x≤M and raw conditional tail r_x(B)≤p with Mp<1 would therefore give ε≥1−sqrt(Mp) without requiring a volume-uniform pointwise lower bound on Ω. Both physical estimates are unproved. Global second moment in unconditioned π is not a substitute.

## Gauge-invariant defect density instead of an all-good core

Native proof defines a genuine Wilson low-trace fraction as number of plaquettes with source `plaquetteTrace` below cut, divided by number of plaquettes. The source `closed_loop_gauge` and `character_conjugate` imply its exact gauge invariance. Consequently a pure gauge transformation cannot leave a bad region defined by this gauge-invariant defect threshold.

In the original projected cells, any nonnegative defect descriptor d_i with G={i : d_i≤s}, s>0, gives:

- If Σ π_i d_i≤r, then π(G)≥1−r/s.
- If the actual projected row satisfies Σ_j P_ij d_j≤u, then Σ_{j∈G}P_ij≥1−u/s. For u<s the conditional return constant is positive.

These are exact finite weighted Markov inequalities, not proof that low-trace defects are uniformly rare or decay under the physical transfer. A physical application must choose a genuine gauge-invariant defect threshold and a compatible partition/cell descriptor; must establish the actual stationary and conditional expectations and the controlled-region J.18 local/bridge estimate. The all-good event is not the proposed core: very large volumes can contain defects even when their expected fraction is low. Other team analysis identifies the bare finite-energy bound (constants degrade as β grows and/or volume grows), so a scale-independent action/influence or row-weighted estimate remains essential.

## Native dependency ledger

15 separate named declarations, all printed axiom dependencies audited:
- cellUnion_measurable, projected_row_mass, projected_row_disintegration;
- projected_escape_of_integrated_bound, projected_escape_of_ae_bound;
- doob_weighted_row_identity, doob_escape_of_relative_weighted_row;
- projected_doob_edge_ratio, projected_doob_disintegration, projected_doob_escape_of_relative_rows;
- defect_threshold_mass, stationary_good_mass_of_defect, projected_escape_of_defect;
- lowTraceFraction_gauge_invariant, gauge_does_not_escape_bad_fraction.

Final actual Lean 4.37.0-rc2 (M1 iMac) exit 0; 15/15 depend only on propext, Classical.choice, Quot.sound. No warnings, errors, sorryAx or custom axioms. Initial drafts rejected and corrected. Lean SHA256 43e5fb69f51df0600d3868b7888d3f9fb7629aeef7697f2da9b193d17a39f4f3. Audit SHA256 1767cc9dbfe824feaaa709b581809108ca007ce41e1a12074d4afe5f9fd46bb0.

Uses the same archived reference release and native reconstructed dependency objects documented in [mixed-cuts](../mixed-cuts/README.md) and [reference-replay](../reference-replay/). Additional PlaquetteAction.lean native source SHA256 b77042160a872b96751686904e0c6e7c11f95e9f005f88fdc14d3a79e10b25fc exactly matches corresponding archive file. No external source copied into Axiom; no changed original checkpoint; no new learned-model training claimed by this Lean proof.

## Physical next gates

1. Supply actual all-scale Wilson partition and calibrated physical transfer kernel, and a gauge-invariant defect threshold whose low sector is genuinely controlled. A small Haar cap or arbitrary defect count is not enough.
2. Prove regulator- and volume-uniform π-expected defect bound r with r/s<1/2, and actual bad-cell conditional projected expectation u<s; alternatively prove the cell-averaged Doob relative weight lower bound or the raw-row/ground-tilt moment route above.
3. Prove controlled restricted flow h>0 using the same projected stationary kernel; independent local overlap/reference comparison may help but requires a uniform, stationary and restricted-domain comparison.
4. Insert verified physical witnesses into the previously native-certified uniform mixed-cut assembly. H.33 eliminated-sector coercivity, J.19 within-cell/bridge bounds, and continuum reconstruction remain independent open gates.

Do not report a physical Yang–Mills gap unless these actual estimates and subsequent reconstruction gates are established.
