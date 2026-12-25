# Teacher v9 neutral pair response: exact finite-spatial-transfer near-resonance criterion

Author: Uncle Ted.

**Provenance:** exact learned problem-only [v9 decision](../neo-research-frontiers/physical-ym/teacher-next-problem-routing-v9/teacher-neutral-response-problem-decision.json) at 85eb8307ee9b9005e07edea094861508ca60c7f9: actual distant neutral paired-source response on unpinned stationary weak-coupling SU2 Wilson exterior, real |h|,|k|≤r. Worker independently chose the finite spatial transfer ring representation and positive matrix-element pair measure, not a model-assigned tactic. **Conditional reduction and actual high-frequency estimate; low near-resonance spectral measure remains unproved.** No native Lean, training, physical-time gap or continuum claim.

## 1. Exact neutral fields and actual spatial ring transfer

Use the true finite periodic raw pure Wilson measure on the nondegenerate four-dimensional torus of the v9 setting (spatial periods dyadic, temporal period T even/dyadic, then T→∞ at fixed spatial volume). Actual ν is its unpinned exterior marginal, hence expectations of exterior-only gauge-invariant marks equal true full Wilson expectations. No retained-pin conditioning or alternative random field. At a pure free exterior link i use actual normalized plaquette trace A_i and local conditional moment field Q_i as in [f63aa051](TEACHER-MOMENT-FIELD-NOLOG-CHESSBOARD-NEUTRAL-SOURCE.md). On the finite conditional integration, set

    G_i(h) = (M_i(h)−1)/h²,     G_i(0)=Q_i,
    M_i(h)=E_i e^{hA_i} E_i e^{−hA_i}.

For fixed bounded real h, G_i continuous bounded gauge-invariant supported on actual bounded local staple stencil, and |G_i(h)|≤C Q_i by the local conditional independent-copy cosh formula. This uses only that conditional product at one site, not independence of distant exterior fields. For |h|≤r, true stationary E Q_i²≤Cβ^{-4} from the checked no-log tail; at finite periodic T the previous uniform log²β/β⁴ amplitude holds. For each fixed spatial volume and local observable, the exact temporal stationary limit yields the no-log bound.

Choose one **spatial** axis x in which two distant stencils are separated. Let n be its finite periodic fine circumference. The other two spatial axes and the finite Euclidean time axis form the cross-section. The unnormalized one-step transfer in this direction is the same elementary Wilson temporal-gauge formula, with x taking the role of transfer coordinate, T_x=S C S. C is positive-definite convolution: the SU2 factor e^{βχ_{1/2}/2} has nonnegative character coefficients by the tensor-power argument in [actual surface expansion](TEACHER-UNPINNED-CUMULANT-MICROSCOPIC-SURFACE-OBSTRUCTION.md), and the several link factors form a product. S is positive multiplication. Hence T_x is positive self-adjoint compact (continuous kernel on compact finite cross-section product). Its strictly positive kernel has simple top λ>0 with positive gauge-invariant eigenfunction; gauge projection P_g commutes with T_x. Restricted to invariant subspace, P=T_x/λ is a positive self-adjoint contraction with eigenvalues p_a∈[0,1] (zero eigenvalues harmless), square-summable spectrum, and top 1. Use this P only as a spatial transfer on finite cross-section, not as the physical temporal Hamiltonian.

Exact periodic partition Z_x=Tr(P_g T_x^n) follows by successive raw Haar-preserving site gauge transformations setting x-links identity except closing slice; integrate closing transformations = gauge projection. This is the same transfer identification used in the stationary tail proof, now with spatial axis chosen. **Do not take n→∞ or replace its finite trace by top state:** physical stationary limit is along the other axis T, not this x-ring.

