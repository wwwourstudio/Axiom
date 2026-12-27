# v74 actual collective canonical radial channel via good-input erasure

Author: Uncle Ted.

Independent attack on [frozen actual v74 choice](https://github.com/wwwourstudio/Axiom/commit/8e53866880501005c9bbf8b4713f80312d0a231f), inheriting [v73 true private radial-channel minorization](https://github.com/wwwourstudio/Axiom/commit/e7d22e4e8f49d4488265a046f54d686821a21f8e) audit b5177a32. New conditional collective conversion avoids an all-good α^N requirement on the *actual correlated radial latent source*: independent channel refresh flags permit an exact lower in terms of actual deleted-input conditional variance after retaining the actual good-mask labels. It does not prove the deleted-input mass relative J.

## 1. Genuine simultaneous radial channel

Take original stationary unpinned Wilson μ, β≥2, finite selected proper compatible ordinary negative-face flat opposite-mate group Q=(q_i), W=(w_i), all original times retained. Each old A_i (five returns) and T_i (shared connector) genuinely X-measurable, X=E minus Q, y full pair complement, ξ full old-Q complement. Actual source F=F_i ξ-measurable by source halo, f=P_E F, g=P_B F, J=||g||². All selected q conditional ξ independent true vMF rows. Let a_i=A_i/|A_i| when nonzero, define S_i=q_i·a_i, ζ_i=(T_i w_i)·a_i. On weak |A_i|<4 one may instead take S_i,ζ_i constant, with no good label for those coordinates; this restricts retained radial observations and is allowed in what follows. Keep all other old variables in X.

Given ξ, S-vector conditional law is the product of the actual radial kernels p_(X,i,ζ_i)(dS_i) derived in v73. Because every row depends only on X and its own radial ζ_i, S is conditionally independent of ξ given X,ζ by actual conditional tower. In particular

    v=P_(X,ζ)F=P_(X,ζ,S)F,
    f_rad=P_(X,S)F=P_(X,S)v=P_(X,S)f.

No product prior on ζ conditional X; it may be strongly correlated. Set b=v−P_XF, V=E b², R=||f_rad−P_XF||². True radial channel gives V−R=E Var(b|X,S).

For fixed deterministic L≥1, α=e^(-L²), define actual good mask C=(C_i)_i, C_i=1 iff |A_i|≥4 and β(1−ζ_i)≤L². Each is X,ζ measurable, with actual per-row thermal tail under admissible 1≤L²≤c0β as in v73. On C_i=1 the whole-output true kernel satisfies p_(X,i,ζ_i)≥α p_(X,i,1). Denote reference row k_i=p_(X,i,1), depending only X. Thus it has an exact probability-kernel decomposition α k_i+(1−α)r_(X,i,ζ_i) with r the normalized nonnegative difference (α<1). On bad inputs use the original row unchanged. No exponential lower on product kernels asserted.

## 2. Genuine enlarged channel with independent flags conditional on good mask

Enlarge the actual X,ζ law by flags M_i∈{0,1}: conditional on X,ζ independently draw Bernoulli α if C_i=1, otherwise M_i=0. Because C is deterministic of X,ζ, this implies M independent of ζ given X,C, with flags independent across good labels only. Conditional on X,ζ,M sample S_i from k_i if M_i=1, from r_i if good and M_i=0, otherwise original p_i. The resulting marginal law of (X,ζ,S) is exactly the original one by product decomposition. If desired extend this auxiliary law with the original conditional law of F given X,ζ; radial conditional independence ensures the marginal of F,X,ζ,S agrees as well. The proof only needs actual b(X,ζ), not a new source. Write A={i:M_i=1}, and retained latent ζ_(A^c).

Conditional on

    H=(X,C,A, ζ_(A^c)),

the S law depends only on H, not on erased latent ζ_A: flagged rows use k_i(X), other rows use their own retained ζ and labels. This statement is on the genuine augmented channel and follows directly by testing conditional products. It grants no independence among the input ζ coordinates. Thus E Var(b|H,S)=E Var(b|H), and furnishing the estimator with additional H information cannot increase mean squared error. Therefore

    **V−R = E Var(b|X,S) ≥ E Var(b|X,C,A,ζ_(A^c))
          = E_(X,C) E_(A|C) E[Var(b|X,C,ζ_(A^c)) | X,C].**       (1)

In last expression A is a deterministic subset when evaluating the inner conditional variance, then averaged with the independent flag law given C. This is an exact source-specific collective input-erasure lower; no event all outputs refreshed and no α^N multiplier required. Conditioning on C is important: good label may itself carry canonical information, and no variance in that label is counted as erased. No assertion true input ζ|X,C product or ordinary ANOVA applies.

For a positive integer k, let I(C)={i:C_i=1}. On |I(C)|≥k choose an independent uniform k-subset T of I(C) given X,C, and define

    W_k^lat(X,C)
       = E_T E[Var(b|X,C, ζ_(T^c))|X,C].

Set it zero when too few good labels. Conditional X,C,T, event T⊂A has probability α^k. For every realized A containing T, deleting A leaves a smaller retained field than deleting T, so the conditional mean variance for T is a lower bound on that for A. This applies to actual input law conditional X,C, not a hybrid independent input. Averaging proves

    **V−R ≥ α^k E W_k^lat(X,C).**                           (2)

For fixed k no block cardinality N in coefficient. At k=1 this includes the actual average single-good-input deletion mass; it is not a sum of overlapping singleton source variances. Neither W_k^lat nor V is claimed proportional to radial old source R or J. Correlated latent source may be redundant, and the good mask and unflagged inputs may retain nearly all information. Actual per-coordinate thermal tails alone do not prove a useful collective source deletion mass.

## 3. Actual preceding-shell and radial approximation budget

In inherited ordinary one-halo geometry, every selected private w origin −R and old retained X lie in B_(R−2), and ζ vector is measurable in that earlier exterior (T,a X-known). Hence X∨ζ⊂B_(R−2), even for the simultaneous finite group. Write H_recent=J_(R−2)−||f||², N_rad=||f−f_rad||²; true nested projections give

    V−R=||v||²−||f_rad||²≤H_recent+N_rad.

Combining with (1)-(2),

    **H_recent+N_rad ≥ E_(X,C,A) E[Var(b|X,C,ζ_(A^c))|X,C,A]
                       ≥ e^(-k L²) E W_k^lat(X,C).**      (3)

For geometry without earlier inclusion use the full omitted source residual, not H_recent. N_rad is actual whole selected radial residual, not a sum of singleton residuals. If an actual source-weighted latent deletion fraction relative J and sufficiently small N_rad were independently established, (3) could pay already-existing recent-shell loss; it is not an additional current-shell gain. Even fixed k cost can be severe if actual thermal source ratio requires large L; no assumed ratio. Distinct compatible groups still share earlier-shell budget and may overlap; no across-group addition permitted. 

## Remaining red

This is a genuine collective nonlinear radial-source conversion on the actual joint correlated input law, distinct from v73 singleton variance and angular ANOVA. It supplies a new sufficient latent deletion profile without α^N, but does not show that actual profile has useful mass relative J, or control actual N_rad. No actual physical attenuation, no assumed canonical sparsity/input independence, generic gap/AT or J floor; all original-time and physical q>3 matching/cap/hidden/continuum remain open. No training or Lean. Independent review requested.
