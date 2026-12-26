# JEPA v62 — actual compressed canonical source label and geometrically stopped resolvent

Author: Uncle Ted.

Independent attack on [actual frozen v62 choice](https://github.com/wwwourstudio/Axiom/commit/9c776a647c25bd6eb92b839a27248d501d6fcb87), inheriting [v61 exact reduced source compression](https://github.com/wwwourstudio/Axiom/commit/27aefb5d69b01050a978c525bfb2e50e6f227f1b), audit 761e4fe4. A bounded label of the **actual canonical source**, passed through the genuine compressed resampling path with fresh old-observable conditional redraws, gives a source-specific probabilistic representation of the positive near-zero resolvent. There is no generic assumed gap or source amplitude floor. This is an exact equivalent information-control target with paid constants; a quantitative physical bound on the resulting information remains unresolved.

## 1. Actual reduced outgoing compression and genuinely refreshed hidden law

Original stationary unpinned Wilson μ, β≥2 and finite even spatial periods≥4, all original Euclidean time. Select the **reduced original outgoing convention**: old exterior B_old, actual v29 sufficient shell S_R, new outgoing B⊂B_old with S_R⊂B_old\B. Let E=B∨σ(S_R)⊂B_old. Actual sufficiency gives f=P_Bold F_i=P_E F_i, and g=P_B F_i, r=f−g, J=||g||², D=||r||². F=F_i is actual bounded centered canonical neutral local source. Use actual v59 matched classes y_c (full raw complements), Q_c=P_yc, M=I−mean Q_c. On L²(E),

    A0=P_E M P_E,  K=I−A0=P_E (mean Q_c) P_E.

Here K is a self-adjoint positive Markov contraction: conditional expectations preserve positivity, constants and stationary marginal μ_E. B⊂y_c and E so B is retained exactly under every transition. By audited v61 exact reduced kernel, ker(A0)=L²(B), thus actual r has no zero atom; positive spectrum need not have a gap. T_R and D,J unchanged relative true outgoing f. Do not identify this reduced positive spectrum with the original unreduced one.

A concrete actual path realizing K is as follows. From current E-coordinate value e, choose c uniformly among genuine classes and draw a **fresh full raw configuration from μ(.|E=e)**. Retain its y_c-data z and then draw a fresh full raw configuration from μ(.|y_c=z). Keep its E-coordinate value as e'. All these kernels are the true original stationary conditional laws on full original histories; no truncated temporal approximation, no artificial independent exterior. Infinite coordinate spaces here are countable products of compact raw groups, hence regular conditional laws exist. Composition of the two conditional projections gives exactly K, and actual B retained pointwise. It is essential that the first hidden draw be fresh conditional only on E: raw-only matched sweep without this E re-projection would preserve the different full-raw invariant in v60. 

## 2. Actual bounded canonical source label, not an arbitrary source replacement

At original stationary raw X_src, generate binary L∈{−1,+1} with

    P(L=+1|X_src)=(1+αF(X_src))/2,

with any fixed α>0 such that α||F||∞≤1/2 (at h=0, F=0 trivial). This is an auxiliary label defined by exact source value, not a change of original Wilson field distribution. The unconditional label is fair because E_μ F=0. Its true initial exterior posterior is P(L=+1|E_0)=(1+α f(E_0))/2 where E_0 is the E-coordinate of X_src. Generate the compressed Markov path E_n by the actual transitions in section 1, **independently of L and X_src given E_0**. In particular the fresh hidden draw is not the original X_src, whose source could correlate with L beyond E_0. Stationarity and reversibility of K give

    P(L=+1|E_n)=(1+α K^n f(E_n))/2,
    P(L=+1|B)=(1+α g(B))/2.

Indeed for any bounded test of E_n, propagate backwards by K^n and use its self-adjointness in μ_E. Since B retained and K fixes B, these are also the posteriors for I(L;E_n|B). All probabilities here lie in [1/4,3/4], including the B marginal.

For p,q in [1/4,3/4], Bernoulli KL is the Bregman divergence of x log x+(1−x)log(1−x), whose second derivative lies in [4,16/3]. Taylor integral gives 2(p−q)²≤KL≤(8/3)(p−q)². Therefore putting H_n=I(L;E_n|B),

    **(α²/2)||K^n r||² ≤ H_n ≤ (2α²/3)||K^n r||².**          (1)

The actual surviving label signal I(L;B) satisfies the same bounds with J (unconditional label fair), and H_0 satisfies them with D. Ratios may be formed only when their denominator positive; no assumption J/A_h or D/A_h. This is an exact encoding of canonical source response, not training or sampling a synthetic unrelated source.

## 3. Geometrically stopped genuine compressed history gives the exact resolvent scale

Let N be independent of the entire construction and label with P(N=n)=t/(1+t)^(n+1), n≥0 for t>0 (mean 1/t). The observation includes N, so conditional mutual information

    ℋ(t)=I(L;(N,E_N)|B)=Σ_n P(N=n) H_n

by independence of N. Write ν_r^0 for the spectral measure at r of the actual reduced A0. By self-adjointness,

    E_N ||K^N r||² = ∫ Σ_n P(N=n) (1−λ)^(2n) dν_r^0(λ)
                   = ∫ t/[t+2λ−λ²] dν_r^0(λ).

For 0≤λ≤1, λ≤2λ−λ²≤2λ. Hence the integral lies between ½ R_t and R_t, where

    R_t=⟨r,t(A0+tI)^−1 r⟩=∫ t/(t+λ) dν_r^0(λ).

Together with (1) this proves the genuine canonical source **resolvent representation**

    **(α²/4) R_t ≤ ℋ(t) ≤ (2α²/3) R_t.**                    (2)

In particular ν_r^0([0,t])≤2R_t≤8 ℋ(t)/α². For J>0, ℋ(t)/I(L;B) and R_t/J are comparable with absolute constants; for D>0 use H_0 for R_t/D. Thus a genuine quantitative source-label-information retention estimate at actual geometrically stopped compressed updates directly gives the desired positive near-zero spectral bound. No replacement by a worst-case all-function contraction, no requirement of nonzero J floor. Fixed-regulator atom exclusion does imply R_t→0 as t↓0 and hence ℋ(t)→0 at that fixed regulator; it gives no actual convergence rate uniform in physical scale, so this is not a physical result.

An equivalent statement for a true graph-shell atom-free step uses E=B_old, B=W_n and the actual compression of that step; section 2 only needs the correct kernel and B retained. This note's primary quantitative identities refer to reduced outgoing E and do not transfer its positive spectrum to another compression.

## 4. True one-step information loss and explicitly paid class energy

The actual compressed chain gives a second operational relation which respects class conflicts. Put v_n=K^n f, r_n=v_n−g. The label posterior given E_n is (1+αv_n)/2. Conditional on E_n, sample class c and the actual y_c-history z from the fresh first raw draw of section 1. Conditional on B this is a Markov chain L→E_n→(c,z)→E_(n+1), retaining c at the intermediate stage but not necessarily at the final stage. The label posterior at (c,z) is exactly (1+α Q_c v_n(z))/2 by conditional stationarity, no original hidden source reused. Conditional mutual-information difference between E_n and this stage equals I(L;E_n|B,c,z) by the chain rule and Markov property. The same Bernoulli bounds as above show

    α²/2 ⟨r_n,A0 r_n⟩
       ≤ H_n−I(L;(c,z)|B)
       ≤ 2α²/3 ⟨r_n,A0 r_n⟩,

because the mean squared conditional posterior loss is (1/K)Σ_c||v_n−Q_c v_n||²=⟨r_n,A0r_n⟩. This is a single actual average, not independent simultaneous classes.

Likewise E_n→E_(n+1) actual Markov chain gives
    H_n−H_(n+1)=I(L;E_n|B,E_(n+1)).
Its actual Bernoulli posterior loss squared equals ||r_n||²−||K r_n||²=∫(2λ−λ²)(1−λ)^(2n)dν_r^0. Hence

    **α²/2 ⟨r_n,A0 r_n⟩ ≤ H_n−H_(n+1)
                  ≤ 4α²/3 ⟨r_n,A0 r_n⟩.**                 (3)

The entire compressed step already contains the intermediate loss; do not add the two inequalities as independent gains. At n=0, ⟨r,A0 r⟩=T_R/K, the exact old-shell class source energy. At later steps the evolving compressed canonical predictor v_n is not necessarily the original canonical posterior f, so (3) is actual auxiliary information dissipation, not a serial claim of physical shell shrinkage.

## Remaining physical gate

The source near-zero resolvent is exactly equivalent, up to stated universal constants and explicit α scaling, to information retained about the actual canonical local source label by a geometrically stopped genuine compressed conditional path after subtracting the retained B information. This gives a concrete source-specific quantity to bound, including actual hidden redraws and role of old E re-projection. It does not prove ℋ(t) small relative to I(L;B) or H_0 at cutoff-compatible t, or a canonical D/J lower, or shell coverage of actual positive fraction. A mere all-function conditional gap or fixed-regulator atom exclusion is insufficient. Conditional positive band/d0 criteria from v61 remain only criteria. No generic simulated source, J floor, exterior independence, physical q>3/matching/cap/continuum or mass-gap claim. No training or Lean. Independent audit requested.
