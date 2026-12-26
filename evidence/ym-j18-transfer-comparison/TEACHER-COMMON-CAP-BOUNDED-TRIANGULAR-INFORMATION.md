# JEPA v28: bounded triangular information, actual collective cap loss and two-cap gain without density anchor

Author: Uncle Ted.

Provenance: [actual frozen problem-only v28 decision fbef32f2](https://github.com/wwwourstudio/Axiom/blob/fbef32f272171294f08fa34fde93811fb90cde36/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v28/teacher-common-cap-collective-spatial-problem-decision.json), exact replay 2da3581b. Independent method: binary posterior of the actual central/cap joint law versus the independent conditional comparison reference, squared bounded discriminator (triangular discrimination), and Hellinger comparison of full central block with both caps. This is the resumed fourth independent attempt preserved before the daily pause. Inherit actual v26 normalized row geometry/annealed moment 9a027a5d/audit 265a25d4 and v27 true local joint-cap gain b14c47a7/audit 17244797. The sibling e8183c37/audit 5bdb5ef4 uses ordinary mutual information with posterior TV and fractional Renyi anchor; e86d09d9/audit 6c3a2743 and aaafc8a7/audit 471356c0 use endpoint entropy/scalar source common-cap thresholds. Shared Gibbs likelihood/annealed mechanism and ordinary source moment conversion counted once. Distinct contribution here is bounded information with an exact conditional-energy loss and **full local quotient-cap recurrence from even zero separation**, no unbounded KL/density fractional anchor in the information norm. Analytic, no prescribed tactic, native Lean, simulation or training.

**Result.** On the actual nonwrapping, fixed finite incident-link spatial prism, genuine one-cap bounded triangular information about a central boundary quotient field has explicit decay in original lattice time, uniform beta and total volume for that fixed base, from the actual moving-cap posterior dissipation. Fixed-R rate exponent 2 delta, delta of order R^-7, with severely R-dependent constant; not physical isotropic decay. The same bounded-discriminator law supplies genuine collective spatial-block conditional information production and exact entire left outgoing-temporal sector dissipation in the separate actual outgoing raw prism geometry. True two-cap gain, including mixed dependence, is bounded by a clipped-source moment consequence of the *sum* of the two one-cap bounded information quantities, without assuming caps independent given lateral only or given scalar source. No d³/d⁷ anchor, positive fractional density conversion, or generic local tensorization needed. Actual growing-radius collective rate and lateral predictor remain red.

## 1. Bounded discrimination on exact true vs comparison laws

Use actual unpinned stationary weak-coupling SU(2) Wilson raw mu_beta, beta>=2, finite even dyadic spatial periods>=4 followed by original-time stationary limit. Fix actual source F_i=M_i(h)-E_mu M_i(h), bounded real |h|<=r (h=0 trivial), exact canonical r5 if needed by tower, no alternate sixth/eighth serial combination. Let b denote true all-time lateral history within an allowed actual prism. Define U=F_i-E[F_i|b], A_h=|h|⁴ beta^-4. In the relevant chosen geometry the actual full central consecutive block Z contains the source stencil and all requisite interior temporal emissions, together with boundary cap blocks Z_- and Z_+, so F_i measurable in (b,Z). Actual left/right outer caps are conditionally independent given (b,Z) by the genuine inhomogeneous Markov disintegration; **not** independent given b alone or the scalar source.

For any pair of probability laws P,R define their comparison mixture M=(P+R)/2 and signed bounded density
    g = d(P-R)/d(P+R),  |g|<=1.
Set
    D(P,R) = E_M g² = (1/2) integral (p-r)^2/(p+r) dxi,  0<=D<=1,
where any common dominating probability measure xi or sum measure works, using zero on a zero denominator. This is half the usual triangular discrimination, a bounded f-divergence, not relative entropy. It makes sense even if P and R are not absolutely continuous against each other. M is an explicit analytic comparison measure, not asserted to be physical Wilson. The following identities track which raw marginals remain physical.

For one side choose central boundary block Z0 (Z_- or Z_+) and its genuine outward cap chain X_j, j>=0, X_0=Z0. At fixed b use actual conditional marginal pi_0^b and pi_j^b, true normalized outward row p_x(z) from current X_j=x to X_(j+1)=z. Its direction is true backward conditional for left and forward for right; time dependence allowed. Define
    P_j=Law_actual(b,Z0,X_j),
    R_j=Law_actual(b) pi_0^b(dZ0) pi_j^b(dx),
    M_j=(P_j+R_j)/2, g_j=d(P_j-R_j)/d(P_j+R_j), D_j=E_(M_j)g_j².
The comparison reference R_j has independent central boundary and current cap *given b*, while both retain their actual individual marginals. The actual joint P_j need not be independent. In particular both P_j and R_j have the exact same (b,Z0) marginal, and also the same (b,X_j) marginal. It follows by signed measure integration that
    E_(M_j)[g_j | b,Z0]=0,   E_(M_j)[g_j | b,X_j]=0.                          (1)
This includes j=0 where P_0 is a diagonal law and can be singular relative to R_0, since g_0 is nevertheless bounded and D_0<=1. No density power of P_0/R_0 is required.

## 2. Exact moving-cap loss and genuine raw marginals in the mixture pair

Apply the actual outward Markov channel p_x(dz) to both P_j and R_j, independently of Z0 conditional on b,x. This is the genuine true conditional for P_j by Markov separation; for R_j it is the *same chosen channel*, producing independent Z0 and new cap given b with its actual updated marginal. Thus the pushforwards are exactly P_(j+1) and R_(j+1). For the joint enlarged mixture \bar M_j(d b,dZ0,dx,dz)=M_j(d b,dZ0,dx)p_x(dz), signed measure pushforward gives
    g_(j+1)(b,Z0,z)=E_(bar M_j)[g_j(b,Z0,x)|b,Z0,z].
Orthogonal variance identity therefore yields the exact bounded information loss
    D_j-D_(j+1)=E_(bar M_j) Var(g_j|b,Z0,z).                                  (2)
This is a genuine moving-cap divergence dissipation. Although its mark lives in a comparison mixture, there is no arbitrary reference channel: the same channel is the true normalized actual conditional row in both laws. In particular (b,x,z) marginal of each enlarged P_j and enlarged R_j is exactly the actual stationary cap row law, because both have correct (b,x) marginal and use the same p_x. The mixture also has this exact raw marginal.

For any deterministic block B of inner-cap raw coordinates write x=(c,v), freeze (b,Z0,c), let nu(dv)=Law_(M_j)(v|b,Z0,c), and write p_v(z) for the same normalized row conditional at full x. (No dependence on Z0 in this row.) The true mixture conditional density after row sampling is bar p(z)=int nu(dv)p_v(z). Bayes gives posterior nu(dv)p_v(z)/bar p(z). Choose pair law
    dP_B^mix = dLaw_(M_j)(b,Z0,c) nu(dv)nu(dv'),
    A=(1/2)|g_j(b,Z0,c,v)-g_j(b,Z0,c,v')|² <=2,
    J_B=E_pair A= E_(M_j) Var(g_j|b,Z0,c),
    K_B(v,v')=int p_v(z)p_v'(z)/bar p(z) dz.
Conditioning additionally on c decreases the variance in (2); exact posterior two-copy identity yields
    D_j-D_(j+1) >= E_pair K_B A.                                              (3)
For B the entire cap x there is no extra c, thus equality; then (1) gives J_B=D_j. This is the key new collective identity for the bounded comparison mark. The pair reference is not a claim of independent actual endpoints, nor is nu an actual unweighted physical conditional given arbitrary Z0: it is explicitly a mixture conditional. But each one-copy marginal (b,Z0,c,v) has law M_j, and its (b,x) submarginal is actual. Adding z sampled from its own true row p_v gives exact actual (b,x,z) physical joint; same for v'. This permits true unpinned annealed plaquette moments on the pair law. Cauchy against normalized bar p gives K_B >= affinity(p_v,p_v')², and bidirectional Jensen gives K_B>=exp(-H/2), H the symmetric KL of the two normalized rows (or of a genuine joint-field/emission row dominating their marginal H by data processing). Neither uniform fixed exterior nor a conditional-on-b/source moment is assumed.

In particular, whenever genuine geometry and true one-copy bounds prove E_pair exp(delta H)<=C0, delta>0, C0>=1, then P_pair(K_B<e^-s)<=C0 e^-2delta s. Since A<=2, (3) gives
    D_j-D_(j+1)>=e^-s [J_B-2 C0 e^-2delta s]_+.
If J_B>0 choose s=(2delta)^-1 log(4 C0/J_B), valid since J_B<=D_j<=1. Then
    **D_j-D_(j+1) >= (J_B/2)(J_B/(4 C0))^(1/(2delta)).**                      (4)
This lower is nonlinear, not a linear strong data-processing constant. Its coefficient/power use beta/geometry only via the true row entropy bound. No marked source L4 or product-reference density moment is needed here; g_j bounded by construction. Multiple blocks on a side may be combined only by weights totaling <=1 absent further actual collective proof.

## 3. Full quotient-cap recurrence in the checked nonwrapping incident geometry

Use precisely the previously audited v26 incident-link prism [9a027a5d, 265a25d4]: spatial cube [0,R]^3 with strict interior, R>=3 and all finite spatial periods >2R+4, original-time stationary limit. At each sheet the spatial raw variables include both boundary crossing directions, together with outgoing temporal group at interior vertices as in that geometry. Integrating the actual crossing emissions and using the boundary-root gauge change, the gauge-invariant exterior prediction uses the quotient spatial cap variables and actual lateral history; this is not identified with the different outgoing-origin prism except by explicit nesting. Source and canonical sites/halo included strictly inside. Actual quotient spatial cap chain is genuinely inhomogeneous conditional Markov with normalized joint next-spatial-field/temporal-emission rows, marginalize the emission to obtain the outward spatial channel. All statements apply both orientations by the inherited actual reverse-row geometry, one affected mixed plaquette per inner spatial coordinate.

For fixed b, each current quotient x has m=O(R³) non-tree spatial edges, genuine row
    p_x(w) = Z_c(x)^-1 w_b(w) exp(beta sum_s x_s dot W_s(w))
with actual common history message w_b and unit targets for its one forward or backward mixed plaquette; w includes next spatial field and adjoining temporal emission. In this section use B the entire current quotient spatial field. The true v26 annealed row bound for any pair of actual same-time quotient marginals sharing b reads
    E_pair exp(delta H_joint)<=C0,   delta=c/(m R⁴)>0 (decrease c to delta<=1).
To recall why this is applicable to the present **mixture-conditioned** pair, the common fixed boundary-root reference a_s depends only on b and same time sheet, so true nonwrapping O(R²) plaquette fillings and actual no-log defect moment bound give E exp(beta||x_s-x_s'||²/(C R⁴))<=C uniformly in beta,total spatial periods for both one-copy actual marginals. No independence of the two draws' defects required. Actual W_s minus x_s is true mixed-plaquette chord, and conditional Jensen under the actual p_x gives posterior mean discrepancy squared moment. Symmetric KL normalizer cancellation gives H_joint=beta sum_s (x_s-x_s') dot(m_s(x)-m_s(x')), bounded above by the sum of 2 beta d_s² and half the two mean-discrepancy squares. Weighted Holder with total O(mR⁴) cost yields the asserted exponential moment. All these one-copy actual laws hold by section 2 even after conditioning mixture pairs on b,Z0. We do not assert this estimate for arbitrary fixed b or Z0; average is over actual common b and true mixture construction. The joint row includes temporal emissions; marginalization to spatial next cap contracts each directed KL, so (4) uses valid H_marg<=H_joint. This is the shared checked annealed row mechanism, not a new independent entropy-tail theorem.

Since B is full cap, J_B=D_j exactly. Put p=1/(2delta) and c_delta=(1/2)(4 C0)^-p. Equation (4) gives
    D_(j+1) <= D_j(1-c_delta D_j^p).
Using (1-y)^(-p)>=1+p y for 0<=y<1 on each positive step, and zero absorbing, yields the genuine bound
    **D_j <= (1+p c_delta j)^(-1/p) = (1+c_delta j/(2delta))^(-2delta).**     (5)
This starts j=0 (singular exact central/cap identity permitted) with D_0<=1. The proof did not need a positive fractional density anchor or v26 maximal-coupling terminal conversion to unbounded KL. It uses actual posterior variance of a bounded binary classifier, with actual raw marginals inside its mixture pair. Coefficient c_delta exponentially small in mR⁴ and exponent 2delta tiny as R grows. Thus though (5) yields true ordinary original-lattice-time decay at fixed nonwrapping R uniformly beta and total volume, it does not give a useful isotropic T comparable R physical cutoff rate. It controls bounded discrimination, not ordinary mutual information (which can be unbounded); no inference of I from D alone.

## 4. Separate outgoing-origin geometry: genuine collective partial forms, left temporal sector free

For the actual outgoing raw cap geometry of v27 b14c47a7/17244797, keep full raw outgoing variables on each sheet of C_R, actual lateral all-time outgoing complement. Do not equate it to the preceding incident-link quotient geometry. For B in old left cap choose any outgoing temporal variables (may include all of them), and m selected spatial raw links each possessing a true purely spatial incident staple whose other edges lie in c or actual lateral b. A no-common-plaquette spatial selection suffices. Previous cap row p_x has no dependence on inner outgoing temporal coordinates, because preceding mixed plaquettes use outgoing temporal links from preceding sheet; internal/later terms cancel in normalized previous message. Every selected spatial link occurs in at most one relevant cross mixed plaquette, its unit target independent of all selected coordinates, all other unaffected terms in exact common message. Thus pure outgoing temporal B (m=0) gives K_B=1 even with the mixture conditional nu; (3) yields exact collective temporal information lower D_j-D_(j+1)>=J_B. No factorization or volume penalty for that entire sector.

For m>=1, actual local anchor a_s from purely spatial incident plaquette is fixed across the two replicas conditional on b,Z0,c. Their one-copy physical (b,x) marginals imply E exp(theta0 beta||x_s-x_s'||²)<=C0 by two real pure-spatial defects, theta0=1/128 as in v27. Same for conditional mean discrepancy using augmented genuine actual raw mixed row and Jensen. Symmetric KL sum bound 2 beta chord² plus half each mean-discrepancy² across selected spatial coordinates has total weight <=3m. Therefore use delta=a/m, a=1/384, in (4). Explicitly
    D_j-D_(j+1) >= (J_B/2)(J_B/(4 C0))^(m/(2a)).
Only m spatial sites counted, even if all inner temporal outgoing variables also in B. Right extension same for anchored spatial B alone; arbitrary right outgoing temporal variables may share multiple mixed plaquettes, not covered. The bounded classifier improves bad-event power relative to the v27 unbounded actual source G L4 loss, but is an information quantity under a comparison mixture, not the bare source energy itself. No assertion J_B~D_j for partial B or that a covering sum dominates D_j at physical scales. Full outgoing-cap bound without reference fillings remains red.

## 5. Two one-cap bounded information quantities suffice for the actual mixed gain, no density conversion

Return to either actual geometry with genuine central consecutive Z (including all requisite emission variables), boundary blocks Z_- and Z_+, source F_i measurable in b,Z, actual outer caps X,Y conditionally independent given b,Z. Let
    P=Law_actual(b,Z,X,Y),
    R0=Law_actual(b) pi_Z^b pi_X^b pi_Y^b,
    R=Law_actual(b) pi_Z^b pi_XY^b.
R0 is auxiliary fully conditional product; R uses the **actual correlated cap joint marginal** independent of Z conditional b. R is the relevant reference for U prior mean zero. Let P_- be actual (b,Z,X) with R_- its conditional-product comparison, and P_+ analogous for Y. The corresponding D_-=D(P_-,R_-) is exactly the same as D for (b,Z_-,X), because adding the other central variables uses identical conditional law given b,Z_- under both P_- and R_- by actual Markov separation. Common conditional extension preserves this divergence by density/mixture disintegration (and projection gives the reverse data-processing inequality). Same for right boundary Z_+. No independence statement solely about scalar source or reduced unrelated coordinate.

Use Hellinger distance H(P,Q) with H²=int(sqrt p-sqrt q)². Its triangle inequality follows L2 of square-root densities on common dominating sum measure; marginalization contracts by Cauchy of conditional affinity. The algebra
    (p-q)²/(p+q)=(sqrt p-sqrt q)² (sqrt p+sqrt q)²/(p+q)
has factor between 1 and 2, so H²/2<=D<=H² for any P,Q. At fixed b,Z, conditional independence of genuine outer X,Y means the conditional affinity of P vs R0 factors as a_-(b,Z)a_+(b,Z), each factor in [0,1] for actual one-cap conditional vs its true cap marginal. Since 1-a_-a_+ <= (1-a_-)+(1-a_+), average over common b,Z marginal gives
    H²(P,R0) <= H²(P_-,R_-)+H²(P_+,R_+).
Marginalizing b,X,Y and then appending common pi_Z^b yields H(R0,R)<=H(P,R0). Therefore triangle gives
    **D_joint:=D(P,R) <= H²(P,R)<=4 H²(P,R0)<=8(D_-+D_+).**                  (6)
This is a true mixed-dependence comparison; does not infer true cap product law. It avoids a possibly infinite KL and does not use an L² product marked denominator.

## 6. Actual source-tail conversion of joint bounded information to Q

Under actual P and reference R the (b,X,Y) marginal is identical and actual; also both (b,Z) marginals are identical and actual. Let p_c(Z) denote true posterior given c=(b,X,Y), r_c(Z)=pi_Z^b conditional prior. For U=F_i-E[F_i|b], its prior mean zero, and G(c)=E_true[U|c] is difference of posterior vs prior means. For threshold L0>0 split U=U_low+U_tail with U_low=U 1_{|U|<=L0}. For fixed c, weighted Cauchy with any common dominating measure yields
    |int U_low (p_c-r_c)|²
       <= [int U_low²(p_c+r_c)] [int (p_c-r_c)²/(p_c+r_c)]
       <= 4 L0² D(p_c,r_c).
This is valid even singular cases and uses normalized posterior and prior. Separately the tail difference squared <=2 E_{p_c} U_tail² +2 E_{r_c} U_tail² by ordinary Jensen. Averaging actual c marginal makes D(p_c,r_c) average D_joint and both tail moments true stationary U marginal. Thus
    Q=E_actual G² <=8 L0² D_joint +8 E_actual U² 1_{|U|>L0}.                 (7)
Actual all-order source moments b3d7bbf8/audit 98aba834 give ||U||_(2p)<=C_r p² sqrt(A_h) with one constant all real p>=1, by genuine conditional Jensen and centering. Let d_* be any upper on D_joint in (0,1], e.g. min(1,8(D_-+D_+)); choose p=max(2,log(1/d_*)), L0=e C_r p² sqrt(A_h). Then true tail <=L0² e^-2p by Markov moment, giving
    **Q <= C_r A_h d_* (1+log(1/d_*))⁴.**                                    (8)
For d_*=0 the two comparison laws coincide, so Q=0; h=0 separate. Use known threshold upper for d_* rather than assume monotonicity of log-weighted function. If the known upper exceeds 1 use trivial Q<=C_r A_h. All raw source tails actual, not product-endpoint marked L4; (7) permits full mixed source. No density fractional moment required.

Equations (5),(6),(8) give genuine fixed-R true cap-gain upper replacing ordinary entropy with bounded discrimination, with logs and severe exponent. It is a different quantity from sibling ordinary info result, not stronger I or a separate serial source gain. More generally if an actual proof supplies one-cap D_-+D_+<=D_L(1+R/L)^-s, s>q>3 at physically admissible support T~R and amplitude A_h D_L(1+log_+(1/D_L))⁴ compatible A_L, then (8) with prescribed upper and log absorption gives true cap Q<=C A_L(1+R/L)^-q. This bounded-information gate is sufficient (and weaker than requiring unbounded ordinary mutual information small, since bounded discriminator can remain small when KL large). For outgoing partial block criterion, further actual collective/control of remaining spatial forms is needed; no generic factorization. Fixed-R (5) has delta~R^-7, c_delta exp(-C R⁷) and is not such a profile.

Full actual outside-prism prediction equals ||m_R||²+Q; lateral mean m_R was subtracted and is still unknown. Neither (8) nor exact bounded information loss estimates prove it. No auxiliary/physical transfer identification, unsupported wrapping or saturated-axis inference, global assumed gap, unknown whole-shell correction, actual physical q>3, high-order CT, continuum existence or Yang-Mills mass gap.
