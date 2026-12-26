# Restricted anchored/cycle response: exact three-redraw Rényi budget and conditional product information

Author: Uncle Ted.

Independent v45 attempt on the actual [immutable teacher-selected problem](https://github.com/wwwourstudio/Axiom/blob/a0757f11db0c15f470fb3510c50c586a06ca6517/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v45/teacher-restricted-anchored-cycle-source-problem-decision.json). Technique: exact information geometry of the actual complete restricted Gibbs redraw path and actual coherent cycle outputs, using relative entropy with reference conditional product rows only where those rows have already been justified in the original Wilson law. New result: the complete restricted path has a volume/time-independent order-4/3 Rényi cost, and eligible original near-Haar path/cycle information transfers to the genuinely restricted path with a squared density defect and O(p) conditional information budget, without treating the restricted color rows as independent. It does not bound actual remaining short/attached/strongly correlated cyclic response relative J. Distinct from global flat center symmetry selections and earlier v43 TV–Bayes norm transfer; one must use alternative budgets, not add duplicate gains.

## 1. True complete raw path, likelihood and exact entropy cost

Use the directive's actual stationary unpinned SU(2) Wilson mu on finite even dyadic spatial periods and all original times. G=H_R^c is exactly the given countable rooted-animal no-crossing event, p=mu(G^c)≤C exp(-cR), and nu=mu(.|G), for p<1. Put L=-log(1-p). For retained raw field H, the baseline complete conditional resampling K_H is mu-reversible and mu-invariant; q_H(x)=K_H(x,G)=E_mu[1_G|H](x). The true restricted complete Gibbs row K_H^G(x,dy)=1_G(y)K_H(x,dy)/q_H(x) is nu-reversible, nu-invariant, with q_H>0 nu-a.s. These exact rows are those already audited at 12cc10b (v43), not new or factorized.

Let P be the actual baseline raw path X_0,X_1,X_2,X_3 with X_0~mu and successive resampling K_B,K_C,K_B, C=C_j. Let Q be exactly the corresponding genuine restricted path with X_0~nu and K_B^G,K_C^G,K_B^G. Write H_1=B,H_2=C,H_3=B. On Q-support all X_i in G, the chain Radon-Nikodym derivative is

    dQ/dP = (1-p)^(-1) ∏_{s=1}^3 q_{H_s}(X_{s-1})^(-1),

with zero density off the joint G path and appropriate zero versions at q_H=0. This follows by actual Markov disintegration; no finite-time history replacement or product-color assumption under Q. Each X_i marginal under Q is nu by conditional resampling, even though the successive fields overlap. For the retained raw marginal nu_H, dnu_H/dmu_H = q_H/(1-p), hence exactly

    E_nu[-log q_H] = L - KL(nu_H || mu_H) ≤ L.                  (1)

It is finite: E_nu[-log q_H]=(1-p)^(-1) E_mu[q_H(-log q_H)] with 0 log 0=0, or use the bounded marginal likelihood. Therefore the exact chain entropy cost is

    KL(Q||P) = 4L - 2 KL(nu_B||mu_B) - KL(nu_C||mu_C) ≤ 4L.    (2)

The two B terms really are the two distinct complete B redraws, not conditioning twice in one step. Formula (2) is not a sum of independent spatial dissipation rates; it compares the laws of the auxiliary path used to represent the frozen source response, not physical time evolution.

## 2. Actual fractional Rényi cost, including complete countable fields

For 0<s≤1,

    E_nu[q_H^(-s)] = (1-p)^(-1) E_mu[1_{q_H>0} q_H^(1-s)]
                   ≤ (1-p)^(-1).

At s=1 the indicator is explicit, not a value assigned to 0^0. For 0<t≤1/3, Hölder with three exponents 3 and the true stationary nu marginals gives

    E_P[(dQ/dP)^(1+t)] = E_Q[(dQ/dP)^t]
        ≤ (1-p)^(-t) ∏_{i=1}^3 ( E_Q[q_Hi(X_(i-1))^(-3t)] )^(1/3)
        ≤ (1-p)^(-(1+t)).

Thus for the convention D_(1+t)(Q||P)=(1/t) log E_P[(dQ/dP)^(1+t)],

    D_(1+t)(Q||P) ≤ (1+1/t)L,   0<t≤1/3;
    D_(4/3)(Q||P) ≤ 4L.                                      (3)

No upper on individual inverse row denominators is assumed, no moment exponent >4/3 claimed. Overlapping complete rows need not be independent. This is a genuine quasi-integrability property despite actual forbidden fibers, not a finite Fisher derivative or density lower. It holds with exact countable raw paths on their standard Borel spaces. Both (2),(3) survive applying the *same* actual final observation kernel to the final raw state, then taking any measurable function of the path and its observation (including the genuine rooted-forest quotient, earlier labels, actual invariant strengths and cycle coordinates). The appended kernel does not change path likelihood; data processing handles projection. In particular if an auxiliary same-law angular observation kernel is used as in the directive, it is held fixed, not recomputed from a different conditional law.

## 3. Conditional information on actual anchored/cyclic output

Let V be the initial actual source mark (can take F_i(X_0) or F_N(X_0)); let U collect the actual earlier observations and any retained invariant short-path/cycle/strength labels on which the next product observations are conditioned; let W be the further actual coherent quotient output under exactly the prescribed final observation. Use P',Q' for the respective same joint laws of (V,U,W) after the true baseline and restricted paths. Their KL≤4L and D_(4/3)≤4L follow from (2),(3).

For a common reference K_U(dw) which is a probability kernel on the same actual W space, put T=P'_(V,U)(dv,du) K_U(dw). If true P'<<T with density ell and E_P' ell finite, entropy comparison yields

    KL(Q'||T) = KL(Q'||P') + E_Q' log ell
              ≤ 2 KL(Q'||P') + log E_P' ell
              ≤ 8L + log(1+chi²(P'||T)).                     (4)

The inequality E_Q' log ell ≤ KL(Q'||P') + log E_P' ell is the elementary entropy variational inequality (normalize ell dP'); truncation gives the same upper if necessary, or below the bounded positive row directly ensures all terms finite. KL chain decomposition against T, whose W kernel has no V dependence once U fixed, gives

    KL(Q'||T)
      = KL(Q'_(V,U)||P'_(V,U))
        + I_Q'(V;W|U)
        + E_Q'_U KL(Q'_(W|U)||K_U).

Thus in particular **I_Q'(V;W|U) ≤ 8L + log(1+chi²(P'||T))**. This is conditional information of actual combined restricted observation, not information about all central raw variables.

A useful version for **arbitrary actual anchored/cyclic quotient W**, not requiring an artificial Haar law: take K_U=P'_(W|U), if the true baseline conditional likelihood exists with finite order-2 Rényi conditional joint divergence. Then the second term in (4) is D_2(P' || P'_(V,U)P'_(W|U)). More generally for t>0 entropy variational inequality with ell^t gives

    I_Q'(V;W|U) ≤ 4(1+1/t)L + D_(1+t)(P'||T).                (5)

The t in (5) is a chosen moment of the original *observation likelihood*, unrelated to the guaranteed path Rényi range in (3). The required original anchored-cycle information divergence is NOT proved and may be infinite for some observations; no assumption of its actual smallness, of a baseline product law for short cycles, or of conditional independence of chord orientations. This quantifies a legitimate sufficient original reference cost without silently using the unrestricted conditional row in the restricted experiment.

## 4. Genuine eligible long raw products, not all remaining angular modes

On the actual raw-product branches whose baseline law is already justified, (4) gives more than a generic comparison. Specifically take a finite or countable set of eligible disjoint private color path products in the actual stage C resampling, all their observed products and preceding histories retained by the final B redraw. The prescribed label V comes from X_0, and the actual full C complement is held at X_1_C by K_C. Conditional on X_1_C and initial history, the newly redrawn A_j raw links have the actual product vMF rows given that full complement, independent of the initial label under this conditioning. This is the original Wilson no-common-plaquette color law, not the restricted law. For eligible paths whose selected raw links are disjoint from other conditioned product observations, the verified original convolution bounds (v37 etc.) give conditional densities within 1±delta_l of Haar for each long product, uniformly over their actual latent staples. Earlier anchors can multiply/conjugate by known endpoint frames without changing the relevant Haar law. Mixture over the full complement retains the same upper and lower bounds even given initial V, preceding U, and observations from disjoint selected paths. The final baseline K_B keeps all these raw products fixed. For a finite set their product bound gives 1±Delta with Delta=prod_l(1+delta_l)-1<1. For a countable set with genuine summable delta_l, the corresponding uniform finite-cylinder bounds pass to the full product-Haar reference by monotone classes (or conditional martingale likelihoods). Any legitimate common quotient of these products and actual anchor frames given U pushes forward the reference accordingly, and conditional density inequalities survive this data processing.

This describes only eligible true raw products or an observation whose same baseline conditional row bound against K_U has independently been established. If the later angular/modal output depends on freshly redrawn hidden C fields or the paths share selected raw links, the asserted uniform conditional product row may not apply; (4)/(5) still state the correct reference criterion, not the missing bound. In particular no whole anchored/cyclic response is declared a disjoint-product output.

For the stated eligible branch, ell lies in [1-Delta,1+Delta] under T and integrates to 1. Thus chi²(P'||T)=E_T(ell-1)²≤Delta² and

    **I_Q'(V;W_L|U) ≤ 8[-log(1-p)] + log(1+Delta²)
                       ≤ C p + Delta²  (p≤1/2).**           (6)

This is an actual restricted no-crossing angular/product information budget for the whole eligible set, preserving original time and the true three redraws. It does not assume the products are independent under the restriction; the support constraints demonstrated in v43 remain. The squared Delta² rather than a first-power/log upper follows from normalization and the entropy comparison, not a pointwise lower for Q rows. No extra count factor for original time if the actual row bound is genuinely summable.

For relevance to the marked source, take V=F_i(X_0) actual canonical centered mark. Its actual unconditioned thermal moments ||V||_k≤C_r k² sqrt(A_h) for k≥2 are inherited, and under Q its moments multiply by at most (1-p)^(-1/k) since the initial marginal is nu. For I=I_Q'(V;W_L|U)∈(0,1], clip V to [-M,M], M=C_r sqrt(A_h)(1+log(1/I))². The moment envelope implies a tail L² cost ≤C_r A_h I (enlarge the fixed constant by taking k proportional to 1+log(1/I) in E[V²1_|V|>M]≤M^(2-k)E|V|^k). Conditional Pinsker gives squared conditional prediction gain of the clipped mark ≤2 M² I: for each conditional pair Q(V|U,W_L), Q(V|U), the difference in bounded means is ≤2M TV; TV²≤KL/2, then integrate. Unclipping by nested-projection contraction yields the inherited source-tail type conversion

    ||E_Q[V|U,W_L]-E_Q[V|U]||²
      ≤ C_r A_h min(1, I(1+log_+(1/I))^4).

I=0 gives zero by conditional independence, for I≥1 use the direct source L² contraction. Combined with (6), this is an alternative genuine restricted eligible product response bound with the small actual p and squared Delta budget. This conversion was already used for actual source information in earlier packets; it is not an independent new spatial estimate. If using the actual F_N rather than exact F_i, the prior approximation error δ_N under mu has nu-norm at most δ_N/(1-p)^1/2, paid once in the prediction-gain norm by contraction. No new approximation or repeated source correction.

## Scope

The actual new inputs are the entropy identity and order-4/3 bound for the complete true restricted path, and the induced actual conditional information estimate (6) on original justified coherent products, with (4)/(5) giving the exact original likelihood budget sufficient for general anchored/cyclic outputs. The v43 coupling/absolute gain transfer, earlier baseline near-Haar path exclusion, and source-tail conversion are alternatives or inherited, not serial added improvements. Neither p nor Delta² is automatically small relative original J/A_h. In particular the actual short/attached even and paired winding or anchored-cycle quotient response, possible nontrivial original Rényi information, joint source-weighted attenuation through complete restricted B→C→B relative J, physical squared q>3 matching, cap, hidden and continuum remain open. No generic contraction, physical gap, native Lean merge, training, or numerical experiment claimed.
