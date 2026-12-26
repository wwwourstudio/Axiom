# JEPA v32: actual crossing-cycle frame and signed hidden-force response

Author: Uncle Ted.

Exact learned problem [2ec20d37](https://github.com/wwwourstudio/Axiom/blob/2ec20d37e2027b1cd8c2982988de6c7b411f1f0b/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v32/teacher-crossing-cycle-response-problem-decision.json). Independent method: calculate the true source response of admissible exterior cycles through hidden crossing-plaquette force covariances; bound collective coherent test cost by local incidence; and construct a genuinely nondegenerate exterior cycle frame using one private noncrossing raw link with exact vMF law. This yields a new collective response subgate and explicit local frame realization with polynomial cutoff cost, not the required source-relative lower. No training/native Lean.

## 1. Genuine geometry and gate

Use actual stationary unpinned weak-coupling SU(2) Wilson mu_beta, beta>=2, finite even dyadic spatial periods>=4 followed by original Euclidean-time stationary limit. Actual local neutral source F=M_i(h)-E M_i(h), bounded real |h|<=r, h=0 trivial. Nested actual outgoing-origin nonwrapping spatial cubes C_R,C_R' containing source/canonical halo, larger free set contains entire old crossing strip origins; actual all-original-time L_R' subset L_R. Set m'=E[F|L_R'], J'=E m'^2. Checked v29 crossing-plaquette screening gives m' measurable on actual new crossing-strip history over all original times. This is coordinate measurability, not stochastic independence. No time truncation. Exact true variable-field gate from 855cefca/c2bf8030:
    J_R-J' >= |L(X)|²/N_A(X),
    L(X)=E D_X m', N_A=E||nabla_A X||²+(2+24beta)E||X||²
for every finite nonzero exterior vector field supported on a true finite set A; finite smooth coefficients may depend on additional exterior coordinates. Unit imaginary quaternion left tangent convention. True marginal smoothness of m' at any finite exterior coordinates follows by normalized finite DLR Bayes and fixed-regulator dominated differentiation (no uniform inverse or arbitrary-pin moments).

## 2. Exact signed hidden-force formula for a crossing cycle

Let p be any actual exterior plaquette containing exterior link s. Choose orientation and staple targets a_b so normalized plaquette scalar z_b=q_s dot a_b for each b incident to s, with possible inversions absorbed into the unit quaternion target. Then on the unit sphere
    grad_s z_b=a_b-z_b q_s, 
    R_(b,p)=<grad_s z_b,grad_s z_p>=a_b dot a_p-z_b z_p,
    Delta_s z_p=-3 z_p.
Take genuine field X^(p,s) only nonzero s-component grad_s z_p (left frame equivalent). It is gauge equivariant center-even. Full raw actual DLR generator on s gives
    L_(p,s)=E<grad_s z_p,grad_s m'>
            =-E m'[-3z_p+beta sum_(b contains s) R_(b,p)].
True F is independent as function of raw coordinate s (whole source interior), so integration by parts against actual raw conditional probability gives
    E F[-3z_p+beta sum_(b contains s) R_(b,p)]=0.
