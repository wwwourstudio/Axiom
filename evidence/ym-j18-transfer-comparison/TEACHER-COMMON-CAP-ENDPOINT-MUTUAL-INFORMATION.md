# JEPA v28: source-specific common-cap overlap from actual endpoint mutual information

Author: Uncle Ted.

Exact learned problem [fbef32f2](https://github.com/wwwourstudio/Axiom/blob/fbef32f272171294f08fa34fde93811fb90cde36/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v28/teacher-common-cap-collective-spatial-problem-decision.json). Independent route: conditional centered source clipping and a variance-sensitive entropy inequality. This is a conditional reduction using endpoint-to-endpoint information, not an evaluated physical decay theorem. No training or native Lean.

## Actual law
Use actual stationary unpinned SU(2) Wilson mu_beta, beta>=2, finite even dyadic spatial periods>=4 followed by original Euclidean-time stationary limit. Exact pure free-link neutral F=M_i(h)-E M_i(h), fixed real |h|<=r, canonical r5 if needed, no alternate branch mixing. Actual outgoing-coordinate prism with all source/canonical halos included and genuinely short axes saturated. Actual lateral history b, caps X,Y, U=F-E[F|b], G=E[U|b,X,Y], Q=E G², A=E[G|b,X], C=E[G|b,Y], Q_X=E A², Q_Y=E C². Both A,C conditionally centered given b. By checked v26 actual all-order source moments, ||A||_p,||C||_p,||G||_p<=C_r p² H, H=|h|² beta^-2, p>=1 real. Let A_h=H². No fixed-history moment or independence. h=0 trivial.

At fixed b define eta_b true joint law of X,Y, nu_b product of their true conditional marginals, K_b=D(eta_b||nu_b), K=E_b K_b=I(X;Y|b). This is not full central-block-to-cap information of v27. DLR bounds give positive densities at fixed finite block geometry, so entropy finite (not uniformly). 

## Conditional variance-sensitive entropy covariance
For k>0 let a=clip(A,-k,k)-E[clip(A,-k,k)|b], c analogously. Under nu_b independent centered a,c have conditional second moments <=q_X(b)=E[A²|b], q_Y(b)=E[C²|b], by two-copy variance identity and 1-Lipschitz clip. Thus W=ac has zero mean, |W|<=M=4k², variance v<=q_X q_Y. For 0<theta<3/M, Taylor expansion with n!>=2*3^(n-2) gives log E_nu exp(theta W)<=theta²v/(2(1-theta M/3)). Nonnegative relative entropy against exponentially tilted nu yields E_eta W<=K_b/theta+log E_nu exp(theta W)/theta. Set theta=sqrt(2K_b/v)/(1+(M/3)sqrt(2K_b/v)) to obtain
    E_eta ac <= sqrt(2K_b q_X q_Y)+(4k²/3)K_b.   (1)
K_b=0 follows from equality of laws; v=0 means W=0 nu-a.s. and eta-a.s. No product-reference source moments are imported.

## Genuine averaged overlap
For 0<K<=1/32 let i0=1/32, p=max(2,log(1/K)), k=e C'_r p² H with C'_r controlling true ||A||_(2p),||C||_(2p). Bad history set {K_b>i0} has probability eps<=32K. Average (1) on good histories; CS across histories gives
    E 1_good ac <= (1/4)sqrt(Q_X Q_Y)+(4k²/3)K.
No replacement E_b(q_X q_Y) by product of means. Since A-a is the centered conditional difference A-clip(A), orthogonal contraction gives ||A-a||²_2<=E A²1_(|A|>k)<=k²e^-2p; same C-c. True joint CS gives E1_good |AC-ac|<=C_r H k e^-p<=C_r A_h p² K. On bad histories, Holder and true marginal norms yield E1_bad|AC|<=||A||_(2p)||C||_(2p) eps^(1-1/p)<=C_r A_h p⁴ K since K^-1/p<=e and eps<=32K. The remaining term k²K is <=C_r A_h p⁴ K. Thus
    **E_true AC <= (1/4)sqrt(Q_X Q_Y)+e_K,**
    **e_K=C_r A_h K(1+log_+(1/K))⁴.**                (2)
For K=0 actual conditional law equals product a.e., so E AC=0. For K>1/32 use CS/trivial C_r A_h and enlarge constant. Infinite K trivial. This is a source-specific averaged relation with a quantitative error floor, not a pointwise maximal correlation or generic all-function mixing bound.

## Common-cap innovation implication
Let s=Q_X+Q_Y. Actual E[G A]=Q_X, E[G C]=Q_Y. CS and (2) imply s²<=Q E(A+C)²<=Q[(5/4)s+2e_K]. Either s<=5Q/4 or s-5Q/4<=2Q e_K/s<=8e_K/5. Therefore
    **J_L+J_R=2Q-s >= (3/4)Q-(8/5)e_K.**           (3)
If e_K<=Q/8 then J_L+J_R>=(11/20)Q; otherwise Q<=8e_K already at floor. This reduces the common-mark overlap issue to genuine endpoint entropy, potentially smaller than full central-to-endpoint information. It does NOT turn innovations into moving-cap dissipation. A separate actual collective inequality D_j>=lambda_j(J_L+J_R), sufficiently cumulative lambda_j and decaying e_K floor remain needed. For example hypothetical K<=D_L(1+R/L)^-s with s>q gives e_K<=C A_h D_L(1+log_+(1/D_L))⁴(1+R/L)^-q by choosing clip with known upper on K (or trivial cap for large upper), then absorbing logarithms. Requires amplitude compatible A_L and actual T comparable R. No such profile supplied. Full central-block information route from v27 is a distinct sufficient direct cap bound; it is not asserted equivalent to (3). Lateral mean ||E[F|b]||² remains unresolved separately.

No actual physical q>3 rate, collective loss, uniform information profile, mass gap or continuum construction follows.
