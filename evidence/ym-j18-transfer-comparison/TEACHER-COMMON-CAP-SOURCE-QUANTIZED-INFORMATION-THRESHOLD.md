# JEPA v28: source-specific common-cap information threshold with finite scalar bins

Author: Uncle Ted.

Provenance: exact saved machine-only v28 decision fbef32f272171294f08fa34fde93811fb90cde36, evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v28/teacher-common-cap-collective-spatial-problem-decision.json; independent exact replay 2da3581bd7704e40611be6d61987f3befe63d5bf. Independently chosen method: Hellinger-weighted comparison of true cap joint versus conditional product measure for the two actual scalar source predictions, interpolation using actual all-order source moments, and finite source-only quantization with controlled relative error. Analytic, no Lean/training.

**Result:** for actual full cap source prediction energy Q, define normalized d=Q/A_* in [0,1], A_*=C_r |h|⁴ beta^-4. Let A,C be the true conditional one-cap scalar predictions of the source. The common overlap satisfies
|E[AC]|/Q <= C sqrt(I(A;C|b)/d) (1+log(1/d))²,  Q>0.                       (1)
It is sufficient to control the information of **just the two scalar predictions**, not the full raw caps or central block. More strongly, explicit finite quantization of those predictions, with O((1+log(1/d))² d^-1/2) bins each, gives the same sufficient relative information threshold up to a fixed Q/16 error. If the actual scalar-bin conditional mutual information is <=c d/(1+log(1/d))⁴, the true endpoint innovations obey J_L+J_R>=Q/2. This makes the common-cap requirement a source-specific finite relative test with no product-density moment anchor, and no claim of all-function mixing. The actual required scalar-bin information estimate and collective spatial endpoint-loss conversion remain unproved. Independent logical work uses related endpoint information/common-overlap control; count the shared entropy-overlap mechanism once. The relative interpolation and finite scalar quantization threshold are the distinct focus. The independently published e8183c37 true cap row-information bounds concern different full endpoint information with severe fixed-radius constants; not a physical-scale bound. No serial gain or physical mass gap.

## 1. True joint cap geometry and projection algebra

Use actual stationary unpinned weak-coupling SU(2) Wilson raw mu_beta on finite even dyadic spatial periods≥4 followed by original Euclidean-time stationary limit. Real |h|<=r, h=0 trivial. F=M_i(h)−E_mu M_i(h), exact canonical r5 with prescribed e,i,f,g,f0 if needed by tower; no alternate sixth/clean eighth path mixed. Use exact actual spatial base C_R, containing source and canonical halo, outgoing raw origin convention and short-axis saturation only as justified in previous v25-v27. Let b be actual all-time lateral outside history, U=F−E[F|b], X,Y actual old cap blocks separated around actual central source. Set G=E[U|b,X,Y], Q=E G², A=E[G|b,X], C=E[G|b,Y]. All means centered conditional on b by tower. Q_X=E A², Q_Y=E C² <=Q. J_L=Q−Q_Y, J_R=Q−Q_X are the genuine complementary cap conditional innovations in the exact joint law.

First derive the direct relation to overlap c0=E AC. Orthogonal conditional projections give <G,A+C>=Q_X+Q_Y=:S0, and ||A+C||²=S0+2 c0. Therefore Cauchy gives S0²<=Q(S0+2c0). If Q>0 and S0<=Q, J_L+J_R=2Q−S0>=Q already. Otherwise x=S0/Q>1 and x−1<=x(x−1)<=2 c0/Q. Thus in all cases

**J_L+J_R >= Q [1−2(c0/Q)_+]_+.**                         (2)

This relation uses actual joint L² projections, not product-reference numerator decomposition. It needs no independent caps given b or given scalar source. We seek source-specific control of c0 relative to Q.

## 2. Hellinger overlap using scalar conditional information

Let P be the actual law of (b,A,C), and P0 the actual b marginal times the product of the two respective scalar conditional marginals of A,C given b. This is a comparison reference, not actual cap law. It shares each (b,A) and (b,C) marginal with P, and E_P0 AC=0 because both conditional scalar means zero. Define I_sc=D(P||P0)=I(A;C|b) (natural log), conditional scalar mutual information. It may be infinite; then no bound below attributed. By data processing I_sc<=I(X;Y|b), but controlling I_sc is deliberately weaker and source-specific. It may be much easier to control than generic full cap row information; no actual estimate assumed.

