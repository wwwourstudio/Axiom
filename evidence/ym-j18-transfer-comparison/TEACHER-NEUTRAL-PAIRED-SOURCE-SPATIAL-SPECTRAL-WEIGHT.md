# Paired neutral response: exact finite-cylinder low-frequency criterion

Author: Uncle Ted.

Actual problem-only teacher decision: [v9, 85eb8307](https://github.com/wwwourstudio/Axiom/blob/85eb8307ee9b9005e07edea094861508ca60c7f9/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v9/teacher-neutral-response-problem-decision.json). Independent worker choice: spatial reflection-positive transfer spectral measure, **without** vacuum dominance or a presumed physical gap. This note proves a localized spectral-weight reduction, not the weak-coupling localization estimate itself.

## 1. Exact pure-link source and observable

Work first on finite periodic four-dimensional Wilson SU(2) lattices with Haar reference and weight proportional to exp(β sum normalized real plaquette traces). The unpinned exterior ν is the exact marginal of this law after integrating selected links; pass to the finite-spatial-volume stationary temporal law by limits of bounded local tests. At a pure exterior link i, the actual conditional distribution, also in ν, is proportional to exp(β H_i·q_i) on unit S³; H_i is the sum of its six unit staples, all exterior, and the chosen plaquette trace A_i=q_i·a_i for unit staple a_i. No integrated normalizer involves q_i. Put Z(b)=∫exp(b·q)dHaar(q). The actual paired mark is

    M_i(h) = Z(β H_i+h a_i) Z(β H_i−h a_i)/Z(β H_i)^2.

This is a continuous bounded gauge-invariant function of a fixed fine one-star exterior stencil, not a function of q_i. It is unchanged by reversing the plaquette orientation (real SU(2) trace) or interchanging h and −h. It has 1≤M_i(h)≤exp(2r) for |h|≤r by Cauchy–Schwarz and |A_i|≤1. The same local stencil formula defines a mark of the *unintegrated* Wilson law everywhere; its distribution at the pure exterior link matches ν exactly. No fixed pins and no exterior tilt are introduced.

With c_ij=Cov(M_i(h),M_j(k)) and a=E M_i E M_j, the exact paired response in v9 is R=log(1+c_ij/a). The ratio E(M_i M_j)/a lies in [e^(−4r),e^(4r)]. By the mean value theorem

    e^(−8r)|c_ij| ≤ |R| ≤ e^(4r)|c_ij|.                 (1)

The slightly loose constants suffice. Thus a distant covariance criterion for these precise neutral marks transfers with constants independent of cutoff, volume and source parameters. We work before Taylor extraction of Q_i.

## 2. Spatial transfer on a finite cylinder, not a vacuum state

Choose any of the three spatial lattice axes as a transfer direction. Let n be its periodic fine circumference, and hold all remaining cross-section sizes finite initially (including the original temporal direction). The pure Wilson transfer operator T on the gauge-invariant slice Hilbert space is a positive self-adjoint compact operator; in temporal gauge its kinetic convolution is a tensor product of the central kernel exp(β Re tr(x y^−1)/2), compressed by gauge averaging, with positive multiplication by half the within-slice weight on each side. The normalized trace is the actual periodic partition: longitudinal links implement the gauge projection. Positivity follows from the nonnegative character coefficients of the central kernel: its power expansion is in tensor powers of the fundamental character, each decomposing with nonnegative multiplicities. For β>0 every irreducible spin occurs; the kinetic operator is injective on the physical sector. Continuous integral kernels make T Hilbert-Schmidt at fixed finite cross-section, so powers ≥2 are trace-class. None of these constants are asserted uniform. Scale T by its largest eigenvalue, without changing normalized expectations. Write its positive eigenvalues t_l≤1 (with multiplicities), E_l=−log t_l. These are dimensionless transfer energies along the chosen spatial axis, not physical-time gap bounds.

Any bounded local gauge-invariant mark F with support in a fixed-width slab of w fine transfer steps has an insertion kernel O_F obtained by integrating the *same* Wilson weights in that slab, with F inserted; boundary within-slice weights are split exactly as in T. In temporal gauge, longitudinal link dependence is retained through the gauge integral, not discarded. For real F it has |O_F(x,y)|≤||F||∞ T^w(x,y) in the gauge-invariant representation. Reflection of the entire marked slab interchanges boundary arguments, hence O_{reflection F}=O_F^*. Take w≥2 large enough to include every mark's complete fine stencil and unused boundary padding; different shapes can use the same w. Center by F=M_i(h)−E M_i(h), with expectation on the full periodic torus (not a ground state expectation); then O_F=O_M−(E M_i)T^w. Translation along an axis preserves the centered expectation. Transverse translations are unitary on the slice and commute with T; reflection in the transfer axis preserves the pure Wilson measure.

For two nonoverlapping slabs, let d be the count of fine transfer steps of one unmarked gap and M=n−2w, so the other gap is M−d. For d,M−d≥2 their covariance is exactly

    C(F,G;d)=Z_n^−1 Tr(O_F T^d O_G T^(M−d)),  Z_n=Tr(T^n).     (2)

This follows by concatenating the original Wilson slab integrals. Reflection-paired covariance

    B_F(d)=Z_n^−1 Tr(O_F T^d O_F^* T^(M−d)) ≥0             (3)

is an actual covariance with a reflected, translated copy on the opposite slab. Cauchy–Schwarz both in the eigenbasis and in the probability space gives

    |C(F,G;d)|≤sqrt(B_F(d) B_{G^*}(d)),
    0≤B_F(d)≤Var(F).

Here G^* denotes reflected G, and B_{G^*}(d)=B_G(M−d). Transverse translation of G does not change its B. All bounds concern actual pure Wilson local marks; no use of conditional coarse transfers or artificial iteration. The reflected copies need not lie at pure exterior links for these sufficient tests: the same local formula is defined in the full unpinned Wilson law. For necessity restricted to ν they must also be admissible pure marks.

## 3. Positive finite-periodic low-frequency measure

For fixed center F and n, diagonalize T, and write f_{lm}=<l|O_F|m>. Sum over all ordered pairs with t_l,t_m>0. Let τ be a fixed positive base gap (e.g. τ=2), with M≥2τ. Let L be the fine/coarse spacing ratio, at least one. Define the actual finite positive measure

    μ_F = Z_n^−1 Σ_{l,m} |f_lm|² max(t_l,t_m)^M
                     exp(−τ |E_l−E_m|) δ_{L |E_l−E_m|}.

Then for τ≤d≤M−τ,

    B_F(d)+B_F(M−d)
      =∫[exp(−(d−τ)u/L)+exp(−(M−d−τ)u/L)] μ_F(du).       (4)

Indeed the two original eigenbasis weights are t_l^(M−d)t_m^d and t_l^d t_m^(M−d); factor out max(t_l,t_m)^M. The identity stays exact for degenerate energies and diagonal terms, which contribute u=0. No term is replaced by a vacuum contribution. The sums converge by (3), and μ_F([0,∞))≤B_F(τ)+B_F(M−τ)≤2Var(F). In particular no cross-section-dependent bound on ||O_F|| or count of states is used. If one retains a null space of a gauge projector, terms containing zero eigenvalues are absent from (2) for the strictly positive gaps used here; equivalently work on the physical sector.

Put x=(min(d,M−d)−τ)/L≥0. It follows directly that

    ∫e^(−xu) μ_F(du) ≤ B_F(d)+B_F(M−d)
                     ≤ 2∫e^(−xu) μ_F(du).               (5)

Thus the exact spatial decay problem is low **energy-difference** weight of this specific neutral mark at finite circumference. The frequencies are not just excitation energies above the vacuum. This difference is essential: normalization is a periodic trace in the spatial direction while the original temporal direction has stationary limit. Taking the latter limit does not justify taking a spatial-direction ground-state trace.

## 4. A sufficient frequency-ball estimate, and sharp finite horizon

Fix s0>3 as in v9. Put H=(M/2−τ)/L, allowing the nearest integer gap when M is odd. It suffices to prove, uniformly for finite temporal cross-section size, all β,L, all admissible geometries with H≥1, all source h in [−r,r], each spatial axis and the finitely many local oriented pure-mark shapes,

    μ_F([0,u]) ≤ C A_L (u+1/(1+H))^s0       (0≤u≤1),
    μ_F([0,∞))≤C A_L.                                      (6)

For H<1 no far-field bound is required, only the direct near-field estimate. Let 0≤x≤H. The Laplace transform in (5) is bounded by C' A_L (1+x)^−s0: for x≤1 use the total bound; for x>1, integration by parts gives x∫_0^∞ e^(−xu)μ_F([0,u])du (including atoms at 0). On u≤1, use (u+1/(1+H))^s0≤C_s(u^s0+(1+H)^−s0), integrate directly; the tail u>1 is at most C A_L e^−x. Since x≤H, the finite-horizon floor is no worse than (1+x)^−s0. Constants depend only on the fixed exponent. For any pair of local marks whose periodic coarse separation is D, some spatial axis has cyclic fine separation ≥c L D−C; hence the two slab gaps have min(d,M−d)≥c L D−C' (fixed stencil widths). CS in (2)–(3), (5)–(6), and (1) prove

    |R_ij(h,k)|≤C'' A_L (1+D)^−s0.

All constants above are independent of transverse volume and original temporal size. Uniform finite-volume bounds pass to the actual stationary temporal law by local expectation convergence, without asserting the limiting transverse Hilbert space has discrete spectrum. This is enough for the required v9 real-source extrapolation *if* A_L obeys its stated tolerance after multiplying by fixed constants. It is not the CT hierarchy or the physical-time mass gap.

Conversely, a bound for the reflected self-pairs at the accessible spatial separations forces (6), up to constant changes and the finite horizon. For 0≤u≤1 and H≥1 choose x on the allowed L^−1 gap grid in [0,H] within bounded distance of min(H,1/u) (take H for u=0). Then e^−xu≥e^−1. By (5), μ_F([0,u])≤e(B_F(d)+B_F(M−d)), where the two terms are actual reflected-pair covariances and their separation is comparable to 1+x. Consequently the localization inequality forces C A_L(u+1/(1+H))^s0. The total bound follows at τ from the exact near-field bound when A_L dominates that bound; all finite geometry constants may be handled by enlarging A_L. This converse applies to unrestricted full-Wilson formula marks, or whenever those reflected copies are admitted by the exterior pure-link geometry. It is not an asserted necessity from an arbitrary asymmetric trimmed subset.

At increasing spatial circumference, (6) forces the true diagonal/degenerate frequency contribution to vanish at least as H^−s0 at fixed cutoff, and bounds the near-diagonal weight. In an infinite-spatial-volume ground-state representation, frequency positivity would permit a simpler vacuum spectral measure, but no such representation has been invoked here.

## 5. What is and is not established

The direct variance estimate (including previous no-log near-field control, whenever available) supplies the total measure in (6), not its small-frequency distribution. Even an arbitrarily small total mass c_L can be entirely at u=0 in a positive abstract measure; its Laplace transform then equals c_L at every separation. This is a logical obstruction to inferring summability from near-field magnitude and positivity, **not** a counterexample to actual Wilson decay. A size-independent physical mass-gap assumption would be circular and would also fail to address finite periodic energy differences without thermal control.

The new exact requirement is an observable-specific bound on low-frequency Hilbert-Schmidt matrix-element weight of the *neutral paired-source stencil*, with the finite-circumference floor shown explicitly. It is potentially weaker than a spectral gap and handles arbitrary transverse size, gauge quotient, non-vacuum trace, and orientation. It gives a concrete diagnostic for any proposed spatial RG or marked-source method: verify (6), or a direct equivalent localization on these reflected pairs, with A_L tolerable under the v9 extrapolation. No such required weak-coupling estimate is presently proved here. No mass-gap or continuum claim.
