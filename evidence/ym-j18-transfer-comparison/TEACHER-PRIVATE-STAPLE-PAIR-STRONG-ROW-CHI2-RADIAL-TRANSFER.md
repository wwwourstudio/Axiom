# v57 actual private-staple pair — uniform strong-row radial and angular transfer

Author: Uncle Ted.

Independent attempt on [actual frozen v57 selection](https://github.com/wwwourstudio/Axiom/commit/d128e93cca652d48aa376d98edecd9a7d36b5753), inheriting reviewed v56 actual private-staple angular score transfer, ledger c4c1f48. New local result: on the actual strong five-return pair, an upper bound strictly less than one on the squared maximal correlation of the true conditional pair holds uniformly as β→∞, via exact shifted-mode quadratic geometry and a uniform χ² Gaussian limit. It controls the complete transmitted predictor including radial variation, without angular PI or a source-weighted logarithmic loss in the good pair. It is not a lower on the actual transmitted variance relative surviving J.

## 1. True stationary local pair, actual source and good geometry

Original unpinned Wilson SU(2) μ at β≥2, finite even dyadic spatial periods≥4 and original Euclidean-time stationary law. As in checked v55/v56, take an eligible ordinary old exterior tangent e∈B_old∖B and its genuine private inward parallel opposite link t sharing exactly one plaquette, disjoint actual original source stencil, no periodic coincidence. Five other staples of each do not involve the other. Set y=Y'=all raw except e,t, Y=all except e, B⊂Y'⊂Y. In the true transformed quaternion coordinates q,w, Haar-isometric orientation of t determined by actual connectors in y, the exact conditional pair is

    π_y(dq,dw) ∝ exp β(A·q+L·w+q·w) σ(dq)σ(dw),

A,L the respective actual fixed five-return sums, |A|,|L|≤5. All original other links/history are fixed, not a factorized exterior or truncated time. The old canonical f=P_Bold F_i=f_y(q) is independent of w functionally; g=P_B f; J=||g||², D=||f−g||²; b_y(w)=E[f|Y]. Define E_good={|A|≥4,|L|≥4}, a genuine Y'-measurable event. The result below is uniform in A,L on this compact set, β≥β0 for an absolute (not numerically optimized) β0.

## 2. Exact centered mode and global domination

At a global mode (q0,w0) of A·q+L·w+q·w on S³×S³, maximize each coordinate separately. Hence q0=(A+w0)/h_q, w0=(L+q0)/h_w, where 3≤h_q,h_w≤6. Put u=q−q0, v=w−w0. Because q0·u=−|u|²/2 and w0·v=−|v|²/2, the exact exponent difference from the maximum is

    −β h_q |u|²/2 −β h_w |v|²/2 + β u·v.                   (1)

This identity holds globally, not a Taylor approximation. By 2|u·v|≤|u|²+|v|² it is strictly negative away from the mode. The maximizer is unique and depends continuously on A,L by compactness and uniqueness (any subsequential limiting maximizer maximizes the limiting potential). Define true auxiliary independent reference ρ_q⊗ρ_w on S³×S³ with densities proportional to exp(−β h_q |u|²/2), exp(−β h_w |v|²/2), respectively. This is used only in a comparison of actual pair density; the actual conditional law π is not replaced. Let s=βu·v, C=E_ρ e^s. The joint density relative ρ is e^s/C. The two true marginal densities relative ρ_q,ρ_w are m_q(q)/C,m_w(w)/C where

    m_q(q)=E_ρw e^s,   m_w(w)=E_ρq e^s.

They are strictly positive and their C factors cancel in the joint χ² integrand. In particular the exact identity is

    1+χ²(π || π_q⊗π_w) = E_ρ [e^(2s)/(m_q m_w)].          (2)

Uniform domination: rotational invariance of ρ_w yields E_ρw v=(E[w·w0]−1)w0. Under the genuine vMF reference strength κ=β h_w, the defect t=1−w·w0 has density proportional to e^(−κt)√(t(2−t)) for 0≤t≤2. Its mean is at most C0/κ for κ≥1: upper numerator by √2 Γ(5/2)κ^(−5/2), lower denominator on [0,1/κ] by 2/(3e)κ^(−3/2). Therefore β|E v|≤C0/3, and likewise for E u. Jensen gives m_q≥exp(βu·E v)≥exp(−2C0/3), and similarly m_w. Combining (1)–(2), the integrand against Haar×Haar, with reference normalizers included, is bounded by a constant times

    β³ exp[−β (h_q/2−1)|u|²−β(h_w/2−1)|v|²]
    ≤ β³ C1 exp[−β(|u|²+|v|²)/2].                     (3)

The β³ normalization follows from a cap of radius β^(−1/2) in each S³, uniformly h∈[3,6], giving a lower normalizer c β^(−3/2) per row. No small denominator on the actual marginals is assumed. In particular, (3) makes the contribution from either point outside any fixed small cap uniformly exponentially small times β³, and outside bounded √β-scaled balls uniformly Gaussian-small.

## 3. Uniform actual χ² limit and explicit margin

For any sequence β_n→∞ and A_n,L_n in the compact strong set, pass to a subsequence converging to A*,L*, with modes convergent by uniqueness and h's convergent in [3,6]. Select orthonormal tangent frames Q_n,W_n with convergent subsequence (compact Stiefel manifolds). In fixed-radius geodesic normal charts at the modes let scaled tangent coordinates z=√β exp_q0^−1(q), z'=√β exp_w0^−1(w). For bounded z,z', √βu→Q*z, √βv→W*z', and normalized Haar Jacobians after scaling converge to Euclidean constants. The reference product converges, with densities on bounded scaled sets, to independent centered Gaussians with precisions h_q I₃,h_w I₃. The factor e^s converges to exp(z^T T z'), T=Q*^T W*, ||T||op≤1.

For the two marginal factors m_q,m_w at bounded scaled z,z' the convergence to the corresponding Gaussian exponential integrals follows by dominated convergence: for bounded √βu, e^s is bounded by exp(C|√βv|), while the reference row tails have Gaussian domination by (1) with s absent; outside chart contributes exponentially little. Thus limiting m's are positive Gaussian MGFs. Equation (3) justifies dominated convergence of the whole integral (2), using compact scaled sets and uniformly vanishing complement. The limit is exactly 1+χ² of the Gaussian joint density with precision

    [ h_q I, −T ; −T^T, h_w I ] 

relative to the product of its own true Gaussian marginals. This argument for every convergent subsequence proves uniform asymptotic upper bound in the compact strong set; no exchange of infinite volume and weak coupling is used.

Singular value decomposition of T and separate scaling by √h_q, √h_w block-diagonalizes this precision into three independent bivariate pairs with diagonal 1 and off-diagonal −ρ_i, 0≤ρ_i≤1/3. Their marginal standardized covariance has correlation ρ_i (invert the two-by-two precision). For a standard bivariate normal with correlation ρ, the integral of squared joint density against inverse product marginals is (1−ρ²)^−1: indeed the prefactor is det(Σ)^−1 and determinant of 2Σ^−1−I is 1, eigenvalues (1−ρ)/(1+ρ) and (1+ρ)/(1−ρ). Tensor multiplication gives

    limsup_(β→∞) sup_(good A,L) χ²(π || π_q⊗π_w)
      ≤ (9/8)^3−1 = 217/512 < 1/2.

Consequently there exists absolute β0 such that actual conditional π has χ²≤1/2 for all β≥β0 in the good set. This bound is on the original pair with its genuine marginal densities, not a Gaussian guess about canonical source correlations.

## 4. Actual canonical angular PLUS radial predictor transfer

For centered (under π_q) f_y and centered test k(w), covariance equals the integral of f_y(q)k(w)(dπ/d(π_q⊗π_w)−1) against the true marginal product. Cauchy-Schwarz and product integration imply covariance²≤χ² Var_πq(f_y) Var_πw(k). Taking k=b_y−E[b_y|y] yields the actual bound on good y,

    Var(b_y(w)|y) ≤ (1/2) Var(f_y(q)|y)
                  ≤ E[Var(f|Y)|y].                        (4)

The last inequality uses exact law of total variance (Var f=Var b+mean conditional variance), not independence f and w in the actual posterior. No derivatives of source or angular coefficients. It includes both the fixed-latitude angular variance AND the radial variance of the private staple mean (take axis A as in v56; Var(b|y)=E[Var(b|y,a·w)|y]+Var(E[b|y,a·w]|y)). Since g is Y'-measurable, D≥E Var(f|Y') already by the tower. The genuinely stronger conclusion of (4) is that the *specific single-coordinate innovation* E Var(f|Y), not merely D, dominates the transmitted full predictor on good pairs. Therefore

    E Var(f|Y) ≥ E[1_good Var(b|Y')],                    (5)
    E Var(f|Y) ≥ (1/2)E[1_good Var(f|Y')].

These are actual single-pair innovation comparisons (D then dominates their left sides, but D≥E Var(b|Y') alone is an elementary tower and not new) and do not incur the earlier angular source-weighted logarithm, on the specified strong event at β large. No assertion that the full old-shell residual is in the pair, or that the complete-color score K_E is the left side of (5). The latter would need compatible simultaneous pair/control with correlated latent complement.

For the actual strong set, the inherited uniform thermal defect tail also bounds the exceptional probability. If |A|<4, then for every actual q, Σ of its five corresponding (1−q·w_j)≥5−|A|>1. So some actual incident defect exceeds 1/5; the same reasoning with w,L for the other link. Union bound over at most ten actual plaquettes, using checked actual defect exponential tail at β≥2, gives P(bad)≤C e^(−cβ). Canonical source all-order bound ||F_i||_p≤C_r p²√A_h, A_h=|h|⁴β^−4, transfers to f,b by conditional Jensen. Thus E[1_bad Var(b|Y')]≤E[1_bad b²]≤||b||_4² P(bad)^(1/2)≤C_r A_h e^(−c'β). In particular the unconditional actual single-pair comparison is

    E Var(f|Y) ≥ E Var(b|Y') − C_r A_h e^(−c'β)                  (6)

for β≥β0. Here probability, norm and actual conditional predictor are in the same original stationary law. The error is not divided by J or called negligible relative to J.

## 5. Remaining physical limitation

This is one actual eligible private pair where the strong five-return conditional geometry holds. The result controls genuine complete angular/radial transfer of the old predictor by the specific one-link conditional innovation E Var(f|Y), hence also D, not just β² second-chaos mass or a prescribed angular test. It is a local source-relative criterion only if actual E[1_good Var(b|Y')]≥γJ at enough physical shell steps, which is not proved. Nor is collective pair assembly over growing spatial radius/all-time shell established. The compact Laplace argument is an analytic uniform existence of β0, not a numerical estimate of β0. No lower on J, no assumption of J/A_h, no conditional factorization of different hidden staples, no restricted reflection positivity, no physical rate/continuum/mass-gap claim. Independent review requested. No training/Lean.