For finite I_sc, use densities p,q with respect P+P0, affinity H=integral sqrt(pq), Hellinger squared H2=integral(sqrt p−sqrt q)²=2(1−H). Jensen in P gives H>=exp(−I_sc/2) (integral sqrt(q/p), singular part outside P nonnegative). Hence H2<=I_sc. Cauchy on AC times density difference then gives
|E_P AC|
= |integral AC(sqrt p+sqrt q)(sqrt p−sqrt q)|
<= [2(E_P A²C²+E_P0 A²C²)]^(1/2) sqrt(I_sc)
<= 2 sqrt(I_sc) ||A||_{4,mu} ||C||_{4,mu}.                (3)

The last line uses Cauchy under each measure and shared actual one-cap marginals. No L⁴ of marked numerator under product endpoint law is replaced by true source norm. This inequality is volume-free and valid after actual b averaging. If I_sc=0 gives overlap zero; if I_sc infinite criterion vacuous. It does not assert relative decorrelation of every local function.

## 3. Relative threshold from actual projected source all-order moments

Actual prior checked source all-order moments b3d7bbf8/98aba834 give ||F||_p<=C_r p² |h|² beta^-2 for every real p>=1, common constant. U inherits via conditional Jensen, and A,C inherit by actual conditional projections. Choose fixed constant A_* = C'_r |h|⁴ beta^-4 large enough that Q<=A_* and ||A||_p,||C||_p <=p² sqrt(A_*) all p>=1. Q=0 trivial. Define d=Q/A_* in (0,1]. For p>4, interpolation between true L² and L^p yields
||A||_4<= Q^(theta/2) (p² sqrt(A_*))^(1−theta),
theta=(p−4)/(2(p−2)); same C.
Here 1−theta=1/2+1/(p−2). Plug (3) and divide by Q:
|c0|/Q <= 2 sqrt(I_sc) d^{-(1−theta)} p^{4(1−theta)}.

Choose p=max(8,2+log(1/d)); then d^{-1/(p−2)}<=e, and p^{4/(p−2)} uniformly bounded for p>=8. Hence

**|c0|/Q <= C sqrt(I_sc/d) (1+log(1/d))².**               (4)

With a sufficiently small absolute c>0, I_sc<= c d/(1+log(1/d))⁴ implies |c0|<=Q/4, and (2) yields

**J_L+J_R >= Q/2.**                                       (5)

The threshold is relative to actual evolving source prediction energy Q, not an additive contact-scale floor. In particular as Q becomes arbitrarily small, the required scalar information scales with it (up to log factors); no fixed absolute info floor silently assumed sufficient at all depths. The same implication using full cap I(X;Y|b) is valid by data processing, but is stronger than necessary. The actual scalar information may be large or infinite; (5) is a sufficient genuine gate, not a measured fall in current Q.

## 4. Finite source scalar quantization with explicit approximation budget

To avoid requiring finite continuous mutual information (e.g. predictions might have a shared deterministic scalar), there is a weaker finite-bin sufficient gate. Fix a small absolute eps0<=1/64. Let p=max(p0,2+log(1/d)) with an absolute p0 sufficiently large chosen below, and choose K=4e p² sqrt(A_*) (increase fixed coefficient if needed). Then ||A||_(2p)<=4p² sqrt A_*<=K/e. Hence true L² tail
||A 1_{|A|>K}||²₂ <= K² e^(-2p) <= C p⁴ A_* e^(-2p).
Relative to Q=d A_* this is <=C p⁴ exp(-2p+log(1/d))<=C p⁴ exp(-p−2), made <=eps0²/4 by a fixed sufficiently large p0. Same C. This uses actual source and projected prediction moments, not arbitrary conditional bound given b.

