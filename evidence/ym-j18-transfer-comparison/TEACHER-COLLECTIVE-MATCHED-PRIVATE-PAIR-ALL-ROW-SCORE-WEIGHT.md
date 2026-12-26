# v58 actual matched private pairs — all-row polynomial contraction and source-weighted collective score budget

Author: Uncle Ted.

Independent attempt at [actual immutable v58 problem](https://github.com/wwwourstudio/Axiom/commit/6c6e1d523ad4512c0ca93a1e8d65b556580a93c8), inheriting [v57 audited ledger](https://github.com/wwwourstudio/Axiom/commit/7dafffe54dc4cb4f69c16dcad404b3e51bd1c805), [strong-row χ² transfer](https://github.com/wwwourstudio/Axiom/commit/05c9671bcdc3034928bfb39a7b80ff50046cab24), and [centered full linear score](https://github.com/wwwourstudio/Axiom/commit/c26912cfbeebeb83e2b20e6f4417de2da90a46b6). Logical independently found the same two-coordinate disk/circle marginal PI and one-sided radial weight proof during this v58 round, so that mechanism is counted once, not a second advance. The distinct collective refinement below controls the *actual source-weighted distribution of linear score mass across weak/strong rows*, avoiding a maximum over bad rows or unweighted rare-event removal. Uniform polynomial weak-row contraction is established for actual matched pair channels, but no actual surviving-J coverage is proved.

## 1. Actual matched geometry

Use true original unpinned stationary Wilson μ, β≥2, finite even dyadic spatial periods≥4, original Euclidean-time histories. Genuine nested B⊂B_old, f=P_Bold F_i, g=P_B f, J=||g||², D=||f−g||². Let E be a finite eligible matched family of old e∈B_old\B with private inward opposite links t outside B_old, each pair sharing exactly one plaquette, all variables distinct, no original plaquette incident to variables from two different pairs, actual old F_i stencil disjoint. Write y=raw complement of all pair links and Y=(y, all w), B⊂y⊂Y. Use the actual fixed-connector Haar isometries on t into w. Given y, the true conditional pair density is the genuine product
    ∏_(i∈E) π_i^y(dq_i,dw_i),
    π_i^y ∝ exp(β[A_i·q_i+L_i·w_i+q_i·w_i]) σ(dq_i)σ(dw_i),
with fixed |A_i|,|L_i|≤5. This is conditional independence only on full raw outside y; no independent exterior, no factorization of canonical source. Indeed f_y may depend on all q_i simultaneously, but not any w_i by B_old-measurability. Define actual b=P_Y f, local joint projected and innovation variances
    P_E(y)=Var(b|y),  I_E(y)=E[Var(f|Y)|y],
    V_E(y)=Var(f|y)=P_E(y)+I_E(y).
The last equality is elementary conditional variance decomposition; D≥E V_E already by tower, so it is not a new physical gain. The substantive estimates concern I_E or score energy relative P_E.

## 2. All-row marginal PI of actual single private w

Fix actual pair y and write A,L. Marginal ρ(dw) is proportional exp(βL·w) Z(β|A+w|) dσ(w). If A≠0, put a=A/|A|, s=a·w and φ(s)=log Z(β sqrt(|A|²+1+2|A|s)); for A=0 take arbitrary a and φ constant. Here Z is the unit S³ Haar axial partition function. As in [v57 c26912cf](https://github.com/wwwourstudio/Axiom/commit/c26912cf), m(κ)=d log Z/dκ satisfies m'=1−m²−3m/κ, h=m/κ satisfies κh'=1−4h−κ²h². Haar expansion h=1/4−κ²/96+O(κ⁴) near 0 and h''=−2h² at any h'=0 show h'<0 for all κ>0. Thus φ'=β² |A| h(κ)≥0 and φ''≤0; analytic extension at κ=0 holds because Z is an even analytic function, positive on actual κ, so log Z is smooth as function of κ² including zero. These concavity statements hold for every |A|≤5, not just strong pair. No singular derivative at A=0 or H=0 is used.

Choose an orthonormal pair of real axes a,a_2 spanning A,L, padding by any orthogonal axis if dimension <2. Write w=(z,sqrt(1−|z|²) ξ(θ)), z∈open unit disk in R²; ξ unit circle in perpendicular two-plane. Axes depend on y only and need not be gauge choices; no derivative in y. The coordinate Gram has base I+zz^T/(1−|z|²) and angular block 1−|z|², zero cross entries. Its determinant is 1. Therefore normalized S³ Haar is exactly uniform disk times normalized circle on this full-measure chart. The actual density depends only on z:
    p(z) ∝ exp(β L_2·z + φ(z_1)),
where L_2 is L in the chosen plane. It is genuine log-concave on disk. For a smooth w-function F, let F̄(z) = E_θ F(z,θ). The precise intrinsic gradient form is
    |∇_w F|² = (∇_z F)^T (I−zz^T)∇_z F
                       + (1−|z|²)^−1 |∂_θ F|².
Hence conditional circle PI (unit circle gap 1), Jensen for the base gradient, and variance decomposition reduce the full marginal PI to the disk weighted form
    Γ(U)(z)=(∇U)^T(I−zz^T)∇U.
Specifically the integrated conditional circle variance is bounded by the actual angular intrinsic energy, and ∫Γ(F̄)p is bounded by the actual integrated base intrinsic energy. The disk boundary has Haar zero measure; smooth spherical functions have finite true weighted energy and F̄ is smooth on each inner disk. The following proof needs only this interior smoothness and finite energy, using r<1 until integration.

## 3. Explicit one-sided annulus proof for the degenerate disk metric

One-sided radial density comparison avoids a potentially large full Cartesian derivative near |A|≈1,s≈−1. For unit θ∈R² and r≥u, U_log=β L_2·z+φ(z_1) satisfies
    log p(rθ)−log p(uθ)≤6β(r−u).                              (1)
Indeed first term ≤5β(r−u). If θ_1≤0, φ increasing means its outward change nonpositive. If θ_1≥0 and r,u≥0, then s≥0, |A+w|≥sqrt(|A|²+1); direct derivative φ'=β |A| m(κ)/|A+w|≤β. Thus φ contribution ≤β(r−u). Case A=0 gives zero. We will not need reverse comparison or assume full log-density Lipschitz O(β).

Let ε=1/[24(1+β)], R=1−ε, S radial strip [1−2ε,R]. Let c be U mean in inner disk r≤R normalized by its actual p mass. On inner disk the Euclidean PI constant of normalized p is bounded by e^(1/2): tilt the smooth concave log density by exp(−|z|²/2), so negative log Hessian≥I on convex disk with Neumann boundary. Integrated weighted Bochner on that compact smooth disk with nonnegative boundary convexity shows first positive eigenvalue≥1 (equivalently spectral expansion and energy). Comparing the tilted normalized density with p costs max/min ratio ≤exp(R²/2)≤e^(1/2); the two normalizers cancel in the variance/energy comparison. Therefore, with original unnormalized inner-disk integrals on both sides,
    ∫_(r≤R) |U−c|² p dz ≤ C ∫_(r≤R)|∇U|² p dz
        ≤ (C/ε)∫_(r≤R) Γ(U) p dz,                             (2)
since smallest eigenvalue of I−zz^T is 1−r²≥ε on the inner disk. No density concentration assumption.

For outer r∈[R,1), average over s∈S uniformly (length ε):
    |U(rθ)−c|² ≤ 2|U(sθ)−c|² + 2|U(rθ)−U(sθ)|².
For s≤r and r−s≤2ε, (1) gives p(rθ)≤e^(1/2)p(sθ). Also r≤1,s≥1/2. Integrating r dr p(rθ) and averaging s bounds the first term by a universal constant times ∫_S |U−c|² p(sθ)s ds. For second term Cauchy-Schwarz along the radial segment gives
    |U(rθ)−U(sθ)|² ≤ [∫_s^r (1−v²)|∂_v U(vθ)|²dv]
                        log[2ε/(1−r)].
Indeed ∫_s^r dv/(1−v²)≤log[(1−s)/(1−r)]≤the displayed logarithm. For v∈[s,r] in this segment the one-sided bound similarly gives p(rθ)r≤C p(vθ)v. Thus after multiplying by p(rθ)r, the first factor is bounded by C ∫_(1−2ε)^1 (1−v²)|∂_v U|² p(vθ)v dv. Averaging s and integrating r gives finite factor
    ∫_R^1 log[2ε/(1−r)]dr = ε(1+log2).
Integrate over θ; radial derivative in Γ is exactly (1−v²)|∂_v U|² and the angular-base term is nonnegative. The resulting outer estimate is
    ∫_(r>R) |U−c|² p dz ≤ C∫_S |U−c|² p dz
                                + Cε ∫_(r≥1−2ε) Γ(U)p dz.
Combine (2), and global variance ≤∫|U−c|²p, to prove genuine
    Var_p U ≤ C(1+β) ∫ Γ(U)p .
Together with the exact circle decomposition, this yields for every true pair exterior, no strength restrictions,
    **Var_ρ F ≤ C(1+β) E_ρ |∇_w F|².**                      (3)
The constant is independent of A,L, iterated shells, total volume, original time. It is an auxiliary single-w marginal PI not a global lattice/physical transfer gap. Logical's independently obtained disk/circle proof and one-sided annulus comparison are the same mechanism and counted once. The exact coefficient 6 in (1) is not a separate gain.

## 4. Actual all-row pair channel and genuinely collective source-score weighting

For conditional true pair with actual or arbitrary row function f_y(q) independent of w, b_y(w)=E[f_y(q)|w,y]. Genuine Bayes differentiation gives
    ∇_w b_y=β P_(w⊥) Cov(f_y,q|w,y).
Hence pointwise |∇_w b_y|²≤β² Var(f_y|w,y) (vector Cauchy and E|q−Eq|²≤1). From (3),
    Var(b_y|y) ≤ C β²(1+β) E[Var(f_y|w,y)|y].
So all-row squared maximal correlation of the true q-to-w conditional channel is ≤M/(1+M), M=C β²(1+β), and the squared norm loss is ≥c/(1+β³). This polynomial weak-row bound applies when both fields cancel, not inferred from strong exterior typicality.

Stronger source-weighted collective refinement: given y, the entire true w marginal is the product of its true single-pair marginals ρ_i. Given Y=(y,w), q_i are genuine independent vMF rows, κ_i(Y)=β|A_i+w_i|. Write M_i(Y)=Cov(q_i|Y) positive definite 4×4, C_i(Y)=Cov(f,q_i|Y) vector and
    K_i(Y)=C_i^T M_i^-1 C_i.
The inverse is exact conditional optimal full centered linear q_i row projection (all finite-strength row densities strictly positive); no independent assumption on f. For different i the true conditional q_i centered linear spaces are orthogonal by independence given Y. Thus
    Σ_i K_i(Y)≤Var(f|Y)
pointwise by conditional Bessel, as for the single-row full projection. This use of common Y is legitimate here and does not sum earlier incompatible singleton frames. With a weighted L² coefficient interpretation and truncations no singular Euclidean bound on M_i^-1 is needed.

All-strength true q-row covariance has op norm ≤C/(1+κ_i): transverse variance v_per≤1/κ_i by divergence for κ_i>0, radial v_par≤C/(1+κ_i)² by the checked axial density moment estimate in v57 c26912cf, and all variances ≤1 at κ_i≤1. For the actual multivariate b(w)=E[f_y(q_E)|y,w_E], differentiating product conditional law with respect to each actual w_i separately gives
    ∇_(w_i) b=β P_(w_i⊥) C_i.
The proper-pair geometry makes all other row scores independent of this derivative at fixed y,w, even though f_y depends on all q_E. Hence pointwise
    |∇_(w_i) b|² ≤ β² ||M_i||op K_i ≤ C β² K_i/(1+κ_i).
Conditional product variance tensorization and (3) applied to each w_i with others fixed yields the exact actual weighted collective estimate
    **P_E(y) ≤ C β²(1+β) E[Σ_i K_i(Y)/(1+κ_i(Y)) | y].**      (4)
No assumption all pairs good, no factor proportional |E|, no maximum of row weights or union bad-tail removal, no artificially independent posterior source. This is genuinely source-weighted actual score mass, not counting private thermal fluctuations: K_i is the projection of the conditional *canonical f residual*. Averaging (4) proves
    E P_E ≤ C β²(1+β) E Σ K_i/(1+κ_i) ≤ C β²(1+β) E I_E.
It also gives improvement if the actual score mass lies in thermal-strength rows. For example classify individual κ_i≥3β or <3β, write S_good=EΣ K_i 1_(κ_i≥3β), S_bad=EΣ K_i 1_(κ_i<3β), S_good+S_bad≤E I_E. Then
    **E P_E ≤ C [β² S_good + β³ S_bad]**                       (5)
for β≥2. This charges only the true canonical projected source energy on weak rows, not absolute A_h bad-event subtraction or the event that any bad pair exists. If I=E I_E>0 and θ=S_bad/I∈[0,1], actual condition E P_E≥γJ would imply
    D≥I≥γ J / [C β²(1+β θ)].
This is an adequate conditional variable-fraction form for later physical accumulation if the actual source response γ and shell coverage suffice. If I=0 then (4) implies E P_E=0. The relative response E P_E/J and actual θ along growing physical shells are not proved. No lower J/A_h or required relative rarity is assumed. The worst all-weak cost is still polynomial β^-3, not a uniform constant fraction.

## 5. Independent product-channel sector interpretation

Additional exact alternative statement from the same true product conditional y: let T_i be normalized conditional expectation q_i→w_i. Constants preserved and centered subspaces invariant. Each centered squared norm ≤r_i=M/(1+M) from all-row (3), and also ≤1/2 on strong |A_i|,|L_i|≥4 for β≥β0 by the audited χ² result. Decompose the actual f_y into orthogonal finite product ANOVA components f_S indexed by nonempty subset S (orthogonal projections by centering each input marginal). Product T sends distinct subset components into orthogonal output subsets because true output marginals are independent given y; squared norm on S is ≤r_S=∏_(i∈S)r_i. Tensor norm follows by successive one-factor norm inequalities and density of simple tensors. With V_S=||f_S||², P_S=||(∏ T_i)f_S||², the exact conditional relations are
    V_E=Σ_S V_S, P_E=Σ_S P_S, I_E=Σ_S(V_S−P_S),
    I_E≥Σ_S(1−r_S)V_S.
Equivalently I_E≥Σ_(r_S>0)(1/r_S−1)P_S, with zero transmitted component for r_S=0. Sectors meeting a good pair have r_S≤1/2 without any all-good event; weak-only sectors pay the polynomial cost or stronger product over their actual degree. In particular I_E≥c(1+β³)^−1 V_E pointwise in y; no cardinality penalty. These product-channel statements and (4) are alternative estimates of the same conditional innovation, not serial gains. No actual concentration of source in high-degree sectors, or sum over overlapping/nonmatched pairs.

## Scope

The genuine all-row channel estimate covers even bad A,L without exponential weak-row subtraction, and the weighted collective refinement (4)-(5) gives an actual source-relative score-cost interface in exactly the matched geometry. The shared disk/circle PI is one independently corroborated mechanism; conditional tensorization/product norm is a consequence, not another physical advance. The central open requirement is still actual matched conditional predictor or innovation fraction relative surviving J at appropriate original-time and physical-radius steps, and adequate coverage of matched sets. All-time physical q>3/matching/cap/hidden/continuum separate, no global gap or surrogate model. No training or native Lean proof. Independent review requested.
