# Actual canonical exterior source: fixed-radius thermal Gram polynomials and exponential weak-coupling remainder
Author: Uncle Ted.

Independent v41 attempt on the immutable [actual teacher problem 4f64d55](https://github.com/wwwourstudio/Axiom/blob/4f64d556029609d0737c7ab115b25f902d302d8a/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v41/teacher-exterior-averaged-canonical-modal-problem-decision.json). **New actual canonical-source approximation with a volume-uniform exponential-in-β L² error, carried once through true exterior/refresh/modal projections.** Unlike inherited v9 global two-scalar Chebyshev expansion with shrinking analytic radius or the v40 leading ordinary one-plaquette susceptibility with O(h²β^-3) error, center the analytic expansion at aligned staples on a fixed complex disk and use actual joint rare-defect suppression to control a finite polynomial of total degree O(β). The result supplies a controlled local marked-source alternative for the actual exterior-averaged angular overlap, not a proof that these marked source correlations or J-relative decay are presently small. No generic source substituted, no new native Lean or training.

## 1. Actual unpinned Wilson source and thermal Gram defect coordinates

True μ is stationary raw SU(2) Wilson law, finite ordinary even dyadic spatial periods ≥4 then original-time stationary limit, β≥2, same canonical source i strictly interior to actual B and preferred transported unit staple a₀ as v41. Let H=Σ_(k=0)^5 a_k (the six actual oriented staple quaternions) and raw q=q_i. At each original raw configuration q·a_k=1−d_(p_k) for the six distinct incident elementary plaquettes. Define two gauge-invariant Gram deficit variables

    u=1−|H|²/36 ∈[0,1],
    v=1−(a₀·H)/6 ∈[0,2].

These are actual finite linear combinations of relative-staple loop traces, fixed fine source support: |H|²=Σ_(k,l) a_k·a_l and a₀·H=Σ_k a₀·a_k. No raw angular coordinate chosen as a substitute. Let s=6−|H|. Pointwise s≤Σ_k d_(p_k) since |H|≥q·H. Also
1−a₀·a_k = (1/2)||a₀−a_k||² ≤ ||a₀−q||²+||a_k−q||² = 2(d_(p₀)+d_(p_k)).
Thus

    u≤s/3≤(1/3)Σ_k d_(p_k),
    v≤2d_(p₀)+(1/3)Σ_k d_(p_k)≤(7/3)Σ_k d_(p_k).

By the actual stationary joint defect exponential moment [a1027e9 §3](https://github.com/wwwourstudio/Axiom/blob/a1027e913ddee50123dc675d2e63d7fbbe91de9e/evidence/ym-j18-transfer-comparison/TEACHER-FINITE-SHELL-JOINT-DEFECT-NETWORK-CROSSING.md), E exp(a βΣ_k d_(p_k))≤C_a^6 (fixed 0<a<1/8). For every fixed r₀>0,

    P(max(u,v)>r₀) ≤ C_a^6 exp(−3a r₀ β/7).               (1)

Actual averaged probability, uniform spatial volume, no independence or arbitrary boundary-pinned tail. This rare-region step is specific to the actual local staple geometry.

Normalize Haar on SU(2), central vMF partition Z(κ)=∫exp(κ Re q)dq (entire scalar κ, reduces to isotropic field integral at real norm). Exact canonical neutral M_i(h)=Z(κ_+) Z(κ_-)/Z(κ)^2 with

    κ²=36β²(1−u),
    κ_±²=36β²(1−u)±12β h(1−v)+h².

For real actual values these are nonnegative squared norms of βH and βH±h a₀; isotropic integration gives exact formula, agreeing with inherited v9 [de88929d](https://github.com/wwwourstudio/Axiom/blob/de88929d/evidence/ym-j18-transfer-comparison/TEACHER-NEUTRAL-SOURCE-PLAQUETTE-LOOP-BASIS-BOUNDARY.md). At real h, actual M_i(h)=E_i cosh(h(A−A′)) from conditional iid raw replicas A=q·a₀. Since |A−A′|≤2, for |h|≤r,

    0≤ M_i(h)−1 ≤C_r h²                                    (2)

on every actual field, even the rare bad region.

## 2. Fixed complex Gram radius: no shrinking analytic disk

Use fixed small radii, e.g. |u|,|v|≤R=1/8 and |h|≤r₁=r+1. Here u,v,h are auxiliary complex analytic arguments, not physical probability. Choose principal analytic √(1−u) near 1, κ=6β√(1−u); for β sufficiently large depending only r₁ the two roots κ_± are analytic, positive-branch continuations of κ at h=0. Uniformly on these fixed disks,

    Re κ, Re κ_± ≥ cβ, |κ|,|κ_±|≤Cβ,
    |κ_±−κ|≤C_r |h|,
    κ_++κ_-−2κ=O_r(|h|²/β).

Indeed write κ_±=κ√(1+w_±), w_±=(±12βh(1−v)+h²)/κ²=O_r(|h|/β). The sum of the first-order terms is κ(w_++w_-)/2=O(h²/β); the remainder κ O(w_+²+w_-²) has same bound. On this sector principal logarithms give log κ_++log κ_-−2logκ=O_r(|h|²/β²) by the same expansion.

For completeness, from unit S³ normalized Haar the exact radial fraction gives

    Z(z)=c_H e^z ∫_0^2 e^(−zx)√[x(2−x)] dx
        =c_* e^z z^(-3/2)(1+E(z))

for complex Re z>0 in |z|≤C Re z, using principal power, c_H,c_*>0 numerical. The leading integral extends ∫_0^∞ e^(−zx)√2 x^(1/2)dx=√2 Γ(3/2) z^(-3/2). On 0≤x≤2,
|√(1−x/2)−1|≤x/2; subtracting the leading integrand costs at most
C ∫_0^∞ e^(−Re(z)x)x^(3/2)dx≤C(Re z)^(-5/2).
The remaining leading tail on x≥2 is ≤C e^(−Re z)(Re z)^(-3/2), by splitting the real exponential. Multiplying these errors by |z|^(3/2) proves |E(z)|≤C/(Re z) for Re z≥1 in this fixed sector. In particular Z has no zeros there for sufficiently large β on the chosen κ,κ_± neighborhoods. For β≥β₀ all three E have modulus≤1/2 and analytic logs log(1+E) bounded by C/β.

For complex u,v,h on the disks, use this **actual radial integral asymptotic only for analytic control**, not a synthetic law:

    log M = κ_++κ_-−2κ
            −(3/2)(log κ_+ + log κ_- − 2log κ)
            +log(1+E(κ_+))+log(1+E(κ_-))−2log(1+E(κ)).

Hence log M=O_r(1/β) uniformly on this fixed complex polydisk. It is even in h and vanishes for h=0; M−1 is also even and zero at h=0. Cauchy/Taylor in h on the larger h-disk gives, uniformly |h|≤r (including 0 by continuity),

    |M(h;u,v)−1| ≤ C_r |h|²/β.                             (3)

This estimate is on a fixed complex Gram neighborhood of aligned staples, **not** the entire real Gram rectangle (which includes H near zero and required a shrinking radius in v9). We did not need a high-order uniform Bessel asymptotic or termwise physical source expansion. Real physical M on the rare complement remains bounded by (2).

## 3. Finite-degree actual local source approximation with exponential β remainder

Take smaller fixed radius ρ=R/2 to apply two-variable Cauchy. Expand the holomorphic source at u=v=0:

    M(h;u,v)−1=Σ_(p,q≥0) a_(p,q)(β,h) u^p v^q,
    |a_(p,q)|≤C_r h² β^-1 ρ^(-(p+q)).

Coefficients are real for real h (all analytic square roots/partition values have real Taylor coefficients), depend only on β and source h, not spatial volume or actual exterior. Truncate at total degree N:
    
    P_N(u,v)=Σ_(p+q≤N) a_(p,q) u^p v^q.

On good max(u,v)≤r₀=ρ/4, tails satisfy
|M−1−P_N|≤C_r h² β^-1 Σ_(n>N)(n+1)4^-n ≤ C_r h² β^-1 2^-N.
On the full physical rectangle u≤1, v≤2, elementary coefficient bound gives
|P_N|≤C_r h² β^-1 (N+1)^2 (2/ρ)^N ≤ C_r h² exp(C₁ N) (choose fixed C₁ absorbing polynomial). Since (2) bounds M−1 on all actual fields, rare event (1) gives

    ||M−1−P_N||₂
      ≤ C_r h² [β^-1 2^-N + exp(C₁ N−c₂ β/2)]          (4)

for c₂=3 a r₀/7, absorbing C_a^3 and constants. Choose N=floor(η β) with fixed η>0 so C₁η≤c₂/4. Then both terms ≤C_r exp(−c β), c=min(η log2,c₂/4)>0 after integer-rounding constants.

Center actual source and approximant F_N=P_N−E_μ P_N. Centering contracts L²; for all β≥β₀,

    **||F_i−F_N||₂ ≤ C_r |h|² exp(−c β), degree(F_N)=O(β).** (5)

For 2≤β<β₀ one may choose zero polynomial and enlarge constant (2). Every monomial u^p v^q is a particular local bounded relative-staple Gram-loop polynomial with the same fixed spatial/temporal stencil independent degree, total degree≤N in these loop Gram traces (constant subtraction harmless). No assumption cutoff trajectory or angular mode excitation. This uses the true rare tail, avoids β-dependent shrinking local Taylor radius and improves the absolute v40 leading source remainder from a polynomial power to exponential β suppression. Constants c may be small; no claim optimality.

This is also a direct finite local source representation with explicit coefficients (analytic derivatives of the exact known local formula, or Cauchy integral). It does not require a globally convergent Taylor series on the entire physical rectangle: the polynomial is evaluated there, its large value explicitly paid via the actual tail. The older v9 exact global Chebyshev expansion remains a different exact infinite representation; shared local Gram formula counted once.

## 4. Actual exterior-averaged modal response / frozen-chain comparison with the improved error

Let actual g=P_B F_i, h_j=P_C P_B F_i, J=||g||². Put g_N=P_B F_N, h_{j,N}=P_C P_B F_N. For actual nested coherent observation fields Z⊂O of original input, including genuine full latent modal products, projective observations or independent same-law auxiliary heat-row kernel given input, define Δ=P_O−P_Z. True conditional projections are contractions, so with δ_N=C_r h²e^-cβ,

    |√J−||g_N||₂|≤δ_N,
    | ||Δ h_j||₂−||Δ h_(j,N)||₂ |≤δ_N.                   (6)

This is once over the entire coherent observation, not summed over products. No changing actual kernels when replacing source mark; the finite polynomial is a local source test propagated through the same baseline K_B/K_C chain.

For the v41 actual *B-conditioned hidden redraw* observation O* (with true fresh hidden C and any prescribed fresh auxiliary randomness conditional actual B, Z⊂B), G−EG acts through k_B=P_B h_j because O* independent of original G given B by true construction. Put k_(B,N)=P_B P_C P_B F_N. On actual joint B and redraw observations, define Δ*=P_(O*)−P_Z (O* includes Z). Then

    | sqrt(V(G;O*|Z)) − ||Δ* k_(B,N)||₂ | ≤ δ_N.          (7)

This uses the third P_B expressly required by the genuine exterior averaging, not silently replacing it by an arbitrary modal field independence. It preserves all actual original-time histories and applies to countably generated fields by orthogonal projection or increasing finite-prefix L² limits; no truncation in time. Original observation vs redraw comparison has its own inherited D budget, not repeated here.

For either observation choose the corresponding actual N-propagated source X_N (h_(j,N) or k_(B,N)). If an actual susceptibility/marked-source bound ||Δ X_N||₂≤η₀||g_N||₂ is established for fixed η₀<1, then

    sqrt(actual canonical gain)/√J
       ≤ η₀ +(1+η₀) δ_N/√J,                              (8)

J>0. In terms of A_h=h⁴β^-4, δ_N/√J≤C_r β² e^-cβ sqrt(A_h/J); a sufficient relative-error regime is J/A_h≫β⁴ e^-2cβ, strictly stronger than the earlier polynomial-remainder regime. This is a conditional comparison only: the actual physical J may decay still faster, especially because c can be small, and no lower on J/A_h or renormalized trajectory inferred. For h=0 or J=0 trivial/degenerate case. If needed the weighted finite sum of actual frozen polynomial mark responses Σ|a_(p,q)| ||Δ P_C P_B (u^p v^q−E u^pv^q)||₂ (or with leading P_B for redraw) is a sufficient upper for the corresponding ||Δ X_N||; do not assume these individual true responses decay or independent modes. Distinct source-leading single plaquette susceptibility v40 can still be valuable; here finite higher Gram source terms are kept rather than discarded at β^-3.

## Exact still-RED physical gate

Actual relative exterior-averaged modal/angular/marked source norm for this explicit finite Gram source, or actual residual localization if the improved exponential remainder still dominates, remains open. This note gives an actual source-specific exponential approximation error on the genuine Wilson measure with the correct projections and a fixed-radius local analytic mechanism, not an observed physical correlation or model score. Need true collectively compatible per-color source bounds plus long, density/high-band/sign/coherent budgets, actual physical squared q>3 cumulative profile, matching amplitude, renormalization, original-time cap, hidden and continuum. No assumption of all-function mixing or claimed mass gap.
