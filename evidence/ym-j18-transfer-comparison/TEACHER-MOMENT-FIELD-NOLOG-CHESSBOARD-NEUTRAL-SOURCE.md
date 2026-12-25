# JEPA conditional moment fields: stationary no-log chessboard moments and neutral-source response

Author: Uncle Ted.

**Provenance:** actual saved learned JEPA v8 problem-only directive [71e8910f6fdf4e60c0850cdf5f68bf8c4fd1fe2d](https://github.com/wwwourstudio/Axiom/blob/71e8910f6fdf4e60c0850cdf5f68bf8c4fd1fe2d/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v8/teacher-moment-field-problem-decision.json), preregistry 6f65f0d0c606b497c9a4e0ee3cafc6415c96eb81, R-FORCE-AT proxy 0.2811744920025052. This is a native conditional-curriculum acceptance proxy, not probability of physical proof. Exact worker target actual unpinned weak-coupling Wilson exterior ν, genuine local conditional variance fields Q_i of gauge-invariant local Ward marks OR centered actual plaquette-trace innovations r_i, volume-uniform summable spatial covariance with fixed s>3 and cutoff constants, then possible higher cumulants. Worker chose transfer-normalized reflection dissemination, exact local vMF variance moments, and real neutral-source response. Analytic derivation, no native Lean compilation.

**Result:** for actual free bare exterior links of the indicated stationary SU2 geometry, no-log uniform single-plaquette defect moments E d_p^m=O_m(β^-m), hence E Q_i^m=O_m(β^-2m), |Cov(Q_i,Q_j)|=O(β^-4) uniformly in separation and volume. Actual covariance sum over growing near-field radius R=β^γ, γ<4/3, tends to zero when multiplicity per spatial coarse site bounded. Absolute real neutral-source response of order (1+D)^-s0, any s0>3 with suitable prefactor, is sufficient for the desired pair covariance via high-order squared-amplitude extrapolation (no complex spatial decay or source-normalized estimate required). Neither that distant response nor actual far-tail summability established. No full CT, uniform physical-time gap or mass-gap conclusion.

## 1. Actual stationary unpinned Wilson geometry

Use homogeneous nondegenerate SU2 Wilson on a periodic four-dimensional torus, side lengths powers of two ≥4, normalized Haar all positive-oriented raw links, plaquettes counted once, d_p=1−ReTr U_p/2 ∈[0,2], action βΣ_p d_p, β≥2. Keep spatial periods finite and dyadic, send dyadic Euclidean time period T→∞ to obtain the stationary finite-spatial-volume law. This is the ground-state Wilson transfer state, not a new source-tilted measure. ν is actual **unpinned** exterior marginal integrating selected independent straight-path interiors as in TEACHER-UNPINNED-CUMULANT-TREE-TRANSPORT-HIERARCHY.md. All observables measurable in the exterior lift to the raw stationary full fine law with identical expectations. This permits raw Wilson reflection arguments even though ν's local factors include generated partition normalizers. The moment fields treated below are at free bare exterior links away from those normalizer stars (no generated factor touching selected link); this is precisely the centered plaquette innovation option in teacher's directive. No arbitrary generated-link vMF assertion. No fixed endpoint pins, arbitrary spatial boundary, or all geometric periods claim.

Let V denote spatial site count, n=3V positive spatial links, N=VT spacetime sites. For raw temporal-gauge unnormalized transfer T_β=S_β C_β S_β, prior W2-STATIONARY-ACTION-BOUND.md proves top eigenvalue bounds
e^-10n c^n β^-3n/2 ≤ λ_β ≤ C_H^n β^-3n/2,
c=4/(3π 2^1.5), C_H=√(2/π), C_H/c=3√π.
The leading eigenfunction positive unique and gauge invariant, so top λ unchanged on physical invariant subspace. Periodic full Wilson partition Z_β(T)=Tr(P_g T_β^T) via temporal gauge and integrated residual holonomy (P_g gauge projection, normalized Haar; no volume factor). Equivalently the standard physical transfer restriction. The positive compact transfer has simple positive top, Hilbert-Schmidt kernel; for T≥2 trace finite and Tr(P_g T_β^T)/λ_β^T→1 since sum squared eigenvalues finite, all subleading ratios <1. This holds separately at β and β/2 for each fixed spatial volume. Local gauge-invariant stationary cylinder expectations converge by the same top eigenprojection; a cylinder involving timelike links can be gauge-fixed locally on its fixed time interval, leaving bounded observables on that interval. Thus, at fixed spatial V,
lim_{T→∞} (Z_{β/2}(T)/Z_β(T))^(1/(VT))
= (λ_{β/2}/λ_β)^(1/V)
≤ exp(3[10+(3/2)log2+log(3√π)])=:C_*.
Uniform in V and β≥2. This matched free-energy ratio, not a bare cap partition lower bound alone, removes the logarithmic loss.

## 2. Actual reflection dissemination and no-log defect tails

Reflection across site plane in any coordinate (plus opposite plane on torus) splits raw Wilson action into symmetric half actions and plane-only factors. Every unit plaquette lies in one closed half or entirely in either fixed boundary plane; no plaquette has vertices strictly on both sides of a site reflection. Condition on links contained in the two boundary planes: remaining opposite halves have symmetric conditionally independent densities (reflection sends reversed links to inverse; Haar and real plaquette trace invariant). Therefore E(F θF)≥(EF)^2 for any real F supported in one closed half, by conditional product E(F θF)=E[(E(F|boundary))²] and Jensen. This site-plane proof does not require weak coupling or strong-coupling expansion.

For event A={d_p≥u} (fixed plaquette p inside a closed unit four-cube), start F=1_A. Repeatedly reflect the rectangular support of the product indicator across its outer integer face, doubling its width from 1 to 2 to 4 ... to full period, one coordinate at a time. Before each reflection its current width ≤ half the period in that coordinate, hence the preceding Cauchy–Schwarz applies, even if other coordinates already full. Boundary shared links are allowed. Each doubling squares the probability lower bound and gives reflected copies in the adjacent block. End with one reflected plaquette constraint per closed unit 4-cube, N copies. A plaquette belongs to at most 2^(4−2)=4 such unit cubes, so at least N/4 distinct raw plaquettes are constrained. Their orientation may reverse but d_p invariant. Thus
P_β(A)^N ≤ P_β(A^{disseminated}), with Σ_p d_p≥uN/4 on dissemination.
Consequently,
P_β(A)≤[Z_β(T)^-1 ∫1_{A^disseminated} exp(−βΣ d_p)]^(1/N)
≤ exp(−βu/8) [Z_{β/2}(T)/Z_β(T)]^(1/N).
Here use half the action to charge the defects, leave the other half as the exact unmodified β/2 partition. Temporal limit and Section1 yield
**P_stationary(d_p≥u)≤min(1,C_* exp(−βu/8)).**
The inequality passes by approximating open thresholds (or continuous ramps and u'↑u); local weak convergence alone at closed-set boundary is not used in the wrong direction. Uniform for spatial dyadic periods, plaquette orientation, location; spatial thermodynamic subsequential limits preserve it likewise. For m≥1 fixed, integrate survival function:
E d_p^m ≤ m C_* ∫_0^∞ u^{m−1}e^(-βu/8)du = C_* Γ(m+1)(8/β)^m.
No small-field assumption, no pointwise conditional claim. One may instead bound Z numerator by 1 and use product-Haar trial on all raw links, giving weaker β^6 exp(−βu/4) (per spacetime site four links, cap Haar ∝β^-3/2); the preserved β/2 partition and matched transfer normalization are essential to no-log improvement.

## 3. Actual conditional preferred-plaquette variance moments

At a free exterior link q_i (unit quaternion), take six unit staple orientations a_j with each ReTr U_p/2=q_i·a_j, preferred a_0 among them. Gauge transformations act by common orthogonal left-right quaternion action on q_i and all a_j. Thus A_i=q_i·a_0 gauge invariant, conditional law exp(β q_i·H)dHaar / Z_i, H=Σ_{j=0}^5 a_j, because link has no generated normalizer adjacency. True centered innovation r_i=A_i−E[A_i|ξ_{≠i}], conditional variance Q_i=E[r_i²|ξ_{≠i}]∈[0,1]. Q_i depends only on local true staple field, gauge invariant.

Write D=Σ_j(1−a_0·a_j)=6−a_0·H. Pointwise for any actual full configuration q,
1−a_0·a_j=(1/2)||a_0−a_j||² ≤ ||a_0−q||²+||q−a_j||²
=2(d_{p_0}+d_{p_j}).
Consequently D≤24 max_{j} d_{p_j}. D is exterior measurable; lift to raw for probability/moments. Section2 gives Eν D^m≤6·24^m C_* Γ(m+1)(8/β)^m. On |H|<3 one has D>3; so Pν(|H|<3)≤6 C_* exp(−β/64). This controls actual canceled-staple large fields in the unpinned law, not arbitrary fixed exterior.

If |H|≥3, write a=H/|H|, κ=β|H|≥3β, x=q·a, c_0=a_0·a. Conditional vMF rotational symmetry on transverse S² gives
Q_i=c_0² Var(x)+(1−c_0²)E(1−x²)/3.
At κ=0 distribution Haar, Q_i=1/4; no division by H on bad event. For κ≥1 put u=1−x, radial density ∝e^(-κu)√(u(2−u)). Denominator ≥ (2/3e) κ^-3/2 integrating u∈[0,1/κ]. Numerator for E u^m ≤√2 Γ(m+3/2) κ^(-m−3/2). Thus Var(x)≤E u²≤C κ^-2 and E(1−x²)≤2 E u≤C κ^-1. Also |H_perp to a_0|²≤6 Σ_j||a_j−a_0||²=12 D, so 1−c_0²≤(12/9)D. Therefore on good staple event
Q_i ≤ C(β^-2 + β^-1 D).
On bad event merely use Q_i≤1 (variance of variable in [-1,1]). For every fixed integer m≥1,
**Eν Q_i^m ≤ C_m β^-2m.**
Explicitly split good using (x+y)^m≤2^(m−1)(x^m+y^m), and bad exponential ≤ constant_m β^-2m. All constants independent of spatial volume/separation, β≥2, choice of free bare link. In particular
|Covν(Q_i,Q_j)|≤√(Var Q_i Var Q_j)≤C β^-4.
Even when i,j overlap, this amplitude bound holds. For any fixed order m, partition cumulant formula + Hölder on block moments gives |κν(Q_{i_1},...,Q_{i_m})|≤C_m β^-2m (repeats allowed); no uniform exponential-in-m tree constant or spatial weights established.

For bounded multiplicity of these fields per coarse spatial site, number within coarse distance R of fixed bounded support is ≤C(1+R)^3. Thus actual near-field absolute covariance row norm ≤C (1+R)^3 β^-4. Choosing R=β^γ, 0<γ<4/3 gives o(1), uniformly in volume. This covers a growing coarse-distance neighborhood. It does not estimate far tail; if support multiplicity grows track it, and for full four-dimensional spacetime the analogous power is 4 and γ<1. Since directive is spatial s>3 use spatial counting. Positive local variance does not imply covariance signs or decoupling on distant sites.

## 4. Exact neutral-source response for the actual moment fields

For the true conditional A_i define z_i(h,ξ)=E[e^{hA_i}|ξ_{≠i}], including complex h. Conditional independent replica A'_i with same actual law gives
M_i(h)=z_i(h)z_i(−h)=E[e^{h(A_i−A'_i)}|ξ_{≠i}]
=E[cosh(h(A_i−A'_i))|ξ_{≠i}].
The replica is just a local conditional integration, not a replacement physical exterior. M_i is a finite-stencil gauge-invariant source factor on actual ξ only. M_i(0)=1 and coefficient h² is exactly Q_i because E(A_i−A'_i)²=2 Q_i. No raw conditional mean contamination from linear response. On bounded complex |h|≤1, cosh power series and |A_i−A'_i|≤2 imply
M_i(h)=1+h² G_i(h), G_i even entire, |G_i(h)|≤C Q_i,
|G_i(h)−Q_i|≤C|h|² Q_i.
For real h, 1≤M_i and G_i≥Q_i, but these inequalities do not imply sign of inter-site covariance.

Use actual ν (no change to exterior) and define two local neutral-source insertions
R_{ij}(h,k)=log Eν[M_i(h)M_j(k)]−log Eν M_i(h)−log Eν M_j(k).
For real amplitudes this is just exact positive partition ratio and logs. For complex sufficiently small |h|,|k|≤r with fixed r>0 independent β/volume, all three expectations within distance 1/2 of 1 by Q_i≤1; choose principal analytic log near 1. Exact identity
R_{ij}=log(1+h²k² Cov_bilin(G_i(h),G_j(k))/(E M_i(h) E M_j(k))).
Here complex covariance is bilinear without conjugation; Cauchy–Schwarz controls absolute values using L² norms with modulus. True moments Section3 give |Cov_bilin(G_i,G_j)|≤C β^-4. Shrink r if needed to make log argument correction ≤1/2 uniformly. Hence
R_{ij}(h,k)=h²k² H_{ij}(h,k),
H even analytic in both amplitudes (removable zeros), sup over fixed polydisc |H|≤C β^-4,
H_{ij}(0,0)=Covν(Q_i,Q_j).
For real |h|,|k|≤r, directly |H(h,k)−H(0,0)|≤C β^-4(h²+k²), either by even analytic Cauchy coefficient bounds or exact estimates on G_i−Q_i and log. No unmarked coupling response substituted. The target is now a concrete actual pair-local insertion on free exterior staples, with exact normalization and source neutrality.

## 5. Real source extrapolation: sufficient far-field localization without differentiating a spatial bound

A uniform real (not complex) pair-neutral response bound
|R_{ij}(h,k)|≤F(D_ij) for all real |h|,|k|≤r
at distant coarse supports would suffice even without dividing the proposed estimate by h²k². It is an unproved actual needed source-localization input.

Proof: H(h,k)=J(h²,k²), J analytic in two variables inside fixed squared radius, sup≤C β^-4. Choose order m≥1, distinct positive nodes x_l=l, l=1,...,m, real t>0 with m t²≤r²/4. Lagrange weights w_l=∏_{j≠l}(-x_j)/(x_l−x_j) satisfy Σ w_l x_l^a=1 if a=0, 0 for integers 1≤a<m. Evaluate H at h=t√x_l, k=t√x_j; weighted double sum cancels all tensor Taylor monomials except constant and those with at least one exponent≥m. Cauchy coefficient bound |[u^a v^b]J|≤C β^-4 (r²)^(-a-b) on a slightly smaller fixed radius (adjust r once); geometric tail hence ≤C_m β^-4 t^(2m). Each measured H value is R/(t⁴ x_l x_j), bounded by F(D)/t⁴. Thus
**|Covν(Q_i,Q_j)| ≤ C_m [F(D_ij) t^-4 + β^-4 t^(2m)].**
For F β^4 sufficiently small choose t ∝ (F β^4)^(1/(2m+4)); otherwise fixed t or Section3 amplitude. This yields
|Covν(Q_i,Q_j)| ≤ C_m (β^-4)^(2/(m+2)) F(D_ij)^(m/(m+2))
in the small-F regime (and globally with larger constant and min amplitude). For F(D)=A_L(1+D)^(-s0), any s0>3, choose m with s=s0 m/(m+2)>3, and adjust bound on the near regime using |Cov|≤Cβ^-4. The resulting row-norm prefactor controlled by C_m β^(-8/(m+2)) A_L^(m/(m+2)) for bounded support/multiplicity. For exponential F the output exponential rate is reduced by m/(m+2), still summable. Track actual A_L to meet teacher's K_L δ and K_L² B² ε^(g0−2) tolerances; proof does not furnish A_L. For bounded nonempty support labels, ω(U_i,U_j)≥(1+D)^(-s) where D is min coarse distance, A_i A_j≥1, and ||r_i||∞≥1 on full support (at every exterior, A_i ranges [-1,1], centered max absolute≥1). Thus a volume-uniform pointwise distance estimate of this form with suitable cutoff scale is at least as strong as the needed pair tree expression. For growing supports include actual geometry/multiplicity prefactors.

This is a genuine sufficient reduction from *unnormalized real* neutral two-source localization to the target moment pair field. It does not assume a mass gap, but distant real source localization itself is unknown. Complex analytic estimates are finite local source amplitude only, not spatial clustering. Higher connected moment cumulants would require simultaneous many-source connected response and order-uniform constants; the fixed m extrapolation does not establish all-order CT.

## 6. An actual conjugate-source susceptibility inequality and its limitation

For a finite collection of N_f free moment fields let S=Σ_i Q_i (or nonnegative bounded coefficients tracked), and ν_t=e^{tS}ν/E e^{tS}, t≤0, a true finite locally tilted law of exterior, not ν. Exact response d E_t S/dt=Var_t S≥0. By Section3 and nonnegativity,
(1/N_f)∫_{-h}^0 Var_t S dt=(E_0 S−E_{-h}S)/N_f≤C β^-2.
This establishes a uniform averaged **signed susceptibility** for the true moment-field conjugate source family; for homogeneous translated marks and a translation-invariant tilted measure, Var_t S/N_f is signed covariance row sum. At least one t∈[-h,0] has this ≤C β^-2/h. It does not even bound the signed susceptibility at t=0 (actual unperturbed ν), much less absolute spatial rows. Engineered diagnostic, NOT Wilson: a common Bernoulli latent state gives every Q_i=q or 0 with probability 1/2. S∈{0,N_f q}; Var_0 S/N_f=N_f q²/4 diverges despite E_0 S/N_f=q and exact averaged negative-source inequality. Even choosing q=β^-2 and all per-field moments small does not remove volume divergence. Thus neither weak local defect amplitude nor convex integrated source response by itself proves spatial covariance. Actual Wilson reflection dissemination proved amplitude, not absence of a distant collective latent mode.

## Open precise leaf

A uniform-in-volume far-field actual pair-neutral source response as Section5 with allowed cutoff prefactor, or independent genuine spatial summability of the free exterior moment fields, is still needed. The no-log weak-coupling tail/moment theorem is actual unpinned Wilson (stationary temporal limit, dyadic finite spatial geometry), the source identities are exact on that ν, and the only illustrative Bernoulli example is explicitly non-Wilson. No arbitrary endpoint-conditioned defect bound, generated-link moment estimate, full-field CT or Yang–Mills spectral/continuum gap claimed.

Primary antecedents: [Tomboulis–Yaffe, Finite temperature SU(2) lattice gauge theory, reflection positivity and chessboard estimate](https://scispace.com/pdf/finite-temperature-su-2-lattice-gauge-theory-530spmhqyk.pdf), reflection proof included directly here; W2-STATIONARY-ACTION-BOUND.md (actual transfer normalization/free-energy ratio); TEACHER-UNPINNED-CUMULANT-TREE-TRANSPORT-HIERARCHY.md (actual paired variance marks and CT obstruction); v8 machine decision above. Author: Uncle Ted.
