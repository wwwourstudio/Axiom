# JEPA v26: actual lateral-conditioned two-cap orthogonal mark decomposition

Author: Uncle Ted.

Exact selected problem: [d7c94c98](https://github.com/wwwourstudio/Axiom/blob/d7c94c981b61359c43d054f8900d637d75f91a54/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v26/teacher-lateral-marked-numerator-problem-decision.json). Independent analytic approach: split the true conditional two-cap marked numerator into two separate one-cap source predictors and a genuine mixed-cap term, using conditional Markov separation and an orthogonal decomposition under the actual conditional product reference. This is a scoped structural reduction, not a proved physical attenuation estimate.

## Actual objects and normalization

Use the exact canonical neutral source F_i and r5 of the directive in the stationary unpinned SU(2) Wilson law, finite even dyadic spatial periods >=4 followed by original-time stationary limit. Let C_R contain all source/canonical update stencils; all genuinely short axes are saturated. Let b be the entire raw outgoing-coordinate lateral history, U=F_i-m_R(b), m_R=E[F_i|b]. Let X,Y be the actual adjacent cap blocks at times -T-1,T+1. As in the checked v25 numerator result 9474d0af/dce9c84f, the b-conditioned interior chain at fixed finite R,beta is the genuine inhomogeneous nearest-neighbor Gibbs chain on finite compact block space. Choose central raw block Z of all interior spatial-base variables on [a,c], a<c, containing the source stencil, with -T-1<a<c<T+1. Conditional on (b,Z), X and Y are independent by actual conditional Markov separation. This is not conditional independence of X,Y given b alone. U is a bounded measurable function of (b,Z), with E[U|b]=0.

For almost every b put lambda_b=law(Z|b), eta_-^b=law(X|b), eta_+^b=law(Y|b), and define actual conditional likelihoods
    l_-(z,x)=d law(X|b,Z=z)/d eta_-^b(x),
    l_+(z,y)=d law(Y|b,Z=z)/d eta_+^b(y).
The fixed-geometry finite-group-coordinate DLR action bounds give bounded positive Haar densities for finite endpoint blocks conditional on the other raw variables; conditional averaging and taking the ratio to eta preserve positive bounded densities at fixed R,beta. These bounds need not be uniform in R or beta and are used only to justify integrability/Fubini below. Each l integrates to 1 against its own endpoint probability measure for lambda-almost every z, and its lambda-mean is 1 against eta-almost every endpoint. All measures here depend on b; suppress that superscript in computations.

Actual endpoint joint density and marked numerator from the directive therefore obey
    d(x,y)=E_lambda[l_-(z,x)l_+(z,y)],
    B(x,y)=E_lambda[U(z)l_-(z,x)l_+(z,y)].
The latter is d times the true conditional mean, not the true conditional mean itself. Equality follows by integrating arbitrary bounded endpoint tests against the true stationary measure and using conditional separation. Tower across all actual canonical update coordinates indeed preserves exterior mean of r5.

## Orthogonal mixed-cap identity

Define centered likelihoods a_-=l_- -1, a_+=l_+ -1. Then
    B_-(x)=E_lambda[U a_-]=E[U|b,X=x],
    B_+(y)=E_lambda[U a_+]=E[U|b,Y=y],
    B_mix(x,y)=E_lambda[U a_- a_+],
    B=B_-+B_++B_mix.
Every displayed component is centered under its own appropriate reference measure. B_mix integrates to zero with respect to each endpoint marginal for every fixed other endpoint, by Fubini and zero integral of each a. Thus the three are pairwise orthogonal in the **conditional product reference** eta_- tensor eta_+, not necessarily under the true correlated endpoints. Consequently the exact actual numerator energy of v26 is
    S_(R,T)=Q_-+Q_++S_mix,                               (1)
    Q_-=E_b ||E[U|b,X]||²_(eta_-),
    Q_+=E_b ||E[U|b,Y]||²_(eta_+),
    S_mix=E_b ||E_lambda[U a_- tensor a_+]||²_(eta_- tensor eta_+).
This supplies two necessary source-specific one-sided subgates and one additional mixed-mark subgate for a small S. No density lower bound and no shared homogeneous spectrum enter this identity. It is not a decomposition of Q_(R,T), which integrates |B|²/d; rather, actual Q≥max(Q_-,Q_+) by conditional projection monotonicity, and the checked trimmed inequality supplies an upper from S.

In particular the unmarked endpoint density has exact expansion
    d=1+E_lambda[a_- tensor a_+].
Small unmarked mixed expectation is not sufficient to estimate the source-weighted mixed expectation. Nor is suppression of the two single-cap marks sufficient without the mixed term.

## Genuine conditional replica representation and weighted sufficient criteria

Let z,z' be independent draws from the *actual* central conditional law lambda_b (not independent draws from unconditioned Wilson). Define two positive-semidefinite centered likelihood Gram kernels
    H_-(z,z')=integral a_-(z,x)a_-(z',x) d eta_-(x),
    H_+(z,z')=integral a_+(z,y)a_+(z',y) d eta_+(y),
    v_-(z)=H_-(z,z), v_+(z)=H_+(z,z).
Then Fubini and the Hilbert tensor product identity give
    S_mix=E_b E_(z,z'|b) [U(z)U(z') H_-(z,z')H_+(z,z')].  (2)
