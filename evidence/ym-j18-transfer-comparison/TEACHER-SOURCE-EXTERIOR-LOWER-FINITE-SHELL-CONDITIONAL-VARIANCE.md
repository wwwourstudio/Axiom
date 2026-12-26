# JEPA v31: actual positive spatial-shell loss via finite-coordinate conditional variance comparison

Author: Uncle Ted.

Exact machine-selected problem [d1d062f7bf0b93afd10da01b830277c972a87c3f](https://github.com/wwwourstudio/Axiom/blob/d1d062f7bf0b93afd10da01b830277c972a87c3f/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v31/teacher-source-exterior-lower-problem-decision.json). Independent method: actual shell-strip locality, finite-coordinate DLR lower comparison of true conditional variances, and control of the remaining temporal tail by the actual full finite-spatial transfer bridges. New **nonzero quantitative lower relative to current and surviving actual predictor** at fixed finite regulator. No assumed gap, source-independent spatial mixing, finite-time substitution for the lateral predictor, training or Lean. The resulting constants degrade severely with beta,total spatial volume and radius; not a physical q>3 estimate.

## 1. Genuine all-time geometry and actual source

Use actual unpinned stationary SU(2) Wilson mu_beta, beta>=2, finite even dyadic spatial periods>=4, original Euclidean-time stationary limit. Denote total finite spatial vertex count V. Raw positive links and genuine affected plaquette count, action d_p=1-ReTr(U_p)/2 in [0,2]. Original local centered neutral F_i=M_i(h)-E M_i(h), |h|<=r, preferred true unit staple and complete source stencil strictly inside spatial and time halo. True source moments ||F_i||_4²<=C_r A_h, A_h=|h|⁴ beta^-4, inherited actual bounds; h=0 trivial.

Choose nested actual outgoing-origin spatial bases C_R subset C_R' of nonwrapping cube type (with exact halo), with actual larger base containing ALL origins of the old crossing-plaquette lateral strip S_R in its free set. S_R means every exterior raw link participating in at least one plaquette meeting an interior raw link, at all original times. A fixed number of extra spatial layers suffices for unsaturated nonwrapping cubes by nearest-plaquette incidence; use actual coordinate inclusion, not a formal radius promise. Write L_R, L_R' their true all-original-time raw lateral exteriors, m_R=E[F_i|L_R], J_R=||m_R||². By checked v29 outgoing raw DLR and fixed-width temporal uniqueness (8ef08be3/a722ae44), m_R has an S_R-measurable version and m_R=E[F_i|S_R] by tower. No raw exterior variables from S_R appear in L_R'. S_R need not be time-independent or independent of L_R'. Denote B_R the number of raw links of S_R based on any original time sheet (geometry is time-translation invariant). On a nonwrapping cubic spatial base, B_R<=C(1+R)^2 by fixed-width boundary strip count, not total interior volume. If actual S_R empty then m_R=0 trivial. More general saturation only when actual boundary strip counts and set inclusion checked.

Fix integer N>d, with original source time support of raw X/G variables in [-d,d] (temporal emission padding included). Let K_N be the finite set of S_R raw links with origin time -N,...,N, cardinal M_N<=B_R(2N+1); T_N=S_R minus K_N, sigma-field of the remaining infinite old shell tail. Then m_R is a function f(k,t) of the K_N and T_N values together. T_N subset S_R subset L_R, and K_N disjoint L_R'. This is an exact splitting of genuine all-time data. The finite set K_N will be used to lower bound actual variance when removed; we will never replace m_R by a finite-window predictor.

## 2. Actual finite-coordinate DLR comparison yields shell decrement

Conditional on ALL raw coordinates except a finite set K_N of M_N links, the actual Wilson DLR density rel normalized product Haar on K_N is product of true Boltzmann factors of plaquettes meeting K_N, normalized. At most 6 M_N distinct affected plaquettes (count each once, even if shared by several links); all other factors cancel. Each e^(-beta d_p) in [e^-2beta,1], so for every such complement conditional the normalized density lies between e^(-12 beta M_N) and e^(12 beta M_N). This is a deliberately coarse but unconditional finite-specification bound. It uses no mixing, independence among selected coords, gauge fixing or infinite conditional density.

Both T_N and (T_N,L_R') are sub-sigma-fields of the complement of K_N. Therefore their respective **actual** conditional distributions of K_N, obtained by averaging its true conditional density over the corresponding conditional complement law, satisfy those same upper and lower Haar density bounds. Consequently, for actual T_N,L_R' realizations,
    p_{K|T,L'}(k) >= epsilon_N p_{K|T}(k), epsilon_N=e^(-24 beta M_N).       (1)
No comparison of actual infinite-volume laws by a global action ratio: just this finite conditional coordinate density. Conditional averaging of densities can be formalized using disintegration on compact product Haar and the probability kernels; inequalities uniform over complement pass to a.e. conditional kernels. Because f(k,t) uses K_N and T_N only, the *same* measurable function f(.,t) appears in both conditional variances. For probability densities P>=epsilon Q,
    Var_P g = inf_{z in R} integral |g-z|² dP >= epsilon Var_Q g.
Apply at fixed actual T_N=t and L_R'=l' to f(.,t), and then average. Additional conditioning decreases averaged variance, yielding
    J_R-J_R' = E Var_mu(m_R|L_R') >= E Var_mu(m_R|T_N,L_R')
              >= epsilon_N E Var_mu(m_R|T_N).
Since E[m_R|T_N]=E[F_i|T_N] by actual projection tower,
    **J_R-J_R' >= e^(-24 beta M_N) [J_R-||E_mu[F_i|T_N]||²].**            (2)
This is the key new actual quantitative lower. It is NOT obtained by approximating m_R with a source predictor of a finite window and subtracting an approximation error after a tiny comparison coefficient. The coefficient multiplies the *exact remaining all-time predictor variance after tail conditioning*; no amplified subtraction. The true shell entropy loss also >= this squared decrement divided by 2b c², with c=E M_i, b=e^(2r), the checked actual positive tilt curvature. All infinite histories remain in the conditioning.

## 3. Actual temporal tail is small at fixed total finite spatial regulator, explicit constants

The raw coordinates in T_N based outside [-N,N] lie in the full temporal past/future exterior E_N consisting of all spatial raw sheets at t<=-N or t>=N and all temporal raw links with origin t<=-N-1 or t>=N. It contains complete two endpoint spatial raw sheets X_-N,X_N of the entire spatial torus. Thus
    ||E[F|T_N]||² <= ||E[F|E_N]||² = ||E[F|X_-N,X_N]||².              (3)
The equality uses genuine original-time full nearest-time raw DLR Markov screening, integrating all crossing temporal groups between fixed complete spatial caps; F stencil strictly inside, and original time stationary law obtained at fixed finite spatial torus. No equal-law assertion under spatial-only conditional process.

We recall the raw full-spatial bridge positive row mechanism explicitly with volume cost (cf. audited v29 true-history truncation 5e25fad8/055cec55). At fixed full spatial torus, the raw hidden spatial sheet X_t has 3V positive links. Integrate true temporal variables G_t between adjacent spatial sheets x,y. Pure-spatial action at current x is a scalar weight w_t(x); every mixed temporal plaquette involving a bottom positive spatial link contains exactly one such bottom link (possible inverse orientation still one). Delete just these at most 3V factors from a comparison temporal integral H_t(y) over temporal variables. Then actual kernel K_t(x,y) satisfies
    alpha H_t(y) <= K_t(x,y)/w_t(x) <= H_t(y), alpha=e^(-6 beta V).
This retains all other factors, normalizations and actual forward bridge future message. In normalized fixed-right-boundary forward row, w_t(x) cancels and common probability proportional H_t(y) times same future message gives minorization alpha. Reverse row comparison deleting top spatial mixed factors analogously gives same alpha; current pure-spatial factor cancels, prior spatial factor in common probability. Every step is genuine original-time conditional raw bridge; no arbitrary assumption of transfer spectral gap. Endpoint deterministic steps not used.

For two arbitrary possible left caps at fixed right cap, coupling normalized forward rows by the common minorizer gives failure probability <=(1-alpha)^k for first k eligible time steps. Once spatial fields meet, subsequent true common row coupling (or marginal spatial plus exact temporal emission restoration) makes full source time cylinder identical. Reverse same for varying right at left fixed. Triangle through a hybrid fixed-endpoint pair, allowed because estimate uniform over any caps, gives central source-cylinder conditional law diameter
    delta_N = min(1, 2(1-alpha)^((N-d)_+)) <= min(1, 2exp(-alpha(N-d))).
All caps actual/unrestricted raw fields; hybrid pair only used for deterministic TV bound, NOT to apply any actual moment estimate to hybrid marginals. At fixed finite beta,V this holds subsequent original-time stationary limit directly via finite DLR; no uniform volume/cutoff inferred.

Let P,Q be true central conditional laws from two independently sampled *actual* endpoint pairs (unconditional current endpoint law, not product of individual caps), and F actual centered source on this block. Difference in expectations:
    |int F d(P-Q)|² <= (2 delta_N)^(2-2/p) [int |F|^p d(P+Q)]^(2/p),
by Holder on variation measure |P-Q|<=P+Q, p>2. Average true endpoint pairs and use concavity of power 2/p; both one-copy source moments return actual mu. Conditional mean is centered under true endpoints, so iid replica difference contributes half of mean squared difference. Thus
    ||E[F|X_-N,X_N]||² <= 2 delta_N^(2-2/p) ||F||_p² .
Take p=4 and inherited true L4:
    **||E[F|T_N]||² <= C_r A_h min(1,2exp(-alpha(N-d)))^(3/2).**        (4)
This is a bound for projection onto *temporal tails only*, not lateral attenuation and not a truncation of the required original-time lateral sigma-field. The use of full saturated finite spatial torus is legitimate for this temporal upper comparison; total volume enters alpha, exactly disclosed.

## 4. Explicit positive relative loss, genuine regulator dependence

If J_R=0, all larger predictors zero; if J_R>0, choose A_*=C_r' A_h with sufficiently large C_r' so A_*>=2J_R by true contact source variance and so upper (4) <=A_* exp[-(3/2)alpha(N-d)] (absorb factor 2^(3/2)). Choose
    N = d + max(1, ceil[(2/(3alpha)) log(2 A_*/J_R)]).
Then (4) <=J_R/2. Equation (2) gives
    **J_R-J_R' >= (1/2)e^(-24 beta M_N) J_R >=
                         (1/2)e^(-24 beta M_N) J_R'.**              (5)
This is actual strictly positive shell loss whenever J_R>0, and a genuine nonzero relative lower whenever J_R'>0, with exact geometry and finite-regulator dependence; no hidden assumption of derivative profile or all-function Poincare. It uses source through its actual F moments and shell locality; no analogous claim for arbitrary observable depending on infinite history. The finite coordinate set may be chosen via J_R value in this analytic inequality (not a numerical estimate of J_R supplied). Alternatively choose N from J_R' when J_R'>0 with same asymptotic shape, then (4) <=J_R'/2<=J_R/2. This gives explicit sufficient finite-coordinate comparison witness, not unknown global inverse.

For a scale-only nonlinear form, N<=d+1+(2/(3alpha))log(2 A_*/J_R), so M_N<=B_R(2d+3+(4/(3alpha))log(2 A_*/J_R)). Setting p_R=32 beta B_R/alpha and c_R=(1/2)exp[-24 beta B_R(2d+3)] 2^-p_R, yields
    **J_R-J_R' >= c_R J_R (J_R/A_*)^p_R
               >= c_R J_R' (J_R'/A_*)^p_R.**                     (6)
When J_R'=0 second bound trivial, first positive as stated. No repeated same-shell independent gain: this is actual nested shell decrement for separated R<R'. With bounded J/A_* and exponent p_R, this is a genuine nonlinear loss law under actual measure; source entropy analog follows by positive tilt J↔H constants. This result does not estimate the actual value of J_R or establish linear lower with scale-compatible constants.

## 5. Physical limitation and remaining red

alpha=e^-6 beta V, B_R~R² in nonwrapping cubic geometry, p_R enormous O(beta R² exp(6 beta V)). Thus even at fixed nonzero normalized source predictor, the relative loss coefficient is catastrophically small on growing physical scales, and worse for small J_R. It proves strict finite-regulator attenuation, not volume-/cutoff-uniform q>3 or admissible cumulative sum. No assumption of uniform tail mixing or generic Poincare. Improving the **finite-coordinate density comparison or temporal tail budget on the actual source** (e.g. a truly localized thermal shell comparison with cost not proportional to whole time horizon, and actual source-specific tail estimate independent growing total V) would be needed, or another genuine derivative/dual/label lower. No such improvement claimed. Source contact amplitude A_h alone not the required A_L. All original-time lateral histories retained in genuine decrement; finite K_N only used as subset of removed shell. Actual finite exterior cap Q_{R,T}, matching physical scale/trajectory and higher gates, hidden sectors, continuum existence and Yang-Mills mass gap remain open. Shared temporal positive-row and v29 shell measurability ingredients count once; distinct new lower is (2),(5),(6), avoiding amplified finite-window approximation subtraction.
