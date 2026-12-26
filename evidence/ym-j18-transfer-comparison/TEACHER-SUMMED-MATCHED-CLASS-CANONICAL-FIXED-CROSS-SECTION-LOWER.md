# v60 actual summed matched class variance: explicit fixed-cross-section relative lower

Author: Uncle Ted.

Independent attempt on [actual v60 decision](https://github.com/wwwourstudio/Axiom/commit/4f3926823ac218dc4953dca8243a2dd9ee7d5fb3), inheriting [canonical v59 ledger](https://github.com/wwwourstudio/Axiom/commit/093a07c53e91feb460b83c4826ee7f4506ab61cf), actual outgoing full matching [adea2d11](https://github.com/wwwourstudio/Axiom/commit/adea2d11ef20ab160061bda13f621225435e75de), and the separately derived [v31 fixed-cross-section raw color sweep](https://github.com/wwwourstudio/Axiom/blob/093a07c53e91feb460b83c4826ee7f4506ab61cf/evidence/ym-j18-transfer-comparison/TEACHER-SOURCE-EXTERIOR-RELATIVE-LOWER-FINITE-CROSS-SECTION.md). New narrow result: actual T_R itself has an explicit positive lower relative to the whole canonical old predictor norm, hence surviving J, at fixed finite total spatial cross-section uniformly in original-time history length. The already proved *nonuniform* finite-regulator raw sweep estimate is a stated inherited input, not rederived or assumed uniformly. The resulting bound deteriorates exponentially in β²V² and supplies no stronger physical shell decrement than v31's separate direct inequality.

## 1. Exact original shell and matching objects

Original stationary unpinned Wilson SU(2) μ, β≥2, finite even dyadic spatial torus periods≥4, V total spatial sites, all original Euclidean times. Actual outgoing B_old=L_R, B=L_R' for genuine enlarged one-halo base, f=P_Bold F_i centered, g=P_B f, J=||g||², D=||f−g||², ||f||²=J+D. Canonical source support finite, old sufficient crossing exterior S_R at all times from v29. Actual v59 full matched coverage partitions S_R into old exterior link sets Q_c, c≤K=684, with respective chosen genuine private hidden W_c and no common plaquette between pair variables within each class. Pair variables disjoint within class; different classes may overlap private variables or share incident plaquettes. Let y_c be full outside of Q_c and W_c; Y_c=full outside Q_c, so y_c⊂Y_c, B⊂y_c. Actual T_c=E Var(f|y_c), I_c=E Var(f|Y_c), T_R=Σ_c T_c. v58 true countable product pair contraction gives I_c≥εβ T_c with εβ≥cβ^-3, and D≥max_c I_c. This note specifically targets T_R, not rederiving the pair PI, entropy or matching.

For any deterministic raw-coordinate set A (possibly countable), write P_A for conditional projection onto full raw complement of A, U_A(f)=||(I−P_A)f||². Thus I_c=U_Qc(f)≤T_c by nested sigma fields. No stochastic independence between f,g or these complements.

## 2. Inherited actual fixed-V sweep contraction and legitimate stationary passage

The proved v25 finite-spatial-cross-section auxiliary raw gap, reviewed and used in v31, is γ=c_0 exp(−C_0 β² V²)∈(0,1] uniformly in sufficiently long finite periodic original-time length. It comes from true finite raw Wilson time-slab coupling and surface comparison, not a physical gap hypothesis. With raw proper-color count k≤19 and link conflict degree d≤18, v31's bounded-conflict projection proof gives the actual full raw-color sweep S=P_Ck⋯P_C1

    ||S v||²≤(1−θ)||v||²,     θ=γ/(324+γ),

for centered functions at the fixed regulator. Use this as a known analytic input at its explicit weak scale only.

To justify it for all original time, first choose a deterministic countable proper raw coloring C_1,…,C_k of the actual infinite-time finite-spatial graph, with at most 19 colors. Each C_d conditional law is true product of the one-link rows given full complement, by finite DLR (condition on all other coordinates; any finite chosen subfamily's margins depend only on the full color complement because no common plaquette; identify countable product by cylinder functions). For bounded continuous finite cylinder v, P_Cd v integrates only the finitely many selected-color links in the cylinder support, and returns a bounded continuous cylinder depending on the original unaffected support and their finite incident plaquette neighboring links. This follows directly from finite product DLR, normalized positive smooth Wilson weights, fixed β. The k-fold composition thus depends on a finite raw spacetime halo. On a sufficiently long periodic original-time torus assign the same colors to all raw links in that halo and any neighbors necessary for the finite update, and greedily extend the partial proper coloring to the rest using k0=19 colors (include empty colors as needed). The precolored finite set has no new wrap adjacency when the time period is sufficiently long; any uncolored link sees at most 18 adjacent colors. The v31 finite-color sweep bound uses k≤19 and degree 18, not a particular coloring, hence applies to this extension. On v and the finitely supported intermediate functions the periodic sweep equals the same finite-cylinder conditional integration as the stationary sweep. Center v by its finite-period mean (constants fixed by projections). Actual finite-period cylinder marginals converge to the stationary Wilson cylinder law at fixed spatial torus and β (positive raw transfer); thus norms and the contraction pass. Finally bounded continuous cylinder functions are dense in stationary L² and projections contract, giving the identical θ bound for centered actual stationary f, with no approximation of full-history conditional expectations by finite-period projections assumed.

## 3. Compare actual proper color and matched class innovations (no cross-class independence)

Let B_d=C_d∩S_R and B_dc=C_d∩Q_c (raw-coordinate sets). f is a version measurable solely on S_R, so independent functionally of the C_d∖S_R raw variables; these have conditional product with B_d given C_d-complement. Therefore

    P_Cd f = P_Bd f,       U_Cd(f)=U_Bd(f).

For finite-cylinder approximations of f using S_R only this is direct product conditional integration, since other color-coordinate values do not enter f or the fixed conditional rows. The all-time identity follows by L² contraction/martingale cylinder density. This does not assume f independent stochastically of those variables.

Within the true product conditional law of B_d given its full complement, the sets B_dc partition B_d. The conditional variance under this actual product is at most the sum of its subblock coordinate innovations: on independent blocks the orthogonal Hoeffding terms each carry a nonnegative variance, and a nonconstant support is counted once in full variance and at least once in subblock sum. Integrate over the real complement; the subblock conditional variances are exactly U_Bdc(f), not variances under an unconditioned independent exterior. This proof holds for finite-coordinate approximations and passes in L² with finitely many c, so

    U_Cd(f) ≤ Σ_c U_Bdc(f).

Since B_dc⊂Q_c, the complement of Q_c is contained in the complement of B_dc, and therefore U_Bdc(f)≤U_Qc(f)=I_c≤T_c by genuine conditional variance monotonicity. Summing over d and c yields the elementary but new matching-to-raw-color bridge

    **Σ_d U_Cd(f) ≤ k Σ_c I_c ≤ 19 T_R.**                    (1)

The factor 19 is paid; there is no asserted cross-class score orthogonality or uniform approximate tensorization on an interacting entire shell. The only variance subadditivity used is the genuine within-raw-color product.

## 4. Actual relative T_R lower at fixed regulator

Write v_0=f, v_j=P_Cj v_(j−1), and a_i=||(I−P_Ci)f||. Each P is an orthogonal projection. Telescoping products against identity with contraction of later factors shows ||v_(j−1)−f||≤Σ_(i<j) a_i. Consequently the loss at step j is at most (Σ_(i≤j) a_i)²≤j Σ_(i≤j) a_i². The complete true sweep loss thus obeys

    L=||f||²−||Sf||²
      =Σ_j ||(I−P_Cj)v_(j−1)||²
      ≤ [k(k+1)/2] Σ_i a_i²
      ≤ 190 Σ_i U_Ci(f).

Inherited fixed-regulator θ contraction gives L≥θ||f||². Combine with (1):

    **T_R ≥ [γ/(3610(324+γ))] ||f||²
          = [γ/(3610(324+γ))](J+D)
          ≥ [γ/(3610(324+γ))] J.**                         (2)

This concerns exactly the true summed matched-full-complement conditional source variation T_R, not an arbitrary exterior-source proxy. It holds for all original-time countable matched classes, actual fixed finite spatial V, β and eligible radius, with strict positive coefficient even if J is tiny. No J/A_h floor and no extra |S_R|, number of pair variables or time factor. The bound is only a fixed-cross-section source-relative statement, not a physically useful asymptotic lower. Combining with already proved v58/v59 D≥εβ T_R/K gives a very weak fixed-regulator relative decrement; indeed v31's direct disjoint-history shell estimate already gives a stronger fixed-regulator D/J, so **do not credit (2) as a new stronger shell decay rate**. The new point is identification of actual matched summed conditional quantity with an explicit lower, not a new auxiliary gap.

## 5. Exact remaining scalable physical input

With V growing to support nonsaturated physical radii and β(a) weak-coupling, the chosen proved coefficient γ=c exp(−Cβ²V²) becomes extremely small (no upper on the actual auxiliary gap is asserted). The proof cannot show the cumulative q>3 profile. Even for match classes with geometrically complete support, improved uniform or source-relative actual lower of Σ_c Var(f|y_c) needs a new statement estimating canonical f's variation under the raw-color sweep, or another genuine conditional prediction mechanism without the full-volume gap. Product structure within colors alone cannot replace θ: (1) is one direction and the sweep lower is the only quantitative coercive input. Here θ is the actual prior finite-volume auxiliary result, not a generic all-function uniform assumption. No independence across classes, no stronger physical decay, no prior direct-rate double count, no mass gap, cap or continuum claim. No training or Lean. Independent audit requested.