A gauge-invariant local mark supported in a consecutive x-slab of ℓ fine intervals (ℓ bounded independently of β,L,volume on pure staple stencils) has insertion operator A_F on invariant cross-section Hilbert: integrate the usual ℓ kernels along the slab with mark F, divide by λ^ℓ. At a cut outside marked slabs gauge fix in x globally as above; local gauge-invariant marks become functions of the gauge-fixed links within their slabs. Endpoint slice variables are allowed; S factors at shared cuts multiply to the full action, so they are not counted twice or omitted. Insertion kernels commute with simultaneous cross-section gauge transformations, hence trace projection may be restricted to invariant subspace. A_F=P^ℓ for F=1. For bounded real F, A_F Hilbert–Schmidt: its kernel is bounded by ||F||∞ times the positive finite-slab transfer kernel; reflection reversing the slab yields the adjoint A_F*. This follows directly by reversing the ordered symmetric transfer kernels and integrating the internal variables. No positive kernel approximation is substituted for ν.

For two disjoint equal-width ℓ slabs (pad with unmarked steps if needed), distances between slab boundaries g,h are integer nonnegative with g+h=n−2ℓ. Take g≤h by choosing orientation/cut. The exact periodic expectation and covariance formulas are

    m_i=Tr(A_{G_i} P^{n−ℓ})/Tr(P^n),
    B_i=A_{G_i}−m_i P^ℓ,
    Cov(G_i,G_j)=Tr(B_i P^g B_j P^h)/Tr(P^n).                    (1)

All powers and indices use raw fine steps; periodic trace includes all physical invariant cross-section states. The marks may be at different transverse locations/orientations: their distinct bounded slab operators are allowed. Their actual means are finite-periodic means, not top-state means. Thus the diagonal finite-size contribution is retained rather than silently dropping it after centering.

## 2. Actual positive spectral-pair measure and local total mass

For one centered insertion B_i and pair of eigenstate indices a,b write

    Pmax=max(p_a,p_b),    ρ_ab=1−min(p_a,p_b)/Pmax ∈[0,1].

Ignore pairs with Pmax=0 (they carry zero weight for n>2ℓ). Define finite positive measure on [0,1]

    σ_i^n(E) = [Tr P^n]^{-1} Σ_{a,b:ρ_ab∈E}
                      |(B_i)_{ab}|² (max(p_a,p_b))^{n−2ℓ}.       (2)

This is a *pair-matrix-element spectral measure*. Its near-zero band comprises near-equal eigenvalues of two cross-section states, **not just near-top eigenvalues**. The atom at zero includes diagonal and exactly degenerate transitions; finite-ring centering does not in general remove that atom. Uniform spectral gap above the top alone is not the same bound when the cross-section and temporal extent vary.

For total mass use max(p_a,p_b)^m≤p_a^m+p_b^m, m=n−2ℓ. Exact traces give

    σ_i^n([0,1]) ≤ [Tr(B_i B_i* P^m)+Tr(B_i* B_i P^m)]/Tr(P^n).

These two nonnegative traces are actual adjacent reflected centered-slab correlations, by (1) and the adjoint reflection identity; adjacent slab supports may touch on closed boundary, allowed by transfer product. Cauchy–Schwarz in the true periodic Gibbs law bounds each by Var(G_i), since the reflected translated mark has the same distribution. Therefore

    σ_i^n([0,1]) ≤ 2 Var_μ(G_i) ≤ C E_μ Q_i².                    (3)

This is also convergence justification for the nonnegative double sum in (2); alternatively B_i Hilbert–Schmidt and P^m contraction suffice in every fixed volume. Actual stationary no-log moment result gives limsup_{T→∞} σ_i^n([0,1])≤Cβ^{-4}, uniformly fixed finite spatial volume, h, site and orientation; the finite-T log² bound is available before taking the limit. The spectrum/measure itself need not converge as T→∞.

## 3. Exact high/near-resonance split for distant covariance

Expand (1) in P eigenbasis. Its absolute value bounded by Cauchy–Schwarz on (a,b): square-root product of the sums with |B_i,ab|² and |B_j,ba|² times p_b^g p_a^h/Tr P^n. Since h≥g and m=g+h,

    p_b^g p_a^h ≤ max(p_a,p_b)^m (1−ρ_ab)^g.

The pair measure is unchanged by swapping indices for a transposed insertion. Consequently

    |Cov(G_i,G_j)| ≤ [I_i(g) I_j(g)]^{1/2},
    I_i(g)=∫(1−u)^g dσ_i^n(u).                                 (4)