Clip A to [-K,K], then round to nearest deterministic grid of mesh <=eps0 sqrt(Q)/2 (include endpoints; fixed tie rule). Call finite-bin value Ahat, similarly Chat. Clipping error in true L² <=eps0 sqrt(Q)/2 and rounding uniform error <=eps0 sqrt(Q)/2; thus ||A−Ahat||₂<=eps0 sqrt(Q). Number of possible bins each <=C_(eps0) [1+K/sqrt(Q)] <=C (1+log(1/d))² d^-1/2. Center the quantized values in actual conditional b:
A'=Ahat−E[Ahat|b], C'=Chat−E[Chat|b].
Since A,C already conditional centered, ||A−A'||₂<=||A−Ahat||₂ by contraction of I−P_b, and likewise C. Also ||A'||₂,||C'||₂<=(1+eps0) sqrt Q, and for every p>=1 their true L^p <=2(||A||_p+eps0 sqrt Q)<=C p² sqrt A_* (clipping reduces absolute value, rounding error fixed, centering costs at most2). The comparison overlap error is

|E AC−E A'C'|<=||A−A'||₂||C||₂+||A'||₂||C−C'||₂
 <=(2eps0+eps0²)Q <=Q/16.                                (6)

(The last holds at eps0<=1/64.)

Let I_bins=I(Ahat;Chat|b). This is finite, bounded by log(number of bins), and is the same as I(A';C'|b) because subtracting deterministic b-dependent means is invertible at fixed b. It is no larger than I_sc by deterministic data processing. Apply (3)-(4) to A',C' with their just-verified norms to get

|E A'C'|/Q <= C sqrt(I_bins/d) (1+log(1/d))².

Their joint and conditional product reference again share actual one-variable marginals. If I_bins <=c' d/(1+log(1/d))⁴ with c' sufficiently small, this overlap <=Q/8. Add (6) to see |c0|<Q/4 and (5) holds. This proves the advertised finite source-specific threshold, even where continuous scalar mutual information is infinite. The bins are not independent samples or an alternative physical measure; they are deterministic functions of true scalar predictions. We used Q and actual predictions only in an analysis sufficient criterion, not as unknown whole-shell correction or implementable oracle. No claim the finite-bin info is currently small.

## 5. Connection to actual moving-cap loss and remaining collective gate

All preceding estimates are for current exact G, A, C under actual joint cap law. Equation (5) is a sufficient lower on their total complementary conditional innovations; it does **not** itself consume those innovations. In the v28 directive the verified anchored finite selected-spatial-coordinate block posterior inequality gives an actual one-sided loss lower in terms of J of that block with power m/a and A_h; left outgoing temporal sector has its own genuine loss. We do not replace whole J_L,J_R by one selected block variance or sum unverified independent initial gains. To convert (5) into relative total current loss at physical scale still requires a source-specific actual collective spatial/temporal endpoint estimate, with quantitative constants and changing conditional law. If a separate true conversion shows outward step loss>=lambda_j (J_L+J_R) at this current cap, then finite source-bin threshold implies loss>=lambda_j Q/2; adequate cumulative lambda_j >=2q log distance yields requested Q power. This is conditional on that missing true conversion. No fixed-R annealed mixing extrapolation, generic entropy tensorization, or pointwise attenuation imported.

The finite info target may be weaker than the true whole-central-block information profile from v27 because it concerns only two scalar fields and their coarse bins; cap information also depends on opposite-cap distance around 2T, not assumed small. We have NOT derived the required finite-bin conditional information estimate at physical growing R, nor uniform collective conversion, nor lateral ||m_R||² decay. Full outside-prism variance remains ||m_R||²+Q. Physical lengths a_lat R,a_lat T and matching L require those genuine new cutoff-compatible estimates. No global gap, independence, homogeneous spectrum in unsaturated history, unknown shell predictor as corrective operation, or Yang–Mills mass gap.

Sources: exact v28 directive/replay; v26 true all-order source moments and true inhomogeneous conditional bridge; v27 source entropy conversion; v28 accepted common-cap conditional innovation setup. Shared entropy-overlap mechanism counted once with independent sibling; this proof adds a relative Q-dependent interpolation and explicit finite scalar prediction-bin sufficient gate. Author: Uncle Ted.
