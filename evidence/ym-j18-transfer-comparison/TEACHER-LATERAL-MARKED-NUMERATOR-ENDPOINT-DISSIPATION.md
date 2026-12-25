# JEPA v26: actual inhomogeneous marked numerator dissipation at moving caps

Author: Uncle Ted.

Provenance: exact frozen machine-only v26 decision d7c94c981b61359c43d054f8900d637d75f91a54, evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v26/teacher-lateral-marked-numerator-problem-decision.json, independent exact replay 9da0cff8864d6bb9aa761ab5197f85a03951b8c1. Independently chosen method: exact conditional marginal operator products for each lateral history, true Hilbert–Schmidt loss under moving caps, and local posterior Hellinger comparison for marked endpoint functions. No training/Lean.

**Result:** for the actual unsaturated lateral-conditioned raw Wilson chain, the true marked squared numerator has an exact one-step energy-loss identity when moving either cap. This loss dominates an actual local collapsed endpoint conditional pair form with explicit volume-free short-chord factor sech²(k_s beta d/2), where k_s counts only cross-time plaquettes containing the changed raw coordinate. In the important spatial-coordinate case k_s<=1 on either side, an annealed thermal-chord exact posterior improvement is available with a specified extra marked endpoint density moment. All norms use the actual opposite-endpoint marginal product law, not the ordinary source law substituted illicitly. A distinct constant/row/column decomposition makes the combined two-sided loss estimate valid on the current numerator without claiming independent serial gains. This supplies a concrete source-specific sufficient aggregate endpoint form and exact error accounting in inhomogeneous unsaturated geometry. It does **not** prove that collective endpoint form for the actual mark controls its norm at physical scales; neither the lateral predictor nor the required q>3 cap rate is established.

## 1. Exact outgoing raw block geometry and marked operator

Use actual unpinned stationary raw SU(2) Wilson mu_beta at fixed finite even dyadic spatial periods>=4, original Euclidean-time stationary limit. Fixed |h|<=r, h=0 trivial. Use exact local neutral F=M_i(h)−E M_i(h) and canonical r5 of directive, no serialization of separate sixth/clean eighth. Choose genuine spatial base C_R containing source and canonical halo, saturate only genuinely short periodic axes and use actual remaining axes. Let b denote true all-time lateral history of raw outgoing links based outside C_R. Interior block X_t consists of all outgoing raw spatial and temporal links based in C_R on original-time sheet t, with positive-link origin convention. Wilson plaquette action restricted given b has finite-block nearest-neighbor time interactions: purely spatial plaquettes in one block, mixed plaquettes involving at most adjacent blocks. The accepted v25 actual lateral decomposition proves Markov disintegration for a.e. b, using finite DLR and the fixed finite C_R positive bridge limits. No homogeneous transfer or independent lateral assumption; no need to assert cutoff-compatible mixing for those limits.

For each b let pi_t^b be the actual conditional marginal of X_t and pi_{l,r}^b joint actual two-cap law, l<r outside central source stencil. Write d_{l,r}^b=d pi_{l,r}^b/d(pi_l^b pi_r^b). All measures normalized; density exists and is positive for fixed finite geometry by actual DLR bounded action on finite blocks. Let F_b=F−E[F|b] be the actual conditional-centered mark, G_{l,r}^b=E[F_b|b,X_l=x,X_r=y], and B_{l,r}^b(x,y)=d_{l,r}^b(x,y) G_{l,r}^b(x,y). Thus for test f(x),g(y), integral f B g d pi_l d pi_r=E[F_b f(X_l)g(X_r)|b]. The squared numerator is

S_{l,r}=E_b ||B_{l,r}^b||²_{L²(pi_l^b product pi_r^b)}.

All conditional densities/moments finite for fixed R,beta,cap separation by bounded local action and finite measures; no uniform bound asserted. True conditional transitions between two adjacent blocks are normalized positive Markov maps P_{t,t+1}^b: L²(pi_(t+1)^b)→L²(pi_t^b); their adjoints are actual reverse conditionals, not equal in general. Markov factorization with central support implies exactly

B_{l-1,r}^b = (P_{l-1,l}^b tensor I) B_{l,r}^b,
B_{l,r+1}^b = (I tensor (P_{r,r+1}^b)^*) B_{l,r}^b.            (1)

