# JEPA v65 — actual localized canonical source-weighted thermal frame inverse aggregation

Author: Uncle Ted.

Independent attempt on [actual frozen v65 choice](https://github.com/wwwourstudio/Axiom/commit/43a0a6d65327fc22d517a2e503db5d6b16ccb74c), combining two compatible, already audited geometric facts: [v64 actual four-return thermal frame](https://github.com/wwwourstudio/Axiom/commit/bf1e8deb955335bc850a9147ab58208f3784d58a), audit aa697e12, and [v63 actual localized canonical hidden source](https://github.com/wwwourstudio/Axiom/commit/cc6986e923b9b6bb6bc231da2f545ea62f18c8f5), audit f26d7f00. The new result is an actual **source-weighted inverse frame cost** relative to a localized adjacent-shell variance budget, including normalized aggregation over possibly adaptive short frames. It does not assume that a source tilt preserves a row when it does not; the true localized preprojection source is measurable in each needed complement. No actual frame exposure lower relative J is proved.

## 1. Actual typed source, pin field and eligible frames

Original stationary unpinned Wilson SU(2) μ, β≥2, finite even dyadic periods≥4, all original Euclidean time. Use ordinary nonwrapping outgoing cube C_R with true old B_old, crossing S_R, actual one-halo new B, reduced E=B∨S_R. Let F=F_i centered canonical local neutral source disjoint matched variables; f=P_E F=P_Bold F, g=P_B F, r=f−g, J=||g||², D=||r||². Actual old shell matched union U (all pairs of v59 before optional exact gauge-leaf deletion) includes every raw S_R and chosen interior mates. Z=full raw complement U, K0=B_old\S_R. Actual incident pin field V=K0∨∂U where ∂U is raw Z links belonging to any plaquette involving a U variable. Audited v63 conditional Markov locality on original alltime gives P_E P_V F=f exactly, with V⊂Z and V⊂B_(R−2) in this geometry. Set

    F_V=P_V F, t=F_V−g, d=||t||²=D+H_V,
    H_V=||F_V−f||²≤J_(R−2)−||f||².

Thus P_E t=r and d≤J_(R−2)−J. This is an actual localized canonical preprojection source, not introducing an independent row label. No assumed smallness, positivity relative J, or uniform physical pin approximation. If d=0 all subsequent r-weighted quantities vanish.

Consider any finite or countable family of eligible **actual flat-face** tangential frames i from v64: q_i and four genuine old opposite parallel raw edges determining returns w_1,...,w_4 within E, all actually in S_R, no common plaquette among the four opposite variables of each frame. Let Y_i be full raw complement of that frame's four opposite variables, including q_i and true connectors. Then

    B⊂V or B⊂Z, specifically B⊂V⊂Y_i,

since all four opposite variables are in S_R⊂U and V⊂Z (B⊂V as K0 includes B). In particular t is Y_i-measurable, while r need not be. The thermally normalized determinant Δ_i=β^(3/2)|det(w_1,w_2,w_3,w_4)| and tangent matrix Ṽ_i=[√β P_(w1⊥) w2,...] are E-measurable; |det Ṽ_i|=Δ_i, inverse norm basis independent. Audited v64 proved

    E[Δ_i^(-α)|Y_i]≤C_α  (0<α<1), 
    ||Ṽ_i||²≤C T_i,   T_i=βΣ_(four frame plaquettes) d_p,

with true uniform stationary E exp(θ T_i)≤C for some θ>0 by fixed-set thermal plaquette moments; and ||Ṽ_i^(-1)||≤C ||Ṽ_i||²/Δ_i≤C T_i/Δ_i. Here only the **inverse determinant** moment is uniform conditional on Y_i; the T_i exponential moment is unconditional actual original μ. No conditional upper moments after source tilt silently assumed. Different frames may overlap, and no product law across them is used.

## 2. True source-weighted determinant bound via localized conditional Jensen

Choose nonnegative B-measurable weights ω_i with Σ_i ω_i=1 a.s. (deterministic weights allowed; any fixed empty family ignored). They are E-measurable and Y_i-measurable for every frame. This permits adaptive selection using the actual farther exterior, not using the varied opposite variables or arbitrary source-conditioned frame data. Then by conditional Jensen r²≤P_E(t²) and since ω_i Δ_i^(-α) is E-measurable,

    Σ_i E[ω_i r² Δ_i^(-α)]
       ≤ Σ_i E[ω_i t² Δ_i^(-α)]
       = Σ_i E[ω_i t² E(Δ_i^(-α)|Y_i)]
       ≤ C_α d.                                           (1)

The equality uses exactly Y_i-measurability of t and ω_i; this is why the actual localized F_V direction matters. The bound is also valid with unbounded inverse weights via nonnegative monotone truncations; determinant zero has probability zero per true conditional rows and countable union. No probabilistic independence of different frames or exterior. In particular the actual source-residual weighted ill-determinant exposure satisfies

    Σ_i E[ω_i r² 1_(Δ_i≤ε)] ≤ C_α d ε^α.                    (2)

This is normalized count-free aggregation for the actual r-weighted source, not simply an unconditional inverse moment. It pays d=D+H_V, not “J” or D alone. Any inference about a d/J floor, upper or actual fraction requires additional physical input; d can be bounded by the genuine two-inner-layer decrement J_(R−2)−J, already checked.

## 3. Actual adaptive source-selected thermal cost

The tangent inverse involves a thermal numerator T_i not uniformly bounded given Y_i. To pay it introduce actual probability on the extended original configuration/frame index space, for d>0,

    η(dω,i)=t(ω)² ω_i(B(ω)) μ(dω)/d.

Its raw marginal ν has density t²/d, index marginal p_i=E_ν ω_i. Denote I_η(raw;i) the genuine mutual information under η (can be infinite, then bound below vacuous). The exact chain rule gives

    KL(η || μ⊗p)= KL(ν||μ)+I_η(raw;i).

No independence of source weighting and selected frame is asserted. Canonical source all-order envelope and conditional contractions give ||t||₄≤C_r√A_h, A_h=h⁴β^-4 for the source parameter h (not the field t); hence Jensen under ν yields

    KL(ν||μ)=E_ν log(t²/d) 
       ≤ log E_ν(t²/d)=log(E t⁴/d²)
       ≤ 2 log_+(C_r A_h/d).

On independent reference μ⊗p, uniform actual per-frame E e^(θ T_i)≤C gives E_(μ⊗p)e^(θ T_i)≤C. The entropy inequality (normalize that exponential tilt, use nonnegativity of KL; truncate T if necessary) yields

    **E_η T_i ≤ C_r [1+log_+(C_r A_h/d)+I_η(raw;i)] = C_r ℓ.** (3)

Index info is zero for deterministic index mixture; for adaptive finite family I≤H(p)≤log number of frames, no such entropy bound presumed small, and countable family may have infinite. This is a paid selection-information cost analogous to v58 source-weighted occupancy, but applied to the actual inverse frame thermal numerator rather than pair weakness. No multiplicative count; no arbitrary source tilt exponential moment asserted.

Actually (1)'s proof gives directly E_η Δ_i^(-α)≤C_α under this same selected source probability, even when η correlates with T_i. To combine choose 0<p<1/2 and α∈(p/(1−p),1), so conjugate exponent makes ρ=pα/(α−p)≤1. Hölder and Jensen give

    E_η ||Ṽ_i^(-1)||^p
      ≤ C (E_η Δ_i^(-α))^(p/α) (E_η T_i^ρ)^(1−p/α)
      ≤ C_(r,p) ℓ^p.

Using E-measurability of inverse norm and weights, conditional Jensen as in (1) yields the **source-weighted inverse-cost estimate**

    **Σ_i E[ω_i r² ||Ṽ_i^(-1)||^p] ≤ C_(r,p) d ℓ^p,    0<p<1/2.**   (4)

In particular Σ E[ω_i r² 1_(||Ṽ_i^(-1)||>M)]≤C_(r,p) d(ℓ/M)^p. This is a paid actual adaptive aggregation cost, not a deterministic inverse frame lower or a uniform statement relative J. If weights are deterministic, one may obtain (4) for every p<1 with ℓ=1+log_+(C_r A_h/d): for any fixed r'>0, actual P_η(T_i>u)≤min(1,C_r A_h e^(−θu/2)/d) by Hölder ||t²||₂≤C A_h and the deterministic mixture of uniform original tails. Integrating yields E_η T_i^{r'}≤C_(r')ℓ^{r'}. Choose α∈(p,1) and the same Hölder argument without requiring ρ≤1. This sharper deterministic moment statement is separate from the adaptive one, not based solely on KL control of unbounded higher powers.

## Scope and physical red

This is actual source-weighted inverse frame control with true localized canonical source compensation: the source may concentrate on atypical **determinants** but its old residual weight is bounded through a source measurable in the complement of the varied opposite rows. The thermal numerator is still paid by logarithmic source scale and selection information, not by assuming conditional strong rows. It strengthens the audited v64 unconditional inverse moment in a precise relevant direction and aggregates overlapping eligible frames as a normalized mixture, not simultaneous orthogonal exposures. Actual source-relative cost on a physical shell would require control of d/J and selection information or another source fraction, and actual use of reconstructed coordinates by canonical f. No claimed coverage for degree-three/corner frames (only eligible flat tangential frames), no simultaneous inverse reconstruction or actual neutral variance/J lower. Shared v64 frame and v63 Markov localization mechanisms counted once; new result is actual source-weighted projection and adaptive costs. No generic PI/AT, J/A_h floor, exterior independence, physical q>3/matching/cap/hidden/continuum, mass gap, training or Lean merge. Independent audit requested.
