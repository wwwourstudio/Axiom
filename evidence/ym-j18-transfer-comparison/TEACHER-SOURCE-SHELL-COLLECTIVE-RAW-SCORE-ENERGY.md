# JEPA v30: actual all-time spatial shell entropy loss through collective raw score components

Author: Uncle Ted.

Exact saved machine-selected problem [7b38786d19138ec6e8086c69ec9e203dfb9064fc](https://github.com/wwwourstudio/Axiom/blob/7b38786d19138ec6e8086c69ec9e203dfb9064fc/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v30/teacher-source-shell-entropy-problem-decision.json). Independent method: conditional raw Gibbs product coloring of the genuinely removed spatial shell (all original times), exact one-link quaternion score integration-by-parts and collective first/second-order score projection comparisons. Inherit actual positive source tilt and immediate crossing history [8ef08be3]/audit a722ae44, actual source moments and local stationary Wilson DLR. No arbitrary exterior mixing, finite-window substitute, prescribed technique, training or Lean.

**Scoped result.** Actual source-only shell entropy loss controls an explicit sum of collective first- and second-order mean-derivative components on conditionally independent raw shell link color classes, with only a fixed coloring factor (no shell-size or temporal-horizon factor), and natural thermal inverse beta and inverse beta² normalization. Exact normalized score Gram, actual local derivative via conditional source covariance, and source-scale upper for these derivatives all hold under genuine raw stationary Wilson law. This is a genuine sufficient remaining source-specific averaged score-energy gate, not a proved lower proportional to current entropy. Mean derivatives can cancel; no spatial physical rate follows without a new collective source observability estimate.

## 1. Exact target, geometry and genuinely removed raw variables

Work under actual stationary unpinned SU(2) Wilson mu=mu_beta (beta>=2) on fixed finite even dyadic spatial periods>=4, original Euclidean-time stationary limit. All-time raw links form a countable product of compact groups; use actual finite DLR specifications directly in this limit. Use outgoing-origin nested spatial bases C_R subset C_R', with full original source stencil and halo strictly in C_R. L_R and L_R' are their all-original-time raw lateral exterior sigma-fields, L_R' subset L_R. Removed raw variables are exactly
    D = {positive raw link e: origin in C_R' \ C_R, all original times}.
One may restrict to any subset of D. No finite-time truncation. The same argument holds for actual nested incident-link free sets when D is their actual new-minus-old coordinate set; do not equate geometries. Coincident or saturated axes must use true existing raw plaquette/link count, not repeated copies. For periods>=4 every positive link is in six ordinary Wilson plaquettes (count at most six affected factors).

Use source M=M_i(h)=E_i exp(hA_i) E_i exp(-hA_i), |h|<=r, A_i=q_i dot a0 in [-1,1], preferred actual unit staple, c=E_mu M. As checked v29, w=M/c positive actual local law tilt, a:=exp(-2r)<=w<=b:=exp(2r); let f=w_R=E_mu[w|L_R], f'=w_R'=E_mu[f|L_R']. Then m_R=c(f-1), H_R=E_mu phi(f)=KL(mu^h_L_R||mu_L_R), phi(t)=t log t-t+1. Exact loss relations
    J_R-J_R' = c² E Var_mu(f|L_R'),   J_R=||m_R||²,
    H_R-H_R' >= (1/(2b)) E Var_mu(f|L_R').                         (1)
These are actual squared-norm/entropy decrements under the same true measure. All source stencil links are inside C_R, so w does not explicitly depend on any e in D. h=0 trivial. Inherited fixed-p true norms ||w-1||_p<=C_{p,r}|h|² beta^-2 and contraction for f-1; c>=1, c<=e^(2r).

Color graph of raw links in D with adjacency when sharing a Wilson plaquette. Its degree is at most 6*3=18, so countably many vertices can be greedily colored with at most K=19 colors (sequential enumeration, choose unused among previously colored neighbors). For each color B let C_B be sigma-field of ALL raw links other than B, including actual hidden interior and other removed classes. Since B subset D, L_R' subset C_B. Hence
    E Var(f|L_R') >= E Var(f|C_B).                                (2)
This is deliberate extra conditioning (lowers variance), not replacing original exterior marginal by a different law or asserting exterior sites independent. Given C_B, selected raw links have exact product of true one-link DLR vMF laws: no plaquette contains two selected links, so for finite subset B0, DLR conditional on all other links has product density with parameters depending only on C_B. Tower to C_B yields the same finite-dimensional product law, including when B is countably infinite. This proves conditional product for each finite coordinate family, hence the countable product disintegration, with arbitrary correlations outside the chosen class retained.

## 2. Exact local SU(2) scores and their thermal moment normalization

Represent a unit SU(2) raw link by quaternion q on S³. Given full other raw links, its conditional density relative normalized Haar is exp(ell(q))/Z, ell(q)=beta H dot q with H the actual sum of up to six unit staples in its frame, ||H||<=6. Inverses/reversed orientation absorbed into same quaternion linear staple. For e in B, H_e depends only on C_B. Let D_j (j=1,2,3) be left-invariant Haar derivative in unit imaginary quaternion basis, D_jq=I_j q, D_j²q=-q, and symmetrized D_jD_k q=-delta_jk q by quaternion anticommutator. This fixes generator normalization (not half-unit Lie generator). Define signed score
    S_j=-D_j ell,  T_j=S_j²-D_j S_j.
At fixed C_B reference vMF probability, Haar integration by parts gives
    E S_j=0,  E[g S_j]=E D_j g,
    E T_j=0,  E[g T_j]=E D_j² g.                              (3)
For T, apply first identity to D_j g or gS_j and product rule. By symmetry of score Gram and anticommutator,
    E[S_j S_k] = -E[D_j D_k ell] = delta_jk lambda,
    lambda=beta E[H dot q],  0<=lambda<=6beta.                 (4)
Here nonsymmetrized derivative order sign can be interchanged in expectation because Haar identity gives symmetric Gram; symmetrize before using anticommutator. When lambda=0 all S_j vanish in conditional L2, so their corresponding derivative expectation in (3) is zero. Unlike a worst score supremum O(beta), this actual score variance is O(beta). Also D_j S_j=beta H dot q, |D_j S_j|<=6beta. Apply identity to S_j^(2p-1), p integer>=1:
    E S_j^(2p)=(2p-1) E[S_j^(2p-2) D_j S_j]
      <= (2p-1)6beta E S_j^(2p-2).
Thus E S_j^4<=108 beta² and E |S_j|^(2p)<= (6beta)^p (2p-1)!! (for any fixed integer p). Since T_j²<=2S_j^4+2(D_jS_j)²,
    E T_j²<=288 beta².                                        (5)
Uniform over actual or pinned H, no lower assumed. This uses the real vMF law given all other raw links, not a collapsed multi-link law or flat Gaussian approximation.

## 3. True collective shell loss with no count/temporal factor

For any f as above, conditional on C_B, each collection of centered score functions S_(e,j) in (3) depends only on selected e and H_e; different selected links are independent under the exact conditional product, so their centered coordinate subspaces are orthogonal. Once differentiability is justified in section 4, Bessel in L² of actual product measure gives
    Var(f|C_B) >= sum_(e in B) sum_(j=1..3,lambda_e>0)
                  |E[D_(e,j) f|C_B]|²/lambda_e
      >= (1/(6beta)) sum_(e in B) sum_j |E[D_(e,j) f|C_B]|².     (6)
In first term project on conditional normalized scores S_ej/sqrt(lambda_e), using (4), (3) and zero means. If lambda_e=0 use zero contribution; derivative mean zero. For countably infinite B apply finite Bessel subsets with fixed conditioning C_B, then monotone convergence; no changing conditional reference as subsets grow.

A joint first/second-order bound captures more than (6), including cases where first-order averages vanish. For each e consider six centered conditional tests
    S_(e,j)/sqrt(beta), T_(e,j)/beta, j=1,2,3.
Their within-e Gram may be singular/correlated; by (4)-(5) its trace <=3*6+3*288=882, hence its operator norm <=882. In particular for any centered conditional L² g in the e-coordinate subspace,
    sum of absolute squared inner products with these six tests <=882 ||g||²
by finite frame operator bound (largest nonzero eigenvalue same as Gram). Project f onto the subspace of mean-zero functions of e conditional C_B; different such subspaces orthogonal. Apply this inequality to these projections then sum:
    Var(f|C_B) >= (1/882) sum_(e in B) sum_j
          [ beta^-1 |E[D_(e,j)f|C_B]|²
           +beta^-2 |E[D_(e,j)²f|C_B]|² ].                      (7)
No assertion of orthogonality between T and S at one e. First/second tests are evaluated from actual derivatives; not an unjustified tensorization of single-link variance of arbitrary f (Efron-Stein upper direction). Countable sum by finite sums and monotone convergence under the same conditioning as above.

Define explicit genuine removed-shell component energy
    G_(R,R') = sum_(colors B) sum_(e in B) sum_j
       [beta^-1 ||E_mu[D_(e,j)f|C_B]||²_2
        +beta^-2 ||E_mu[D_(e,j)²f|C_B]||²_2].
Combine (1),(2),(7) over the at most 19 classes by *averaging* the individual lower bounds:
    **J_R-J_R' >= c² G_(R,R')/(19*882),**
    **H_R-H_R' >= G_(R,R')/(2 b *19*882).**                      (8)
A sharper first-order-only version uses 6 instead of 882, with obvious first-order G. There is no factor of number of links or time horizon: orthogonality within colors was actually proved by conditioning on all other raw links. Color averaging only fixed constant. In particular the infinite-time summed nonnegative G is finite, bounded above by 19*882 E Var(f|L_R')<=19*882||f-1||²<=C_r |h|⁴ beta^-4. This finiteness is a true aggregate result at original-time stationary law, not an all-time source derivative correlation bound. It concerns *conditional averages* of derivatives (not their full L² energies), distinct from an arbitrary local Dirichlet sum. No implication that these projected components dominate actual removed-shell variance; higher-order interactions/cancellations remain.

## 4. Genuine differentiability of the all-time exterior predictor and source-specific score meaning

For any e in L_R outside full source stencil (in particular e in D), write B_e=L_R without coordinate e, and U for all raw hidden links in C_R over all times. Conditional on B_e, let xi(dU) be actual U marginal. True one-link DLR conditional on U and B_e gives p(q|U,B_e)=exp(ell(q,U))/Z(U), positive and smooth, with H(U,B_e) norm<=6. Here normalization Z(U) independent of q. Thus by Bayes an almost-everywhere version of f as function of q, at fixed B_e, is exactly
    f(q,B_e)= [integral w(U,B_e) p(q|U,B_e) xi(dU)]
                         /[integral p(q|U,B_e) xi(dU)] .            (9)
This conditions on possibly all-original-time raw exterior, but no need to differentiate an infinite action or take a formal derivative of unknown fixed-volume free energy. Regular conditionals exist; the density p(q|U,B_e) is bounded above/below for fixed beta by true one-link finite action oscillation. All fixed-degree derivatives bounded for fixed beta. Since w bounded and independent of q, dominated differentiation of the finite conditional integrals gives a smooth version of f on each such raw link fiber, measurable in B_e and equality mu-a.e. Countable links permit simultaneous a.e. choices. With S=-D ell, T=S²-DS as section 2, write conditional average given L_R simply E_R. Quotient differentiation gives exact identities
    D f = - E_R[(w-f) S] ,
    D² f = E_R[(w-f) T] + 2 (D f) E_R[S].                         (10)
For sign: derivative p = -S p, second p=T p. Since D(N-fZ)=0, f''=E_R[(w-f)T]-2f' Z'/Z and Z'/Z=-E_R S. Thus (10) is actual source covariance with the local raw score and curvature. If w had explicit e dependence, extra terms would appear; not here. Fiber smoothness suffices for (3) conditional also on C_B and other selected links by Fubini and actual product vMF; derivative means in (6)-(7) integrate across other selected variables. The actual immediate crossing-plaquette shell reduction of v29 implies derivatives vanish for e outside that true crossing history (f independent of that e). We can restrict D to relevant crossing strip when available; repeated all-time shell-strip histories need not themselves be nested.

Moreover (10) and real source moments supply correct thermal scale. First identity conditional contraction and Holder:
    ||D f||_2 <= ||w-f||_4 ||S||_4 <= C_r sqrt(beta) |h|² beta^-2.
Similarly ||D f||_4<=||w-f||_8 ||S||_8 <= C_r sqrt(beta) |h|² beta^-2. Actual w-f norms use actual conditional expectation contraction on w-1. For second derivative, ||T||_4<=||S||_8²+||DS||_4<=C beta by section 2 even eighth moment; true E_R S L4 norm<=||S||_4. Then
    ||D² f||_2 <= ||w-f||_4 ||T||_4 + 2||D f||_4 ||E_R S||_4
                   <= C_r beta |h|² beta^-2.                     (11)
All score moments are true raw one-link conditional given full complement and then averaged, no wrong projected-reference measure. Thus inverse beta and beta² weights in G respect contact source amplitude per coordinate; no radius-dependent lower is inferred. These norms concern actual linear/raw fiber derivatives of f, not the separately studied weighted vacuum divergence in external conditional preprint. Gauge frame and orientation fixed by the quaternion generators; summing over all three axes avoids reliance on a special direction. No claimed lower from gauge-invariant orientation alone.

## 5. Remaining real collective observability, exact physical budget

For actual neighboring growing radii, (8) supplies a genuine sufficient source-only lower: if actual G_(R_j,R_(j+1)) >= (2b*19*882) eta_j H_Rj, with 0<=eta_j<=1, and sum eta_j >=q log[(1+R_n/L)/(1+R_anchor/L)], q>3, then exact entropy recurrence yields H_Rn<=H_anchor exp(-sum eta_j). With 2b c² H_anchor compatible A_L at anchor, squared lateral predictor follows by v29 true marginal KL equivalence. Or direct G loss lower relative to J_R in (8) gives same exact squared norm recurrence. No finite-window replacement, no generic uniform spectral gap, no fictitious independence of exterior shell. This is only a rigorously derived new sufficient averaged score-component gate: showing the source-specific conditional derivative components in (10) do not cancel or escape to higher nonlinear conditional modes at growing physical radius remains red. Even proving another finite local innovation is not enough for cumulative q. Upper contact scale (11) and orthogonality cannot force such a lower. No assumption of positive linear source covariance with any individual raw score; gauge or other symmetries can make its conditional component vanish.

Physical R,L and cutoff amplitude retained as frozen problem; true cap Q_{R,T} at T~R, matching trajectory, higher CT, hidden recovery, continuum and Yang-Mills mass gap all remain unproved. No external weighted-divergence budget imported. No self-certification; independent audit requested.
