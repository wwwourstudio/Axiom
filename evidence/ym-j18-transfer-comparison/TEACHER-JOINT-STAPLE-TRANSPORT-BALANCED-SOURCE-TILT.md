# Clipped signed-source staple transport on the actual post-refresh law
**Uncle Ted.** — independent v36 attempt, 2026-12-26.

Source: immutable [actual teacher v36 problem-only decision](https://github.com/wwwourstudio/Axiom/blob/0e0df32d1c0822bda5905344f0af1e751ef710d4/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v36/teacher-joint-staple-transport-problem-decision.json). Inherits actual v35 correlated staple row-cost bound 410c0347 / independent audit 4f9823c8, not a new row-cost computation. The advance is a **balanced signed-source posterior transport** criterion that only transports the part of the true latent staple law reweighted by the surviving neutral source. It avoids requiring information about the full scalar U. No physical rate or native formal proof claimed.

## 1. Actual conditional tilt (not a replacement Gibbs law)

Fix color j. The original raw Wilson input has earlier reveal E, all raw complement C_j, and selected color A_j. The actual augmented U is obtained by the stipulated color refresh, true conditional interior redraw and actual preferred local source replica. Thus U -- C_j -- original A_j, E subset C_j. Set G=cosh(h U/β)−1, H_h=|h|²β^-2, A_h=H_h². h=0 gives zero throughout. Let W_T be a genuine complete finite prefix of the remaining short/attached products and H_T the whole latent staple vector on its raw edges. As in the audited v35 derivation, the actual conditional row of W_T given C_j, U is K_T(H_T), the product vMF row pushed through the actual product map. No conditional independence given E alone.

Choose K≥1, τ=C_r H_h K² with C_r sufficiently large that G≤C_r H_h U² (U≤2β, |h|≤r). Put T_clip=min(G,τ); μ_E=E[T_clip|E]. Given each earlier history e define a normalized positive weight

    w = 1 + (T_clip−μ_E)/(2τ),     1/2≤w≤3/2,     E[w|E]=1.

This is an auxiliary probability reweighting of the actual original+refreshed joint law, not a substitute physical Wilson measure. In particular, the conditional row K_T given H_T is unchanged under this tilt because w depends only on U and E, and W_T is conditionally independent U,E given the requisite H_T and E on this law. To see the latter directly, for bounded W test b, actual E[b(W_T)|C_j,U]=K_T(H_T)b and w is measurable given C_j,U; take conditional expectation given E,H_T after multiplying by w. This is enough without any unconditional independence.

Let ν=Law(H_T|E), ν̃(dH)=E[w|E,H_T=H]ν(dH). The actual output conditional marginal is P=νK_T; the reweighted output is P̃=ν̃K_T. Its exact density is

    r_T=dP̃/dP = E[w|E,W_T]
        =1+(E[T_clip|E,W_T]−μ_E)/(2τ).

Consequently the actual clipped source squared reveal gain is

    Z_T²:=||E[T_clip|E,W_T]−E[T_clip|E]||₂²
          =4τ² E_E χ²(P̃||P).

Since r_T∈[1/2,3/2], the function f(r)=r log r−r+1 has f(1)=f′(1)=0 and f″≥2/3 on this interval, giving KL(P̃||P)≥χ²(P̃||P)/3. Thus

    Z_T² ≤12τ² E_E KL(ν̃K_T || νK_T).                         (1)

This is a direct **source-directed** information metric. It controls only the signed observable G, rather than I(U;W_T|E), which may also include features of U irrelevant to this linear predictor.

## 2. Balanced transport only of excess signed staple mass

For each E,H define the actual centered latent response

    z(H)=E[T_clip−μ_E|E,H_T=H]/(2τ),  |z|≤1/2, ∫z dν=0.
    δ_E=∫z_+ dν=∫z_- dν.

If δ_E=0, the tilted and original staple fields have exactly the same law, hence output source gain zero. Otherwise form ν^+=z_+ν/δ_E, ν^-=z_-ν/δ_E. The two marginal laws ν̃=(1+z)ν and ν share common mass ω=min(1,1+z)ν of total 1−δ_E. For *any jointly admissible measurable conditional coupling* Γ_E of ν^+ and ν^-, a coupling of ν̃,ν is

    diagonal(ω) + δ_E Γ_E.

This is exact even with correlated whole-field latent staples, and the diagonal part has zero conditional output KL. If C_T(H,H′) is the already audited genuine v35 row entropy cost (true radial vMF remainder, angular 3βd²/b for compatible complete private paths, proper component/raw cost otherwise), data processing on the common pair and conditional output rows gives

    E_E KL(ν̃K_T ||νK_T) ≤ E_E[δ_E ∫C_T dΓ_E].                 (2)

The first latent marginal here is the **excess source-weighted staple distribution**, the second is its deficit. No independent per-edge pairing or arbitrary coordinate gauge optimization is allowed. All normalization, true positive measure and relative orientation/coherent contact structure remain in ν^±. For comparison, a coupling of every actual ν_(E,U) to ν can be mixed using w(E,U) to couple ν̃ to ν; with w≤3/2 this gives the old full-U row cost times at most 3/2. The balanced construction need not transport posterior differences that cancel under the scalar source weight. No strict improvement in the actual physical numerical cost is claimed.

Define B_j^bal(K) as supremum over exhaustive finite complete-product prefixes of the infimum over admissible measurable conditional Γ_E of the RHS of (2), with δ=0 cost zero. Then

    ||E[T_clip|E,W_S]−E[T_clip|E]||₂² ≤12 τ² B_j^bal(K).    (3)

Here W_S is the entire original-time remaining product history. Indeed increasing finite-prefix conditional expectations converge in L² (bounded T_clip); apply (1),(2) on each prefix. There is no finite-window replacement. Infinite cost is possible. All couplings are for the whole field on each prefix, not separately optimized marginal products; the supremum may include coherent histories of growing support.

## 3. Thermal tail and source-relative sufficient budget

In the true original augmented law, the inherited local replica thermal tail P(U>t)≤2 C_* exp(−t/16) holds unconditionally. For τ=C_r H_h K² as above, (G−T_clip)≤C_r H_h U² 1_{U>K}. Integrating the tail (K⁴P(U>K)+∫_K^∞4t³P(U>t)dt) yields

    ||G−T_clip||₂² ≤ C_r A_h (1+K)^4 exp(−K/16)
                  ≤ C'_r A_h exp(−K/32).

The difference of conditional expectations P_(E,W_S)−P_E is an orthogonal projection; its operator norm is at most one. Since h_j=E[G−EG|original Ω] and E,W_S are original data, the tower identity gives the desired actual short-redundancy increment. Minkowski with (3) proves

    ||E[h_j|E,W_S]−E[h_j|E]||₂
       ≤ √12 C_r H_h K² √B_j^bal(K) + C_r H_h exp(−K/64).    (4)

In contrast to the full-U Φ(I) approach, no I(U;W_S|E) smallness is demanded. The actual squared reveal projection ||R_j h_j||² is the sum of its short term and the orthogonal remaining long/coherent-product gain from the true v34 compression. For permitted finite disjoint long paths use the audited C_r A_h Δ_j²/(1−Δ_j) contribution (or a separately justified genuinely summable long/path remainder; any uncompressed coherent remainder must be included, not silently dropped). Thus with positive surviving J it suffices to establish the concrete new condition

    Σ_j A_h [ C_r K_j² √B_j^bal(K_j) + C_r exp(−K_j/64) ]²
          + actual long/coherent remainder ≤ α² J,   α<1.    (5)

K_j may be chosen deterministic per radius/cutoff and J, not after observing an individual row; a sufficiently large K_j makes the absolute thermal squared error small vs J, but increases K_j⁴ in the transport budget. Quantitatively, when J/A_h is small one may use K_j of order log(A_h/J) with adequate constants, requiring actual sum of balanced costs at most c J/(A_h K_j⁴) and true remainder budget. K_j>2β simply clips nothing at a sufficiently large threshold, but the general bound remains valid. There is no assertion that such costs or the time summability occur in Wilson theory. Through the exact v33 lower D≥(√J−√Σ||R_jh_j||²)_+²/K_colors, (5) implies D≥(1−α)² J/19. The original cumulative log-loss q>3 requirement, squared J_R≤A_L(1+R/L)^−q and matching amplitude/extrapolation budget in the immutable directive remain mandatory, with physical lengths a_lat R and a_lat L and actual time.

**Remaining red.** Obtaining the small, growing-radius balanced whole-staple transport cost for the actual source excess/deficit distribution and all-time contact remainder. This is narrower than full U mutual information: it deliberately discards cancelled source-weighted posterior differences, yet is not a proof of their quantitative cancellation. No generic gap, independent staple fields, gauge-averaged product shortcut, or uniform low-degree capture assumed. No finite spatial or temporal fixed-radius bound extrapolated. The actual physical squared attenuation, matching trajectory, cap, hidden and continuum gates remain open.
