# v48 actual immediate exterior deletion: annealed hidden-posterior innovation conversion

Author: Uncle Ted.

Independent attempt on [immutable actual v48 decision](https://github.com/wwwourstudio/Axiom/blob/3969007f1b6b4f584b7e97bc59bc15ca5d2f3a65/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v48/teacher-immediate-exterior-shell-source-innovation-problem-decision.json). New actual local raw-to-exterior deletion comparison with no exponential-in-β coefficient: use Bayes on a finite proper-color subset of the genuine immediate exterior shell while the hidden complement includes **all original times**, and actual joint moment bounds across its distinct incident plaquettes. This extends the earlier v23 two-slab posterior entropy method to the actual v48 exterior marginal and a finite block with exponent independent of block size (prefactor exponential in its size). It does not establish a physical relative source fraction.

## 1. Actual pair form for immediate shell deletion

Use actual unpinned stationary raw SU(2) Wilson μ, finite even dyadic spatial periods ≥4 followed by original Euclidean-time stationary limit, β≥2. Let B be the genuine outer raw exterior and g=P_B^μ F_i, J=||g||². Choose actual finite proper-color E₀⊂B∩S_B, m=|E₀|≥1, disjoint selected D and actual earlier Z support for potential use in v47. Require for each e∈E₀ a true exterior anchor elementary plaquette incident to e whose other three raw links lie in Y=B\E₀. This holds for eligible tangential exterior links at an ordinary flat immediate face (choose tangential-tangential or temporal-tangential plaquette wholly on the exterior origin plane), and no other E₀ link can share that plaquette by proper-color assumption. Not asserted for arbitrary shell geometry or links lacking exterior anchor.

Write x=(x_e)_(e∈E₀)∈SU(2)^m, Y the remaining exterior, Z_h the full raw hidden interior B^c (all original times). For fixed actual y,z, normalized finite raw conditional density f_(y,z)(x) relative to product Haar on x is genuine product vMF, since no plaquette meets two selected links. Each e has six distinct actual unit staple vectors W_(e,k)(y,z), k=1,...,6, oriented so actual defect d_(e,k)=1−x_e·W_(e,k). Thus

    f_(y,z)(x) ∝ exp[β Σ_e x_e·Σ_k W_(e,k)(y,z)].

This finite conditional row is smooth in x and bounded between e^-12βm and e^12βm for every exterior. Actual countably infinite Z_h poses no partition-normalizer issue. Let b_y(dz)=μ(dz|Y=y), ρ_y(x)=∫ f_(y,z)(x)b_y(dz), actual positive conditional marginal density of E₀ given Y. The normalized posterior hidden law is given exactly by Bayes:

    P_(y,x)(dz) = [f_(y,z)(x)/ρ_y(x)] b_y(dz).

All densities bounded and positive at fixed β,m; this supplies a canonical version in x at almost every y. No independence of hidden fields or arbitrary-boundary thermal tail. Define actual exterior pair law ℙ=μ_Y(dy)ρ_y(x)dHaar(x)ρ_y(x′)dHaar(x′). Write

    K_y(x,x′)=∫ [dP_(y,x)/db_y][dP_(y,x′)/db_y] db_y,
    A(y,x,x′)=½|g(y,x)−g(y,x′)|².

The two actual exterior replicates share Y but do not share hidden Z_h in this pair representation. Then the exact conditional-variance identities are

    I_del(E₀) = E_ℙ A = ||g−P_Y g||²,
    I_E₀(g) = E_ℙ(K A) = ||g−P_(E₀^c)g||².

Indeed the actual full-raw-complement pair, sampling two x rows given the same (Y,Z_h), has density ∫f_(y,z)(x)f_(y,z)(x′) b_y(dz) against Haar²; dividing by ρ_y(x)ρ_y(x′) gives K. This holds for entire original-time hidden interior, not a two-layer conditional or finite-time truncation.

## 2. Actual posterior entropy with joint defect tail, exponent independent of block size

At fixed y let H_y(x,x′) be symmetric relative entropy KL(P_x||P_x′)+KL(P_x′||P_x). Finite raw conditional row likelihood ratio cancels its normalizing factors at fixed z. The posterior ratio is therefore exp[βΣ_e (x_e−x_e′)·Σ_k W_(e,k)(y,z)] times ρ_y(x′)/ρ_y(x). Summing the two KL orientations cancels the latter constant. Define u_(e,k)(y,x)=E_(P_x) W_(e,k)−x_e and d_e=||x_e−x_e′||. Exactly,

    H_y = β Σ_e (x_e−x_e′) · Σ_k [E_(P_x)W_(e,k)−E_(P_x′)W_(e,k)]
        ≤ 12β Σ_e d_e² + (β/2) Σ_e,k (||u_(e,k)(x)||²+||u_(e,k)(x′)||²).

For this inequality, separate 6(x_e−x_e′) from the sum, and bound each of the twelve cross terms per e by d_e||u||≤(d_e²+||u||²)/2. Let a_e(y) be actual unit anchor staple exterior-measurable. Then d_e²≤2(||x_e−a_e||²+||x_e′−a_e||²), giving

    H_y ≤ U(y,x)+U(y,x′),
    U(y,x)=24βΣ_e ||x_e−a_e(y)||² +(β/2)Σ_e,k||u_(e,k)(y,x)||².

Under actual marginal μ_(Y,E₀), the hidden conditional P_x reproduces the actual full μ. Jensen for squared distance and exponential yield for κ≤a/49, arbitrary fixed 0<a<1/8 from audited v13 joint defect moment,

    exp(κ U(y,x))
      ≤ E_(P_x) exp[κ β(24Σ_e ||x_e−a_e||² +(1/2)Σ_e,k||W_(e,k)−x_e||²)].

Chord²=2d, anchor is one of six incident plaquettes. Exponent is at most 49κβΣ_(p incident to E₀)d_p. These are **6m distinct** actual elementary plaquettes, since E₀ proper color; no multiplicities and no independence assumed. Therefore by actual joint moment

    E_(Y,x) exp(κ U) ≤ C_a^(6m).

Both pair replicas have this exact marginal. Hölder for their two factors gives with τ=κ/2,

    **E_ℙ exp(τ H_y) ≤ C_a^(6m), τ=a/98.**               (1)

In particular exponent τ is independent of m, β, ambient spatial volume and infinite time histories. Only prefactor grows exponentially in finite block size. This is an actual annealed entropy estimate for the whole all-time hidden posterior, not worst-case pointwise density. It uses a genuine fixed exterior anchor per selected link to control both actual marginal replicas. Prior v23 symmetric tilt and affinity method credited once; distinct geometry, infinite hidden posterior and joint finite block moment are the new application.

By Cauchy–Schwarz on b_y, K≥(∫sqrt(dP_x/db_y · dP_x′/db_y) db_y)². Jensen of the square-root likelihood under either posterior gives K≥exp(-min(KL(P_x||P_x′),KL(P_x′||P_x)))≥exp(-H_y/2). Thus with s=2τ=a/49,

    E_ℙ K^-s ≤ C_a^(6m).                                 (2)

No uniform lower for all exterior pins, no restriction ν posterior product.

## 3. Genuine cutoff-compatible nonlinear source deletion conversion

Actual source L4 yields ||g||₄≤C_r√A_h, A_h=h⁴β^-4. By conditional replica marginals ||A||_(2,ℙ)≤C||g||₄²≤C_r A_h. Let θ=s/(2+s). Hölder, then Cauchy–Schwarz and (2), give

    I_del ≤ I_E₀^θ (E_ℙ A K^(-θ/(1−θ)))^(1−θ)
          ≤ I_E₀^θ (C_r A_h C_a^(3m))^(1−θ).

Hence, for h≠0 and positive deletion variance,

    **I_E₀(g) ≥ c_r exp(-C m) I_del(E₀)
                          [I_del(E₀)/A_h]^(2/s).**        (3)

Constants may be extremely poor but **no explicit exp(-Cβm)** appears. Exponent independent finite block size; m cost exp(-Cm), not a β-dependent finite-energy comparison. Zero deletion or h=0 trivial. This is a non-linear raw innovation conversion, not a uniform linear gap.

For exact canonical source use the actual all-order norm ||g||_k≤C_r k²√A_h inherited by true conditional contraction, so ||A||_k≤C_r k⁴ A_h under pair ℙ. For any event of probability u, Holder with k comparable to 1+log(1/u) yields E[A 1_event]≤C_r A_h Φ(u), Φ(u)=min(1,u(1+log_+(1/u))⁴), up to fixed constant. Thus a possibly stronger actual entropy-truncation lower is

    I_E₀(g) ≥ exp(-T/2) [I_del(E₀)−C_r A_h Φ(min(1,C_a^(6m)e^-τT))]_+.

Writing r_d=I_del(E₀)/A_h (bounded above by C_r) and choosing u=c_r r_d/(1+log_+(1/r_d))⁴≤1/2 with c_r sufficiently small that tail cost ≤I_del/2, T=τ^-1 log(C_a^(6m)/u), gives

    **I_E₀(g) ≥ c_r exp(-C m) I_del(E₀)
        [r_d/(1+log_+(1/r_d))⁴]^(1/s).**                (4)

Here 1/s=1/(2τ), better than 2/s for sufficiently tiny r_d up to logarithmic cost. The choice is valid uniformly r_d∈(0,C_r], since 1+log(1/u) is bounded by a fixed multiple of 1+log_+(1/r_d) times 1+log(1/c_r), and c_r log⁴(1/c_r)→0. This is additional source-tail optimization of same pair lower, not a separate loss. Retain maximum of (3),(4) and worst-case finite DLR if better.

## 4. Exact relevance to true restricted erasure and limits

The new inequality directly concerns actual immediate-exterior deletion energy of original canonical g; it preserves original J and all original times. It can be inserted into the audited v47 raw-ANOVA lower for an eligible E₀ avoiding actual earlier Z and bounded incidence, to compare actual raw innovation to D and rare-source error once. For example if a genuine local block has I_del≥κJ, (3) gives I_E₀/J≥c_r exp(-Cm) κ^(1+2/s)(J/A_h)^(2/s). This is strictly positive at fixed actual J>0 and avoids explicit exponential β cost; (4) improves the small-ratio power. But no lower on J/A_h, no actual I_del/J lower, no uniform cardinality of physically useful E₀, and no proof that this nonlinear conversion supplies the required fixed relative fraction or cumulative physical decay. When J/A_h tiny it can be insufficient even for fixed m, and actual high-energy/approximation/row-good/first-projection/BCB errors and sqrt D must still be paid. This is not a proof of actual shared-product or alltime angular attenuation, and does not require restricted reflection positivity.

No new raw ANOVA or old inward variance argument; distinct all-original-time posterior typing, actual joint incident block moment, and nonlinear cutoff-β-independent marginal-to-raw conversion. Neither uses a guessed conditional exponential tail nor replaces the actual ν kernels; source-relative exterior innovation remains red. No physical q>3, cap, hidden or continuum, no mass-gap claim. Independent review requested.
