# v74 actual collective private-radial source randomized-erasure attenuation

Author: Uncle Ted.

Independent mathematical attempt on [actual frozen v74 decision](https://github.com/wwwourstudio/Axiom/commit/8e53866880501005c9bbf8b4713f80312d0a231f), canonical v73 ledger 0d7ba4e. Inherit [actual private radial source channel](https://github.com/wwwourstudio/Axiom/commit/e7d22e4e8f49d4488265a046f54d686821a21f8e) (audit b5177a32). New result: for a true compatible collective flat radial group, the common radial kernel components yield a *random latent input erasure* attenuation criterion rather than the previous simultaneous α^N minorization. The latent private radial inputs may be arbitrarily correlated under the true physical law. Thermal bad inputs are paid via actual canonical L4 and actual randomly selected bad count. This is a collective nonlinear radial-source budget on original source conditional expectations; its genuine latent erasure variance/J remains unproved.

## 1. Actual group field and radial source channel

Original stationary unpinned SU(2) Wilson μ, β≥2, true eligible ordinary negative flat face with sufficient inset and proper matched opposite-mate geometry of v71/v73; finite selected Q=(q_i) and W=(w_i), i≤N, no cross-pair incident plaquette. Old q_i origin −R−1 and private inward mate −R. Define E=B∨S_R, X=E minus Q, full old-only complement ξ, canonical centered bounded F=F_i, f=P_EF, g=P_BF, J,D. Source stencil disjoint all selected Q,W. For every selected row, its five nonshared old returns A_i and shared connector isometry T_i are X-known (proper class prevents another selected q in a retained plaquette). Actual conditional Q|ξ genuine product of vMF A_i+T_iw_i; F is measurable in ξ. Let a_i=A_i/|A_i| and set s_i=q_i·a_i, ζ_i=(T_iw_i)·a_i. On X-histories |A_i|<4 one may take s_i,ζ_i constants and mark this row bad; all claims below hold with this convention. In particular no radial direction asserted at A_i=0.

As in v73, each actual conditional s_i law depends on ξ only through X,ζ_i, given by (1) in the prior source. Conditional product on ξ gives exact entire radial channel

    law(S|ξ)=⊗_i p_(X,ζ_i),   S=(s_i), ζ=(ζ_i).

Hence conditional on X,ζ the same product channel is valid, and S conditionally independent of ξ (including original F). Crucially **ζ|X need not be product**. Define v_rad=P_(X,ζ) F, f_rad=P_(X,S)F. True tower gives f_rad=P_(X,S)v_rad. Let b=v_rad−P_XF, V=E b², R=||f_rad−P_XF||². Then V−R=E Var(b|X,S), b a true canonical radial latent function of X,ζ. No artificial source substituted.

For deterministic 1≤L²≤c0β, C_i={|A_i|≥4, β(1−ζ_i)≤L²} and α=e^(-L²)∈(0,1). Actual radial full-output kernel lower from v73 is p_(X,ζ_i)≥α p_(X,1) on C_i. Actual six plaquette thermal defects give marginal bad bound Pr(C_i^c)≤C e^-cL², uniformly each selected row. Neither independence between C_i nor simultaneous all-good needed.

## 2. Exact conditional channel augmentation and erased-input loss

Introduce auxiliary mask M⊂[N] independent of original X,ζ,source, with independent Bernoulli α inclusion per index. Conditional on X,ζ,M generate S_i independently with the following true channel splitting:
- if C_i holds and i∈M, use p_(X,1);
- if C_i holds and i∉M, use normalized residual (p_(X,ζ_i)−α p_(X,1))/(1−α);
- if C_i fails, use original p_(X,ζ_i) regardless of M.

Nonnegative normalized residual by true kernel lower. Integrating the independent masks gives exactly the original product radial channel conditional X,ζ, coordinate by coordinate. Thus this is an auxiliary disintegration of the **same actual radial source joint law** on X,ζ,S (and F), not an independently postulated hybrid Wilson measure. Can extend original source joint by first conditioning F on X,ζ; the genuine conditional independence established in §1 makes this exact. For weak X with constant radial variables, original bad-row channel is point mass, no special reference needed on bad rows.

Let D_M={i∈M:C_i holds} be the genuine selected good erased input coordinates. Define the additional-information field

    Z = σ(X,M, (1_Ci)_(i∈M), (ζ_i)_(i∉D_M)),

with random-subset arrays understood as indexed lists with their mask labels. Given Z, for every erased i∈D_M, S_i has common law p_(X,1) independent of its ζ_i; for all remaining coordinates their output row law fixed by the now retained ζ_i and known mask. Since all conditional output sampling factors were independent given X,ζ,M, the full S law conditional X,ζ,M is Z-measurable. Therefore S conditionally independent of ζ (and b) given Z. Actual variance decomposition under this auxiliary representation then gives

    **V−R = E Var(b|X,S) ≥ E Var(b|Z,S) = E Var(b|Z).** (1)

No independence of latent private radial inputs needed. Unlike requiring common kernel component simultaneously at every row (α^N), this reveals a random subset of correlated latent inputs and erases precisely selected good coordinates. Information gain from output bounded by this actual partial-input reveal.

## 3. Compare to true ideal Bernoulli latent-erasure profile

Define base field Y=σ(X,M,(ζ_i)_(i∉M))⊂Z and true ideal radial latent random-erasure profile

    W_α^rad = E Var(b|Y).

This is on actual correlated private input law, not old q-coordinate sparse erasure and not a product input ANOVA. The additional data in Z consist only of selected good/bad indicators and actual selected bad-input values. Set B_bad={at least one selected i∈M with C_i false}. This is Z-measurable; on its complement Z restricted to that event provides no data beyond Y and the event indicator (all selected good status, no selected retained values). Conditional mean of any Z-measurable function on that good event is therefore Y-measurable there, via this explicit random-array representation.

Here is the variance cost of the extra reveal with no input independence. Put b0=b−P_Y b, t=P_Z b0. Then E[b0|Y]=0 and

    W_α^rad−E Var(b|Z)=E t².

On B_bad, conditional Jensen gives E[t²1_Bbad]≤E[b0²1_Bbad]. On its complement, since no extra values revealed, t is the conditional Y mean of b0 given B_bad^c. Let p=Pr(B_bad|Y), and split histories on p≤1/2 vs p>1/2. On good event and p≤1/2,

    (1−p) t² = (E[b0 1_Bbad|Y])²/(1−p)
             ≤ p/(1−p) E[b0²1_Bbad|Y]≤E[b0²1_Bbad|Y].

All-zero denominators on p=1 irrelevant; on p>1/2, bound full conditional E[t²|Y]≤E[b0²|Y] by conditional Jensen. Thus

    E t² ≤ 2 E[b0²1_Bbad]+E[b0²1_(p>1/2)]
          ≤ C ||b0||₄² √Pr(B_bad),

using Pr(p>1/2)≤2Pr(B_bad). Actual canonical envelope ||F||₄²≤C_r A_h, A_h=|h|⁴β^-4, and both nested radial/source and mask projections contractions imply ||b0||₄²≤C A_h. Independence of mask M from true original ζ and thermal histories gives union bound

    Pr(B_bad)≤Σ_i Pr(i∈M,C_i^c)
             =α Σ_i Pr(C_i^c)≤ C α N exp(−c L²).

This does not require actual C_i independent or a source-independent good event. Combining (1) produces rigorous collective radial loss

    **V−R ≥ W_α^rad
                 − C A_h min(1,√(α N) exp(−c′ L²)),**
    α=e^-L², 1≤L²≤c0β.                                  (2)

Constants may absorb the union-tail prefactor. This replaces the product all-good overlap α^N by a genuine actual mask-erasure variance profile with a selected-bad source-tail payment. The profile itself can be small: when input correlations make retained radial inputs highly predictive of b, erasing many coordinates need not lose much variance. No W_α^rad≥α V or generic input approximate tensorization inferred. L can be chosen from actual source/mask profile only after establishing its size and admissible physical budget; no assumed ratio.

## 4. Actual current/recent-shell consequence

For stated true ordinary outgoing geometry X and all ζ_i (private links at origin −R, A_i,T_i retained old) lie in B_(R−2), the feasible prior separated source exterior. Let f_-=P_(B_(R−2))F and H_recent=||f_-||²−||f||². Then ||v_rad||²≤||f_-||² by genuine nesting, and N_rad=||f−f_rad||²=||f||²−||f_rad||² because X∨S⊂E. Centering by P_XF cancels, so V−R=||v_rad||²−||f_rad||²≤H_recent+N_rad. Thus

    **H_recent+N_rad ≥ W_α^rad
                      − C A_h min(1,√(α N)e^(-c′L²)).** (3)

If earlier geometric inclusion unavailable, replace H_recent with true full hidden source residual variance, not unverified recent loss. This is actual collective radial source attenuation criterion for a whole compatible selected group with coherent radial source b, not sum of singleton bounds. Different classes use different X/ζ and overlapping recent losses; no cross-color summation claimed. Actual nonradial N_rad may itself require separate quantitative canonical angular detection; no presumed negligible.

## Remaining red

Need actual latent radial mask-erasure energy W_α^rad/J on cutoff-compatible L,N,original-time caps and source-compatible neighborhoods, plus actual controlled nonradial remainder or genuinely separate compatible angular budget. This is distinct from old Q sparse erase/retain and from independent angular refresh ANOVA: input ζ is truly correlated, and loss stays an actual conditional radial source variance. No generic gap/AT or input factorization, J/A_h floor, all-good product minorization, repeated singleton radial identity or count-only inference. Actual physical q>3 matching/cap/hidden/continuum and mass gap remain open. No training or Lean claim. Independent review requested.
