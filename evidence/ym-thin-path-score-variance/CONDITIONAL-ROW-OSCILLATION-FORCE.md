# R-FORCE-AT: actual pinned row oscillation improves collective force covariance

Author: Uncle Ted.

Bounded independent mathematical pass on the checkpoint 835165a7 proxy-selected directive R-FORCE-AT (action 101, score 8.08452): seek a non-volume-growing sum of actual conditional coarse force contributions. This does not claim the checkpoint generated the proof, nor that the actual uniform force-class approximate tensorization (AT) target is solved. Analytic, not native Lean-certified.

The original red estimate is uniform over all finite volumes, all retained values, and all product coarse unit directions X:
    
    Var_{μ_V}(F_X) ≤ C_force(L,β) Σ_i E Var(F_X | ξ_except_i),
    C_force=o(L/β²),

or another direct proof that the full actual force covariance operator tends to zero. The source [D8 packet](BACKWARD-DECAY-D6-D10.md) has exact local conditional polarization and single-site PI; worst-boundary Dobrushin fails. Here we improve the **direct force covariance** bound under the real thin-path geometry, not derive the ratio to the single-site sum.

## 1. Actual pinned one-path conditional oscillation

Let the retained coordinates be products V_c of disjoint straight length-L fine paths in the finite-volume pure SU(2) Wilson law. Nondegenerate geometry ensures every elementary four-dimensional plaquette contains distinct edges, and no elementary plaquette contains two consecutive collinear edges on the same straight side. For one path c choose L−O(1) interior fine links, all exclusive to its path, reserving one for density smoothing. Every other retained path product is measurable with respect to the exterior of these selected links. Condition on that entire fine exterior: selected-link conditional densities factor, have local smooth log-weight uniform Hessian bound O(β), and satisfy the actual compact-group maximum-ball minorization and polynomial maximum density derived in [straight-path proof](../ym-j18-straight-path-minorization/README.md) and [relative density proof](../ym-j18-reflected-cell-stay/README.md).

For clarity use Haar H on SU(2), not conjugacy pushforward. A conditional selected block mixture of m=O(sqrt(1+β)) links has Haar component γ≥exp[−C sqrt(1+β)log(2+β)], with k=floor((L−O(1)−1)/m). Its total path Haar component α=1−(1−γ)^k tends to 1. The reserved independent link has density bounded above by M_β≤C(1+β)^(dimG/2); convolving the residual gives the full endpoint path product bounds

    α H ≤ law(V_c | fine exterior) ≤ u H,   u=α+(1−α)M_β.

Disintegrate onto all other retained paths, since their products depend only on fine exterior. The same lower and upper inequalities hold for the true retained conditional law of V_c. The exact positive compact-Haar pushforward density Z(V) is smooth by the triangular prefix Haar coordinates and integration of the finite smooth positive original weight. Its one-coordinate normalized conditional density is continuous and strictly positive. Hence the almost-everywhere bounds extend everywhere, including exceptional retained values, by full support product Haar and positivity. For any fixed other retained coordinates, log Z has coordinate oscillation at most

    δ=log(u/α) ≤ (u−α)/α = (1−α) M_β/α.

When β=O(log L) and L→∞, kγ≥L^(1−o(1)), so δ≤poly(1+β) exp(−L^(1−o(1))) (constants independent volume/retained values). This is a strong pointwise estimate on the genuine retained coordinate oscillation, not a mixing rate of the full chain. Only one path is selected for each such argument; it does not require all paths' fine interior links to be pairwise independent jointly.

## 2. Exact semiconvex slope bound

