# JEPA v27: true cap-energy conversion from conditional row entropy

Author: Uncle Ted.

Provenance: exact saved model-only v27 directive 46241a988cdb0664443f70283e3e81defa1121bc, evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v27/teacher-collective-marked-endpoint-problem-decision.json, independently reproduced exact decision 64875cc3ea4aff2405af541edb9096cd1f0fa467. Independently chosen method: true conditional mutual information of the central raw source block and the two caps, conditional Pinsker and actual all-order source truncation, and local entropy production via an exact adjacent-cap posterior channel minorization. Analytic, no training/native Lean.

**Result:** in the actual unsaturated lateral-conditioned Wilson prism, source cap prediction energy Q is bounded by ordinary one-cap conditional row relative information I=I_-+I_+ using **only true-joint source moments**, without an HS marked numerator or an anchor E_prod d^7. Precisely, for A_h=|h|⁴ beta^-4,

**Q <= C_r A_h min(1, I(1+log_+(1/I))⁴).**                 (1)

At I=0 use limit zero; I infinity trivial. A two-scale refinement gives log² instead of log⁴ on true good local fields, plus explicit rare-field correction min(I,e^-c beta) times beta⁴. This handles the mixed cap information via true conditional independence only **given the central block**, not unconditional cap independence. The condition I≤D_L (1+R/L)^(-s), s>q>3, with admissible amplitude A_h D_L[1+log_+(1/D_L)]⁴, rigorously suffices the cap subgate at q, rather than requiring a higher-power estimate on S. We also prove exact entropy loss on extending one cap and a true volume-independent local endpoint production lower via a Doeblin comparison involving only the cross-interface plaquettes of one raw site; the missing link is a **collective** entropy criterion relative to actual I. No actual uniform I profile or lateral attenuation established, no physical q>3 or mass gap.

## 1. Actual conditional Markov information identities

Use true unpinned stationary weak-coupling raw SU(2) Wilson mu_beta at fixed finite even dyadic spatial periods≥4, then original Euclidean-time stationary limit. Fixed real |h|≤r, h=0 trivial. Original canonical pure free-link neutral source F=M_i(h)−E M_i(h) as directive, exact r5 with prescribed e,i,f,g,f0, no alternate branch serialization. A_h as above. Genuine spatial base C_R contains source/canonical sites and halo, actual short-axis saturation; outside raw outgoing lateral field b=mathcal L_R full original-time history, m_b=E[F|b]. Let Z be a full central consecutive sequence of actual raw outgoing blocks enclosing source stencil, from time u through v, F a local function of it (and fixed b if necessary). Caps X=X_l, Y=X_r outside central block, l<u≤v<r, all inside-base raw outgoing groups at corresponding original times. Given actual b, the finite C_R raw chain is nearest-neighbor in time with inhomogeneous interactions and actual normalized bridge disintegration (previously reviewed v25/v26). All statements below concern these **true conditional marginal laws**, not a homogeneous transfer or independent lateral exterior.

Conditional on b,Z, X and Y are independent by Markov factorization. Neither independence conditional on b alone nor independence after conditioning on a scalar mark is asserted. Write U=F−m_b actual centered given b, and

mathcal C=I(Z;X,Y|b)=E_{b,X,Y} D(law(Z|b,X,Y)||law(Z|b)),
I_-=I(Z;X|b), I_+=I(Z;Y|b), I=I_-+I_+.

Here D is relative entropy with natural logarithm, I conditional mutual information, averaged over actual b. Chain rule and conditional independence give the exact identity

mathcal C = I_-+I_+−I(X;Y|b) <= I.                         (2)

This follows by expanding I(Z;X,Y|b) and I(Z;Y|b,X), with the interaction term I(X;Y|Z,b)=0; all fixed-geometry quantities finite by positive bounded local DLR densities for finite endpoint blocks (otherwise the upper trivial). In particular a synergy of X,Y for U may exist, but it cannot exceed total information about full central Z; (2) does not replace mixed marked numerator by one-cap projections.

Let X_u and X_v denote actual first and last central raw groups in Z. Markov gives X independent of remaining Z given b,X_u, and Y similarly given b,X_v. Since these marginal boundary groups are functions of Z, exactly

I_-=I(X_u;X_l|b), I_+=I(X_v;X_r|b).                       (3)

These are ordinary relative-entropy row informations of the actual inhomogeneous conditional temporal chain:
I_-=E_{b,X_u} D(law(X_l|b,X_u)||eta_b^-), etc. No global spectral/row information in space assumed, no joint endpoint density high moment needed. The quantities can still encode many unrelated modes within a large C_R, and may be harder than a source-specific marked bound; no assertion otherwise. In saturated full spatial geometry b trivial, reduces to true stationary original-time row entropy, not spatial thermal difference.

## 2. Direct true conditional Pinsker and tail conversion (no product-mark moment)