For example integrate against f(X_{l-1})g(X_r), condition past on X_l, then denominator-free marked identity; equivalently condition B(X_l,y) on X_{l-1} given b while y is a fixed parameter. No homogeneous powers/common eigenbasis. The same identities hold for the unmarked d numerator (replace mark by 1), a fact used below.

## 2. Exact cap loss and two-sided energy bookkeeping

For the left extension, conditional expectation variance formula in the correct L² spaces applied with y an independent parameter distributed pi_r^b gives

L_- := S_{l,r}−S_{l-1,r}
 = E_b integral pi_r^b(dy) E_{X_{l-1}|b} Var_{X_l|b,X_{l-1}} B_{l,r}^b(X_l,y).                 (2)

This is exact actual conditional variance of the endpoint function, averaged over the true side pair and an **independent opposite-cap marginal given b**, not the actual joint cap law for (X_l,Y). This distinction is essential. Similarly L_+ uses reverse right conditional and independent pi_l^b. Both are nonnegative. The two operators in (1) act on separate coordinates; their tensor composition is contractive. Accordingly the combined two-sided extension gives

S_{l,r}−S_{l-1,r+1} >= max(L_-,L_+) >= (L_-+L_+)/2.            (3)

This compares two one-sided dissipations on the **same current** numerator; not an assumption that independent initial gains remain exactly after either update.

Because F_b is conditionally centered, integral B d pi_l d pi_r=0. Conditional product orthogonal ANOVA therefore decomposes B=f_-(x)+f_+(y)+H(x,y), where f_- and f_+ are centered under their actual one-cap marginals, H has both conditional means zero in the product. In fact f_-(x)=E[F_b|b,X_l=x], f_+(y)=E[F_b|b,X_r=y] by the numerator identity. Left operator fixes f_+ and maps the other centered blocks into their corresponding centered blocks for new marginals; right analogously. Sum of the squared norms is S for each b. In particular
E||B−integral_{pi_l} B||²+E||B−integral_{pi_r}B||²
=E(||f_-||²+||f_+||²+2||H||²)>=S.
Thus if actual endpoint-local forms control these one-coordinate centered marked components, they suffice full numerator contraction, without needing lateral mean zero (already subtracted from F). No homogeneous spectral positivity and no physical energy identification.

## 3. Actual posterior comparison at a raw endpoint coordinate

Freeze b, y and all raw coordinates c in X_l except a single s. Denote nu_{b,c}(ds) its actual marginal conditional obtained from the true one-block marginal pi_l^b. Let p_s(z) be actual conditional density of X_{l-1}=z given b,c,s; bar p(z)=integral nu(ds)p_s(z). There is a finite-block DLR density and it is positive. The actual normalized left bridge gives p_s(z) proportional to W_{l-1}^b(z,(c,s)) times a positive left message independent of s. To justify this statement, first cut at a finite older time with fixed block: direct product of nearest-neighbor action kernels gives such message; ratios for p_s are controlled solely by cross-time plaquettes, independently of older boundary, and the proven fixed-C conditional Markov disintegration (positive finite cross-section bridge comparison) passes to the true conditioned chain. Equivalently remove the z–X_l time interaction and integrate the previous conditional history to obtain the same message, because the right past of a nearest-neighbor chain is independent given X_l. Thus any earlier/future normalization is exactly handled, not assumed constant across b.

Only k_s^- cross-time plaquettes containing s can change the likelihood when s→s' (terms wholly in X_l or wholly fixed b cancel in normalized p_s). Each occurs linearly via quaternion trace with unit coefficient depending on z,c,b. Its log tilt changes by at most beta|s−s'|, oscillation <=2 beta|s−s'|. Therefore log-likelihood unnormalized oscillation <=2 k_s^- beta d, d=|s−s'|. With outgoing origin convention, a spatial s on sheet l is in exactly one preceding mixed plaquette (or zero relevant after canceling z-independent terms), hence k_s^-<=1; a temporal outgoing s in X_l is in no preceding mixed plaquette, k_s^-=0. At right extension the same reverse calculation uses adjacent outer X_(r+1); spatial s has k_s^+<=1 for its following mixed plaquette, temporal outgoing s may be in up to six, k_s^+<=6. Nonwrapping or saturated axes with allowed periods≥4 preserve this incidence count; any lateral raw links are fixed in b. There is no claim all endpoint temporal coordinates behave as spatial.