For any threshold η∈(0,1),

    I_i(g) ≤ σ_i^n([0,η]) + e^{−gη} σ_i^n([0,1]).                (5)

Equations (3)–(5) give actual high-frequency suppression e^{−gη} times the known uniform weak-coupling moment amplitude in the stationary limit. The sole missing portion in this spectral route is the near-equal transfer-eigenvalue pair weight σ_i^n([0,η]), including exact degeneracies. This is stronger information than one-point variance amplitude and does not follow from the latter.

The physical target response R_{ij} is exactly

    R_{ij}(h_source,k_source)
       = log(1+h_source² k_source² Cov(G_i,G_j)/(E M_i E M_j)).

For real bounded amplitudes M_i≥1 and the covariance correction is uniformly ≤1/2 at sufficiently small fixed r by Cauchy and bounded moments; hence |R|≤2 h_source² k_source² |Cov(G_i,G_j)|. Here h_source,k_source are not the spatial gap h in (1). Thus (5) is already an actual high-band estimate of the desired response, not an analytic spatial decay hypothesis. It avoids differentiating an assumed spatial bound.

## 4. Exact sufficient near-resonance criterion and finite-size scale

The following **unproved actual spectral input** is sufficient. Uniformly as T→∞ along the actual finite periodic laws at every fixed finite spatial volume, and uniformly over allowed slabs, real |h_source|≤r including zero, cutoff and marks (use limsup if desired at every specified band), require for fixed s₀>3

    σ_i^n([0,u]) ≤ C_L ( L u + L/n )^{s₀},      0≤u≤1,           (6)

with C_L volume-independent. For a pointwise limsup formulation at every u in a fixed finite spatial volume, bounded total masses from (3) suffice for reverse Fatou in the compact-interval integral, and the upper-tail mass is controlled separately; no uniform temporal convergence rate or exchange with the spatial-volume supremum is needed. This is a finite-size spectral-weight hypothesis for the **actual** spatial transfer ring and its local neutral insertion, not a spectral gap postulate. The L/n term is necessary to allow diagonal static weight of order finite coarse circumference^{-s₀}; demanding zero atom without finite-size term would be unjustified. No independence of spectral sectors, no positivity of arbitrary cross-covariance assumed.

Integration by parts over the positive finite measure, (1−u)^g≤e^{-gu}, gives for g≥1 (atom at zero included by use of [0,u])

    I_i(g) ≤ e^{-g}σ_i^n([0,1]) + g∫_0^1 e^{-gu} σ_i^n([0,u]) du
           ≤ C_{s₀} C_L L^{s₀} (1+g)^{-s₀}.

Use n≥2g, integrate (u+1/n)^s₀≤C_s₀(u^{s₀}+n^{-s₀}); the integral of g e^{-gu}u^s₀ is Γ(s₀+1)g^{-s₀}. Endpoint term is absorbed by (6). For g=0 the actual total mass bound suffices.

For the local pure-staple labels, each support is fixed bounded fine stencil attached to its coarse cell/path star. For distant coarse distance D in ordinary 3D spatial torus there is one spatial axis with cyclic separation at least cD in coarse units (sum of three cyclic coordinate distances controls D up to bounded halo). In raw fine steps the two closed local slab intervals in that axis then have both connecting gaps at least c' L D−Cℓ−C L (constants for coarse halo). For D above fixed threshold, choose this axis, pad both widths to ℓ, cut outside marks, and take g the smaller gap: g≥c'' L D. For smaller D use true stationary moment amplitude. The finite periodic inequality (4) gives in the stationary temporal limit

    |Cov_ν(G_i(h_source),G_j(k_source))|
          ≤ C'_{s₀}(C_L+β^{-4})(1+D)^{-s₀}.

Therefore |R|≤C''(C_L+β^{-4})(1+D)^{-s₀}, with A_L the displayed prefactor (also retains h_source² k_source²). If C_L meets the exact allowed v9 cutoff budget for A_L after fixed constants, this fulfills v9. Indeed the stronger h_source=0 instance directly controls moment covariance without amplitude extrapolation; the previously verified fixed m extrapolation remains available. No actual proof of (6) or acceptable growth of C_L supplied.

