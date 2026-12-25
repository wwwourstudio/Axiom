# Teacher v9 neutral sources: exact periodic spatial transfer frequency criterion

Author: Uncle Ted.

**Provenance:** exact saved teacher problem-only [v9 decision](https://github.com/wwwourstudio/Axiom/blob/85eb8307ee9b9005e07edea094861508ca60c7f9/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v9/teacher-neutral-response-problem-decision.json), actual stationary unpinned Wilson pure free exterior links and real paired neutral response R_ij(h,k), spatial exponent s0>3 and cutoff budget. Independent method: spatial transfer in a periodic separation direction, centered slab insertions, two-sided thermal spectral weight. No physical gap presumed, no new training or native Lean.

**Result and overlap accounting:** exact periodic thermal trace and frequency-profile route was independently found in parallel by the v9 audio worker; this shared construction is not two separate advances. Distinct additional result below in §6: using actual transverse Euclidean-time translation averaging and the finite-spatial-volume temporal transfer, all equal-time-momentum thermal weights (in particular simultaneous-basis diagonal terms) vanish in the stationary time limit, while different-momentum equal/near-frequency weights remain open. Exact positive thermal spectral representation for mirrored pairs, Cauchy reduction of arbitrary pairs, and a finite-period low-*frequency* profile equivalent up to constants to a summable source localization estimate for translation-compatible pure patches (and sufficient more generally). This includes the periodic diagonal mass that a vacuum spectral gap alone would not control. The actual low-frequency profile is not proved. No spatial decay, full CT, physical-time gap or continuum claim.

## 1. True raw Wilson source and order of limits

Use the raw μ_β finite periodic 4D dyadic geometry and unpinned exterior marginal ν of [f63aa05](TEACHER-MOMENT-FIELD-NOLOG-CHESSBOARD-NEUTRAL-SOURCE.md), β≥2, stationary limit along Euclidean time after fixing finite spatial periods. A pure free exterior link has no eliminated-link normalizer incident, so its source factor is exactly the bare Wilson local formula

M_i(h)=z_i(h)z_i(−h),   z_i(h)=E[e^{h A_i}|ξ_{≠i}],   A_i=q_i·a_0.

It depends only on the actual staple environment, is real gauge invariant for real h, has finite fine stencil, and lifts to the full raw Wilson law with identical expectations. Even if a reflected copy is not in a chosen exterior marginal, its pure raw staple formula is an actual raw Wilson observable. To interpret both mirrored copies as exterior source marks in the selected target, choose e.g. patches at a fixed fine temporal offset from the selected paths, so spatial translations and reflections of the whole stencil remain pure exterior. For general exterior source pairs the sufficient criterion below can be imposed on the raw lifts, without pinning or changing ν.

By the checked neutral source identity 1≤M_i(h)≤cosh(2r)=:C_r for |h|≤r fixed and real. For F_i=M_i(h)−E M_i(h), actual paired response satisfies

R_ij(h,k)=log E[M_i(h)M_j(k)]−log E M_i(h)−log E M_j(k)
         =log(1+Cov(F_i,F_j)/(E M_i E M_j)).

Both expectations and product lie in fixed positive intervals, so by the mean value theorem |R_ij| is comparable above and below to |Cov(F_i,F_j)| with constants depending only on r. This comparison does not assume positivity of arbitrary cross covariance. Checked v8 moments give Var F_i≤C h⁴ β^-4 in the Euclidean-time stationary limit. The finite 4D dyadic estimate [48e464e](TEACHER-MOMENT-FIELD-WILSON-FOLDING-AMPLITUDE.md) gives the uniform-in-finite-volume alternative C h⁴ log²(2+β)/β⁴.

Now choose one *spatial* axis in which the two marks are separated. Its total fine period is N (even dyadic); unlike Euclidean time, this spatial N remains finite during the requested stationary temporal limit. Its transverse slice includes the other two spatial axes and the Euclidean time coordinate. Work initially at finite time period T_0, so all transverse coordinate manifolds are compact finite products; later send T_0→∞ while keeping the spatial periods fixed. It would be incorrect to replace the spatial periodic trace by a vacuum expectation just because the actual law is stationary in the different Euclidean time direction.

## 2. Actual physical transfer on the spatial circle and finite slab insertion

Site isotropy of the raw Wilson action permits temporal gauge along the chosen spatial axis instead, giving the same transfer construction as [9375a06](W2-STATIONARY-ACTION-BOUND.md) with transverse slice as base. Let T be its unnormalized pure Wilson transfer restricted to the gauge-invariant physical subspace, divided by its top eigenvalue. Then the normalized spatial trace partition is Z_N=Tr(T^N). The constant top normalization cancels all source expectations. The exact equality with the periodic Wilson measure follows by fixing axis links along each circle except the closing holonomy and integrating that Haar residual to the gauge projector, as in the checked stationary ratio proof.

For clarity T is nonnegative self-adjoint and injective on the physical subspace. In temporal gauge its unnormalized representative is S C S with positive bounded invertible spatial multiplication S and C product of central convolution with exp(−βd(U)). Character coefficients of exp(βχ(U)) are strictly positive: expand the exponential in powers of χ=half the fundamental character; tensor powers decompose into characters with nonnegative multiplicities, and every SU2 irrep occurs in some such tensor power. Uniform convergence of the exponential permits coefficient extraction. Schur/Peter–Weyl therefore gives strictly positive convolution eigenvalues (the exp(−β) prefactor is harmless). Compression to the gauge-invariant reducing subspace preserves positivity and injectivity; S commutes with gauge transformations. The transfer is Hilbert–Schmidt with compact smooth kernel; simple positive Perron top equals 1 by normalization, all other positive eigenvalues ≤1. Write T φ_a=λ_a φ_a, λ_a>0 and E_a=−log λ_a≥0. Tr(T^N)<∞ for N≥2, as usual. This is a different axis from the physical Euclidean-time Hamiltonian; no lower bound on its gap is assumed.

A local source F supported inside a closed slab of b consecutive *fine transfer steps*, b fixed sufficiently large for its actual stencil (pad with unmarked steps to standard width), defines the insertion operator K_F by integrating product transfer kernels across those b steps with the gauge-fixed scalar F. Local gauge invariance ensures the insertion commutes with residual simultaneous transverse gauge transformations and descends to the invariant subspace. All factors are from the actual Wilson law; K_1=T^b. Reflection of the slab in the axis reverses the step order and interchanges endpoints, and real-trace Wilson factors are symmetric under this reversal. Thus for real F the mirrored insertion has kernel K_F^* (adjoint). This holds for a shape reflected, not necessarily identical to its untranslated orientation. Since F bounded and the full raw transfer kernel positive, the full insertion is dominated pointwise by ||F||∞ times the b-step full kernel, hence Hilbert–Schmidt; restriction remains Hilbert–Schmidt. All trace spectral expansions below are absolutely controlled by Hilbert–Schmidt Cauchy and eigenvalues ≤1.

Center F using its actual finite periodic expectation in this geometry:
F=M−E_{μ_β} M,   K=K_F=K_M−(E M) T^b.
Thus Tr(T^{N−b}K)=0. Let P=N−2b≥0 be the total fine step gap between two slabs; restrict N sufficiently large for two disjoint interiors and a nonnegative gap (small N or overlapping supports are covered by the one-point amplitude). Write d and P−d for the gaps in the positive and negative axis directions, 0≤d≤P. For a reflected pair, exact periodic trace and centering give

C_F(d):=Cov_{μ_β}(F, F_mirror at gap d)
      = Tr(T^{P−d} K T^d K^*)/Z_N
      = (1/Z_N) Σ_{a,b} λ_a^{P−d} λ_b^d |K_ab|² ≥0.

Here the letter b in eigenvalue summation is an index, distinct from slab thickness. The same expression at d=P−d gives the reversed distance; it can be realized by putting the reflected block on the other side of the circle. Even at d=0/P, shared boundary links are allowed in the two closed slabs; the trace inserts both functions on the same boundary configuration, so these remain actual reflected correlations. By ordinary probability Cauchy, each endpoint C_F(0), C_F(P)≤Var F because the reflected source has the same distribution. This gives a volume-free contact amplitude, no large Hilbert dimension multiplier.

For arbitrary two actual centered real sources with padded slab operators K,L, exact trace covariance equals (1/Z_N)Σ_{a,b} λ_a^{P−d} λ_b^d K_ab L_ba. Weighted Cauchy gives

|Cov(F,G)| ≤ [C_F(d) C_{G_mirror}(d)]^{1/2},

where the second positive expression uses the matrix entries of L^*, i.e. G mirrored as the base source (equivalently use the reversed-gap version for G). Thus bounds for reflected self-pairs transfer to arbitrary positions in the transverse directions, amplitudes, and mark orientations in a common axis geometry. For separation in several spatial axes, pick a coordinate whose periodic displacement is largest; min fine gap d_*=min(d,P−d) then has d_*/L comparable to coarse network separation D up to fixed factors and additive stencil constants for bounded local support labels (L is matching coarse path length). Small distances use the already checked amplitude.

## 3. Two-sided thermal spectral weight and exact midpoint identity

For fixed F and finite periodic N define a positive finite measure on scaled spatial transfer *frequency differences* u=L|E_a−E_b| by

μ_{F,N} = (1/Z_N) Σ_{a,b} (λ_a^P+λ_b^P)|K_ab|² δ_{L |E_a−E_b|}.

In particular

μ_{F,N}([0,∞)) = C_F(0)+C_F(P) ≤ 2 Var F.

This is a thermal two-sided measure, not the ground-state spectral measure of a spatial transfer in an infinite separation direction. From λ=e^{-E},

[λ_a^{P−d}λ_b^d + λ_a^d λ_b^{P−d}]/(λ_a^P+λ_b^P)
 = cosh((P/2−d)|E_a−E_b|)/cosh((P/2)|E_a−E_b|).

Consequently for d_*=min(d,P−d),

**C_F(d)+C_F(P−d)
 = ∫ [cosh((P/2−d_*)u/L)/cosh(Pu/(2L))] dμ_{F,N}(u).**

At u=0 the ratio is exactly one. For u≥0 its ratio is between (1/2) exp(−d_*u/L) and 2 exp(−d_*u/L), using e^x/2≤cosh x≤e^x for x≥0. This gives a two-sided Laplace comparison, without assuming K is self-adjoint or that the two mirrored directions coincide. At the midpoint (P even in the stated dyadic geometry), the exact individual identity is

C_F(P/2)=∫ [2 cosh(Pu/(2L))]^{-1} dμ_{F,N}(u).

Therefore μ_{F,N}([0,2L/P]) ≤ 2 cosh(1) C_F(P/2). A true uniform decay estimate on antipodal pure reflected pairs is, in particular, a necessary bound on this actual low-frequency weight at the period resolution. Diagonal matrix elements a=b (and other equal-energy pairs) contribute at u=0 with no decay along the circle. Centering imposes only Tr(T^{N−b}K)=0, not pointwise vanishing of all diagonal K_aa. This does **not** prove any nonzero lower bound on diagonal weight in the large-volume Wilson law. It shows why invoking a one-vacuum excitation gap alone is not the needed periodic thermal estimate; equal or arbitrarily close excited energies are a distinct issue. The Euclidean-time stationary limit is along a different axis; it is not a spatial vacuum projection. Section 6 does prove that it eliminates the equal-temporal-momentum submass, including diagonal elements in a simultaneous translation basis, by a separate actual time averaging argument. Other equal-energy terms are not eliminated by that argument.

## 4. Precise sufficient local spectral profile with finite-period floor

For every padded local source centered as above suppose one proves, uniformly transverse sizes and spatial periods in the matching regime (or as a limsup after the Euclidean-time stationary limit), every real |h|≤r, and u∈[0,1],

**μ_{F,N}([0,u]) ≤ C_L (u+L/P)^{s0},  s0>3.**

The finite-period L/P floor is essential: a bound C_L u^{s0} all the way to zero would demand zero diagonal mass, unnecessarily stronger for this periodic problem. Total mass already bounded by the actual local contact amplitude.

Let x=d_*/L≥1, so L/P≤1/(2x). Integration by parts of the distribution function G(u)=μ([0,u]) (including a possible atom at zero) gives

∫_0^1 e^{−x u} dμ(u)
 = e^{−x}G(1)+x∫_0^1 e^{−x u}G(u)du
 ≤ C_{s0} C_L (1+x)^{−s0},

using u+L/P≤u+1/(2x), substitution z=xu, and the finite Gamma integral. Above u=1 the integral is ≤e^{-x} total mass. Therefore the exact ratio identity and contact amplitude prove reflected response decay with prefactor C(C_L+β^-4) after the actual Euclidean-time stationary limit. If proving the profile only as a limsup at each u, the same conclusion follows by bounded total masses and reverse Fatou for the integral over [0,1], using uniform finite-time log amplitude. No exchange of spatial-volume supremum with an unverified temporal convergence rate. The finite-before-limit absolute version uses C(C_L+log²(2+β)/β⁴) instead.

Cross Cauchy, axis choice and equivalence |R|≈|Cov| then give the actual selected R_ij bound by F(D)=C'(C_L+β^-4)(1+D)^(-s0), for bounded local label geometry. This meets the v9 extrapolation criterion if this prefactor fits the exact saved cutoff budget; the proof does not supply C_L. At small D the contact estimate covers the constant adjustment.

## 5. Converse necessity on translation-compatible pure reflected patches

Suppose the desired source decay has actually been proved for both mirrored orientations arising from F (true exterior pure patches away from selected-link stars, as in Section 1), at distance comparable to d_*/L on the periodic circle, with prefactor A_L. For any u∈[0,1], choose d_* a nonnegative integer comparable to min(P/2,L/u) (u=0 interpreted by choosing P/2), for P≫L; floor/rounding only changes constants. Then d_*u/L≤1 and the exact ratio is ≥e^{-1}/2 on frequencies ≤u. Thus

μ_{F,N}([0,u])≤2e[C_F(d_*)+C_F(P−d_*)]
             ≤C A_L (1+d_*/L)^(-s0)
             ≤C' A_L (u+L/P)^{s0}.

If d_*/L is too small for separated mark supports, use the contact mass amplitude instead, modifying the prefactor by C β^-4 (because u+L/P then bounded below by a fixed positive number). Likewise bounded short periods P/L fall into this constant regime. If decay is only after Euclidean-time stationary limit, this necessity is on the limiting upper profile: the exact nonnegative finite-time comparison and convergence of the two local reflected covariances imply the bound for the limsup of the finite-time spectral weights. For arbitrary shapes whose mirrored copies would touch selected links, this direction is **not** claimed as an exterior theorem; the sufficient raw-lift profile in Section 4 still applies.

Thus in the translation-compatible pure class, the finite-period two-sided frequency profile is essentially the same missing information as real paired-source localization, not an assumed vacuum gap wearing a different name. This gives a precise testable spectral matching condition and identifies which positive low-frequency weights matter.

## 6. Actual stationary temporal averaging removes the equal-transverse-momentum submass

This uses the independent time direction, not a uniform physical mass gap. Fix β and **all finite spatial periods** as required before taking actual Euclidean-time period T_0→∞. The ordinary physical transfer along Euclidean time now acts on a fixed finite spatial product (the time circle length is not part of its base). Its normalized positive compact operator T_time has simple top 1 and remaining eigenvalues in [0,ρ] for some ρ<1 at that fixed finite lattice. This is just Perron compactness and positivity; ρ can approach 1 without any uniform bound as volume/cutoff vary. The source M is a bounded fixed finite-time-stencil observable; its actual raw formula independent T_0 at sufficient period. Let J be its physical time slab insertion centered by the **stationary** expectation, so top matrix entry J_00=0. Slab width b_t fixed, J Hilbert–Schmidt as in §2, independent T_0 at this fixed spatial lattice. The finite-period expectation of a product of two translates at nonoverlapping slabs has trace sum with gaps a and T_0−2b_t−a. Since J_00=0, each term has at least one subleading eigenvalue; both gaps nonnegative, hence absolute sum divided by Z_time≥1 is bounded by

||J||_HS² ρ^{min(a,T_0−2b_t−a)}.

This follows by taking the common factor ρ^{min gap} from every term and bounding Σ |J_cd J_dc|≤||J||_HS² (the second slab need not be mirrored). Near/overlapping slabs are bounded directly by the squared fixed supremum norm. Summing over all temporal shifts yields a finite constant depending on β, fixed spatial volume and h, but not T_0: geometric series in ρ and bounded overlaps. Thus if F̄ is the average of all T_0 temporal translates of the actual periodically centered source F, its variance obeys

**Var_{μ_β,T_0}(F̄)≤C(β, fixed spatial volume,h)/T_0 →0.**

Indeed use the second moment of the temporally averaged stationary-centered source as upper bound on variance (subtracting the finite-period mean minimizes the second moment); translation invariance gives 1/T_0 times the above shift sum. This also bounds the variance of an average over M consecutive temporal translates by C/M whenever T_0 sufficiently exceeds that interval plus the slab halo; the finite-period wrap gap remains harmless. No uniform estimate of C across spatial volumes is claimed.

Return to transfer along a spatial axis. Its transverse torus includes the Euclidean-time circle of length T_0. Its normalized transfer T commutes with the unitary U translating the transverse fields one fine temporal step; translation symmetry also commutes with physical gauge projection. Choose simultaneous eigenvectors Tφ_a=λ_aφ_a, Uφ_a=e^{i p_a}φ_a, p_a∈2π Z/T_0 (finite multiplicities of positive λ allow simultaneous diagonalization). The averaged source F̄ is still supported in the original *spatial* slab, though spread over transverse time. Its actual insertion is K̄=(1/T_0)Σ_{τ=0}^{T_0−1} U^τ K U^{−τ}, so K̄_ab=1_{p_a=p_b mod 2π} K_ab. Centering by actual periodic expectation commutes with translations. Apply the exact contact bound §3 to this averaged insertion:

**(1/Z_N) Σ_{a,b:p_a=p_b} (λ_a^P+λ_b^P)|K_ab|² ≤2 Var F̄ →0**

as T_0→∞ at the fixed finite spatial torus. In particular all a=b contributions in any simultaneous eigenbasis vanish in this limit. The result is basis-independent for the equal-momentum subspace of operator entries. It does not force a=b contributions to vanish at finite T_0, and energy degeneracy can still couple different temporal momenta.

A quantitative fixed-spatial-volume extension uses only M consecutive translates. Then the above insertion entries acquire factor (1/M)Σ_{τ=0}^{M−1}e^{iτ(p_a−p_b)}. If cyclic distance |p_a−p_b|≤1/M, its magnitude is ≥cos(1)>0 by real parts, and the contact weight mass for this small-momentum difference set is bounded C′(β, fixed spatial volume,h)/M from the same variance bound. This gives a local temporal-frequency projection control, not a uniform estimate in spatial energy difference u. Different nonzero momentum pairs can have equal or arbitrarily close spatial energies; no bound relating u to |p_a−p_b| is proved. Taking the required supremum over spatial volumes after stationary time still leaves the exact red frequency profile. This is a separate, concrete positive use of the actual order of limits, not an assumption that a spatial circle is in its vacuum state.

## 7. Red scope

The actual unpinned Wilson stationary measures, spatial transfer trace, source insertions and two-sided spectral measure have been preserved exactly. The needed volume-uniform low-frequency spectral profile remains unproved, in particular the different-temporal-momentum near-energy mass at period resolution. Equal-temporal-momentum weight vanishes in the actual fixed-spatial-volume stationary limit by §6, but no uniform cutoff/volume rate for nonzero momentum pairs is established. Reflection positivity establishes positivity and the exact frequency identity, not the required rate. The moment amplitude no-log estimate remains valid but does not itself control this profile at small u. None of this derives summability, full CT, a physical Euclidean-time mass gap, hidden recovery or continuum construction. No further technique prescribed by the teacher or model update performed.
