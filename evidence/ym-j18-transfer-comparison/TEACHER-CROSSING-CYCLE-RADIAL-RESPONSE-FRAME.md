# Temperature-scaled crossing-cycle response frame on the actual Wilson exterior (v32)

Author: Uncle Ted.

Exact machine-only v32 directive 2ec20d37e2027b1cd8c2982988de6c7b411f1f0b; independent frozen replay 77d5a78fbc1c68eb21b7a80e07e94893ed6aa3d6. Worker independently chooses a temperature-scaled radial cycle test frame with nonextensive collective denominator and exact normalized marginal response. This proves a source-specific **conditional lower in terms of actual measured scalar responses**, with radius-, volume-, cutoff-independent cost per eligible response and no dilution by number of fields or time positions. It does not prove those responses capture a fixed fraction of the surviving actual predictor. Prior v31 single constant-gradient plaquette denominator and gauge/center invariance are shared ingredients, not new independent gains. Parallel v32 thermal frame 5ed3ce8fe4bfa0f2cbaa05c0efb761db77b75822 uses three conditionally independent private staple edges and actual vMF small-ball to control a pointwise tangent frame; parallel thermal-cap field 24930c11f73205e8c5afcbf235d62a1baf7f380c uses an actual conditional cap and divergence right inverse. Credit the common actual thermal-scale denominator once. The present distinct leaf is explicit temperature-radial band responses with count-independent simultaneous linear combination and exact score expression; no additional serial contraction inferred. Analytic proof, no native Lean/training.

## 1. Actual geometry and a complete one-simple-cycle tangent class

Work in the stated stationary weak SU(2) Wilson law μ, finite even dyadic spatial periods ≥4, original-time limit, β≥2, actual raw nested spatial bases containing original source F_i stencil. New exterior raw sigma field B=𝓛_R', m'=E[F_i|B], J_next=||m'||². Assume old crossing strip origins inside new free base as in accepted next-shell divergence inequality. Select genuinely exterior unit plaquettes p with all four raw links in B and a selected tangent edge s of p also belonging to a real hidden-meeting plaquette. Only these actual eligible (p,s) are included. Any saturation is by coordinate identity, no invented crossings. Let z_p=Re Tr(U_p)/2, u_p=β(1−z_p)∈[0,2β].

A tangent field with single component at s, depending solely on a simple cycle p containing s, and gauge-equivariant in the unit-imaginary left trivialization is necessarily radial on the holonomy. Indeed gauge fix the tree p\{s} to identity using vertex gauges along that path, leaving only one holonomy element U at the tangent chord (or conjugate/inverse according to orientation). Residual common gauge acts by simultaneous conjugation. An equivariant imaginary quaternion function Φ(U) is fixed by the centralizer of U. For noncentral U that centralizer rotates its transverse plane, forcing Φ(U) parallel to Im U; the scalar coefficient depends only on Re U (conjugacy class). For central ±1 the full conjugation group fixes only zero imaginary vector. The gradient ∇_s z_p corresponds to a signed transported Im U. Thus away from central endpoints every such field is f(z_p)∇_s z_p; smooth radial f in what follows constructs globally smooth examples without relying on endpoint extension of an arbitrary coefficient. This class does not encompass multicyle fields, and no claim it spans arbitrary exterior m'. For contractible plaquettes these fields are center-even: each center twist contributes trivial total sign around the plaquette, and gradient transforms under the induced isometry. No open-path or forbidden forest/winding-odd pairing used.

## 2. Genuine uniformly controlled temperature-scaled derivatives

For a globally smooth scalar radial coefficient f(u), define X^{p,s,f}_s=f(u_p)∇_s z_p, all other tangent components zero. It depends on exactly the four true exterior plaquette variables; each link quaternion appearing once gives ||∇_e z_p||²=1−z_p² for e∈p. Covariant derivative of ∇_s z_p within the four compact unit S³ factors has a uniform norm bound C (matrix products and inversion are smooth isometries here; the one-link Hessian equals −z_p times its metric, other derivatives bounded by differentiating the finite unit quaternion product). Outside p derivative zero. With u=β(1−z),

    ||X||² = f(u)²(1−z²) ≤ 2u β^-1 f(u)²,

    ||∇ X||² ≤ 2 f(u)² ||∇(∇_s z)||²
              + 2β² f'(u)² ||∇_{p}z||² ||∇_s z||²
            ≤ C f(u)² + C u² f'(u)².

