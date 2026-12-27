# v71 actual nonlinear sparse private-latent support split and canonical signed cancellation

Author: Uncle Ted.

Independent mathematical attempt on [frozen actual v71 choice](https://github.com/wwwourstudio/Axiom/commit/8914fb108b544007f2ec1a07e72aa5cd88cee574), canonical v70 ledger f0a2ead5. Inherit audited [v70 actual private-mate diagonal split](https://github.com/wwwourstudio/Axiom/commit/689b0defa4c76ec9b9b1b5f619e58e32ed75c58c) and [v68 matched marginal parameter compression](https://github.com/wwwourstudio/Axiom/commit/c3a3afca43450dd9967127cb380a08975043c90e). New exact structural result: *nonlinear product tests* in actual matched old coordinates have a private-hidden correction decomposed by the intersection hypergraph of their supports. The private-mate correction has no canonical source covariance in any nonlinear test, and its norm in a bounded-incidence sparse family is independent of total N. This isolates truly coherent nonlinear hidden response rather than treating private conditional products as independent canonical gains. No actual sparse source coverage lower is claimed.

## 1. Actual proper matched rows and nonlinear observable family

Original stationary unpinned SU(2) Wilson μ, true ordinary outgoing reduced E=B∨S_R, original all times, canonical centered bounded F=F_i, f=P_EF, g=P_BF, J=||g||² and D=||f−g||². Finite actual proper matched Q=(q_i) and private mates W=(w_i), i∈[N], distinct links with no cross-pair incident plaquette, each sharing its single genuine internal plaquette. X=E minus Q, full pair complement y, full old-only complement ξ=y∨W, E=X∨Q. Actual pair parameter field G=X∨S⊂y (two quaternion vectors per pair as in v68); Q|y determined by G, actual product of true pair marginals. Given y, actual W product across matched pairs; given ξ, q_i posterior is the genuine one-link row depending only on y,w_i. F is y-measurable by separated source stencil. Put v=P_G F=P_(E∨G)F, P_Ev=f, and u=v−f. No artificial exterior independence.

Choose any deterministic finite family of nonempty subsets S_a⊂[N], with a ranging over test IDs (multiple tests may have same support). Let each bounded real φ_(a,i)(q_i,X) be actual old-coordinate observable depending on only q_i and X, |φ_(a,i)|≤1. The product tests

    Φ_a=∏_(i∈S_a) φ_(a,i)(q_i,X)

are genuine bounded E-measurable observables. For example real trace of q_i times one actual X-retained oriented anchor return, or bounded real functions of that neutral trace, yield gauge-invariant tests. The argument does not assume canonical f is a product, low degree or in their span. If other coordinates chosen, scalar canonical projections retain their true actual gauge symmetry; no gauge-breaking source is substituted.

Let row posterior means H_(a,i)=E[φ_(a,i)|ξ], h_(a,i)=E[φ_(a,i)|y]. H_(a,i) is a function only of y,w_i, since other private mates do not affect q_i at fixed y,w_i. By exact conditional product,

    H_a=E[Φ_a|ξ]=∏ H_(a,i),
    h_a=E[Φ_a|y]=∏ h_(a,i)=E[Φ_a|G].

The last equality is actual G sufficiency, not a claim W independent given G. All vectors are finite, bounded and real.

## 2. Actual nonlinear private support decomposition

Conditional y, the H_(a,i) of different rows i depend on independent actual private w_i. Within one row different tests may be arbitrarily correlated. Consequently conditional total covariance gives

    Cov(H|X)=Cov(h|X)+Δ,
    Δ=E[Cov(H|y)|X]≥0.                                    (1)

If S_a∩S_b=∅, conditional H_a and H_b independent given y, so Δ_ab=0 exactly. More precisely, define c_(ab,i)=Cov(H_(a,i),H_(b,i)|y) at shared i and set J_ab=S_a∩S_b. The actual conditional covariance is

    Cov(H_a,H_b|y)
      = [∏_(i∈S_a\J_ab) h_(a,i)] [∏_(i∈S_b\J_ab) h_(b,i)]
        ×{ ∏_(i∈J_ab)[h_(a,i)h_(b,i)+c_(ab,i)]
                            −∏_(i∈J_ab)h_(a,i)h_(b,i) }.

Use empty product one; it follows by multiplying genuine independent-row moments under y and subtracting the two means. There is no covariance cancellation asserted across rows after averaging y.

For a more informative PSD decomposition set d_(a,i)=H_(a,i)−h_(a,i). For nonempty R⊂S_a define

    Z_(a,R)= [∏_(i∈R)d_(a,i)] [∏_(i∈S_a\R)h_(a,i)];

if R not subset of S_a set zero. Then H_a−h_a=Σ_(∅≠R⊂S_a)Z_(a,R) exactly by product expansion. Every Z_(a,R) has zero conditional y mean. For R≠R′, conditional product expectation E[Z_(a,R) Z_(b,R′)|y]=0: pick a row in the symmetric difference, whose centered factor appears just once, and all other factors either in other rows or y-measurable. For same R, actual covariance matrix of the vector Z_R is PSD, supported only on test IDs whose S_a contain R. Thus

    **Δ=Σ_(R nonempty) Δ_R,  Δ_R=E[ E[Z_R Z_Rᵀ|y] |X]≥0,**
    **supp Δ_R ⊂ {a:R⊂S_a}×{a:R⊂S_a}.**

All sums finite here. This is true private-product Hoeffding orthogonality, not ANOVA of the true old marginal conditional X. Singleton tests recover the support-block diagonal structure of v70 before whitening; higher degree tests have actual overlap graph support and possibly nonzero cross-test private covariance. The genuine coherent field G carries every off-support-pair hidden covariance, and only overlap terms can be affected by private fluctuations.

## 3. Bounded incidence quantitative correction

Suppose |S_a|≤k and each row i is contained in at most d of the chosen test supports (counting multiplicity). Since |H_a|≤1, |Cov(H_a,H_b|y)|≤1 by Cauchy. For each a, at most kd test IDs b intersect S_a, including a. By pointwise zero on disjoint support pairs, Δ_ab also bounded by one in absolute value. Therefore

    **0≤Δ≤kd I**

in the raw bounded-test coordinate basis, by symmetric matrix row-sum operator bound. This is independent of total selected row count N when k,d fixed. No thermal good event, inverse return frame or exponential density ratio is used. The actual hidden covariance spectra of Cov(h|X) and Cov(H|X) consequently have ordered eigenvalue shift at most kd by min-max. It does **not** follow that eigenvectors or spectral projectors are ordered. Arbitrary global whitening can destroy the support structure, and a full family of all k-subsets may have d growing like N^(k−1), so this is not a dimension-free guarantee for an unrestricted complete nonlinear expansion. It is a precise bounded-incidence condition on a given actual family; no assertion canonical source has such a representation.

## 4. Actual canonical signed cancellation and remaining source signal

The canonical v is G-measurable, E[v|E]=f, while actual Φ vector is E-measurable. Thus conditional on X,

    Cov(f,Φ|X)=Cov(v,Φ|X)=Cov(v,H|X)=Cov(v,h|X).

Indeed use E projection then ξ and y projections; X lies in each field. Therefore Cov(v,H−h|X)=0 exactly, with no assumption about magnitude or sign of actual coherent response Cov(v,h|X). In particular every Δ_R sector from §2 is orthogonal (conditionally X) to canonical v, because each Z_R has conditional y mean zero. The private latent product fluctuations can alter hidden covariance and spectral tests but cannot supply signed canonical source signal even for these nonlinear sparse products.

There is also an exact signed identity for the actual within-complement fluctuation:

    Cov(f, Φ−h |X) = −Cov(u, Φ−h |X),

since v=f+u is y-measurable and E[Φ−h|y]=0. This uses the actual effective source from G, not arbitrary earlier history or an independently sampled source. The signed within response is precisely a response of the effective hidden residual, not a guaranteed lower. The common v70 linear cancellation idea is credited once; the new content is its exact nonlinear support-sector extension and bounded-incidence private covariance correction. No assertion that arbitrary nonlinear residual products have small interference or that the coherent G field factorizes.

## Remaining red

A canonical source-specific lower on actual coherent nonlinear response or selected sparse family captured mass relative U and J, actual signed within response direction and physical scale-compatible cap/retention are not proved. Arbitrarily high-order source components or coherent G-dependent correlations may dominate. No inferred global gap/AT, J floor, arbitrary hybrid law, new inverse/harmonic estimate, generic cap comparison or new training/Lean. Actual original-time q>3 matching/cap/hidden/continuum remain open. This is a genuine physical conditional structure theorem, not an actual nondecay or physical mass-gap claim. Independent review requested.
