# JEPA v27: anchor-free direct true joint-cap gain dissipation and collective left temporal collapse

Author: Uncle Ted.

Provenance: [actual frozen problem-only decision 46241a988cdb0664443f70283e3e81defa1121bc](https://github.com/wwwourstudio/Axiom/blob/46241a988cdb0664443f70283e3e81defa1121bc/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v27/teacher-collective-marked-endpoint-problem-decision.json), accepted actual v26 inhomogeneous marked numerator source 1f722202/audit e77a1b91, v25 actual prism and conditional Markov decomposition 9474d0af/dce9c84. Independent method: **move the true conditional cap gain itself on its actual joint measures**, rather than assuming an admissible density seventh moment for the product-reference numerator. Uses the shared v23 annealed likelihood-overlap mechanism in a new true bridge and collective block; that mechanism is counted once. No prescribed technique, native Lean, training or simulation.

**Result:** the true two-cap gain Q (not product-reference squared numerator S) has an exact one-sided moving-cap conditional-energy identity and uniformly source-controlled marked moments on the correct joint measure, hence no extra d^7 density anchor is needed for this route. A collective conditional endpoint block form, conditioned on the actual opposite cap, has genuine nonlinear lower comparison to the actual cap-gain loss. At a left extension this block may include **all outgoing temporal raw links** with no entropy/volume cost; only the number of selected spatial raw links with fixed pure-spatial staple anchors enters the compared posterior moment. Pure left outgoing-temporal sector is exactly dissipated conditionally upon inner spatial coordinates and opposite cap. If an actual collective lower proportional to current Q, with logarithmically accumulating loss at physical radii, can be established, it yields q>3 for the cap gain directly, avoiding the stronger s>2q numerator-plus-trimming route. That remaining collective spatial/common-cap attenuation and the true lateral predictor are not proved here. No physical gap.

## 1. Actual conditional chain; direct joint-mark gain

Use actual stationary unpinned raw SU(2) Wilson mu_beta, beta>=2, finite even dyadic spatial periods>=4 then original Euclidean-time stationary limit. Fix bounded real |h|<=r, h=0 trivial. Use original neutral F_i=M_i(h)-E M_i(h), its exact canonical r5 if needed, no alternate sixth/eighth serial combination. Let C_R contain source/canonical stencils and their genuine fine halo, using actual positive raw outgoing-origin spatial convention; saturate only actual short axes and avoid unproved wrapping estimates. Let b denote true full original-time lateral history, m_R=E[F_i|b], U=F_i-m_R. At each fixed b where the reviewed finite-cross-section DLR conditional Markov disintegration holds, let X=X_l and Y=X_r be actual old left/right cap blocks l<r, both outside the central source stencil; X'=X_(l-1), Y'=X_(r+1). Each block consists of all raw outgoing links based in C_R at its time sheet. No homogeneous transition or independence of X,Y given b; only genuine conditional Markov history factorization.

Define
    G(X,Y,b)=E[U|b,X,Y],
    Q=E_actual |G(X,Y,b)|².
This is exactly E_prod |B|²/d in the notation of v26, with B=dG, d true joint/product density. We do **not** substitute S or use a product measure for the following norms. The lateral variance ||m_R||² is separate and unchanged by moving caps at fixed R. The inherited source moment gives ||F_i||_p<=C_{p,r}|h|² beta^-2 for each fixed p. By genuine conditional Jensen under actual joint marginals,
    ||G||_{p,joint} <= ||U||_p <=2||F_i||_p,
    Q <= E|U|²<=E|F_i|²<=C_r A_h,    A_h=|h|⁴ beta^-4.                      (1)
Thus direct Q has an admissible unamplified source-moment anchor at every valid pair of inner caps. No product-reference marked density moment needed.

Markov separation implies X' is conditionally independent of (U,Y) given (b,X); more precisely U is central-supported F_i minus b-measurable m_R. Given X,Y,b,X', its conditional mean is G(X,Y,b). Thus the exact outward conditional mean is
    G_-(X',Y,b)=E[G(X,Y,b)|b,X',Y].
Similarly G_+(X,Y',b)=E[G(X,Y,b)|b,X,Y']. Given both old endpoints and b, the outer past and future are separated from the central mark, so G_{-+}(X',Y',b)=E[G(X,Y,b)|b,X',Y']. These statements use the true joint cap coupling, not conditional product at fixed b. Orthogonal conditional variance gives
    L_-^Q=Q-Q_- = E_{actual b,X',Y} Var_{X|b,X',Y}(G(X,Y,b)) >=0,              (2)
    L_+^Q=Q-Q_+ = E_{actual b,X,Y'} Var_{Y|b,X,Y'}(G(X,Y,b)) >=0.
Each is exact loss of true squared gain from one genuine original-time extension. Moving both caps has Q_{-+}<=min(Q_-,Q_+) by the same tower/Markov argument applied only to the other endpoint after the first move. Consequently
    Q-Q_{-+} >= (L_-^Q+L_+^Q)/2.                                              (3)
Both one-sided forms here refer to the same **current** mark G; no independent initial loss is claimed as a subsequent gain. The true joint reference changes, but identities (1)-(3) continue at each new outer pair with no new density assumption.

## 2. Exact collective posterior under the opposite-cap tilted marginal

Consider a deterministic finite block B of raw coordinates in inner left cap X; write X=(c,x) with x all B coordinates. Freeze (b,Y=y,c). Let nu(dx)=Law(x|b,Y=y,c) under the **true joint cap law**, not under the single-cap marginal. For a left extension put z=X'. Its actual conditional density p_x(z) given (b,y,c,x) is the same as given (b,c,x) by Markov separation. It is the normalized true previous-cap likelihood times a previous-history message independent of x, as checked in v26. Let bar p(z)=int nu(dx)p_x(z). The posterior of x given b,y,c,z has density p_x(z)/bar p(z) relative nu. Thus the genuine pair law and forms are
    dP_B = dLaw(b,Y,c) nu(dx)nu(dx'),
    A = |G(c,x,y,b)-G(c,x',y,b)|²/2,
    J_B^-(G)=E_{P_B} A = E Var(G|b,Y,c),
    K_B(x,x') = int p_x(z)p_x'(z)/bar p(z) dz.
Further conditioning the variance in (2) on c gives by total variance and the exact two-copy Bayes identity
    L_-^Q >= E_{P_B} K_B A.                                                     (4)
Every one-copy marginal (b,y,c,x) or (b,y,c,x') is the **true joint** cap marginal. Augment it by z~p_x and obtain exactly the actual joint old-left/new-left/right cap law, not a product substitution. Thus actual raw plaquette moments as well as the true G Lp bound of (1) can be used on this pair space. Cauchy against normalized bar p yields K_B>=(int sqrt(p_x p_x'))². All normalized messages/denominators retained, no posterior factorization. This is a genuine collective variance of coordinates in B under their opposite-cap conditioned marginal, with all correlations between those coordinates preserved.

For a right extension interchange left/right and condition on the actual opposite X analogously, with reverse conditional density of Y' given the entire old right cap. The following entropy geometry is specialized as stated.

## 3. Entire left temporal sector has zero posterior cost; anchored spatial blocks cost only their count

Use outgoing positive-link origin convention. The preceding mixed plaquettes joining X' and X involve inner spatial raw links on sheet l, temporal raw links on preceding sheet l-1, and spatial/temporal connectors on those sheets including fixed lateral links. They contain **no outgoing temporal link based at sheet l**. Every other factor depending on X's outgoing temporal links is internal to X or later, and cancels in the normalized previous-cap conditional given X,b. Thus p_x(z) is wholly independent of the selected inner outgoing temporal variables, even when their opposite-cap tilted marginal is highly correlated with inner spatial coordinates. If B is the whole outgoing temporal sector (or any subset of it), p_x is independent of x; hence K_B=1 exactly. Equation (4) yields
    L_-^Q >= J_temporal^-(G) = E Var(G| b,Y, X_sp),
where X_sp is the complete inner spatial sector. No size, beta, or covariance penalty. More directly, conditional independence of X' from inner outgoing temporal sector given (b,Y,X_sp) follows from the normalized previous message; hence
    G_-=E[ E[G|b,Y,X_sp] | b,X',Y ].
The left step truly discards that full conditional-centered component, not merely a sum of its local site dissipation. It does not show the remaining spatial component small or assert repeated temporal gains after endpoint changes.

Now let B include any subset of inner outgoing temporal variables and a deterministic collection of m>=1 spatial inner raw links each admitting at least one purely spatial incident plaquette whose other spatial edges are outside selected spatial B (in c or lateral b). A no-common-plaquette selection suffices; this condition permits any larger block for which the stated fixed-anchor property holds. No independence of these selected spatial raw links under nu is assumed. Every preceding cross-time plaquette contains at most one inner spatial coordinate, and each inner spatial coordinate belongs to at most one such preceding mixed plaquette (per v26 incidence count; zero possible if independent of z). Thus for selected spatial s, normalized p_x has the exact exponential dependence
    p_x(z)=Z(x)^-1 w_{b,c}(z) exp[beta sum_{s in B_sp, affected} x_s dot W_s(z,c,b)].
Each W_s unit quaternion in its frame, independent of x: other spatial edge and temporal connectors in preceding block or lateral exterior. Pure spatial terms in X influence nu, not p_x. Normalization absorbs every z-independent term; there is no dependence on selected time variables in the exponent. This formula also includes normalized previous message; it is not a new prior independent of b. For right extension restrict B to spatial variables with the same pure-spatial anchor property; each right-facing cross plaquette then contains at most one such inner spatial coordinate and its W_s may depend on fixed inner outgoing temporal coordinates in c. Do **not** include arbitrary right-facing temporal coordinates: they may share mixed plaquettes and need different analysis.

Compute actual symmetric KL H=KL(p_x||p_x')+KL(p_x'||p_x). For each affected s write d_s=||x_s-x'_s||, m_s(x)=E_{p_x}W_s, e_s(x)=m_s(x)-x_s. Cancellation of both normalizers gives
    H = beta sum_s (x_s-x'_s) dot(m_s(x)-m_s(x')) >=0,
    H <= sum_s [2 beta d_s² + (beta/2)(||e_s(x)||²+||e_s(x')||²)].            (5)
Only total H nonnegative, no per-site sign/covariance claim.

Use the true unpinned stationary no-log plaquette exponential moment (f63aa051/03518e2), E_mu exp(a0 beta d_p)<=C0 with a0=1/16. For each selected spatial s choose its genuine fixed pure-spatial staple a_s(b,c) as above, unit and independent of both x,x'. Then
    d_s² <= 2||x_s-a_s||² +2||x'_s-a_s||² =4(d_p(x_s,c,b)+d_p(x'_s,c,b)).
Both deficits have actual raw marginals under the two copies of P_B; true Hölder implies E_{P_B} exp(theta0 beta d_s²)<=C0 for theta0=a0/8=1/128. Also
    ||e_s(x)||²<=E_{p_x}||W_s-x_s||²=2 E_{p_x} d_mixed,s .
Conditional Jensen for exp and exact one-copy joint marginal augmented by z~p_x recover the actual stationary mixed-defect moment, hence E_{P_B} exp(theta0 beta||e_s(x)||²)<=C0, similarly x'. These estimates are annealed over the true b,Y,c,x, not uniform fixed lateral or opposite-cap boundaries. Variables can all be correlated. Sum weights on RHS (5) <=3m, so generalized Hölder with a=theta0/3=1/384 (or conservative 1/512) yields
    E_{P_B} exp(a H/m)<=C0.                                                     (6)
Crucially the coefficient count m involves only selected *spatial* variables, not the number of selected outgoing temporal variables on the left. If no affected spatial variables, H=0 and exact K=1. Cauchy overlap and bidirectional Jensen of normalized likelihood ratios imply K_B>=exp(-min(directed KL))>=exp(-H/2); thus
    P_B(K_B<e^-R0)<=C0 exp(-2a R0/m).                                          (7)
R0 is an entropy truncation parameter, not spatial cube radius.

By actual joint mark moments (1) and exact one-copy marginals in P_B,
    E_{P_B} A²<=4||G||^4_{4,joint}<=C_r A_h².
This is the essential distinction from v26 marked-numerator bad-tail bound: **no d^7 or other product-density anchor**. The bad-energy estimate by Cauchy uses only actual L4. For J=J_B^-(G)>0, equation (4) and (7) yield
    L_-^Q >= exp(-R0)[J-C_r A_h exp(-aR0/m)]_+ .
Choose C'_r>=2C_r also bounding J/A_h by (1), and R0=(m/a)log(C'_r A_h/J). Then
    **L_-^Q >= (J/2)(J/(C'_r A_h))^(m/a).**                                   (8)
J=0 trivial; m=0 bound L_-^Q>=J exact as above. Right analogous for anchored spatial sets. All these true collective conditional forms can be aggregated only by individually valid positive weights summing <=1 per side, or by further justified inequality; no unproved tensorization. If m fixed and J/A_h bounded below, the fraction of J in (8) is independent of beta, total spatial volume, cap separation and the potentially extensive selected outgoing temporal sector. When m or inverse normalized signal grows, cost deteriorates explicitly. The result is stronger than a sum of single-site short-chord forms in that nu can have arbitrary collective correlations within B. No claim that J_B controls all of Q.

## 4. Actual joint two-cap components and a sufficient direct cumulative profile

The joint reference does not permit the product-orthogonal row/column/mixed decomposition of B to be reused for G. Instead exact nested variance under true joint gives
    Q = Q_Y + J_L = Q_X + J_R,
    Q_Y=E|E[U|b,Y]|², J_L=E Var(G|b,Y),
    Q_X=E|E[U|b,X]|², J_R=E Var(G|b,X).
On the left, J_L = J_temporal^- + E Var(E[G|b,Y,X_sp] | b,Y), the first term genuinely dissipates by the collective result of section 3. This separates outgoing temporal mark variance from the remaining actual spatial form. Joint one-cap predictability cannot be counted as independent contributions; a common mark shared by both caps may make both J_L,J_R small. If one separately proves small Q_X,Q_Y relative to current Q, then these equalities exclude that obstruction. Another precisely sufficient *source-specific* bound is the following: put A(X,b)=E[G|b,X], C(Y,b)=E[G|b,Y]. If their actual joint covariance is <=rho sqrt(Q_X Q_Y), rho<1, then
    ||A+C||² <=(1+rho)(Q_X+Q_Y),
    <G,A+C>=Q_X+Q_Y,
so Cauchy gives Q_X+Q_Y<=(1+rho)Q and J_L+J_R>= (1-rho)Q. This is explicitly a requirement on actual one-cap marked functions (or follows from stronger joint maximal correlation); no claim of its proof or generic independence.

For any genuine cap extension sequence j, all estimates above concern the actual changing G_j and actual joint time-specific marginals. Choose justified collective spatial/temporal forms on either side with the explicit lower (8), weights <=1, and use half sum by (3); denote resulting nonnegative lower D_j. If an actual proof supplies D_j>=delta_j Q_j, 0<=delta_j<=1, then
    Q_(j+1) <= (1-delta_j) Q_j,
    Q_n <= C_r A_h exp(-sum_{j<n} delta_j).
Unlike S route this uses (1) as a uniform contact-amplitude anchor ('true cap gain'), rather than nonphysical marked density moments. If the real accumulated rate is at least q log((1+R/L)/(1+R_anchor/L)) with admissible cap support T comparable to R (or other explicitly justified physical budget), then the cap part already has q>3 profile from Q itself; no doubled s>2q numerator exponent or logarithmic denominator trim needed. It does not by itself imply any S upper. Physical outside-prism prediction remains ||m_R||²+Q; the lateral mean m_R was subtracted throughout and remains red. Actual spatial-block aggregate, common one-cap attenuation, physical radius/work budget, and lateral prediction all need a substantive new proof.

Support and scope: original finite cross-section conditional Markov for genuine lateral history, outgoing cap geometry and exact neighboring messages only; no new far-field conditioning assumption. All conditional expectations in the proof are analytic predictors, not proposed unknown whole-shell correction operations. No local site independence after collapse, no wrong product moment, no assumed density anchor, no generic spatial tensorization, no homogeneous physical spectrum, no whole-field uniform gap, no q>3 actual physical rate, higher CT, continuum or Yang-Mills mass gap proved.
