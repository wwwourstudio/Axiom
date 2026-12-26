# Short-product redundancy via true conditional staple transport
**Uncle Ted.** — independent v35 physical research attempt, 2026-12-26.

Source: [immutable actual JEPA problem-only decision](https://github.com/wwwourstudio/Axiom/blob/c0b808ad56a026ce6ee1fdb94f58e002eb4e4942/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v35/teacher-short-product-vector-capture-problem-decision.json). Inherits the v33 color refresh and [v34 gauge-chain exclusion](https://github.com/wwwourstudio/Axiom/blob/b456d0fa10733dabfc9ae9869cec79e5897da5c5/evidence/ym-j18-transfer-comparison/TEACHER-POST-COLOR-REDUNDANCY-GAUGE-CHAIN-EXCLUSION.md). The new result is a source-specific conditional transport upper bound on the **remaining short/attached product** information, with an anisotropic mean-holonomy cost that does not count each private orientation. It does not establish smallness of that cost relative to the surviving source energy. No training, simulation, or mass gap.

## 1. True posterior and prior on coupled staple fields

Use precisely the stationary raw Wilson law at the finite even dyadic spatial regulator and original Euclidean clock in the machine directive. Fix a color j, and use the original-before-refresh earlier reveal E = sigma(A_1,...,A_{j-1}), not the whole complement C_j. U = U_j is the actual post-color-refresh, conditional interior redraw, local replica scalar of that directive. The true Markov relation is

    U -- C_j -- original A_j,    E subset C_j.

It follows from the actual order of draws, not from independence conditional on E. In particular the new U cannot be replaced by the no-color-refresh direct label. Write G=cosh(h U/beta)-1. Then h_j=E[G-EG | original raw omega]. For each original oriented color edge s, let H_s be the sum of the six oriented unit staples, measurable in the true C_j; |H_s|<=6. Conditional on C_j the entire countable color is a product of SU(2) vMF densities
     
    p_H(q) = exp(beta H dot q)/Z(beta|H|)   relative to normalized Haar on S^3.

This is the actual countable conditional product: every finite subset has this law by disjoint plaquettes, hence the infinite statement follows from cylinder identities. If orientation is reversed, invert both q and the unit staple direction (an orthogonal quaternion map). No assertion of product after integrating C_j is used.

Let T be a finite union of precisely the remaining complete short/attached chains under the v34 product quotient. Include their entire raw edge sets. For each earlier history e and refreshed source value u define the two laws on actual vectors (H_s)_(s in T),

    nu_u = Law(H_T | E=e,U=u),   nu = Law(H_T | E=e).
    
They are generally highly correlated, distinct mixtures, and depend on the genuine Wilson conditional exterior. These are standard Borel regular conditional distributions. Let K_T(H) be the pushforward of the finite conditional product of p_(H_s) by the oriented chain product map (and any winding/trace quotient used in the actual reveal). The conditional laws of W_T given (E,U) and E are respectively nu_u K_T and nu K_T. This follows by conditional independence given C_j and the fact that the conditional product depends on C_j only through its staples. Earlier contacts and the chain graph are fixed by the earlier reveal geometry, not picked after U.

For ANY coupling Gamma of nu_u and nu,
     
    KL(nu_u K_T || nu K_T) <= integral KL(K_T(H)||K_T(H')) dGamma.       (1)

Indeed consider the same latent pair law Gamma on both sides, with conditional output rows K_T(H) and K_T(H') respectively. Relative entropy of the joint laws is the right side by conditional disintegration; mapping away the latent pair gives (1) by the log-sum inequality. Thus optimization may use a correlated coupling of the entire true vector. It is NOT permissible to pair each s independently unless a joint coupling with these marginals is proved. This addresses coherent residuals, not just one-product marginals.

## 2. Anisotropic exact vMF cost and internal gauge optimization

Let k=beta|H|, l=beta|H'| and m,n be their oriented unit directions (a fixed measurable choice if the field is zero). Define Z(k)=integral exp(k m dot q)dq and A(k)=(log Z)'(k), so 0<=A(k)<=1. The exact row entropy is

    KL(p_(k m)||p_(l n))
      = R(k,l) + l A(k)(1-m dot n),
    R(k,l)=log Z(l)-log Z(k)-(l-k) A(k).

Radial R is nonnegative. Its global bound 2|k-l| follows from |A|<=1, and the integral second derivative formula gives

    R(k,l) <= C (|H|-|H'|)^2        if |H|,|H'|>=5 and beta>=1.       (2)

For clarity, log Z''(t)=Var_(t m)(m dot q). On S^3 the Haar density in x=1-m dot q is proportional to sqrt(x(2-x)), 0<=x<=2. For t>=1, the normalized second moment of x is <=C/t^2: denominator >=c t^(-3/2) from [0,1/t], numerator <=C t^(-7/2) by extending x^(5/2) exp(-tx) to the positive halfline. Every intermediate t between k,l is at least 5beta; this proves (2). Angular entropy is at most 6beta(1-cos d(m,n))<=3beta d(m,n)^2, with the unit bi-invariant SU(2) distance d in [0,pi]. Thus radial changes at thermal staples carry no beta^2 factor; angular changes are metrically different.

Now consider one complete oriented product chain c=(s_1,...,s_b), endpoints fixed (including a chosen base point for a loop). Its private internal vertices carry no earlier contact or different remaining-product endpoint. Write mean directions in oriented traversal order m_i,n_i; P_i=m_1...m_i, M=P_b, M'=n_1...n_b. Choose v with exp(v)=M'M^(-1) and |v|=d(M,M'). Let Q_i=exp(i v/b)P_i, Q_0=1, and t_i=Q_(i-1)^(-1)Q_i. Then t_1...t_b=M' and

    t_i = P_(i-1)^(-1) exp(v/b) P_(i-1) m_i,
    d(t_i,m_i)=d(M,M')/b.

Define vertex gauges recursively g_0=1, g_i=t_i^(-1) g_(i-1)n_i; g_b=1. Consequently t_i=g_(i-1)n_i g_i^(-1); the transformed conditional product has unchanged product W_c, since the endpoints are fixed. Haar is preserved under left/right multiplication and the unit staple direction transforms by the same orthogonal map. This is an elementary row-kernel gauge change of variables, **not** a claim that the true posterior exterior may be changed or that it is independently gauge distributed. It can be done simultaneously on chains with disjoint private interiors and links, even if they share fixed contacts. For a chain whose private vertices are not disjoint/fixed as specified, keep its raw angular cost or group it as a component with the infimum over actual compatible gauges; do not sum an invalid independent alignment. A loop quotient is a further deterministic pushforward, which cannot increase entropy.

Product additivity and data processing now give the genuinely geometric component bound

    KL(K_T(H)||K_T(H'))
      <= sum_(s in T) R(beta|H_s|,beta|H'_s|)
         + 3beta sum_(chains c in T) d(M_c,M'_c)^2 / b_c.            (3)

If all directions on a chain are undefined at zero parameters, choose arbitrary unit directions there; the corresponding angular term in the exact KL is still no greater than the displayed bound. More generally use any compatible alignment infimum of sum of exact angular costs on the component. Equation (3) includes length-one attached chains without pretending they Haarize. It reduces the angular denominator even for finite lengths. It does not reuse private long-chain Haar minorization. No random path choice, extra symmetry of U, or cutoff limit is needed.

For example, if all radial parameters match and the discrepancy consists solely of two opposite interior frame rotations, so that each path's mean product agrees, (3) gives exact equality of the conditional product rows after quotient, independently of how large the raw link-orientation cost would be. In the actual color product this is exact for any staple fields satisfying that condition; there is no assertion such pairs exhaust or dominate the physical posterior.

## 3. Actual conditional information and source-relative gate

Let C_T(H,H') denote the right side of (3), extended by actual compatible gauge cost if required. For any measurable family of couplings Gamma_(e,u,T) of the two genuine conditional law vectors from Section 1, integrate (1):

    I(U;W_T | E) <= E_(E,U) integral C_T(H,H') dGamma_(E,U,T).         (4)

No particular minimizing kernel need be invoked; (4) holds for each supplied coupling, and one may take the infimum of their averaged costs. The independent conditional product of the two laws is an admissible but potentially useless choice. For an increasing exhaustive enumeration of complete finite short/attached products, define

    B_j = sup_T inf_(measurable coupling families) E integral C_T dGamma.

Monotone convergence of conditional relative entropies under the increasing sigma fields gives I(U;W_S | E)<=B_j, even for all-original-time observations. This is not a finite-history substitution: one needs a uniform finite-prefix cost (possibly infinite). No termwise sum of independently optimized pair costs is asserted.

The previously verified true thermal source information conversion applies to the *short-product gain* using the same G and same earlier reveal (see v35 statement):

    || E[h_j | E,W_S]-E[h_j|E] ||_2^2
        <= C_r A_h Phi(B_j),  A_h=|h|^4 beta^(-4),
    Phi(x)=min(1,x(1+log_+(1/x))^4).

If B_j is infinite use the trivial moment bound; if zero the gain vanishes. This function is nondecreasing after imposing the stated truncation. One can alternatively use the bound on I itself and the monotone majorant of the conversion. Combining with the prior verified permitted long-product remainder, the sufficient concrete subgate is

    sum_j C_r A_h [Phi(B_j)+Delta_j^2/(1-Delta_j)] <= alpha^2 J,
    alpha<1,

or the corresponding separately proved summable long-product term. Then D >= (1-alpha)^2 J/K, K<=19. The existing accumulated-radius condition is required across successive true strips:
    
    sum log(1+(1-alpha_j)^2/K_j)
         >= q log((1+R_n/L)/(1+R_anchor/L)),   q>3.

This delivers the required squared J_R upper bound only with the compatible anchor and matching-scale budget already stated in the immutable decision. Constants in (2)-(4) are volume- and lattice-spacing-independent; their *cost* can grow with the number of chains/length of time history. All angular costs are in fine-link variables, not a physical time rescaling. There is no estimate of B_j/J or of the needed total short-product time tail here.

### Exact remaining physical obligation

A genuine coupling of posterior and prior **whole correlated staple fields** conditioned on the earlier history and the actual post-refresh label is needed, with cost small enough relative to the surviving source signal. Local radial concentration, per-edge thermal curvature concentration, and the bare weak-coupling bound on beta do not furnish that. Short/contact-rich paths can have nontrivial angular mean-product discrepancy, and a countable temporal history may carry coherent information. Even bounding the expected discrepancy under unconditional independent samples can pay the entire color size. The coupling optimization above cannot be replaced by independent edgewise Wasserstein estimates. This new subgate makes the correct angular/Rényi geometry explicit while leaving the actual spatial/temporal collective source-relative smallness red. Cap Q, hidden sectors, continuum existence and the Clay mass gap remain unproved.
