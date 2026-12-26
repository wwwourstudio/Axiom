# v69 actual collective thermal posterior low-latent-mode source exposure

Author: Uncle Ted.

Independent attempt on [frozen actual v69 selection](https://github.com/wwwourstudio/Axiom/commit/637d0ea00d7e712aee5796075441c674f7890a8d), canonical v68 ledger 6f9c6396. Inherit the actual [v68 thermal anchored posterior geometry](https://github.com/wwwourstudio/Axiom/commit/b0fc66d697dc24d53d9b7de92e7e3bf0d20ad70d) and actual canonical thermal source moments. New route: use the true collective covariance of thermally preconditioned raw old coordinates, split into within-row variance and coherent hidden-posterior mean covariance. A source-weighted fraction of the canonical linear projection in low hidden generalized modes implies genuine raw exposure with **no exponential N factor and no inverse density comparison**. Actual cutoff-uniform high-mode count, including under actual source-history tilt, is established; count alone does not bound canonical overlap. Nonlinear and higher-order source components are not assumed small.

## 1. Actual fields and thermal coordinates

Original stationary unpinned SU(2) Wilson μ, β≥2, true ordinary outgoing reduced E=B∨S_R, canonical centered bounded F=F_i, f=P_EF=P_oldF, g=P_BF, J=||g||², D=||f−g||². Finite genuine eligible flat proper matched subclass with N old spatial tangential q_i and hidden mates. Let X=E minus selected old list Q, y entire raw complement of all selected pairs, ξ entire raw complement of Q alone (includes private mates); B⊂X⊂y⊂ξ, E=X∨Q. As in v68, select actual retained unit anchor w_i(X), other links of a genuine old plaquette retained in X, and q_i not in X. Distinct old q share no plaquette. Given ξ true Q is product of actual one-link vMF rows with strengths κ_i≤6β and arbitrary pinned directions u_i. No product conditional on X or y substituted.

Set actual thermal defect t_i=β(1−q_i·w_i)≥0 and true anisotropic linear map

    D_i=√β P_(w_i⊥)+β P_(w_i),

a positive symmetric map on raw R⁴, X-measurable. Here D_i is a matrix, distinct from scalar loss D. Define column Y of N four-coordinate blocks Y_i=D_i(q_i−E[q_i|X]). These are actual old predictor coordinates, with E[Y|X]=0; no synthetic labels. The chosen raw axes may transform with gauge; all covariance/eigenvalue/regression statements below are invariant under simultaneous block orthogonal changes, and canonical scalar f need not be approximated by noninvariant observables.

For one true anchor, |D_i(q_i−w_i)|²=β|P_(w_i⊥)q_i|²+β²(q_i·w_i−1)²≤2t_i+t_i². The actual true plaquette tail Pr(t_i>s)≤C exp(−c s) (the inherited v8/v9 thermal bound) supplies finite uniform moments, without independence. Work at finite selected Q only; original μ and f still alltime.

## 2. Uniform conditional vMF covariance, averaged anisotropic inverse

For a genuine vMF row on S³ of strength κ≥0, direction u, the scalar t=q·u has density proportional to sqrt(1−t²) exp(κ t) on [−1,1]. Its radial variance is ≥c/(1+κ)² and each tangential covariance eigenvalue ≥c/(1+κ). Here is an elementary uniform lower: write s=1−t, density proportional to sqrt(s(2−s)) exp(−κ s), s∈[0,2]. The normalizer is ≤C(1+κ)^−3/2 (integral of √(2s)e^(-κs) for κ≥1, bounded integral for κ≤1). Both intervals [1/(4(1+κ)),1/(2(1+κ))] and [1/(1+κ),3/(2(1+κ))] have probability at least absolute c>0 by their length, lower sqrt density and e^(-κs)≥e^-3/2. Their separation gives the variance lower using independent two draws; the first interval gives E(1−t²)≥c/(1+κ), whose third is each tangent eigenvalue by rotations. For κ=0 choose arbitrary direction u. Thus at κ≤6β, β≥2,

    Cov(q_i|ξ) ≥ c[β^-2 u_i u_iᵀ + β^-1 P_(u_i⊥)].

Put B_i^ξ=D_i Cov(q_i|ξ) D_i. The inverse norm of the right-hand positive lower matrix is at most C(1+s_i), s_i=β||P_(w_i⊥)u_i||²: indeed inverse is c^-1 D_i^-1[β² u_i u_iᵀ+β P_(u_i⊥)]D_i^-1, whose two pieces have norms ≤C(1+β||P_(w_i⊥)u_i||²) and C respectively. Therefore B_i^ξ≥c/(1+s_i) I.

This uses no uniform frame inverse or all-row good event. The genuine row mean E[q_i|ξ]=a(κ_i)u_i with 0≤a≤1 gives |u_i−w_i|²≤2E[|q_i−w_i|²|ξ] (since 1−a u·w≥(1−u·w)/2). Consequently s_i≤4 E[t_i|ξ], including κ=0 with arbitrary u. Conditional Jensen over actual ξ|X yields for B_i=E[B_i^ξ|X],

    **B_i^-1 ≤ C(1+E[t_i|X]) I.**                       (1)

This is the relevant averaged inverse of conditional covariance of normalized raw coordinates, not inversion of a thermal return frame. It is valid at arbitrary actual pinned directions without an all-good product event.

## 3. Actual coherent hidden covariance spectral count

At X fixed, form full finite matrices

    C_X=Cov(Y|X),
    B_X=E[Cov(Y|ξ)|X]=diag_i B_i,
    M_X=Cov(E[Y|ξ]|X)=C_X−B_X≥0,
    L_X=B_X^-1/2 M_X B_X^-1/2≥0.

All B_i positive definite by §2. The equality uses true conditional total covariance and true product rows given ξ; X marginal may be correlated. In particular normalized total covariance is I+L_X. The offdiagonal blocks of M_X encode actual coherent latent correlations (including arbitrary long history correlations), not independent exterior. Because M_ii≤C_ii and the old centered Y_i covariance trace is bounded by E|D_i(q_i−w_i)|²|X, (1) gives pointwise

    tr L_X = Σ_i tr(B_i^-1 M_ii)
      ≤ C Σ_i (1+E[t_i|X]) E[2t_i+t_i²|X]
      ≤ C Σ_i E[(1+t_i)^3|X].                           (2)

Last inequality uses that conditional covariance of two increasing scalar functions of the *same* t is nonnegative (independent two-draw identity), so product of first and second moments is at most third moment. No independence across i. Actual thermal moments imply E tr L_X≤CN, uniformly cutoff β and number of selected rows.

Define actual A_X=Var(f|X), U=EA_X; for h=0 trivial, otherwise true canonical L4 envelope ||F||_4²≤C_r A_h, A_h=|h|⁴β^-4. Then ||A_X||_2≤||f||_4²≤C_r A_h by conditional Jensen. For U>0, density A_X/U defines actual retained-history source weighting. Under that weighting the thermal scalar t_i obeys

    Pr_(A_X/U)(t_i>s) ≤ min(1,C_r A_h/U exp(−c s/2))

by actual Cauchy and true thermal tail. Integrate the cubic moment at deterministic transition level O(1+log_+(C_r A_h/U)) to get E[A_X(1+t_i)^3]≤C U ℓ³, ℓ=1+log_+(C_r A_h/U). Multiply (2) by A_X and integrate; conditional X measurability makes the same estimate valid:

    **E[A_X tr L_X] ≤ C N U ℓ³.**                       (3)

No division prescribed when U=0. Thus for every τ>0 the count n_τ(X)=# eigenvalues of L_X exceeding τ satisfies

    E n_τ≤CN/τ,
    **E[A_X n_τ]≤C N U ℓ³/τ.**

These are genuine averaged coherent hidden generalized-mode counts, not a uniform maximum eigenvalue bound. In particular they do not exclude one or several very high coherent modes aligned with canonical source. They give no count-free bound on number of rows carrying canonical variation. Countable infinite cap not inferred by summing N→∞.

## 4. Dimension-free collective source projection criterion

At each true X, let a=f−E[f|X], A=A_X. Set I^ξ=E[Var(f|ξ)|X]≤I_X=E[Var(f|y)|X] by nested conditional variances, and Var(E[f|ξ]|X)=A−I^ξ. Use finite actual source cross-covariance vectors

    m=B_X^-1/2 Cov(f,Y|X),
    n=B_X^-1/2 E[Cov(f,Y|ξ)|X],
    b=m−n=B_X^-1/2 Cov(E[f|ξ],E[Y|ξ]|X).

For any deterministic vector v at X, the within and hidden covariance Cauchy bounds are exact:

    |vᵀ n|² ≤ I^ξ ||v||²,
    |vᵀ b|² ≤ (A−I^ξ) vᵀ L_X v.

For the first use centered f in ξ and centered Y in ξ over actual joint conditional X; its covariance is B_X. For second use the centered actual posterior means over ξ|X with covariance M_X. Thus for spectral projection P_τ of L_X onto eigenvalues ≤τ,

    ||P_τ m|| ≤ √I^ξ + √[τ(A−I^ξ)].

The spectral projections are measurable functions of finite symmetric PSD matrices, including degeneracies. No eigenbasis alignment chosen by hand. Define

    R_τ(X)=mᵀ P_τ (I+L_X)^-1 P_τ m.

This is exactly the squared norm of conditional orthogonal linear regression projection of the actual centered canonical a onto the corresponding low generalized-mode old coordinate subspace: transformed vector B_X^-1/2 Y has covariance I+L_X and cross-covariance m. Positive definite covariance makes ordinary finite linear regression exact. Hence 0≤R_τ≤A, and R_τ≤||P_τ m||². The original f can be arbitrarily nonlinear; only this actual component is counted. It follows

    **I_X ≥ I^ξ ≥ (√R_τ − √(τ A_X))_+².**             (4)

No product density ratio, cap union or exponential in N. On actual weighted histories with R_τ≥γ A_X, γ>τ≥0,

    I_X ≥ (√γ−√τ)² A_X,
    T_G=E I_X ≥ (√γ−√τ)² E[A_X 1_(R_τ≥γ A_X)].

This is a sufficient **collective canonical signed source mode** lower, independent of group size and β in its coefficient. It would give true matched loss after paying the already checked matched-class comparison if actual weighted history mass relative J were proved. The actual high-mode count of §3 restricts the number (including source-history weighting) of large hidden eigenvalues, but not alignment of canonical m or missing higher-order source variance. A thin coherent high mode can carry the source, so neither count nor positivity of B yields (4) with R_τ replaced by A.

## Remaining red

Actual conditional thermal covariance decomposition, cutoff-uniform averaged high generalized mode count and actual canonical low-latent linear-component criterion replace an all-coordinate posterior density ratio for this component. Neither actual R_τ/A_X nor weighted history lower relative J is proved; nonlinear/high-order source may dominate, or canonical projection may align coherent high hidden covariance. No generic independent marginal, no prior/frame inverse repetition, no J/A_h floor or generic gap/AT, and no unsupported extension to all time cap or corners. Physical q>3 rate, matching, cap/hidden/continuum remain open. No training or Lean claim. Independent review requested.
