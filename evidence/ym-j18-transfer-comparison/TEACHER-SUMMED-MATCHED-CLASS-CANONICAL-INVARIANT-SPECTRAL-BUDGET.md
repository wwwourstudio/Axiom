# JEPA v60 — actual canonical matched-class invariant floor and compressed spectral budget

Author: Uncle Ted.

Independent attack on [actual frozen v60 choice](https://github.com/wwwourstudio/Axiom/commit/4f3926823ac218dc4953dca8243a2dd9ee7d5fb3). The audited outgoing coverage at [adea2d11](https://github.com/wwwourstudio/Axiom/commit/adea2d11ef20ab160061bda13f621225435e75de) provides K≤684 actual matched classes and D≥εβ T_R/K. There is a source-specific obstruction to trying to prove the remaining source comparison by repeated **raw matched-class refresh convergence to the farther exterior predictor**: all these refreshes leave the canonical source itself fixed, and its old predictor retains an exact orthogonal residual above the farther predictor. In addition, the actual compressed matched-class dissipation spectral measure obeys a stronger reciprocal-moment bound. This is a constraint on the selected quantitative route, not a physical source nondecay result and not an actual lower on T_R.

## 1. True outgoing classes and actual canonical residuals

Use original stationary unpinned Wilson μ, true v29 outgoing-origin nested bases C_R,C_R' with one-halo enlargement, their B_old,B actual complete raw exteriors on all original times. Exact centered local canonical source F=F_i has source stencil disjoint from every chosen matched class variable, including every private interior link. f=P_Bold F, g=P_B f=P_B F, J=||g||². Let

    r=f−g, u=F−f, D=||r||², A_old=||u||².

Here r and u are orthogonal by the actual nested projections, and both are orthogonal g. K nonempty actual classes, each with raw full complement y_c containing B and all F stencil coordinates. Set Q_c=P_(y_c), actual pair-complement conditional expectation (refresh all selected pair variables), so T_R=Σ||f−Q_c f||²=Σ||r−Q_c r||². This uses the same T_R as v60, unlike a q-only update with private w retained. Both F and g lie in every Q_c range. Nothing about cross-class independence; all operators on original μ. The case empty shell or D=0 is vacuous.

## 2. Exact invariant canonical residual under the whole raw matched-class dynamics

Let Z be the full raw complement of the union of all matched pair variables in all chosen classes, and h=P_Z f. Both B and canonical source F are Z-measurable: no pair touches B by outgoing one-halo construction or F by source separation. For every c, Z⊂y_c, so P_Z Q_c=Q_c P_Z=P_Z. Consequently any finite composition of these raw matched-class refresh projections, in any order, or arbitrary convex mixtures thereof, preserves the actual h-g component of r. This does not require convergence or an assertion equality of the fixed space and L²(Z).

The actual canonical source projection identity gives

    ⟨F−g,h−g⟩ = ⟨F−g,f−g⟩ = D,

since F−g is Z-measurable and F−g=r+u with u⊥r. By Cauchy,

    **||h−g||² ≥ D²/(D+A_old)**                               (1)

when D+A_old>0 (take zero when both vanish). In addition, P_B h=g, so ||h||²=J+||h−g||². Thus for every finite sweep product Π=Q_(c_n)…Q_(c_1),

    ||Π f−g||² ≥ ||P_Z(Π f−g)||² = ||h−g||² ≥ D²/(D+A_old).

Even an infinite sequence/limit of such raw local refreshes cannot converge to g in L² when D>0. In particular simply proving fast convergence of this raw collective matched-class chain does **not** establish convergence to the new exterior predictor. Its full raw fixed complement includes the actual local source, not just the new exterior. Equality/positivity of the surviving actual J at physical radius is not asserted. The floor concerns r, not a fixed positive fraction of J; it may be as small as D²/A_old. It is compatible with physical decay and does not obstruct proving T_R≥κJ separately.

Pythagoras also yields exact paid bound on maximum removable source variance by these raw updates:

    ||f−h||² = D−||h−g||² ≤ D A_old/(D+A_old).

This extends the prior two-residual score projection principle to the actual invariant complement of the entire multicolor matched update, not a separate lower gain. If one uses q-only conditional projections P_(y_c,W_c) instead, they also fix Z and the same residual conclusion holds. The result does **not** apply without reanalysis to cycles that refresh the entire source-support interior or project back onto B_old between refreshes.

## 3. Actual old-exterior compressed dissipation and reciprocal spectral restriction

To distinguish that last possibility, define the average actual dissipation M=I−(1/K)Σ Q_c. It is self-adjoint positive contraction on original L²(μ), fixes neither generic F nor generic f with a nonzero eigenvalue; specifically MF=Mg=0 because the canonical F and g are invariant. Let P=P_Bold and A=P M P restricted to the old-exterior subspace. A is a positive self-adjoint contraction (auxiliary compressed conditional operator, not a physical transfer operator). Let C=P M(I−P) be its off-block part. Since M²≤M in quadratic form,

    C C* = P M² P−A² ≤ A−A².

The actual canonical F−g=r+u is in ker M, with P r=r, P u=0, so

    A r=−C u.

For any old-exterior v, the true Hilbert-space Cauchy gives

    |⟨v,A r⟩| = |⟨C* v,u⟩|
       ≤ sqrt(A_old) sqrt(⟨v,A(1−A)v⟩).                      (2)

Let ν_r be the spectral measure of A at r, total mass D. For δ>0 choose the bounded resolvent v=(1−A+δ I)^−1 r, legitimate on the original old-exterior L². Then

    L_δ := ∫ λ/(1−λ+δ) dν_r = ⟨v,A r⟩,
    ⟨v,A(1−A)v⟩
       =∫ λ(1−λ)/(1−λ+δ)² dν_r ≤ L_δ.

Equation (2) yields L_δ≤sqrt(A_old L_δ), hence L_δ≤A_old (zero case clear). Monotone convergence as δ↓0 gives the exact stronger canonical restriction

    **ν_r({1})=0,  ∫_[0,1) λ/(1−λ) dν_r(λ) ≤ A_old.**          (3)

This is not a bound on small-loss spectrum λ near zero. It instead limits the actual canonical r weight in very large auxiliary dissipation: for 0<s<1, ν_r([s,1])≤A_old(1−s)/s. There may be an atom at λ=0. The identity is genuinely source-specific because it uses MF=0 and r=P(F−g), not an arbitrary old-shell function.

Since T_R/K=⟨r,A r⟩=∫ λ dν_r, Jensen for convex λ/(1−λ) and D>0 further gives

    **T_R/K ≤ D A_old/(D+A_old).**                            (4)

The scalar bound shares the prior v56 two-residual budget; count it once. The reciprocal spectral restriction (3) is the new stronger necessary profile. For example a proposed actual lower T_R≥κJ requires this true upper to be at least κJ/K, but (3)−(4) do not supply that lower. No assumed generic approximate tensorization, no physical spectral interpretation, no replacing A by a free model or claiming source mass in a chosen band.

## 4. Exact separation of raw and old-exterior compressed routes

The raw fixed-complement residual (1) survives every raw matched refresh because all matched variables avoid F's stencil. A map on old exterior using P Q_c P between refreshes need not preserve h (P may average over part of Z); the precise restriction for its averaged contraction is (3), not (1). Conversely (3) contains no actual gap near zero dissipation for the compressed chain. Proving a quantitative source-specific T_R/J fraction would require genuinely controlling this small-dissipation spectral sector or a different canonical source response. Complete outgoing coordinate coverage and conditional pair channel loss do not themselves give that control. This distinguishes an actual nonconvergence to g for the raw matched-chain proof route from an unproved quantitative relation for the compressed source.

No J/A_h floor, no generic model substituted for actual F_i, no cross-class orthogonality, no conclusion of physical mass-gap failure or physical q>3. The true source-specific source-to-shell relation, cumulative shell rate, matching/cap/hidden/continuum all remain open. No training or Lean merge. Independent audit requested.
