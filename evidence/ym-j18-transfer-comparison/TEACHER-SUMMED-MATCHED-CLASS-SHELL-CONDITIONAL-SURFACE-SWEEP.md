# v60 actual shell-only conditional surface sweep and summed class variation

Author: Uncle Ted.

Independent attempt on [actual frozen v60 decision](https://github.com/wwwourstudio/Axiom/commit/4f3926823ac218dc4953dca8243a2dd9ee7d5fb3). Inherit the [v59 canonical outgoing matched coverage](https://github.com/wwwourstudio/Axiom/commit/adea2d11ef20ab160061bda13f621225435e75de) and the earlier checked bounded-conflict detectability mechanism (e.g. [v31 fixed cross-section](https://github.com/wwwourstudio/Axiom/commit/81dd4dd37268429e4291b9ed3a9c063728217725)). New actual conditional-shell bound, uniform in all original time and arbitrary fixed off-shell histories at fixed spatial radius and β: its finite surface cross-section, rather than the full spatial box, gives a severe but explicit local sweep coercivity. This yields a quantitative intermediate comparison for the canonical T_R against actual full-shell variation. It does not lower that remaining variation relative to J or establish a physical decay rate.

## 1. Actual outgoing shell as finite-width pinned nearest-time chain

Original stationary unpinned Wilson SU(2) μ, β≥2, finite even dyadic periods≥4, all original Euclidean times. Canonical outgoing-origin C_R, old exterior B_old, true sufficient crossing-plaquette shell S_R at all times; one-halo enlarged outgoing exterior B⊂B_old. f=P_Bold F_i, g=P_Bf, J=||g||², D=||f−g||². Use the actual v59 matched classes c=1,...,K≤684 with shell old-link lists Q_c partitioning S_R and private links W_c; y_c=raw outside Q_c∪W_c. Each Q_c has no common plaquette. Define

    T_R=Σ_c E Var(f|y_c),     y*=raw outside S_R,
    A_R=E Var(f|y*).

Do not identify y* with B or with the y_c. In particular y* includes actual interior source data (source stencil spatially separated) and pins all off-shell fields in both directions of original time. The conditional shell source variance A_R is a new denominator, not J.

Fix y*; the shell raw variables with origin time t form a sheet x_t with M actual links (M deterministic per time; for ordinary nonwrapping cube M=O((1+R)²) by the one-plaquette surface halo, not full spatial volume). Empty shell trivial. Each actual Wilson plaquette depending on shell variables spans at most two consecutive origin-time sheets; all others cancel in the shell conditional density. Each sheet is incident to at most 6M actual plaquettes. Assign factors to neighboring kernels W_t(x_t,x_(t+1)) (including one-sheet factors appropriately), normalized plaquette-wise in [e^-2β,1]. The number of factors on one kernel is ≤C M, since only those involving shell at t or t+1 occur. Thus uniformly in arbitrary off-shell pins y*, times, and genuine cap values,

    k≤W_t(x,z)≤1,      k=exp(−C₀ β M).

All subsequent chains are auxiliary conditional Gibbs kernels at fixed β and finite shell cross-section. No original-time physical mass-gap assumption. Conditional finite time intervals and caps use true original DLR. Time dependence of the fixed y* is arbitrary.

## 2. Uniform finite-time block-update contraction by actual bridge coupling

Fix any finite interval of N consecutive shell sheets and exterior caps conditional on y*. For any consecutive block of sheets inside it, the true normalized bridge forward row, with right cap fixed, has W_t(x,z)v_t(z)/Z_t(x) against sheet Haar, where v_t is the genuine common future message. Thus every row dominates k times the same normalized v_t Haar probability. Reverse rows have the corresponding common past minorizer. If two bridge caps differ only on the left, right fixed, coupling sequential rows through their common part yields mismatch at j-th site from left with probability ≤(1−k)^j. Expected number of discrepant sheets in the whole block ≤1/k. Same for right-boundary-only differences via reverse coupling.

Take integer L=ceil(4/k). Consider all blocks [s,s+L−1]∩[1,N] with starts 2−L,...,N; all nonempty, N+L−1 blocks. Each real sheet belongs to exactly L such blocks, including short cap-truncated blocks. Let P be the average over their actual heatbath projections. With Hamming distance counting differing full sheets, start two configurations differing only at sheet i:
* each of the L blocks containing i has identical exterior caps and can erase the discrepancy exactly;
* at most two blocks not containing i have an immediate differing boundary i; expected added distance ≤1/k each by the actual common-message bridge coupling;
* other blocks have identical conditional law.

Consequently one random block update contracts the expected Hamming distance on adjacent configurations by factor

    θ=1−(L−2/k)/(N+L−1) ≤ 1−L/[2(N+L−1)].

For arbitrary configurations, use the finite-coordinate Hamming path and triangle inequality for the coupled metric (or its dual Lipschitz bound) to obtain Lip(Pu)≤θ Lip(u). P is the average of reversible conditional orthogonal projections, self-adjoint positive contraction on the genuine finite interval law. Every bounded u has Hamming-Lipschitz constant at most 2||u||∞. For centered bounded u, invariance and diameter N give ||P^n u||₂≤N Lip(u) θ^n. By spectral theorem its spectral support is ≤θ (take 2n-th moments or the L² norm), and bounded centered functions dense extend this to the whole centered L². Thus the actual block Dirichlet inequality is

    Σ_blocks E Var(h|outside block) ≥ (L/2) Var(h).         (1)

All quantities here conditioned on fixed y* and the finite interval's caps. Constants uniform in N and those pins. This coupling/auxiliary spectral fact is not a physical transfer gap.

## 3. Compare finite block variance to single-sheet then raw-link updates

A length n≤L conditional block with fixed exterior is a nearest-time positive product density π proportional to the W factors. For independent X,Y under π, replace X's sheets by Y left to right. Let Z^(i)=(Y_1,...,Y_i,X_(i+1),...,X_n). Elementary Cauchy gives

    Var_π h = ½ E|h(X)−h(Y)|²
             ≤ (n/2) Σ_i E|h(Z^(i))−h(Z^(i−1))|².

For cut i−1, write z=Z^(i−1) and complementary hybrid z'=(X_1,...,X_(i−1),Y_i,...,Y_n). The coordinate permutation (X,Y)↦(z,z') preserves product reference Haar, and π(X)π(Y)/[π(z)π(z')]≤k^-2: only the factors at the one cross-cut nearest-time edge can differ, both numerator≤1 and denominator≥k². All interior and actual cap factors cancel (at empty cut ratio one). Thus each difference expectation is bounded by k^-2 times the one-coordinate replacement under independent z,z' drawn from π. Here replacement z'_i has actual unconditional sheet marginal π_i. Relative to sheet Haar, the actual conditional π(dz_i|z_-i) has density between k² and k^-2, since at most two adjacent W factors; its marginal obeys the same. Therefore π_i≤k^-4 π(.|z_-i). Replacing z_i by an independent draw from its true conditional makes the squared difference expectation exactly twice the averaged one-sheet conditional variance. Hence

    Var_π h ≤ n k^-6 Σ_i E_π Var(h|all block sheets except i).      (2)

No exponential-in-block-length density comparison here; the path has one genuine cut. This is significant for L≈1/k.

For a whole shell sheet of M raw links, conditioned on every other sheet/cap and y*, the true one-sheet density relative product Haar has max/min ratio ≤exp(12βM): ≤6M actual plaquette factors, each oscillation ≤e^(2β). If a≤dπ_sheet/dν≤b for reference Haar product, Var_π h≤b Var_ν h and each conditional raw variance, written as infimum of squared error over functions of other coordinates, obeys E_π Var_i h≥a E_ν Var_i h. Haar product variance tensorization therefore gives one-sheet variance ≤(b/a) Σ raw-link conditional variances. Actual raw-link kernels are exactly the full-complement Wilson rows on that sheet, not arbitrary reference updates.

Integrating (2) for each block and summing, each sheet belongs to exactly L blocks, n≤L; then (1) implies

    **Σ_(raw shell links in finite interval) E Var(h|all raw except e)
       ≥ λ_R Var(h),   λ_R≥(2 L k^-6 exp(12βM))^-1
                       ≥c exp(−C β M).**                 (3)

The variance on right is conditioned on y* and outside finite interval caps. This is surface-cross-section severe in β,R (M=O(R²) for cube), but independent of length of original temporal interval. It is not generic approximate tensorization assumed for the actual exterior; it follows from pinned one-dimensional conditional geometry, true bridge positivity, and the finite block/cut comparison.

## 4. Original alltime extension and matched-class projection comparison

Pass (3) to the actual stationary original μ conditional on y*, with **no temporal cutoff for f**. For a bounded cylinder function h measurable in y* and finitely many central shell sheets, actual conditional bridge expectations with varying two distant caps have oscillation ≤C||h||∞ (1−k)^distance: first vary left cap with right common, then right cap with left common using the same actual coupling. All necessary shell factors fixed by y*. Choosing reference caps thus gives a y*-measurable approximant uniformly close; hence E[h|y*,shell outside [-T,T]]→E[h|y*] in L². For general L² h approximate by such bounded cylinders (conditional martingale on y*,finite shell coordinates); projection contraction gives the same conditional limit. Integrate finite interval (3) under actual μ and let T→∞, obtaining actual alltime

    Σ_(e∈S_R) ||(I−P_e)h||² ≥ λ_R E Var(h|y*),             (4)

where P_e is genuine single-raw-complement conditional projection. Nonnegative sums allow infinite RHS energy without false finite assumption. The proof invokes the real conditional bridge positivity at fixed β,R, not an unproved general tail-triviality assertion.

For each matched class old-link set Q_c (no common plaquette), P_c=P_(raw outside Q_c) is the product of its commuting true single-link conditional projections, interpreted as strong limit of finite products in a countable class. Justification: conditional on full complement Q_c^c the Q_c rows are exactly product by finite DLR and tower. Finite products integrate the selected factors; bounded cylinder functions conditional on Q_c^c converge in L² to their full marginal, extending by density. Class complement y_c excludes also private W_c, so

    ||(I−P_c)f||² = E Var(f|raw outside Q_c) ≤ E Var(f|y_c).

Center h=f−P_y* f, fixed part P_y* f invariant under every shell update. Each P_e has at most d=18 noncommuting potential neighbors from actual shared plaquettes (if no common plaquette the full conditional rows commute). Apply the shared bounded-conflict detectability argument to h_K=P_K...P_1 h. For clarity, enumerate single-link projections inside each class, with norm-square loss sums converging to each class loss under the strong limits. After a given e's class, its projection defect is zero; subsequent commuting projections contract this defect, and each noncommuting projection increases its norm by at most its one-step norm drop (triangle). There are ≤d such later raw neighbors, even in the countable sequence. Thus by Cauchy and counting each individual one-step drop at most d times,

    Σ_e ||(I−P_e)h_K||² ≤ d²( ||h||²−||h_K||² ).

This argument passes across countable class products by strong limits and the finite conflict list for each e. Since h_K remains centered conditional y*, (4) now gives true sweep loss ≥λ_R/(d²+λ_R) ||h||². This is the existing detectability mechanism, used once with the new shell-only bound.

On the other hand the norm loss of the genuine K class sweep is Σ_c ||(I−P_c)h_(c−1)||², h_(c−1)=P_(c−1)...P_1 h. Product telescoping in the initial h gives
    ||(I−P_c)h_(c−1)|| ≤ Σ_(j≤c)||(I−P_j)h||,
because each projection contracts. Cauchy and sum over c give sweep loss ≤K² Σ_c ||(I−P_c)h||² ≤K² T_R. Combining:

    **T_R ≥ [λ_R/(K²(324+λ_R))] A_R,
       A_R=E Var(f|raw outside S_R),
       λ_R≥c exp(−C β M).**                              (5)

This is an actual positive, original-alltime conditional surface-shell comparison with no multiplicative number of original time sheets. It neither assumes exterior independence nor identifies the class conditional variances as orthogonal. The prior outgoing matched coverage and v58 polynomial pair channel, with the separately paid K, consequently give D≥(εβ/K)T_R≥εβ λ_R A_R/[K³(324+λ_R)].

## Remaining red physical gate

The result supplies a genuine intermediate source-variance comparison instead of assuming an alltime approximate tensorization. But A_R itself is variance of the actual f given all off-shell raw fields, including the true interior source; it is NOT the surviving exterior J. No lower A_R≥κJ is proved, no unproved uniform ratio of old and new projection norms, no generic proxy source. Even with such a fraction the coefficient exp(−C β M) with M surface size O(R²) is far too severe for the intended growing physical radius/cutoff. Distinct conditional shell-only improvement over whole-spatial-box fixed-regulator arguments, not a physical mass gap or new serial use of detectability. Complete original time and arbitrary pins retained. The actual source-relative T_R/J profile, physical q>3 matching, cap, hidden and continuum remain red. No model training or Lean. Independent review requested.