Here ||∇_p z||²=4(1−z²). Thus the very norm in the selected weighted divergence criterion obeys

    N(X) ≤ C E_μ[(1+u_p)f(u_p)² + u_p² f'(u_p)²].              (1)

This is genuinely scale-adapted: the β derivative in f'(β(1−z)) is compensated by two microscopic plaquette gradients, not ignored. The same estimates hold with A the union of selected actual exterior coordinate supports; additional partial derivatives vanish. For the constant f=1 this recovers the prior uniformly controlled denominator.

Choose one fixed smooth bump ψ supported in (−1,1), nonzero on (−1/2,1/2), |ψ|+|ψ'|≤C_ψ; f_j(u)=ψ(u−j), nonnegative integer j, keep only bands meeting (0,2β) on a nonzero open interval. At most two bands active pointwise, including derivatives (support at endpoints zero); smooth globally on actual compact group. The checked actual stationary no-log tail at f63aa051af1ded8abfe7b0431d18fed72c76d0e2 gives P(u_p≥v)≤min(1,C_*e^(−v/8)). Thus a uniform deterministic upper denominator is

    0<N_{p,s,j} ≤ n_j := C (1+j)² min(1,C_* exp[−(j−1)_+/8]).

Strict positivity for a retained band follows because the actual finite cylinder marginal is strictly positive relative Haar and nonzero bump × ∇_s z is nonzero on a nonempty open subregion of z∈(−1,1). No positivity inference for the numerator.

## 3. Exact normalized response from original source and true marginal score

Write S=Σ d_q raw plaquette action (without β); in a derivative at one link only six incident terms occur. Set

    T_{p,s}(ω)=Σ_{q∋s} ⟨∇_s z_p,∇_s z_q⟩,
    A_{p,s}=3z_p−β E_μ[T_{p,s}|B],
    B_p=β(1−z_p²).

The ordinary unit S³ divergence of f(u_p)∇_s z_p is −3 z_p f(u_p)−β(1−z_p²)f'(u_p). The Gibbs density div_μ adds −β∇_s S·X=β f(u_p) T_{p,s}. Therefore the actual normalized *marginal* negative divergence (condition raw density on true exterior B) is

    Ψ_{p,s,f} = −E[div_μ X|B]
              = f(u_p) A_{p,s} + f'(u_p) B_p.

All incident mixed plaquettes retained; E[T|B] includes their true hidden integrations, not a raw exterior-only simplification. Using accepted finite-coordinate weighted Haar IBP (valid also for weak derivative of full-history m') and tower, the genuine numerator is exactly

    L_{p,s,f} = E D_X m' = E[m' Ψ_{p,s,f}] = E[F_i Ψ_{p,s,f}]. (2)

Here EΨ=0 by Gibbs IBP. This computes the response with original local source F_i and actual normalized marginal score, without using unknown m' to define a test field or solving an inverse. It is valid for any exterior history, not a finite-history approximation. The response observable Ψ may itself depend on full B through conditional T even though X is local; do not silently localize Ψ.

For an alternative one-dimensional readout let π denote actual law of u_p, r(u)=E[m'|u_p], C(u)=E[m' A_{p,s}|u_p], Ā(u)=E[A_{p,s}|u_p]. Then (2) is exactly ∫[f C + f' B_p r]dπ. On the interior u∈(0,2β), the Gibbs mean-zero identity for all compactly supported f says distributionally (B_p π)'=Ā π. If r,π admit derivatives, integration by parts rewrites the response density as Cov(m',A_{p,s}|u)−B_p r'(u), times π; the weak formula is sufficient without assuming those derivatives. Thus a nonzero scalar radial conditional mean alone need not give a lower: the true conditional score covariance can cancel its gradient. This is the actual normalized-score obstruction to inferring numerator from the radial temperature profile. It is not an example of actual m' nondecay.

## 4. Collective response frame with no number-of-tests penalty

Take any finite set I of eligible actual triples (p,s,j), across any original-time positions. Write X_l and L_l for their test and actual number (2). For a fixed raw tangent coordinate s, at most six plaquettes p contain it; and for each p at most two selected f_j or f'_j active at that configuration. Hence in each component s at most 12 contributing fields. The same holds for each derivative block (s,e) (necessarily e∈p). By pointwise Cauchy for the product metric on tangent and derivative components,

    N(Σ_{l∈I} t_l X_l) ≤ 12 Σ_l t_l² N_l ≤ 12 Σ_l t_l² n_{j(l)}.

The overlap count is not proportional to surface or spacetime volume or number of radial bands; repeated triples are excluded. Gauge-equivariance and spatial-center-evenness hold termwise. Coefficients are deterministic scalar numbers, do not vary with configurations and introduce no hidden derivative. The field is a finite smooth actual exterior test over the union of true supports. Its linear numerator is Σ_l t_l L_l. Choose t_l=L_l/n_{j(l)} using the actual scalar responses and deterministic positive upper cost (no unknown inverse). If S_I=Σ L_l²/n_j>0 the resulting field is nonzero since its L=S_I. Consequently the checked actual next-shell divergence criterion yields

    J_R−J_next ≥ |L(X)|²/N(X)
               ≥ (1/12) S_I
               ≥ c Σ_{(p,s,j)∈I} [ exp((j−1)_+/8)/(1+j)² ] |E[F_i Ψ_{p,s,f_j}]|².      (3)

Constants absorb C_*. When every response is zero, this is zero, not a positive certificate. Repeated time positions have the same bounded geometric incidence regardless count, so finite collections exhaust all eligible original-time triples; (3) implies their nonnegative sum is bounded by the actual finite squared shell loss, and hence passes as supremum. This provides a genuine **collective lower** with a controlled-cost, volume/cutoff-independent denominator and explicit rare-band weights, even if an individual crossing plaquette has very small response. It is not an all-function information or assumed covariance bound.

For the selected physical problem it is enough to prove the following concrete unresolved source-specific gate:

    Σ_{actual eligible p,s at all original times} Σ_{retained j}
       [ exp((j−1)_+/8)/(1+j)² ] |E_μ[F_i Ψ_{p,s,f_j}]|²
       ≥ C κ_j J_next

with C the reciprocal constant in (3), ∑ log(1+κ_j) meeting required radial budget and compatible contact amplitude. This uses the original clock and actual exterior score, no finite-family coherence assumption or diagonal covariance substitute. If obtained, (3) yields the required actual relative squared decrement. The finite coefficients selected by the existing actual scalar responses are not generated by an unknown inverse.

## 5. Limits

No lower comparing the above scalar response sum to surviving J_next is established; neither single-cycle classification nor thermal denominator implies it, and multicycle/coherent response may be necessary. This frame does not claim positive response for any specific crossing cycle, nor that all nonzero surviving predictors lie in the span of these probes. In particular strong-coupling or fixed-regulator positivity is not extrapolated. Genuine volume-/cutoff-/growing-radius physical profile, matching K_L etc., full finite-prism cap Q_{R,T}, continuum mass gap all remain red. Independent review requested.
