# v78 actual two-link quantitative energy-fiber variance via clipped convex base

Author: Uncle Ted.

Independent attack on frozen actual v78 choice [2c3d45adf61613602b5297529db1545d7d5c230c](https://github.com/wwwourstudio/Axiom/commit/2c3d45adf61613602b5297529db1545d7d5c230c), inheriting actual two-link level-fiber geometry f147c003/e20d12fe and gradient-span bounds. This derives a quantitative **function-level** conditional variance comparison for the same actual genuine two-link retained energy component, with severe beta-dependent factor. The shared coarea/conditional Poincare mechanism with independent sibling counted once; the direct clipped convex product and elementary diameter comparison give explicit delta^-3 cost (delta^-5/2 for rank 2), and actual conditional independent two-draw trimming handles bad fibers without dividing by favorable probability. No more general component or physical source/J claim.

## 1. Genuine two-link conditional law

Original stationary unpinned Wilson μ, beta≥2, genuine finite selected retained union Q and source-separated canonical f=P_E F_i. Let component exactly two links q1,q2 with unique shared retained plaquette; condition X=E minus just these two coordinates, including other retained components and all actual original-time exterior. Component energy, up to X constant, is S=a·q1+b·q2+q1·O q2 from the exact four other wholly retained plaquettes at each link and unique shared one. O orthogonal real quaternion map, a,b actual sums of four oriented unit returns independent q1,q2, |a|,|b|≤4. Rotate q2 by O, transform b accordingly, so here O=identity, preserving Haar, gradients and norms. Work first on X-strong event |a|≥2; weak requires the actual sum of four retained defects >2 (since 4−q1·a≥4−|a|). Genuine stationary thermal tails imply P(weak)≤C exp(-c beta).

At fixed full raw complement of the two links, true joint Wilson conditional has finite incident action with at most 12 terms and normalized trace absolute ≤1, hence density relative product normalized S³ Haar between exp(-C beta) and exp(C beta). Mixing over the actual complement given X preserves these bounds. No independence of the old marginal or hidden law. At fixed X, compare to the product Haar *reference only*; after conditioning on S=s and an event, the relative density remains between exp(-C beta) and exp(C beta) with enlarged absolute C, by conditional density ratios. Source f has actual smooth finite-coordinate versions under almost every X by prior normalized posterior derivative result. Define true squared gradient-span distance

    D_f(q)=min_(c real) [|gradient_1 f−c gradient_1 S|²+|gradient_2 f−c gradient_2 S|²],

which agrees with the pointwise v77 component quantity; at ∇S=0 take no subtraction. E_C=E D_f, under original μ, not Haar.

## 2. Actual Haar-reference conditional energy representation

Fix strong X and a real s in the energy range. Write U=span(a,b), d=dim U≤2 (strong a here gives d≥1); choose orthonormal coordinate frame at this fixed X. Let u=P_U q2, r2=sqrt(1−|u|²). Product Haar projection onto U has density proportional to (1−|u|²)^((2−d)/2) on d-dimensional unit ball, with conditional q2=u+r2 ξ, ξ uniform on S(U^perp) of dimension 3−d≥1. This standard projection density follows by latitude volume of S³; d=1 semicircle exponent 1/2, d=2 uniform disk.

Set c=a+q2, L=|c|∈[1,5], ĉ=c/L, tau=(s−b·q2)/L. These L,tau depend only on u, since L²=|a|²+1+2a·u and b∈U. Define

    H_s(u)=|a|²+1+2 a·u−(s−b·u)².

This is concave quadratic, and feasible energy iff H_s≥0. Given q2, q1 Haar latitude along ĉ has density proportional to sqrt(1−tau²) d tau, and ds=L d tau; thus Haar-reference density of s given q2 proportional to sqrt(H_s(u))/L². Combining, the conditional reference base density at s is proportional on feasible u to

    (1−|u|²)^((2−d)/2) sqrt(H_s(u))/L².

Conditional ξ remains uniform, since the likelihood depends only u. Given q2,s, q1 is uniform on its S² latitude when H_s>0. This is ordinary reference disintegration, not a claim of independent actual Wilson fields given energy.

For deterministic 0<delta≤1/2 define good actual event (we later integrate in original μ):

    G={ |a|≥2, |P_U q2|²≤1−delta,
                      H_{S(q1,q2)}(P_U q2)≥delta }.

At fixed strong X,s the clipped reference base K={|u|²≤1−delta,H_s(u)≥delta} is convex compact (intersection of ball and concave superlevel) of diameter≤2. When G has positive conditional probability, K has positive d-dimensional measure. On K the reference unnormalized weight above has upper bound C and lower c delta^{(3−d)/2}, using 1≤L≤5 and |H_s|≤L²≤25 on feasible set. Thus its max/min ratio is ≤C delta^{-(3−d)/2}≤C delta^-1, and ≤C delta^-1/2 when d=2. No uniform level-density mass assertion.

## 3. Product coordinates, derivative through genuine constrained energy, and PI

Let a_hat=a/|a|. Since |a|≥2, ĉ·a_hat≥(|a|−1)/(|a|+1)≥1/3. Choose a smooth orthogonal R(ĉ) taking a_hat to ĉ with uniform bounded derivative on this region. Explicitly K0=ĉ a_hat^T−a_hat ĉ^T, R=I+K0+K0²/(1+ĉ·a_hat); this is the plane rotation (identity on orthogonal complement), denominator bounded below and derivative bounded. Verify R a_hat=ĉ and orthogonality, also identity at ĉ=a_hat. Then using ω uniform on fixed unit S² in a_hat^perp, set

    q2=u+sqrt(1−|u|²)ξ,
    q1=tau ĉ+sqrt(1−tau²) R(ĉ)ω.

The conditional product Haar reference on clipped level has exactly these coordinates with independent base u of displayed weight, independent uniform spheres ξ,ω. Using this map with uniform base on convex K defines an auxiliary product reference for the proof only, whose weight ratio to the true Haar-level reference is the one above. All actual expectations still use genuine μ.

For u∈K, both sqrt(1−|u|²)≥sqrt(delta) and sqrt(1−tau²)=sqrt(H_s)/L≥sqrt(delta)/5. Derivative q2 in u has norm ≤C delta^-1/2, in ξ tangent norm≤1. As functions of q2, derivative L, ĉ bounded absolute since L≥1, and derivative tau bounded by |b|/L+|tau|/L≤5, since |tau|≤1. Derivative sqrt(1−tau²) therefore bounded C delta^-1/2 with respect to q2. R derivative bounded. Consequently derivative of (q1,q2) in u,ξ,ω tangent directions has norm ≤C delta^-1 (larger bound common to all coordinates). Each derivative stays in product sphere tangent and annihilates S, since energy s fixed by construction. Thus for the pullback of f on K × sphere × sphere, the squared ordinary product gradient is ≤C delta^-2 D_f: pairing with a derivative vector does not see any multiple c ∇S, take pointwise minimizing c. The bound uses only fixed-dimensional tangent basis (total dimension five); no conditioning on zero gradient or fiber regularity outside clip.

Uniform measure on any convex K of positive d-volume, d≤2, has variance bound C diameter² times gradient energy: for two iid points, segment integration and Cauchy, split interpolation t≤1/2 (hold second point, change first variable, Jacobian≤2^d) and t≥1/2 vice versa; convexity retains segment inside K. This gives Var≤2^(d-1) diam² E |∇|². Standard unit sphere Poincare on ξ and ω (first nonzero eigenvalue dimension of respective unit sphere ≥1) and elementary product variance decomposition/Jensen give an absolute product constant for uniform u and both spheres. Weight comparison uses max/min ratio (variance infimum over constants and energy density lower) so not its square. Comparing to clipped Haar energy reference and then to true conditional q|X,S=s,G using actual exp(±C beta) density ratio yields

    **Var_mu(f|X,S=s,G) ≤ C exp(C beta) delta^(-(7−d)/2)
                              E_mu[D_f|X,S=s,G].**             (1)

For rank d=1 this is delta^-3, for rank d=2 delta^-5/2. The uniform conditional law on energy s is used only for almost every s; on zero-G levels no estimate needed. Fixed X choice of reference frames has no derivatives in X, and other retained components held fixed.

## 4. Genuine original-law bad trim gives full function-level bound

Weak |a|<2 has actual thermal probability as in §1. Conditional on all raw except q2, U fixed, its actual vMF density max≤C beta^(3/2) relative Haar, as audited v77. Haar q2 projection event |u|²>1−delta has mass O(delta) for d=2, O(delta^(3/2)) for d=1. Conditional all raw except q1, ĉ fixed on strong, H_{S(q)}=L²(1−(q1·ĉ)²). Event H<delta implies q1 in two caps of radius C sqrt(delta), because L≥1. Actual q1 density max≤C beta^(3/2), so event probability ≤C beta^(3/2)delta^(3/2). Tower and union therefore give

    P_mu(G^c)≤p_delta=min(1,C[exp(-c beta)+beta^(3/2) delta]).

None of these events claimed independent or uniform under source conditioning.

Let Z=(X,S), draw two independent actual q tuples conditionally on Z (each has true original μ marginal together with Z). Then E Var(f|Z)=1/2 E(f−f')². On both-good event the contribution is E[P(G|Z)² Var(f|Z,G)]≤E[P(G|Z) Var(f|Z,G)], which by (1) is ≤C exp(C beta) delta^-3 E[1_G D_f]. For either bad, union probability ≤2p_delta and true source L4 contraction ||f||4²≤C_r A_h (both actual marginals), so source-weighted Cauchy bounds contribution ≤C_r A_h sqrt(p_delta). This avoids dividing by P(G|Z), even if some levels mostly bad or entirely bad.

Consequently for every deterministic 0<delta≤1/2 the actual canonical projection satisfies the quantitative function-level bridge

    **||f−P_(X,S)f||²_2 = E Var(f|X,S)
            ≤ C exp(C beta) delta^-3 E_C + C_r A_h sqrt(p_delta).**     (2)

If true X-plane rank always two on good histories the first cost can use delta^-5/2; generic strong X permits rank one and (2) uses uniform delta^-3. No source/J lower or actual physical rate guaranteed. The actual f component gradient estimate of v77 may be substituted once; not an independent energy decrement. This is a positive finite two-link quantitative response rather than exact-zero connectedness only.

## Remaining physical gate

Actual two-link component eligible scope only; larger connected components, fiber topology and PI unproved. Severe exp(C beta) and reciprocal clip costs and actual bad thermal/source budgets must be met at physical cutoff and radius, with actual J relative mass, no assumptive lower. The surviving function of component energy needs genuine radial attenuation and coherent source/J. No cross-color overlap accounting or alltime infinite energy sum inferred. Physical q>3, matching/cap/hidden/continuum remain red. No generic gap/AT, artificial physical field product, training or native Lean. Independent review requested.
