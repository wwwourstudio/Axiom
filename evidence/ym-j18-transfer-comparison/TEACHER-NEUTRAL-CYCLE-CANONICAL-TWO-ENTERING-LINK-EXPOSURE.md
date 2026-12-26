# v64 actual neutral relative-cycle exposure at two-entering-link vertices

Author: Uncle Ted.

Independent attack on [actual frozen v64 choice](https://github.com/wwwourstudio/Axiom/commit/38fafa5a5348ff75d9f13fd250917e35c6f77b61), inheriting the [v63 gauge leaf deletion](https://github.com/wwwourstudio/Axiom/commit/b1a2f04a), [v59 outgoing coverage](https://github.com/wwwourstudio/Axiom/commit/adea2d11ef20ab160061bda13f621225435e75de), and [v58 true all-strength pair channel](https://github.com/wwwourstudio/Axiom/commit/516c27ce1171b456d264611e4f3d2bf8b426b990), independently checked at feefd61d. New exact local-to-collective result for a neutral corner cycle: when an interior lattice vertex has exactly two entering old-exterior links, old canonical gauge invariance eliminates their common orientation but retains a relative transporter. The true conditional two-link law in that quotient is a bounded-coupling pair channel, so refreshing just one selected old link exposes a polynomial fraction of the genuine relative-cycle source variance. No actual fraction of J is proved.

## 1. Actual outgoing geometry and neutral quotient

Original stationary unpinned Wilson SU(2) μ, β≥2, finite even dyadic spatial periods≥4, all original Euclidean time. True nonwrapping outgoing-origin cube C_R and old exterior B_old, actual v29 shell S_R, one-halo enlarged outgoing exterior B. Canonical bounded centered neutral F_i, f=P_BoldF_i, g=P_BF_i, J=||g||², D=||f−g||², with actual source stencil disjoint from shell and private variables (full halo). Use the already certified v59 matched classes c, full raw complements y_c and T_R=Σ_c E Var(f|y_c).

Choose an interior vertex v at precisely two negative spatial faces (and not a third negative face) of an ordinary nonwrapping rectangle/cube. Its incoming positive-oriented links from outside along those two normal directions are q1,q2. Because old exterior contains exactly links with outside positive origins, these are the only old-exterior links incident to v: all outgoing from v and all other incoming origins are inside (temporal origin inside because Λ spans all time). Each q1,q2 belongs S_R by a genuine mixed crossing plaquette with some hidden link based at v in a transverse direction (e.g. original time). A local gauge rotation at v acts on their common right orientation q_j→q_j k^-1 and fixes every other old-exterior link; canonical f is invariant. Hence with all other old exterior data held fixed,

    **f(q1,q2)=φ(q1 q2^-1)**

for a genuine measurable function φ depending on the retained data. This is not an imposed rotation of a generic source. To justify simultaneous versions, actual gauge invariance of f follows from F invariant, B_old stable and original Wilson measure invariant. For the true finite conditional q1,q2 row given full raw complement, strict positive density gives Haar equivalence. Fixed-k invariance thus holds product-Haar-a.e. in these coordinates for almost every complement; Haar-Fubini compact averaging over k gives a common-rotation invariant version, equal a.e. to f. In coordinates z=q1 q2^-1 and v0=q2, that average is independent v0. For finitely many such distinct heads, perform the product of the respective local gauge averages; each acts only on that head's two old-exterior links. Thus φ is the genuine relative cycle information of canonical f. It is not claimed nonconstant or large.

The common plaquette in the two normal directions has far corner v and other three vertices outside in at least one direction. All positive origins of its four raw edges are outside; hence all four edges belong B_old (whether the other two in S_R or K0 is not required). Its normalized trace is Re(q1 q2^-1 U)=C·z up to orientation/inversion and cyclic trace, with U the fixed product of the other two actual links, C corresponding unit quaternion. q1 and q2 share exactly this plaquette, by ordinary lattice periods≥4 and their distinct directions. The quotient z is covariant at their two exterior tails, and its closure with actual connector U is a genuine short gauge-invariant cycle. Canonical f can retain dependence on the relative transporter jointly with other old variables; there is no assertion it depends on its trace alone.

## 2. Actual transformed pair law and one-link neutral exposure

Fix y=full raw complement of q1,q2. The two-link conditional density is exactly

    π_y(dq1,dq2) ∝ exp β[A1·q1+A2·q2+C·(q1 q2^-1)] dσ(q1)dσ(q2),

where A1,A2 each sum of five other genuine oriented staples fixed in y, |A_j|≤5, |C|=1. Haar is normalized S³. The change q1=z v0, q2=v0 preserves product Haar. For A1≠0 set c=|A1|, a=A1/c, w=a v0^-1; quaternion identity

    A1·(z v0) = c Re(conj(a) z v0)
              = c Re(z v0 conj(a)) = c z·(a conj(v0)) = c z·w.

The map v0→w is fixed Haar-orthogonal, so A2·v0 becomes some L·w with |L|≤5. Therefore the **genuine** conditional law in relative coordinate and common orientation is

    π_y(dz,dw) ∝ exp β[C·z+L·w+c z·w] dσ(z)dσ(w),
    0≤c≤5.

For c=0 choose any fixed orientation map, the law is conditionally independent. Neither z,w nor y were assumed independent; this is an exact local coordinate change. At fixed y the canonical f=φ_y(z), and holding w is exactly holding original q2, so exposing source variation by redrawing q1 conditional on q2 is the z→w channel innovation.

The checked v58 all-row conditional channel loss applies with a uniform bounded interaction c instead of 1. The change in constants is explicit: marginal w has log density βL·w+log Z(β|C+cw|); the radial partition factor is still increasing concave in s along C, by the same v57 exact h=m/κ identity. In the two-plane disk coordinates of v58, on an outward ray with s≤0 it can only decrease; on s≥0 its derivative is β c |C| m(κ)/|C+cw|≤β min(c,|C|)≤5β. Thus the one-sided outward density comparison and weighted disk/circle PI Cβ hold with unchanged absolute order. This is the same conditional marginal argument with bounded coefficients, not a new PI milestone. True posterior derivative for b(w)=E[φ_y(z)|y,w] is βc P_w Cov(φ_y,z), so |∇b|²≤25β² Var(φ_y|y,w) by conditional Cauchy. Var decomposition and marginal PI give actual channel squared centered norm ≤1−εβ for εβ≥c₀ β^-3 uniformly in y, fields, and c∈[0,5]; c=0 direct.

Consequently the actual single chosen old link exposes neutral relative-cycle variation:

    **E Var(f|raw complement of q1) ≥ εβ E Var(f|raw complement of {q1,q2}).**   (1)

This is a one-link inequality for the gauge-invariant actual f, not assuming f originally independent of q2 (it generally is not), and not adding the innovations of two overlapping links as if independent. For arbitrary non-invariant f the same one-link conclusion does not follow from this transformation. The right side includes all actual other pinned data, no uniform J-relative variation shown. Since the selected q1 belongs some matched class c, its raw complement contains y_c; thus E Var(f|y_c)≥E Var(f|raw complement q1).

## 3. Collective actual neutral cycles in bounded-conflict groups

For many eligible two-negative-face interior vertices (including all original times), each such two-link star consists of its two incoming old exterior raw links. Distinct heads give disjoint links (positive link unique head). Choose q1 deterministically at each. Color the star blocks to avoid cross-block shared plaquette incidence: each raw link's neighborhood including itself has ≤19 links, each belongs to at most one such star, so closed block neighborhood ≤38; greedy ≤38 deterministic colors suffices on the countable alltime graph. Refine by the actual original v59 matched class of selected q1. A group (c,j) thus has star blocks with no common pair-incident plaquette across blocks, and selected q1 list subset of that true original matched class c. No independence between groups.

Condition y on the full raw complement of every q1,q2 in one group. Actual conditional DLR factorizes exactly into its genuine two-link star rows. Apply the actual Haar relative-coordinate changes separately, their fields fixed in y. Canonical f is a function of the collective relative coordinates {z_i} and y, since all those common head rotations act independently and affect no other old-exterior link. For finite group, true conditional input and output marginals are products in relative z and w after this change. The already checked finite centered-product conditional expectation factorization and actual conditional ANOVA decomposition yield

    I_(c,j)=E Var(f|y,{q2_i}) ≥ εβ A_(c,j),
    A_(c,j)=E Var(f|y).

Indeed each nonconstant interaction sector loses at least εβ under the actual product relative→common-orientation channel; the source φ_y is not assumed factored or singleton. Countable groups follow by finite relative-coordinate cylinder approximations of actual f, since finite DLR/tower gives product conditional law on cylinder events and L² martingale convergence passes inequality uniformly in group size. No finite-time cap.

The first conditioning field y∨{q2_i} is precisely raw complement of the selected old links q1_i, hence contains actual y_c (those q1_i are among the old selected in original matched class c, which also excludes private interior variables). Thus E Var(f|y_c)≥I_(c,j) for each j. Using at most 38 refinements and summing c without falsely assuming cross-group orthogonality yields

    **T_R ≥ (εβ/38) Σ_(c,j) E Var(f|raw complement of that group's two-link stars).**    (2)

This is a genuine bounded-class exposure of the neutral relative-cycle variation at actual degree-two incoming vertices. Any real source fraction in these collectively selected relative variables would contribute to T_R with only polynomial β cost, in addition to original matching factor if using D≥ε_match T_R/K_count (do not call these independent simultaneous gains; this is the nested actual comparison). It avoids demanding gauge-variant coordinate capture at forgotten heads or summing incompatible whole-complement one-link scores. No source amplitude floor, all-good assumption, or uniform exterior independence.

## Remaining red

The true conditional variance on the RHS of (2) has no established lower relative to J. It removes a local common gauge orientation while paying a real relative-cycle (closed by exterior connector) loss, but **does not** cover degree-three incoming corner blocks, all anchored tangent cycles, winding sectors, or assert the canonical source distributes energy among degree-two corners. Actual neutral source propagation/positive-low spectral or information-retention control at physical radius, compatible sufficient shell coverage/variable lower, q>3 matching/cap/hidden/continuum remain open. This is a distinct actual neutral channel exposure result, sharing the prior all-strength pair PI and collective tensorization once, not a charged-mode/gauge-null theorem or physical decay proof. No training or Lean. Independent review requested.
