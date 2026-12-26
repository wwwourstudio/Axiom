# Actual thermal Gram mark susceptibility: no exponential degree-transfer cost
Author: Uncle Ted.

Independent v42 attempt on [immutable actual teacher problem](https://github.com/wwwourstudio/Axiom/blob/242b0b56b694a7ac0da3dfddf0c31b8c87528ff1/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v42/teacher-gram-polynomial-susceptibility-problem-decision.json). New quantitative **source-specific marked susceptibility transfer** on the actual Wilson law. The genuine v41 degree-O(β) canonical Gram polynomial admits a temperature-normalized summability bound for all its mark contributions, with total scale O(h²β^-2), even with fixed polynomial degree penalties. This avoids the exponential coefficient-transfer cost obtained by bounding marks by their full physical rectangle maximum. It identifies actual normalized marked-susceptibility bounds sufficient for the physical response, and a necessary marked-response obstruction if canonical response persists. It does not prove the required actual spatial susceptibility itself. No new local approximation, models/training, or native Lean.

## 1. Actual thermal mark envelope in the true stationary law

Use exact actual unpinned stationary raw SU2 Wilson law μ, finite even dyadic spatial periods ≥4 followed by original-time stationary limit, β≥2; actual canonical source i, preferred staple a₀, H=Σ six transported staples. Keep the exact local Gram deficits of checked v41 d049d790 / audit ae0f12ff,

    u=1−|H|²/36,   v=1−(a₀·H)/6,

with actual 0≤u≤1, 0≤v≤2. Pointwise at genuine raw q_i, u≤(1/3)Σ_(six incident p)d_p and v≤(7/3)Σ d_p. Inherited actual joint exponential moment (a1027e9 / audit 838c548) gives E exp(aβΣ d_p)≤C_a^6, a fixed 0<a<1/8. Set X=β max(u,v), θ=3a/7. Then actual

    E_μ exp(θ X)≤C_a^6=:C_X.                              (1)

This is not a fixed-boundary or independent-plaquette tail. For integers p,q≥0, n=p+q≥1, define actual centered local mark L_pq=u^p v^q−E[u^p v^q]. By centering contraction and X≥βu,βv,

    ||L_pq||₂ ≤ β^-n ||X^n||₂
          ≤ C_X^.5 β^-n θ^-n √((2n)!)
          ≤ C_X^.5 (A n/β)^n, A=2/θ.

The second inequality follows pointwise X^(2n)≤(2n)! θ^(-2n)e^(θX), so it is valid for every n including n growing with β; no fixed-order constant explosion hidden. Define s_n=C_X^.5 (A n/β)^n, deterministic genuine thermal L² envelope for each of the n+1 marks at degree n. It can be very small at low degrees. Distinct concrete mark support is the same actual local source stencil for all n. This is not merely unweighted amplitude: use s_n to normalize the **actual projected response operators** below.

## 2. Coherent actual exterior response and local susceptibility test family

Actual full exterior B, actual full raw color complement C=C_j, g=P_B F_i, J=||g||², h_j=P_C P_B F_i. The actual canonical exterior-redraw channel uses k_B=P_B P_C P_B F_i, with Y* from true fresh hidden draw conditional B and prescribed actual modal/projective/auxiliary kernel; independent of original augmented source label conditional B. Keep true actual observation O*⊃Z with Z⊂B, any genuine coherent finite/countable original-time history, and Δ*=P_(O*)−P_Z. Define one and the same **actual frozen source response operator** on every mark

    T_j^*(L)=Δ* P_B P_C P_B L.

Here the B-measurable result is lifted to the true joint law of original B,fresh hidden,Y*, not an independently drawn latent field. For original (not exterior-redraw) observations O with Z⊂O, use T_j(L)=Δ P_C P_B L instead. Both are linear contractions from actual L²(μ) to genuine observation L², with Δ a nested orthogonal projection. Color complement and histories fixed to actual source experiment, no moving conditional kernels. Actual canonical response sqrtQ*=||T_j^*(F_i)||₂; hidden-only difference already budgeted by D in v40, not rederived.

There is a direct physical susceptibility meaning to each mark norm: for real unit-norm coherent test Ψ(O*) centered conditional Z, let ψ_B=E[Ψ|B] under same actual joint redraw law. Then

    <T_j^*(L_pq),Ψ> = <L_pq, P_B P_C P_B ψ_B>_(actual μ).

This is the true local Gram marked-source directional response after identical frozen redraw sequence. Baseline source tilts by any bounded L_pq have derivative at zero given by the same pairing under normalized local reweighting; no re-equilibration of kernels. Dual norm sup over genuine such tests equals ||T_j^* L_pq||₂ because the output lies in the closed range of Δ*. Original operator adjoint analog uses P_B P_C of the test's true original-input conditional mean. This is a concrete response on whole actual angular history, not a sum of arbitrary per-prefix amplitudes. Note s_n is merely an upper envelope, not asserted true variance or lower.

Define actual nonnegative normalized per-degree susceptibility

    ω_n(R,β,V,j)=max_(p+q=n) ||T_j^*(L_pq)||₂ / s_n

(and analog for T_j). Since the true operator contracts, ω_n≤1. The desired physical information is much stronger: actual uniform contraction/profile of these normalized marked overlaps on genuine spatial matching radii, e.g. ω_n≤M_L (1+n)^d ω(R) with ω(R) decaying or appropriately small compared to √(J/A_h) across colors. This is an exact specified family of source-local physical tests with degree-dependent thermal normalization. It does not follow from (1), and no arbitrary degree-independent field-mixing estimate is assumed.

## 3. Polynomial-weighted thermal susceptibility transfer — no exp(Cβ) prefactor

Use the already audited v41 fixed complex radius coefficient estimate for the true canonical neutral expansion near aligned staples,

    M_i(h)−1 = Σ a_pq u^p v^q locally,
    |a_pq|≤C_r h² β^-1 ρ^(-n), fixed ρ>0, n=p+q,

for real |h|≤r and β sufficiently large. Actual finite polynomial N=floor(ηβ) with sufficiently small fixed η gives ||F_i−F_N||₂≤δ_N=C_r h²e^(-cβ) by v41 genuine rare-complement bound; F_N=Σ_(1≤p+q≤N)a_pq L_pq (constant degree zero cancels). No new approximation derived here. Decrease the allowed η further if needed to satisfy

    e(A/ρ)η ≤ 1/8.

This retains the v41 exponential-in-β remainder with perhaps smaller c>0; for β large ensure 1/β also small enough, N≥1. Write L=A/ρ and a_n^therm=(L n/β)^n. For n between 1 and N−1,

    a_(n+1)^therm/a_n^therm
      = (L/β)(n+1)(1+1/n)^n
      ≤ e L(n+1)/β ≤ 1/4.

Consequently for any fixed d≥0,

    Σ_(n=1..N) (n+1)(1+n)^d (L n/β)^n
          ≤ (L/β) Σ_(n≥1) (n+1)^(d+1)4^(-(n−1))
          ≤ C_(d,L)/β.                                    (2)

Using genuine coefficient bound and true thermal norms, (2) proves the **actual weighted absolute susceptibility-transfer budget**

    Σ_(1≤p+q≤N) |a_pq|(1+p+q)^d ||L_pq||₂
           ≤ C_(r,d) |h|² β^-2 =C_(r,d) √A_h,
           A_h=h⁴ β^-4.                                   (3)

The number of marks is O(β²), coefficients may individually grow exponentially at high degree, but true mark moments compensate. In contrast to bounding |L_pq| by its full rectangle sup and getting exp(Cβ) costs, (3) is uniform in volume and degree cutoff on the actual stationary law. It does not claim pointwise coefficient sum small, nor approximate actual latent conditional orientations. It is a temperature-weighted operator susceptibility budget.

On actual exterior redraw observation, linearity and contraction yield

    sqrt(Q*) ≤ Σ |a_pq| ||T_j^* L_pq||₂ + δ_N
       ≤ C_r h² β^-1 Σ_(n=1..N) (n+1) (L n/β)^n ω_n
               + δ_N.                                    (4)

This is exact physical response upper with true measurable normalized susceptibilities, no density inversion/high-degree mode assumption. Identical result for original observation operator T_j. In particular if actual ω_n≤M_L (1+n)^d ω(R), 1≤n≤N, then

    **sqrt(Q*) ≤ C_(r,d) √A_h M_L ω(R)+δ_N.**              (5)

For true bound ω(R)≤(1+R/L)^(-q/2), q>3, gives squared physical response upper ≤2 C² A_h M_L²(1+R/L)^(-q)+2δ_N². The remainder still needs real projected localization or admissible radius/cutoff budget; an absolute exponential β term is not a distance decay claim. For genuine relative-J criterion at given radius, define ω_d^max=max_n ω_n/(1+n)^d; then

    sqrt(Q*)/√J ≤ C_(r,d) sqrt(A_h/J) ω_d^max + δ_N/√J.

Thus sufficient actual ω_d^max ≤ c_r √(J/A_h) with compatible δ_N and per-color allocation, not absolute local smallness or polynomial-degree ansatz. This is why thermal coefficient summability alone cannot conclude physical progress. No J/A_h lower assumed.

## 4. Precise necessary low-degree marked susceptibility if actual response persists

Equation (2) also yields for an integer m∈[1,N], by starting geometric majorant at n=m,

    Σ_(n=m..N) (n+1)(L n/β)^n
        ≤ C(m+1)(L m/β)^m.

Hence the higher-mark contribution to the true operator, even without better physical response than contraction (ω_n≤1), is bounded by

    E_m=C_r h² β^-1 (m+1)(L m/β)^m.                        (6)

This is an operator response budget, not discarding high degree without cost. For any actual response regime sqrt Q*≥γ√J, γ>0, if the already explicit δ_N and E_m together ≤γ√J/2, (4) forces

    **max_(1≤n<m) ω_n ≥ c_r γ √(J/A_h)**                  (7)

(for m≥2; if m=1 hypotheses incompatible). Indeed all degree<m responses sum ≤C_r√A_h times that maximum by (2). If some m≤N satisfies the true error budget, the actual remaining source signal must have an appreciable **specific thermal-normalized local Gram mark susceptibility into the true exterior-averaged angular history**. This is a conditional necessary statement for the canonical source, not an actual numerical lower or a generic substitute F_loc. For very small J no such m< N need satisfy the budget; then high-mark and existing source error remain. One can instead use full N in the necessary maximum with only δ_N≤γ√J/2. There is no inference fixed finite degree always suffices at every physical radius.

## 5. Remaining actual physical gate

Actual degree-weighted normalized susceptibilities ω_n in genuine coherent original-time observation law remain unproved at growing spatial radii. The result reduces the **cost** to transfer them to the canonical source from an exponential-in-β sup estimate to the true thermal scale √A_h, and identifies necessary actual normalized source-local marked response if canonical gain remains appreciable. It is not another local source polynomial approximation: uses checked v41 coefficients/remainder once and assesses how actual physical response of their true thermal-normalized marks enters canonical observable. No generic spectral gap, arbitrary independent modal law, source substitution, projection denominator, or asserted canonical persistence.

For the true v42 collective per-color criterion, need actual normalized response bound and δ_N genuinely compatible with J, true hidden-only D, retained sign and long/mesoscopic/coherent output budgets (not add per-prefix projections as if orthogonal). Then inherited color identity could give D≥κJ, with cumulative squared q>3 physical profile, matching A_L/trajectory, true original-time cap, hidden/continuum separately. These are still unproved. No full physical attenuation or mass-gap claim.