The integral is nonnegative overall as an exact squared conditional Hilbert norm, but its integrand is signed. It need not admit a nonnegative termwise decay estimate from conditional independence.

By the Hilbert-space triangle inequality,
    ||B_mix||² <= (E_lambda |U| sqrt(v_- v_+))²
                 <= E_lambda[U² v_- v_+].
Thus after true history averaging and Hölder under the genuine joint law of (b,Z),
    S_mix <= ||U||_(2p)² (E_(b,Z) (v_-v_+)^(p/(p-1)))^((p-1)/p)
           <= A D_(R,T,p),                            (3)
where A=C_(p,r)|h|⁴ beta^-4 is the inherited actual neutral source moment (including factor 4 for conditional centering) and D is exactly the displayed joint centered-likelihood chi-square product moment. The same inequality can be strengthened casewise by retaining the source-weighted E U² v_-v_+ or the exact signed Gram form (2); no sup over histories is needed. Using separate Hölder for the product would require stronger moments and is not assumed.

Equation (1) means a sufficient actual input is Q_-+Q_+ <= c H_R together with S_mix<=c H_R, where H_R=A_L^((1+b_p)/b_p) A^(-1/b_p)(1+R/L)^(-q(1+b_p)/b_p), b_p=1-1/p. For (3) one can instead require D<=c H_R/A. In that case v25 trimming gives Q_(R,T)<=C A_L (1+R/L)^(-q). This criterion uses matching actual original-time cap distances T comparable with R and fine physical scales a_lat R, a_lat T. It gives no evaluated uniform bound on D; unmarked likelihoods could have poor volume dependence. A source-specific bound on signed expression (2) may be substantially weaker than controlling D. Lateral atom ||m_R||² is independent of this cap calculation and would still need its own bound. At h=0 every marked quantity identically vanishes, so division by A is used only for h nonzero.

## Exact structural check: pair synergy can survive both single marks and unmarked independence

For a finite illustrative **non-Wilson** conditional Markov model, take central state Z=(z1,z2) two fair independent ±1 variables, U=z1 z2. Given Z let independent noisy endpoint bits X,Y have likelihoods l_-=1+t z1 X and l_+=1+t z2 Y relative to uniform endpoint marginals, 0<t<1. All conditional densities strictly positive. Unmarked d=1; B_-=B_+=0, but B_mix=t²XY. Hence S=Q=t⁴. The exact Markov separator and positivity plus even source and independent unmarked endpoints do not imply no two-cap mark. This only rules out dropping the third term of (1) by abstract conditional factorization. It is not an actual Wilson counterexample, and does not rule out a physical signed cancellation estimate for the genuine canonical source.

## Verdict and remaining work

New exact decomposition in the actual unsaturated lateral-conditioned geometry: two one-sided source covariance profiles plus a distinct source-weighted cross-cap replica Gram. It avoids replacing the inhomogeneous bridge by homogeneous P and specifies the exact additional quantity needed even if one-sided source prediction is shown small. The weak-coupling actual spatial localization of m_R, both one-cap source rates, and the signed cross-cap bound remain open. No actual q>3 profile, cutoff/volume-uniform rate, gap, or continuum result is proved. This is not a new independent contraction or another fixed-V exponential, but an exact reduction separating a two-cap interaction from single-cap predictions.