The actual cap increment is Q=||E[U|b,X,Y]||², since E[U|b]=0. Define nested projections P_1=E[·|b,X,Y], P_0=E[·|b]. Then Q=||(P_1−P_0)U||². Their difference is an orthogonal projection, hence contractive on L² (do not pay an uncontrolled conditional sup norm on b).

For threshold K>0 write U=U_K+V_K, U_K=clip(U,−K,K). Condition on b,X,Y. The difference P_1 U_K−P_0 U_K is integration against the true conditional posterior law of Z minus its true prior given b; U_K is a deterministic function of b,Z bounded by K. Thus its absolute value <=2K TV(posterior,prior), and Pinsker (natural log, TV half L¹) gives its squared norm averaged <=2K² mathcal C. Contractivity for the tail yields

**Q <= 4K² mathcal C + 2 E_mu |V_K|² <= 4K² I + 2 E_mu[U² 1_{|U|>K}].**                    (4)

No density d_b, product-marked L^p or HS anchor used. For I=0 the conditional joint law of Z given b,X,Y equals prior a.s.; (4) gives Q=0 by K→infinity. For large or infinite I, trivial Q<=||F||²<=C_r A_h.

The genuinely verified stationary all-order source estimate from v26 b3d7bbf8/audit 98aba834:
||F||_p<=C_r p² |h|² beta^-2 for all real p>=1, with common C_r (not fixed-exterior). By conditional expectation and triangle, same up to factor 2 for U. Put b_h=|h|² beta^-2, A_h=b_h². For 0<I<=1 choose p=max(2,log(1/I)), K=e C_r' p² b_h with C_r' sufficiently large controlling ||U||_{2p}<=C_r' p² b_h. Then

E[U²1_{|U|>K}] <= ||U||_{2p}^{2p}/K^{2p−2} <= K² e^(-2p)
 <= C_r A_h (1+log(1/I))⁴ I.

Substitute (4) and K² same log factor to prove (1), taking minimum with trivial source norm. If only an upper Ī≥I is known, choose p,K using Ī directly; then (1) holds with Ī, avoiding any issue of log-product monotonicity. All moment/tail estimates are under **actual unpinned true law**, not product cap marginals. Conditional independence was used only in (2), without omitting mixed contributions.

## 3. Sharper true good-field versus rare-field estimate

A useful explicit two-scale alternative follows from the same v26 source moment proof. Set H=M_i(h)−1>=0. Let D=sum of six preferred-vs-other unit staple relative defects (the actual source D in b3d7bbf8; each bounded by twice sum of two true incident plaquette deficits). Actual no-log exponential tail of X0=beta D, common all-order moments ||X0||_p<=C p. On D<=1 the prior checked inequality is H<=C_r b_h(1+X0), while globally H<=C_r h². Thus H_good=H 1_{D<=1} has ||H_good||_p<=C_r p b_h, and H_bad=H 1_{D>1} has squared norm <=C_r h⁴ exp(-c beta). Since P_1−P_0 kills constants, Q=||(P_1−P_0)H||²<=2Q_good+2Q_bad. Repeat (4) for each actual H component (no requirement component be conditionally centered; nested projection subtracts its own true conditional mean). Good component clip at K=e C_r' p b_h, obtains log² rather than log⁴. Bad is bounded C_r h², so direct Pinsker gives Q_bad<=C_r h⁴ I and true projection contraction also gives Q_bad<=C_r h⁴ exp(-c beta). Therefore for 0<I<=1,

**Q <= C_r A_h [ I(1+log(1/I))² + beta⁴ min(I, exp(-c beta)) ].**             (5)

Combine with (1) and trivial bound to avoid artificial nondecaying rare-field remainder as I→0. No pointwise bound on all-order conditional source moments in a fixed lateral history. Equation (5) tracks explicit beta cost and is not automatically a physical prefactor improvement. It is the entropy analogue of the independently checked two-scale source tail in the marked numerator log trim, not a new source-moment proof.

## 4. Actual cap entropy production and a volume-free local lower criterion

Now take a sequence of left caps moving outward one raw time block while central Z and entire b fixed. Let A=X_inner current cap, C=X_outer its adjacent farther cap. Actual conditional Markov property Z→A→C given b, so by chain rule

**I(Z;A|b)−I(Z;C|b)=I(Z;A|C,b)>=0.**                       (6)

This is exact ordinary conditional information loss under true inhomogeneous cap operations, not a conjectured entropy gap. Conditional entropy expression is E D(law(A|Z,C,b)||law(A|C,b)), or dual using Z. For a raw coordinate s in A, freeze a=A\{s}; then chain inequality

I(Z;A|C,b)>=I(Z;s|a,C,b).

Given b,a, Z→s→C is still a Markov chain: conditioning a simply fixes the rest of A, true outer law ignores Z once A known. Thus

I(Z;s|a,C,b)=I(Z;s|a,b)−I(Z;C|a,b).                        (7)