Let f=log Z. Fix a single unit retained SU2 direction X_c and parameterize its product geodesic as in [the actual score derivation](README.md). Every value of f along this curve differs from every other by at most δ. The source derivative identity gives

    f''=−E S''+Var(S'),   |S''|≤r_L=6β/L, hence f''≥−r_L.

For any real t, Taylor lower bound at zero gives f(t)≥f(0)+t f'(0)−r_L t²/2. If r_L>0 choose t=f'(0)/r_L (negative permitted); the inequality plus oscillation yields |f'(0)|²/(2r_L)≤δ. Thus at every retained point

    |D_{X_c} log Z|≤sqrt(2r_L δ) ||X_c||.

For β=0 the density is constant and the claim trivial. This slope bound replaces the previously used O(β/L) coordinate derivative by a much smaller actual bound. Coordinate curve uses the exact prefix Haar twist; differentiating the integrated endpoint density is legitimate because the variable change preserves Haar and all other retained pins.

## 3. Collective force covariance on a huge but explicitly bounded support

Let X=(X_c) be any unit direction in product coarse metric (Σ_c||X_c||²=1), supported on at most M paths. Take the actual simultaneous product geodesic and set f_X(t)=log Z(V(t)). By the coordinate gradient bound and Cauchy–Schwarz,

    sup_t |f_X'(t)| ≤ G_M := sqrt(M) sqrt(12βδ/L).

The previously derived true simultaneous Wilson derivatives give pointwise

    |S_X''|≤24β/L,
    |f_X'''|≤J_M
      :=96β/L² + 1728β² sqrt(M)/L + 1728β³ M^(3/2).

Use the actual covariance identity f_X''=−E S_X''+Var(F_X). If f_X''(0)=A>0, Lipschitz second derivative gives

    f_X'(t)−f_X'(0)≥At−J_M t²/2.

Taking t=A/J_M yields A²/(2J_M)≤2G_M, so A≤2 sqrt(J_M G_M); if J_M=0 the bounded first derivative forces zero second derivative. Nonpositive A satisfies the same upper bound. Therefore

    Var_{μ_V}(F_X) ≤ 24β/L + 2 sqrt(J_M G_M).

Under β≥1, L≥1, M≥1 this simplifies with fixed constants to

    Var(F_X|V) ≤ O(β/L + β^(7/4)L^(−1/4) M δ^(1/4)).

This is a genuine operator norm bound on the subspace supported by any M paths, conditional on every retained V. Because δ is stretched-exponentially small in L, the bound vanishes on any polynomially growing M(L), and on certain vastly larger families (e.g. M(L) δ^(1/8)≤1). In a selected diagonal regulator exhaustion with controlled number of matching paths, this gives a very strong retained raw-coordinate force covariance bound. It does **not** give a bound uniform over all arbitrarily large volumes at each fixed cutoff, nor a uniform AT coefficient relative to the actual single-site variances (those can be much smaller than the direct bound). A diagonal argument would need an independent construction of the correct continuum/infinite-volume state and actual decay; this estimate alone does not supply it.

## 4. Why coordinate oscillation alone cannot remove M

A logical counterexample (not a Wilson measure): on (SU2)^M define φ(v)=Re tr v/2, the height coordinate of unit S³, and
    
    A(V)=Σ_c φ(V_c),  f(V)=log cosh(ε A(V)).

This smooth function is invariant under separate conjugation of each factor, and represents the log of a mixture of two product weights, not actual gauge-field action. Each coordinate oscillation≤2ε because log cosh has derivative of magnitude ≤1. Sphere height satisfies Hess φ=−φ metric and ||∇φ||≤1. Therefore

    Hess f = ε² sech²(ε A) dA⊗dA
             + ε tanh(ε A) Hess A ≥ −ε I.

But at all φ(V_c)=0, norms of dφ are one and A=0, so Hess f has positive eigenvalue ε² M. Thus arbitrarily small coordinate oscillation and a volume-independent lower Hessian bound can coexist with unbounded collective positive Hessian. Neither the improved oscillation nor the original semiconvexity proves a uniform collective factor without additional spatial structure. This counterexample diagnoses the logical step only; it is not a claim of actual Wilson long-range correlation.

## 5. Current model-selected outcome and exact next obstacle

The chosen directive produced a real sharper conditional force estimate, exploiting the actual pinned Wilson path Haar amplification. It moves the controllable support from polynomial scale in L in the prior bound to stretched-exponential scale, but the required unbounded-volume force-class AT/uniform covariance is still open. Exact missing first leaf: bound the interaction between disjoint blocks of coarse force directions via the actual conditional Wilson spatial covariance (operator row-sum/Schur or a force-specific martingale estimate), not merely each block's variance. A block-diagonal bound alone cannot control a matrix whose positive off-diagonal blocks align. Another viable target is a true volume-uniform conditional covariance of the residual exterior mean force after integrating each path's independent fine variables; the exterior can correlate many path scores even when each marginal influence is tiny. The full physical hidden-channel, actual thick retained observables, all-time decay and continuum reconstruction remain separate.