## 5. Why (6) is precise, not silently equivalent to a full mass gap

For the same neutral mark and its reflected translated copy (two orientations), symmetrize actual reflected correlations with gaps g and h=n−2ℓ−g. Define

    S_i(g)=[Tr(B_i P^g B_i* P^h)+Tr(B_i* P^g B_i P^h)]/Tr P^n ≥0.

The terms are separately real nonnegative by squared matrix elements. Expansion and swap a,b in second term give exact equality

    S_i(g)=∫[(1−u)^g+(1−u)^h] dσ_i^n(u),

thus I_i(g)≤S_i(g)≤2 I_i(g). A bound S_i(g)≤A_L(1+g/L)^{-s₀} uniformly g≤(n−2ℓ)/2 would in reverse imply (6) (up to constants) for these reflected marks, n≥4ℓ+2. For u≤1/2 choose integer g comparable to min(1/u,n), at most half available gap, with gu≤1/2 (if u=0 take largest allowed g). On [0,u], (1−v)^g≥fixed positive constant, so σ([0,u])≤C S_i(g)≤C' A_L min(1,(Lu+L/n)^s₀). For larger u total mass bound suffices. If g<1 choose direct total mass. This inverse statement is for the reflected neutral field correlations, not a derivation from arbitrary unnormalized real R without the separately checked source extrapolation. It shows which **pair-frequency spectral information** is exactly needed and why merely bounding near-top spectrum or fixed-β point variance cannot close it.

In finite volume the diagonal weight at u=0 includes thermally populated excited-state diagonal fluctuations and exact degeneracies, even after subtracting finite-ring mean. One must estimate their size uniformly in transverse geometry, not drop them by replacing finite spatial trace with top state. Actual Wilson transfer eigenbasis, not reference Haar local polynomial basis, is used here. This is complementary to the earlier local Peter–Weyl mark decomposition, not a second proof of it. The converse as a statement about requested exterior marks applies only where both reflected copies remain admissible pure exterior marks (e.g. choose genuine local patches at a transverse/time offset compatible with the selected geometry). For arbitrary trimmed shapes, use the same raw Wilson lift for sufficient tests, without asserting the target supplies the converse.

## Overlap accounting with two independent v9 workers

[Audio base-gap log-frequency measure](TEACHER-NEUTRAL-PAIRED-SOURCE-SPATIAL-SPECTRAL-WEIGHT.md) (da083b2b4c457390a6a22b55a5d911ecc8e9a1dd) and [logical two-sided thermal log-frequency measure](TEACHER-NEUTRAL-RESPONSE-PERIODIC-SPATIAL-FREQUENCY.md) independently derive the same finite-period thermal trace reduction and finite-horizon low-frequency criterion. Our ratio variable u=1−min/max=1−exp(−|ΔE|) is comparable to |ΔE| for small |ΔE|, and our max(p_a,p_b)^m weight is within factor two of the sum of both endpoint weights. The audio version uses positive base gap τ and absorbed e^{−τ|ΔE|}; the logical version has an exact cosh ratio and midpoint identity. These are complementary representations of one spectral bottleneck, not three independent physical advances. The normalized G_i(h) formulation includes h=0 directly (Q_i) and makes high-band suppression e^{−gη}·2Var G_i explicit with actual stationary β^{-4} amplitude. This adds a quantitative formulation, not a proof of the missing low-frequency profile. Their qualified reflected-patch converse is the same necessity under the appropriate compatible geometry. No new theorem on weak physical covariance follows from putting the three representations together.

## Open precise physical gate

We have an actual finite-ring positive trace representation, exact high/near-resonance split, and a concrete volume/cutoff-aware sufficient and for reflected normalized source pairs essentially necessary near-resonance spectral-weight condition. No engineered countermodel, no inferred transfer gap, no substitution of actual temporal stationary law by infinite spatial ground state. The needed actual weak-coupling low spectral-pair band estimate (6), acceptable C_L, or alternative far response remains red. No spatial summability, higher CT, common physical-time exponent, hidden complement or continuum Yang–Mills construction proved.
