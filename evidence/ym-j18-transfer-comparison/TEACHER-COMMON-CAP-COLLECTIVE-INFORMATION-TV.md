# JEPA v28: true collective cap information via posterior-pair variation

Author: Uncle Ted.

Exact learned machine-selected problem [fbef32f272171294f08fa34fde93811fb90cde36](https://github.com/wwwourstudio/Axiom/blob/fbef32f272171294f08fa34fde93811fb90cde36/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v28/teacher-common-cap-collective-spatial-problem-decision.json). Independent analytic method: full conditional ordinary information, actual posterior pair and thermal normalized channel overlap, plus positive fractional density anchor. No training, numerical simulation or Lean. Inherits actual v26 nonwrapping incident-link prism geometry and annealed row estimate [9a027a5d](https://github.com/wwwourstudio/Axiom/blob/9a027a5d9020d8e0d4fb289b4366e1a5763429f4/evidence/ym-j18-transfer-comparison/TEACHER-LATERAL-MARKED-NUMERATOR-ANNEALED-CAP-COUPLING.md) independently accepted 265a25d4; positive Renyi anchor accepted eefcd440 and b74d1709; ordinary conditional information conversion accepted 4706e05c. Overlapping inherited coupling and anchors counted once.

**New scoped result.** In the genuine fixed finite nonwrapping incident-link prism, actual ordinary conditional information between a central quotient boundary slice and a distant quotient cap has a cutoff-beta- and total-volume-independent (but severely radius-dependent) decaying upper. Further, a direct nonlinear collective conditional entropy-loss comparison holds under the genuine evolving joint law; it does not assume a one-site tensorization or a uniform pointwise row overlap. Unlike the earlier marked prediction bound, this controls all information about the actual central boundary quotient variable at fixed geometry, including the potential mixed two-cap marked dependence. It is NOT an isotropic physical radius profile and does not establish small lateral information.

## 1. Actual finite spatial prism and quotient information

Use exact geometry 9a027a5d: C={1,...,R-1}^3, spatial periods >2R+4, integer R>=3; at each time all spatial raw links incident to C and temporal raw links based at C belong to the prism, b all other raw lateral histories. Use actual stationary unpinned SU(2) Wilson, beta>=2, finite even spatial periods followed by original time stationary limit. The boundary-root tree gauge change retains independent Haar tree factors, identity on lateral vertices, non-tree spatial slices x_t; all original crossing temporal emissions g_t are integrated only as stated in that source. Genuine conditional Markov chain at fixed b, both orientations, normalized adjacent rows with actual history messages. We use precisely this incident-link convention, not identify its exterior with the outgoing-origin convention, and make no wrapping claim.

Choose central consecutive block Z of quotient spatial slices x_u,...,x_v together with intervening temporal emissions, large enough to contain every actual original neutral source stencil (or exact canonical r5, if used) strictly inside. Source F=M_i(h)-E M_i(h), bounded real |h|<=r, is gauge invariant and measurable in (b,Z). Conditional on b,Z, exterior quotient endpoint fields X=x_(u-k), Y=x_(v+l) independent by true Markov factorization. They are not assumed independent given b, nor independent given the scalar F. Actual outside finite incident-link prism predictor depends only on b and those quotient endpoints: this is the already proved integration of crossing emissions and true gauge invariance, not a claim about arbitrary raw observables. Given b, X separates from later central variables through x_u; Y similarly through x_v. Therefore
    I(Z;X,Y|b) <= I(x_u;X|b)+I(x_v;Y|b).                            (1)
Here and below I(...|b) means conditional information averaged over true lateral b; chain rule difference is -I(X;Y|b) since I(X;Y|b,Z)=0. Each endpoint distance at least one.

Fix one orientation (reverse for left, forward for right), let Z0=x_u or x_v, X_j its outward spatial quotient chain at j>=0, X_0=Z0. Write pi_0^b and pi_j^b actual conditional marginals. P_j = true (b,Z0,X_j) law; R_j = true b law times product pi_0^b pi_j^b. For j>=1 let d_j=dP_j/dR_j. All densities well-defined and positive at fixed finite geometry, by actual DLR chain positivity. This is a comparison reference, NOT the actual endpoint law. Spatial row channel on x alone is the marginal of the genuine joint spatial+emission normalized row. Conditional-on-b distributions used throughout. At j=0 the information about Z0 itself may be infinite; we start these density and entropy arguments only at j>=1.

By audited v27 normalized row positive moment (including the reverse orientation, same one lower mixed plaquette per spatial link), for delta=c/(mR^4)<=1, m<=CR^3 non-tree spatial count, universal c sufficiently small,
    E_(R_j) d_j^(1+delta) <= C1,      j>=1.                            (2)
Take delta also small enough for audited annealed symmetrized row KL moment. At adjacent endpoints use the actual joint-row positive ratio evaluated at first row emission, marginalize emission by convexity, inverse mixture Jensen for the second actual input. At farther endpoints apply identical exact conditional Markov channel to true joint and to product reference; under the latter output X_j retains its actual marginal and is independent of Z0 given b. Convexity contracts density moment. This proof of (2) needs no uniform fixed-b moment. It is the shared v27 result, not another separate discovery. All measures below are after actual b averaging.

## 2. Ordinary information from genuine averaged conditional coalescence

Let
    v_j=TV(P_j,R_j)=(1/2) E_(R_j)|d_j-1| in [0,1],
    I_j=I(Z0;X_j|b)= E_(R_j) d_j log d_j.
Construct actual pair conditional chains: draw b actual, Z0,Z0' independent from true pi_0^b, and run the inherited maximal coupling of normalized genuine joint next-field/emission rows with common b. Each copy retains its correct one-sided chain for each fixed pair of initial values, not just averaged over them, because each transition coupling has the specified row marginals at every current pair history. In particular the marginal law of (b,Z0,X_j') is exactly R_j: conditional on both initial states, second marginal endpoint law depends only on Z0', so after independent Z0' sampling it is pi_j^b. First marginal (b,Z0,X_j) is P_j. The coupling inequality and inherited actual annealed overlap recurrence 9a027a5d give
    v_j <= P(X_j != X_j') <= Delta_j=(1+c_R j/delta)^(-delta),
    c_R >= exp(-C m R^4).                                             (3)
The ancestor recurrence uses only true annealed one-copy mixed-defect moments at each time; no conditioning tail on failure. Reducing c_R,delta if needed preserves this form. This is the same underlying coalescence bound used previously for scalar marks.

The **information conversion** uses fractional density moment (2), not a false TV upper on relative entropy. Write phi(t)=t log t-t+1, I_j=E phi(d_j). For 0<=t<=M, M>=1, phi(t)<=max(1,log M)|t-1|: for t<=1 use t log t<=0; for t>=1 use log t<=t-1. For t>M, phi(t)<=t log t<=[2/(e delta)] t^(1+delta/2) by maximizing log t/t^(delta/2). Thus
    I_j <= 2 v_j(1+log M) + (2 C1/(e delta)) M^(-delta/2).
When 0<v_j<=1 choose M=v_j^(-2/delta). When v_j=0, P_j=R_j exactly and I_j=0. We obtain
    I_j <= C2 delta^-1 v_j(1+log(1/v_j))
        <= C2 delta^-1 Delta_j(1+log(1/Delta_j)).                      (4)
Last function is nondecreasing in argument in (0,1]; large v case included. Also I_j<=delta^-1 log C1 by Jensen under actual P_j and (2). Bounds uniform beta and total spatial torus at FIXED R. The fractional density order degenerates with R; (4) is not an arbitrary cutoff-independent fixed-history result.

By (1), the sum of these bounds for left/right gives ordinary central-block information about the pair of quotient caps. All central emissions are included in Z, so this handles potential mixed dependence. Inherited audited conditional Pinsker plus clipped actual source all-order moments give Q=E|E[F|b,X,Y]-E[F|b]|²<=C_r A_h min(1,I(1+log_+(1/I))^4), A_h=|h|^4 beta^-4, I=I(Z;X,Y|b). Thus this supplies a genuine sufficient quantitative CAP estimate at fixed R, on the original source, not just a proxy correlation. The earlier direct marked coupling may have a sharper bound for Q; this is a different control of ordinary information, not an improvement of its time exponent or a second counted marked gain.

## 3. Direct collective conditional entropy dissipation

A distinct local-to-collective identity operates on the full quotient slice, not on a single raw coordinate. For step j>=1 write X=X_j, Y=X_(j+1), Z0 central. Condition on actual b. Markov Z0 -> X -> Y. Let nu_x=Law(Z0|b,X=x), nu_y=Law(Z0|b,Y=y), and nu=pi_0^b. For the true normalized current-to-next spatial row p_x(y), let bar p(y)=E_(x~pi_j^b) p_x(y). Conditional Bayes pair kernel
    K(x,x')= integral p_x(y) p_x'(y)/bar p(y) dy .
Its pair reference is actual b times two independent copies of actual current marginal pi_j^b. Adding y from corresponding row gives genuine (b,X,Y) law; K-weighted pair is exactly sampling true (b,Y) then iid x,x'|b,Y. No product-cap or posterior independence assumed beyond this conditional replicate sampling.

Entropy chain identity and posterior Pinsker (natural log) yield
    I_j-I_(j+1)=I(Z0;X|b,Y)
      = E_(true b,X,Y) KL(nu_x||nu_y)
      >= 2 E_(true b,X,Y) TV(nu_x,nu_y)^2 .
For posterior pair x,x' iid given b,Y, triangle squared gives
    TV(nu_x,nu_x')² <= 2 TV(nu_x,nu_y)²+2 TV(nu_x',nu_y)² .
Consequently, with A(x,x')=TV(nu_x,nu_x')²<=1, true pair reference as above,
    I_j-I_(j+1) >= (1/2) E_pair K A.                                  (5)
This is a genuine full conditional entropy loss, includes all current quotient spatial coordinates. Conditional posterior nu is a mixture of nu_x with weights pi_j^b; Jensen in TV and then globally squared gives
    J_j:=E_pair A >= [E_(b,x) TV(nu_x,nu)]²=v_j².                     (6)
Equality of the last average with v_j is exact for the disintegrated joint/product reference of section 2.

For actual pair row laws including emissions, audited 9a027a5d gives E_pair exp(delta H)<=C0, H symmetric KL. Relative entropy contracts under marginalizing emissions in either direction. Thus use marginal spatial H_s<=H; via Cauchy against probability bar p and bidirectional Jensen of affinity,
    K >= exp(-H_s/2)>=exp(-H/2),
    P_pair(K<exp(-M))<= C0 exp(-2delta M), M>=0.
All current pair marginals actual; the row entropy estimate applies independently of central posterior values, with no fixed-pin sup or conditional-on-A tail claim. In (5), A<=1, so for J_j>0 take M=(2delta)^-1 log(2 C0/J_j), obtaining
    I_j-I_(j+1) >= (J_j/4) (J_j/(2 C0))^(1/(2delta)).                 (7)
Zero J case trivial. This nonlinear entropy production is beta/total-volume independent at fixed R and actual conditional history averaged, unlike the earlier one-coordinate worst-case exp(-4 beta k_s) erasure comparison. It applies to full information, not just a bounded marked function, without requiring a fixed source L4 on a product reference.

For an explicit recurrence purely in I, from (4)'s first inequality and v(1+log(1/v))<=2 sqrt(v), obtain delta I_j/(2 C2) <= sqrt(v_j). Enlarge C2 to dominate the Jensen constant and define u_j=delta I_j/(2 C2) in [0,1]. Then J_j>=v_j²>=u_j^4. Inherited constants may be decreased to a positive c(delta) of order at least c delta exp(-C/delta), so (7) implies
    u_(j+1) <= u_j [1-c(delta) u_j^(3+2/delta)] .
Choosing c(delta)<=1/2 to handle endpoints and using the same elementary convex reciprocal-power inequality as v26 gives
    u_j <= [1+(j-1)c(delta)(3+2/delta)]^(-1/(3+2/delta)), j>=1.
This recurrence is generally weaker than (4) from directly coupling and converting relative entropy. It establishes actual entropy dissipation on the evolving conditional chain rather than deducing an entropy upper only from a terminal coupling. No linear uniform strong data-processing constant claimed. Shared annealed KL and fractional moments counted once.

## 4. Exact remaining physical obstruction

For unsaturated nonwrapping prism, m=O(R³), delta~R^-7 and c_R exponentially small in mR⁴. For T comparable to R, neither (4) nor (7) implies a spatial physical q>3 profile or an admissible amplitude for extrapolation. A thermal collective entropy lower linear in information or with much better radius dependence (or genuinely source-specific weaker direct marked bound) remains missing. The full actual finite outside predictor is still ||E[F|b]||²+Q, and no lateral mean attenuation follows. No pointwise arbitrary exterior claim, wrapping geometry, unknown shell correction, assumed global auxiliary gap, general all-observable physical mixing, high-order CT, continuum or mass gap. 