By genuine two-sample posterior identity as in v22, for u(s)=B(c,s,y),

E_{z|b,c} Var_{s|b,c,z}u
 = (1/2) integral nu(ds)nu(ds') |u(s)-u(s')|² K_c(s,s'),
K_c(s,s')=integral p_s(z)p_s'(z)/bar p(z) dHaar(z).

Cauchy against normalized bar p gives K_c >= affinity(p_s,p_s')². The elementary bounded exponential tilt affinity inequality (v22) gives affinity >=sech(osc/4). With the explicit affected cross plaquettes above,

**K_c(s,s') >= sech²(k_s^- beta |s−s'|/2).**                 (4)

Same for + with k_s^+. If k_s=0 the conditional z law is independent of s and K=1 exactly. This is volume-free per coordinate even with arbitrary lateral history and message; no flattened Wilson transfer. Conditional variance in (2) decreases if conditioning also on the other inner endpoint coordinates c, but average remains true in the inequality:

**L_- >= W^-_s(B):= E_{b,y~pi_r,c} (1/2) integral nu(ds)nu(ds')
       sech²(k_s^- beta |s−s'|/2) |B(c,s,y)-B(c,s',y)|².**     (5)

For any deterministic set A_- of endpoint sites, L_- >= (1/|A_-|)sum_{s∈A_-} W^-_s(B) (individual inequalities; not unjustified tensorization). More generally nonnegative weights summing <=1 allowed. Right identical with reverse true message and independent pi_l. This per-site bound is useful with short chord cutoff O(1/beta); its global minimum is sech²(k_s beta), but using that minimum and a bulk Haar comparison alone returns poor constants. Need a genuine collective endpoint form. The pointwise lower itself is about true normalized one-step endpoint operator, not physical transfer gap.

## 4. Actual annealed thermal-chord variant for spatial endpoint coordinates

For a spatial s in X_l or X_r, choose one genuine purely spatial plaquette staple a(c,b), unit, independent of s and the adjacent outer cap z. With periods>=4 it is formed from other raw spatial coordinates on that same sheet (including actual lateral b if needed). For changed-site crossing plaquettes index j=1,...,k<=1, let U_j(z,c,b) be actual unit target of that mixed plaquette in s's frame. Define actual posterior expectation defect D_j(s,c,b)=E_{p_s}[1-s·U_j], where p_s is the **actual conditioned adjacent cap** density above. True stationary no-log exponential moments imply after genuine disintegration

Pr_{b,c,s}(1-s·a>N/beta or any D_j>N/beta)<=C e^-cN

for N>=1, by actual raw plaquette tail and Jensen for conditional expectation exponential. The rule is averaged over b and actual cap marginal, not pointwise fixed lateral. For the pair obtained by actual b,c and independent draws s,s' from nu, union tail <=C e^-cN. Good pair has s,s' each within sqrt(2N/beta) of the same a, and actual E_{p_s}U_j within sqrt(2N/beta) of s by squared-chord Jensen; same for s'. For s→s', exact two-normalizer cancellation gives the symmetric relative entropy identity

D(p_s||p_s')+D(p_s'||p_s)=beta(s−s') dot sum_j [E_{p_s}U_j−E_{p_s'}U_j].

Orientation changes are absorbed in the unit targets; only cross-time likelihood terms count. On a good pair the RHS <=16 k N, from d<=2 sqrt(2N/beta) and each mean difference <=d+2 sqrt(2N/beta). By Jensen log affinity >=−D(p_s||p_s')/2 and reverse, so squared affinity >=exp(−min directed KL)>=exp(−8 k N). Hence actual K_c has this lower on the typical thermal-chord pair, which is larger than O(beta^-1) for large beta. This reuses the verified v23 annealed posterior mechanism in a new actual endpoint-channel setting (not a new inequality for ordinary collapsed source); no duplication of its prior calibration. For left-facing temporal s k=0 exact full variance no anchor needed; for right-facing temporal s a spatial-staple anchor is not available in c,b alone, so the thermal refinement is **not** asserted for those coordinates.

Let №_s(B)=E_{b,y,c}(1/2) integral nu(ds)nu(ds') |B(c,s,y)-B(c,s',y)|², the actual endpoint marginal coordinate form with opposite cap independent given b. Under this pair measure each (b,X_l,Y) marginal is exactly product cap marginals conditional b, and bad probability unchanged by independent Y. Holder therefore bounds excluded mark energy by C ||B||²_{L⁴(prod,averaged b)} e^-c'N. Combining with exact loss identity and K lower yields, for spatial s,

**L_- >= e^-8N [№_s(B) - C ||B||²_{L⁴(prod)} e^-c'N],**                      (6)

and similarly right (positive part if needed). This is an actual aged-cap numerator conditional form, with honest product-measure moment. It is not licensed to replace ||B||_4 directly by ||F||_4 under true path measure.

## 5. Explicit additional marked density moment and persistence by contraction

Write d=d_{l,r}^b, G=actual centered conditional mark, B=dG. Let E_prod average b then actual conditional product cap marginals, E_joint average b then actual joint caps. For exact density d,

E_prod |B|⁴ = E_joint d³ |G|⁴
 <= (E_joint d⁶)^(1/2) (E_joint |G|⁸)^(1/2).

True neutral-source stationary moments and conditional Jensen twice give ||G||_{8,joint}<=2||F||_8<=C_r |h|² beta^-2. Thus

**||B||²_{4,prod} <= C_r |h|⁴ beta^-4 (E_prod d⁷)^(1/4).**                      (7)

Similarly S<=C_r |h|⁴ beta^-4 (E_prod d³)^(1/2). These are exact sufficient density moment requirements, not assumed bounded uniformly. For a fixed finite lateral-conditioned base and cap lengths they are finite by bounded-action comparison, but that is not physical cutoff control.

By (1) with unmarked insertion (mark=1), d itself propagates through the same stochastic endpoint marginal contractions. Consequently E_prod d^p for p>=1 cannot increase when moving either cap outward, by conditional Jensen and actual updated marginals. The same holds for E_prod |B|^p. Thus a single genuine matched anchor bound on the density seventh moment would propagate to every further cap and provide (7) throughout. This clarifies the extra quantity needed for annealed endpoint dissipation instead of silently using true joint source moments on the wrong product space. No bound on that anchored moment is established here; it may encode extensive cap information unrelated to source.

Combining (3),(5) (or (6) under (7)) gives a fully actual sufficient aggregate criterion: for each outward extension j, define D_j=(mean of chosen left site forms + mean of chosen right site forms)/2, with local weights summed within each side no greater than one. If D_j>=d_j S_j for the evolving true marked numerator and some 0<=d_j<=1, then S_(j+1)<= (1−d_j) S_j. A cumulative sum d_j at least s log((1+T/L)/(1+T_anchor/L)) plus an admissible anchor amplitude yields the required polynomial marked numerator profile, with exponent s matching the denominator-trimming relation in v25. For thermal refinement choose the truncation N and satisfy the actual tail requirement from (7) relative to S_j; no use of independent unweighted initial losses as successive gains. This criterion is expressed by actual local posterior forms at moving caps; it remains an open actual collective estimate, not an assumed global gap. The row/column decomposition identifies why a single cap cannot remove the opposite-only term; both are needed.

## Remaining red and scope

This provides an exact inhomogeneous numerator dissipation identity and volume-free per-site lower form, with an actual annealed spatial endpoint refinement and the requisite density moment explicit. It is valid under true unsaturated lateral conditioning and finite growing prism geometry, but no source-specific collective endpoint energy lower relative to S_j, no cutoff-compatible matched-anchor d^7 or numerator bound, and no bound on ||m_R||² proved. The v25 denominator trimming converts a sufficient S profile to cap increment only; even its proof would leave the lateral predictor. No finite-cross-section nonuniform Doeblin exponent offered as a physical solution, no common homogeneous spectrum or auxiliary/physical transfer confusion, no assumed independence of lateral history, no unknown whole-shell correction. Physical q>3, continuum construction and mass gap unresolved.

Sources: v26 directive/replay; v25 trimmed transfer numerator 9474d0af and audit dce9c84; v22 exact posterior pair comparison 7515ad1; v23 actual annealed thermal posterior bound (shared criterion, new endpoint application here); stationary actual neutral-source moment estimates. Author: Uncle Ted.