Every term z_p and R_(b,p) for an entirely exterior b is L_R'-measurable, hence orthogonal to F-m' by true tower. Thus exact actual response
    **L_(p,s)=beta sum_(b contains s, b not entirely exterior)
                                  E[(F-m') R_(b,p)].**          (1)
This is genuine signed hidden conditional force covariance (equivalently conditional covariance with F given actual exterior), not an ordinary exterior pairwise correlation. All signs retained. If s has no hidden-meeting plaquettes, numerator zero exactly, consistent with v31. Since ||grad z_b||²<=2d_b and checked true no-log plaque moments ||d_b||_p<=C_p/beta, Cauchy/Holder give ||R_(b,p)||_2<=C/beta without independence. True F-m' L²<=C_r |h|² beta^-2 gives per-response upper C_r |h|² beta^-2; not a lower. No inference from positivity of z or defects to covariance signs.

## 3. Actual coherent crossing-cycle response without link-count factor

For a finite distinct family I of pairs (p,s) as above, allowed at arbitrary original times, consider X=sum_(p,s in I) alpha_(p,s) X^(p,s) with real deterministic coefficients, A containing all active s (all other coefficient links finite exterior). Each candidate obeys ||grad_s z_p||²=1-z_p²<=2d_p, E d_p<=C/beta, and product covariant derivative squared norm <=12 (Hessian of sphere linear function in s, at most 3 other plaquette coordinate isometries). Hence N_A(X^(p,s))<=C uniformly beta,total volume,R, even with many active A (all derivatives outside p zero). N_A for each candidate positive by actual DLR conditional smooth positive density; positive denominator does not imply a source response.

Only candidates with the same tangent output s can contribute cross terms to squared field norm or derivative norm; at most6 distinct p contain s. Cauchy per component, then sum over active s, gives
    N_A(sum alpha X^(p,s)) <= C_1 sum_(p,s in I) alpha_(p,s)^2,     (2)
universal C_1 independent |I| or time horizon. No product measure or Gram lower assumed, only actual incidence plus evaluated thermal norm. L linear, so take alpha_(p,s)=L_(p,s), actual deterministic numbers in analysis (not unknown global inverse). If sum L²>0, field nonzero by its nonzero pairing, and exact dual gate yields
    **J_R-J' >= C_1^-1 sum_(p,s in I) L_(p,s)^2.**                (3)
If all zero trivial. Increasing finite subsets of countable actual crossing pairs gives same lower for full sum by monotone convergence, therefore genuine actual aggregate is finite. This is a new concrete collective source-response target with no shell-size/time factor. In expanded form use beta² times sum of squares of **signed sums** in (1), not unsigned sum of incident hidden covariances. A sufficient relative lower would be sum L²>=C_1 kappa_j J' at physical growing shells. Such a lower has not been derived; no finite family assumed to dominate. This may be used as a direct physical gate with explicit incidence, not a claim that any one response is nonzero.

## 4. Exact private-link exterior cycle frame (actual evaluated local nondegeneracy)

A different issue is whether elementary cycle tangent directions can realize a genuine exterior tangent. At a nonwrapping cube face where crossing s is tangential (including original-time tangent) on first exterior plane, choose the actual outward-normal plaquette p through s, with opposite parallel link t one spatial layer farther outward. Require this genuine p entirely exterior and t not in new crossing strip, i.e. no plaquette of t meets a hidden raw coordinate. Such geometry occurs on ordinary unsaturated cube face with room for two exterior layers (choose central face away from wrap and use actual coordinate incidence). Not asserted for every crossing normal link or saturated case. Set g(q)=left-frame grad_s z_p(q), real 3-vector. Given all raw coordinates except t, the actual DLR law of t is vMF with concentration kappa<=6beta, and target a_p as function of t is left/right multiplication and possible inversion, an orthogonal Haar isometry; hence its conditional law is same-concentration vMF. The distribution depends only on true exterior coordinates other than t, because t noncrossing. Define
    M(a)=E_t[g g^T | all raw complement of t],
where a denotes those finite local exterior parameters (other p and t-staple links). This is an explicit actual local 3×3 normalized moment, not a posterior over hidden interior, not source-dependent inverse. 

For vMF a∈S³ of any mode with radial x in that mode, second moment along a unit w is c² E x²+(1-c²) E(1-x²)/3. Uniform E x²>=c0>0 and E(1-x²)/3>=c0/(1+kappa): for kappa>=4 take 1-x∈[1/(4kappa),1/(2kappa)] with actual probability bounded below by normalized density exp(-kappa u)sqrt(u(2-u)) (denominator <=C kappa^-3/2, interval numerator >=c kappa^-3/2); this gives both x²>=c and 1-x²>=c/kappa. For kappa<=4 compare bounded density ratio to Haar. Here w in tangent at q_s fixed under t-resampling, and w dot g equals w dot a_p in embedding (left frame isometry). Thus **raw second moment**, not centered covariance, gives
    c/beta I_3 <= M(a) <= I_3.                               (4)
No assumed alignment or good exterior event, holds for all finite local parameters under genuine vMF conditional. In particular M is smooth invertible with inverse norm <=C beta. This is a permitted explicit finite local integral, not inversion of actual Wilson exterior response or global divergence.

As actual m' is measurable in crossing-strip history, it and its s-fiber derivatives are independent as functions of the private coordinate t. This holds with a.e. smooth version: fix remaining data, actual finite (s,t) DLR mixture positive smooth permits jointly differentiating conditional posterior; equality with crossing-strip-measurable version and Fubini imply equality of s-derivatives independently of t. No stochastic independence.

Given any finite smooth exterior tangent v_s independent of t as a function, realize it by the cycle-supported scalar multiple
    Y_s(q)=g(q) g(q)^T M(a)^-1 v_s(a).
This is finite smooth exterior, vanishes off s. If v_s gauge-equivariant and center-even then Y_s is, since M transforms by adjoint conjugacy, g accordingly; otherwise it may be averaged as checked v31. Exactly E[Y_s|all raw complement of t]=v_s, and both v_s,grad_s m' are complement measurable. Thus
    **E<D_s m',Y_s>=E<D_s m',v_s>.**                       (5)
In particular cycle direction itself does not create an algebraic rank obstruction for this genuine crossing subset; one private exterior variable yields complete mean tangent frame. This is a response-preserving realization, not construction of a useful v_s source response from J'.

## 5. Explicit polynomial denominator of the frame realization

One can extend (5) over any finite active crossing set A for which each s has such a chosen p_s,t_s (private t_s noncrossing, so none is active). Choose finite smooth exterior field v with v_s independent of its own t_s (may depend on other coordinates). Let Y have all components defined as above; no joint independence of different private links required. Use each conditional expectation separately. Then L(Y)=L(v).

For rigor in the cost let D be a unit left derivative along any active coordinate. Derivatives of g bounded universal if that coordinate on p, vanish otherwise. Derivative of the normalized private conditional density log p_t is bounded C beta and zero outside local t-staple support; conditional average is zero (normalization). Differentiating M at fixed actual other local parameters yields derivative of gg^T plus score term. For vectors u,w,
    |u^T M^-1/2 (D M) M^-1/2 w| <= C beta ||u|| ||w||.       (6)
Indeed E_t (u^T M^-1/2 g)^2=||u||² exactly; for derivative g term combine Cauchy with ||M^-1/2||<=C sqrt(beta) and bounded Dg, giving C sqrt(beta)||u||||w||; for normalized score use its C beta bound and conditional Cauchy. No covariance independence. D M=0 outside the finite local p/t-staple coordinate set.

Put b=M^-1 v_s. Since |g|<=1,
    E_t||g g^T b||²<=b^T M b=v_s^T M^-1 v_s<=C beta |v_s|².
For derivative D Y_s expand four terms (Dg)g^Tb, g(Dg)^Tb, gg^T(D M^-1)v_s, gg^T M^-1 Dv_s. First two squared conditional moments <=C beta |v_s|² and C beta² |v_s|² when local; third <=C beta³ |v_s|² using D M^-1=-M^-1(DM)M^-1 and (6), because its conditional squared norm <=||M^-1/2(DM)M^-1/2 M^-1/2 v_s||². Fourth <=C beta |D v_s|² for every active D. First three vanish outside a fixed local neighborhood (at most fixed many link incidences), so summing squared derivative components and all s does not introduce |A|. All v_s and Dv_s complement t_s measurable. The covariant versus left frame derivative contributes only bounded connection terms in same factor, absorbed by norm term. After actual averaging,
    E||Y||²<=C beta E||v||²,
    E||nabla_A Y||²<=C [beta E||nabla_A v||²+beta³ E||v||²],
    **N_A(Y)<=C [beta E||nabla_A v||²+beta³ E||v||²]
                      <=C' beta² N_A(v).**                    (7)
Constants independent A,time horizon,R,total spatial volume, but polynomial beta cost explicit. If L(v) nonzero, (5) ensures Y nonzero. Thus genuine admissible cycle-frame realization yields exact actual lower W_A>=|L(v)|²/[C' beta² N_A(v)] on this crossing subset. It is not a uniform thermal-cost transfer of arbitrary source-relative lower and cannot be asserted to meet matching budget automatically. No unknown source inverse; only local normalized vMF matrix (4).

## Scope

Equations (1)-(3) give exact signed crossing force response and collective dimension-free cost for deterministic elementary-cycle combinations. Equations (4)-(7) establish actual local nondegenerate cycle frame and explicit response-preserving finite realization with cutoff cost on genuine private-link face geometry. This does not prove sum response² relative to J', or a useful controlled-cost v response; noncrossing zero, forest/center selection and all-time geometry respected. The new actual sufficient gate requires kappa_j with cumulative sum log(1+kappa_j)>=q log matched radius ratio and true compatible **squared** anchor A_L. No inferred q>3 physical profile, matching trajectory, cap Q at T~R, continuum or Yang–Mills gap.
