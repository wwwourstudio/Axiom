# JEPA v26: actual neutral-source logarithmic endpoint trimming from stationary exponential plaque tails

Author: Uncle Ted.

Provenance: exact frozen learned problem-only directive [d7c94c981b61359c43d054f8900d637d75f91a54](https://github.com/wwwourstudio/Axiom/blob/d7c94c981b61359c43d054f8900d637d75f91a54/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v26/teacher-lateral-marked-numerator-problem-decision.json). Independent choice: exploit uniform *all-order quantitative* actual source moment growth and improve the genuine cap endpoint numerator-to-energy conversion to its square-root endpoint with explicit logarithmic loss. Uses actual stationary free-link tail proof [f63aa05](https://github.com/wwwourstudio/Axiom/blob/f63aa05/evidence/ym-j18-transfer-comparison/TEACHER-MOMENT-FIELD-NOLOG-CHESSBOARD-NEUTRAL-SOURCE.md), local source expansion [c6185c82](https://github.com/wwwourstudio/Axiom/blob/c6185c82/evidence/ym-j18-transfer-comparison/TEACHER-LOCAL-CORRECTOR-ONE-REFRESH-VARIANCE.md), v25 denominator trim [TEACHER-NEUTRAL-OUTSIDE-CUBE-TRIMMED-TRANSFER-NUMERATOR.md](./TEACHER-NEUTRAL-OUTSIDE-CUBE-TRIMMED-TRANSFER-NUMERATOR.md) and accepted v25 thermal Dirichlet obstruction [f2f01f1e71e07a5fee5d2771772245d95e98941f](https://github.com/wwwourstudio/Axiom/blob/f2f01f1e71e07a5fee5d2771772245d95e98941f/evidence/ym-j18-transfer-comparison/AUDIT-TEACHER-NEUTRAL-OUTSIDE-CUBE-THERMAL-DIRICHLET-FLUX.md). Analytic only, no native Lean, training, or physical simulation.

**Result:** for the actual conditional marked numerator S in v26, and actual cap energy Q, obtain a common cutoff/volume bound
```
A = |h|^4 beta^-4,
Q <= C_r min(A, sqrt(A S) [1+log(A/S)]²)       (0<S<=A),
Q <= C_r A                                  (S>A),
Q=0                                         (S=0).
```
The square-root endpoint with explicit log loss replaces selecting a fixed finite p in v25 and losing an unspecified power. Also retain a finer two-scale liquid/large-disagreement trimming estimate below and a global bounded-source square-root cap with beta² loss. These are genuine actual-moment **conversion** estimates, valid averaged over the true lateral history for unsaturated geometry without physical rate assumptions. They do not bound S or the surviving lateral predictor themselves. An actual source numerator profile with s>2q would be enough (with explicitly checked amplitude logs), and the conversion can now take a common endpoint power for varying distance without choosing new moment constants. This is not a solved physical decay gate and does not improve the fixed-R Dirichlet response bound.

## 1. All-p growth, not separate unspecified moment constants

Use precisely actual unpinned stationary SU(2) Wilson raw mu_beta, beta>=2, finite dyadic nondegenerate spatial periods>=4 followed by original-time stationary limit, actual pure free source with six unit oriented staple targets a_j, a_0 preferred. M_i(h)=E_i exp(h A_i) E_i exp(-h A_i), A_i=q_i dot a_0, F_i=M_i−E_mu M_i, real |h|<=r, h=0 trivial. Keep canonical r5; all updated sites inside the actual chosen prism with halo so the true exterior projection agrees with F_i by tower.

D=sum_j(1−a_0 dot a_j) is exterior measurable and nonnegative. For every actual raw configuration, triangle on S^3 gives 1−a_0 dot a_j <= 2(d_p0+d_pj), hence D<=24 max of the six incident raw defects. The accepted stationary true plaquette tail is P(d_p>=u)<=min(1,C_* exp(−beta u/8)). Union bound (not independence) yields
```
P(beta D>t) <= min(1,C_0 e^(−t/192)),  C_0=6C_* .
```
This is on the true unconditional stationary law; no fixed lateral-history or cap-boundary claim.

Let H=sum a_j, kappa=beta |H|, Q_i=Var_i(A_i). On D<=1, |H|>=a_0 dot H=6−D>=5 and vMF angular decomposition from checked v15 gives Q_i<=C(beta^-2+D/beta), absolute constant. On D>1 use the exact elementary Q_i<=1. True conditional independent copies of A_i give M_i=E_i cosh(h(A_i−A_i')), and for |A_i−A_i'|<=2, 0<=cosh(hz)−1<=C_r h² z². Therefore
```
0<=M_i−1<=C_r h² Q_i
beta²(M_i−1)/h² <= C_r (1+beta D)²    everywhere;
beta²(M_i−1)/h² <= C_r (1+beta D)      on D<=1;
beta²(M_i−1)/h² <= C_r beta²           everywhere.
```
First bound on D>1 uses beta² <= (beta D)², so there is no hidden unpinned average applied under conditioning. On D<=1 use linear bound.

For X=beta D, the preceding actual exponential tail implies E exp(X/384)<=1+C_0 (integration by parts). For all real p>=1 use t^p exp(−t/384) <= (384 p/e)^p and the exponential moment to get ||X||_p<=C p. Consequently, on the true law
```
||F_i||_p <= 2 ||M_i−1||_p <= C_r p² |h|² beta^-2        (all real p>=1),
||F_i||_infty <= C_r h².
```
The constant C_r here is independent of p, beta, spatial volume, chosen source and geometries satisfying the original assumptions. This explicit polynomial moment growth strengthens the separately fixed-order bound. It follows by actual exponential defect tail, not by postulating a sub-Gaussian mark. A quadratic in (1+beta D) yields sub-Weibull square-root tails rather than a claimed global exponential tail of the normalized source.

## 2. Genuine cap numerator logarithmic endpoint

Use actual spatial base C_R and lateral history B=L_R as in v26, completely saturated allowed (then B trivial). Let m=E[F_i|B], U=F_i−m, G=E[U|B,x,y] where x,y are the actual adjacent cap blocks at -T-1 and T+1. Positive finite conditional endpoint densities supplied by genuine finite DLR and conditioning give eta_B, actual single marginals eta_B^-,eta_B^+, d=d eta_B/d(eta_B^-⊗eta_B^+) and marked Bcap=d G. Write
```
Q = E_mu |G|²,
S = E_B int |Bcap|² d eta_B^- d eta_B^+,
Q = E_B int |Bcap|²/d d eta_B^- d eta_B^+ .
```
No fixed-history Hilbert norm is treated as homogeneous, and product reference is not the true endpoint law.

For 0<eps<=1 set E={d<eps}, actual endpoint probability P_mu(E)<=eps by integration of d against actual conditional product marginals and averaging over B. On complement cap energy <=S/eps. On E, contraction of true conditional expectations and triangle give ||G||_{2p}<=2||F_i||_{2p}<=C_r p² |h|² beta^-2 for every real p>=1. For p>=2, Hölder yields
```
E_mu |G|² 1_E <= C_r A p^4 eps^(1−1/p).
```
Choose p=max(2,log(1/eps)) (natural log); then eps^(-1/p)<=e and p^4<=C [1+log(1/eps)]^4. Thus exact actual trimming now gives, with A=|h|^4 beta^-4,
```
Q <= S/eps + C_r A eps [1+log(1/eps)]^4,qquad Q<=C_r A.
```
This averaged estimate does not assume high source moments uniformly for fixed lateral histories. All moment contractions occur under the true unconditioned stationary law.

If 0<S<=A set u=S/A, t=log(1/u)>=0, eps=sqrt(u)/(1+t)^2 in (0,1]. Then S/eps=sqrt(AS)(1+t)^2, log(1/eps)=t/2+2log(1+t)<=5t/2, so the second term is also <=C_r sqrt(AS)(1+t)^2. Use trivial cap or eps→0 if S>A or S=0 respectively. If S=+infinity only trivial cap claimed. This proves displayed result, no hidden worst-case endpoint density constant.

Additionally G bounded by C_r h², so bad-event Q<=C_r h^4 eps=C_r A beta^4 eps. Choosing eps=min(1,sqrt(S/(A beta^4))) gives Q<=C_r beta² sqrt(AS) when S<=A, also combine with Q<=C_r A. Thus one may take the smaller of beta² and logarithm-squared in the square-root conversion, explicit cutoff cost.

## 3. Finer true two-scale bad-event estimate

Here no tail of G after conditioning is presumed. For any actual random weight 0<=W<=1 with E W<=eps, the linear bound on D<=1 implies
```
E[(M_i−1)^2 W 1_(D<=1)] <= C_r A eps [1+log(1/eps)]².
```
Indeed ||1+X||_{2p}<=C p for X=beta D, take Hölder with p=max(2,log(1/eps)), E W^(p/(p−1))<=eps. Squared linear moment costs p², not p^4. On D>1 use bounded source and P(D>1)<=C_0 e^(−beta/192):
```
E[(M_i−1)^2 W 1_(D>1)] <= C_r A beta^4 min(eps,C_0 e^(−beta/192)).
```
Centering contributes at most C_r A eps because E(M_i−1)<=C_r |h²|beta^-2. Thus the same total upper (alter constants) applies to E F_i² W.

For W=1_E (E={d<eps} cap and lateral measurable), conditional Jensen gives E G² W<=E U² W. Bound U²<=2F_i²+2m². For second term use true lateral W'=E[W|B] with 0<=W'<=1 and EW'<=eps; E m² W=E m² W'<=E F_i² W' by true conditional Jensen. Applying the *same unpinned weighted source* bound to W and W' therefore gives
```
Q <= S/eps + C_r A {eps[1+log(1/eps)]²
                      + beta^4 min(eps,C_0 e^(−beta/192))}.
```
Valid in addition to Sec 2 at every eps, over the actual conditioned history. In particular for 0<S<=A choose eps=sqrt(S/A)/(1+log(A/S)) to obtain
```
Q <= C_r sqrt(A S)[1+log(A/S)]
     + C_r A beta^4 min(sqrt(S/A)/(1+log(A/S)), C_0 e^(−beta/192)).
```
This can sharpen log loss where the actual rare-event term is small (for instance beta sufficiently large and log(A/S) sufficiently below beta/96 up to log-beta factors), but no distance-independent remainder may be summed over arbitrarily large R. Taking the proven minimum with Sec 2 preserves vanishing as S→0 at every beta. No large-field event discarded or assigned zero mass.

## 4. Explicit physical exponent/cutoff conversion only

Let tau=1+R/L>=1, T comparable to R. Suppose, not proved here, actual geometric marked numerator S_{R,T}<=B_L tau^-s for s>2q>6, with actual cutoff/volume budget B_L. For convenience cap formula at S≤A can be applied using the upper bound x=B_L tau^-s by choosing eps from x/A (rather than requiring any monotonicity of sqrt(S)[1+log(A/S)]²). If x>A use Q<=C_r A≤C_r sqrt(A B_L) tau^-s/2. If x≤A then Q<=C_r sqrt(A B_L) tau^-s/2 [1+log(A/x)]². Since log(A/x)=log(A/B_L)+s log tau, it follows for B_L>0
```
Q <= C_{r,s,q} sqrt(A B_L) [1+log_+(A/B_L)]² tau^-q
```
because tau^{-(s/2−q)} (1+s log tau)^2 bounded for s>2q. A zero B_L is trivial by S=0. The endpoint case s=2q retains logs unless explicit extra log decay or beta² cutoff cost accepted. Alternatively with the pointwise bounded-source formula Q<=C_r beta² sqrt(A B_L) tau^-q for s>=2q if this actual cost allowed. In contrast to v25 using any fixed finite p, explicit all-p dependence gives direct quantitative amplitude factors and near-endpoint logarithmic profile at common exponent rather than different power losses. No assertion this cost automatically meets A_L; exactly require sqrt(A B_L)[1+log_+(A/B_L)]² compatible with A_L (or beta² sqrt(A B_L) under alternate bound).

The actual outside J still equals ||m_R||²+Q. In completely saturated spatial geometry m=0 and S is the earlier exact source sum-energy transfer norm; in unsaturated geometry this is only the actual conditional inhomogeneous marked numerator. No homogeneous spectrum substituted. Actual numerator locality and actual lateral prediction, including probabilistic coherent boundary influence exposed by v25, both remain unproved. No claim physical far-field q>3 upper, global gap, continuum or mass gap. The finite-cube pointwise thermal Dirichlet response is not contradicted and is not counted again.