The channel s→C is the actual adjacent cap posterior p_s(z) with its normalized history messages, exactly as in v26 moving-cap source 1f722202/audit e77a1b9; changing s with a,b fixed alters only cross-interface plaquettes in that density which actually contain s. Let k_s be their number (bounded by six). For outgoing conventions spatial s belongs to at most one crossing mixed plaquette on each side; temporal outgoing s has k_s=0 toward preceding cap, <=6 toward following. For fixed arbitrary anchor s0, normalized p_s/p_s0 >=exp(-4 beta k_s) since unnormalized log-tilt oscillation <=2 beta k_s|s−s0|<=4 beta k_s and normalizer ratio lies between its extrema. Both p_s and p_s0 are the actual conditioned outer-cap densities, including normalized past/future message. This constant is independent spatial-base volume and b. Hence with alpha_s=exp(-4 beta k_s), channel p_s=alpha_s p_s0+(1-alpha_s) remainder kernel (k_s=0 constant). The coin in this channel mixture can be chosen independent of s,Z given a,b, and success output independent of s. Data-processing including this extra coin rigorously gives

I(Z;C|a,b)<= (1-alpha_s) I(Z;s|a,b).

Indeed reveal the independent coin, success carries zero mutual information, failure is a Markov channel from s, bounded by I(Z;s|a,b). Combine (6),(7):

**I(Z;A|b)−I(Z;C|b) >= alpha_s I(Z;s|a,b)**               (8)

for every raw s in current cap, with averaging over actual a,b. Thus for a deterministic set of n cap sites it is also >=(1/n)sum_s alpha_s I(Z;s|A\s,b). This local entropy form bound is actual, not assumed collective entropy tensorization. No independent endpoint or spatial marginal assumption. The same holds for right cap with true reverse channel; both cap sides' ordinary row informations each evolve independently once b fixed as observations of the same underlying path (their sum is an analysis upper, not actual joint law). For both sides outward one step, sum the actual one-cap information drops exactly. If a genuine aggregate lower of these normalized local forms relative to current I is proved, (6)-(8) yield true contraction of I and hence cap Q. Conditional coordinate information need not be comparable to total I without additional collective spatial/endpoint law control. Worst local alpha still exp(-4 beta k_s); no blanket thermal-scale improvement or global gap inferred. At any fixed step singularly conditioned a,b, exact mutual informations may not have finite uniform density bounds in growing geometry; all relations hold for finite blocks and true fixed conditionals, with data processing extended nonnegatively.

## 5. Sufficient physical-scale profile and remaining red

For τ=1+R/L (T comparable R with proper halos), suppose the genuine information sum from (3) obeyed I<=D_L τ^-s with dimensionless D_L, s>q>3, uniform in actual finite spatial volume, beta and admissible lateral histories after averaging. Equation (1) choosing upper Ī=D_L τ^-s gives
Q<=C_{r,q,s} A_h D_L [1+log_+(1/D_L)]⁴ τ^-q,
because when Ī<=1 its log is bounded by log_+(1/D_L)+s log τ and s>q absorbs fourth power, and when Ī>1 the trivial A_h cap is bounded by the displayed right. D_L=0 trivial. Thus matching cutoff amplitude requirement is A_h D_L [1+log_+(1/D_L)]⁴ <= C A_L. This asks for exponent s>q (rather than s>2q for the marked HS conversion); the quantities are not equivalent and row entropy may be a stronger global-information target. No assertion this actual I profile is known, no high density moment anchor assumed. Equation (5) can improve log cost in a suitable cutoff regime, but retains explicit beta⁴ rare-field term.

The bound (8) offers a precise alternative genuine collective conditional-information production problem; one needs quantitative lower on aggregate local information relative to full I or another actual conditional-chain estimate at expanding R. This is still open. Although the conditional entropy framework handles both caps together and bypasses product-marked density moments, it does not upper bound m_R itself or show unconditioned spatial mixing. Full outside-prism variance is ||m_R||²+Q; lateral attenuation remains separately red. No fixed-radius or fixed-cross-section temporal mixing constant extrapolated to physical isotropic scaling. No homogeneous transfer spectrum, global auxiliary gap, pointwise arbitrary-exterior attenuation, independent lateral history, or unknown whole-shell expectation as corrective operation. No physical q>3 conclusion or Yang–Mills mass gap.

Sources: exact v27 directive/replay; v26 true all-order no-log source moments and log trim b3d7bbf8/98aba834; v25 actual outgoing lateral and cap Markov disintegration 9474d0af/dce9c84; v26 actual inhomogeneous adjacent-cap posterior cross-plaquette comparison 1f722202; exact conditional relative entropy chain rule, Pinsker and mixture data processing proved/applied with true law. New contribution is ordinary conditional row entropy alternative (1), two-scale (5), and genuine local information production (8), not an asserted collective or physical solution. Author: Uncle Ted.
