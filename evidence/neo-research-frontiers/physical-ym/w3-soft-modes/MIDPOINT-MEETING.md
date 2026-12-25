# Midpoint source relocation and forward/backward physical interface
Author: Uncle Ted.

The exact partial-tree pinned conditional construction in PINNED-SCORE-LOCALITY.md makes local marked scores legitimate in the actual finite spacetime Wilson conditional measure, selected one or bounded number of spatial time slices. Here is a sharper relocation and the matching backward conditional channel bound.

## Single-edge source relocation

For path U_1...U_L=V and prefixes P_k, twist only fine edge k:
U_k(t)=P_{k−1}^{−1} exp(tX) P_k, others unchanged.
Then prefixes m<k unchanged, m≥k become exp(tX)P_m, and V becomes exp(tX)V. These translations preserve conditional product Haar; nonpath links unchanged in original variables. In the *fixed original* partial-tree gauge, edge k becomes exp(tX) times its original pinned value (identity or V), and other links are unchanged. Thus each k provides an exactly equivalent derivative of coarse log partition logZ via a single normalized local star score s_{i,k}=β^{-1} D_{i,k}S (defined directly from the plaquette derivative at β=0). The support is the adjacent plaquettes and their links; normalized score bounded by geometry and compact group action, independent L.

For two distinct paths, two such twists commute, and if their stars have no common plaquette the direct mixed action derivative is zero. Exact differentiation yields
D_i D_j logZ = β² Cov_{μ_V}(s_{i,k},s_{j,l}).
This holds for ANY such positions, so choose both midpoint fine links. Distinct coarse paths on a cubic L-grid have midpoints separated >=c L(1+d_b(i,j)) for L sufficiently large: parallel different lines transverse separation >=L, adjacent collinear segments midpoint separation >=L, orthogonal segments at shared or neighboring anchors have axial midpoint offsets >=L/2 (periodic metric); far anchors by triangle inequality. For a bounded number of distinct selected time slices separated by matching b=La, the number of anchor shells still grows as spatial dimension 3, up to fixed slice factor. No shared plaquette for L large.

For same path, choose separated positions k≈L/4 and l≈3L/4. Independently twist them by exp(sX), exp(tX) using original prefixes. Product becomes exp(sX)exp(tX)V=exp((s+t)X)V; piecewise left translation of prefixes still preserves Haar. Mixed derivative is same-coordinate geodesic directional D_i²logZ, no common plaquette. Hence
D_i² logZ = β² Cov_{μ_V}(s_{i,k},s_{i,l}).
This handles diagonal directional Hessians without estimating local second action derivatives. It uses identical generator X for both twists; symmetric Hessian in tangent directions bounded by directional quadratic form and polarization.

**Unproved exact M:** For all pairs of these normalized local star scores (including different positions on the SAME pinned path), unit tangent Lie generators, actual pinned coarse assignments V, finite volume/time extent and needed selected subfamilies, |Cov(s_{i,k},s_{j,l}|V)| <= A(1+d_f(k,l))^{-s}. In a bounded number of spatial time slices s>3 suffices. This is not a mass/exponential premise and has not been proved for the actual conditioned Wilson law.

The relocation yields per-distinct-path mixed Hessian <=C A β² L^{-s}(1+d_b)^{-s}, and diagonal directional Hessian <=C A β² L^{-s}. By spatial shell counting, row sum <=C A β²/L^s, uniform volume. Symmetric block Hessian norm is bounded by this absolute block row via Schur; compact same-coordinate geodesic derivative agrees with Riemannian Hessian for bi-invariant metric. Thus ||Hess logZ||op <=C A β²/L^s. This sharpens previous spread-only estimate by eliminating direct near terms.

## Match to exact backward channel

For source-only B pinned time-zero law, let spread score S_B be the vector of derivatives of action under symmetric path twists (each tangent ξ_i distributed as ξ_i/L across its L fine links). Under μ_B, write K_B=Cov(S_B|B) as a bilinear covariance operator on product Lie tangent. Differentiation of the exact coarse marginal gives Cov(S_B|B)= Hess logZ + E(Hess S|B). Deterministic collective direct action second derivative is bounded in operator norm by Cβ/L: each plaquette has <=4 changed link generators; square sum inequality costs at most factor4, each changed link touches 6 plaquettes, giving 24β/L for normalized plaquette second derivative bound 1. Thus M would give
sup_B ||K_B||op <= Cβ/L + C A β²/L^s.
This is an actual conditional source-only measure, not stationary unconditional covariance averaged over B.

Backward team identity (same finite Wilson Gibbs law, source B and future A, source deformation leaves A untouched):
∇_B log p(A|B) = −E[S_B|A,B]+E[S_B|B].
Total variance bounds its conditional covariance over A by K_B. This does not require a mixed-time derivative or assume time mass. If a uniform pointwise K_B bound is proved and R=Cβ/L is direct action curvature bound, unit S³-product Ricci 2 yields source gradient PI via Bakry–Émery if 2−R−K>0, and gradient conditional-expectation Cauchy gives retained-channel r²<=K/(2−R); gauge-invariant functions are a subspace, so no gauge-orbit quotient metric singularity is needed for this raw-coordinate upper bound. See backward team independent note for exact proof and J.33 complement. All these are conditional on actual K_B.

The same finite time Gibbs source-only law integrates ALL other spacetime links; source pinning is only spatial at time zero. Finite-time transfer trace yields stationary time-slice density at fixed finite cutoff/volume (under archived positive transfer). Uniform finite-time directional density bounds can be passed at fixed cutoff via normalized compact equicontinuity, finite differences and weak convergence; proving such limit compatibility is part of actual physical application. Correct common denominator here is uniform conditional local-score covariance M for spatial anchor dimension 3; not a claimed continuum limit, full-fine-field contraction, arbitrary-cell gap or Yang–Mills mass gap.
