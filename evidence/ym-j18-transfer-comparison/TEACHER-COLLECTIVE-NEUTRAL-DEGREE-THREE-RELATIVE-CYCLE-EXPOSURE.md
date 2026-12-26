# v66 actual degree-three neutral relative-cycle exposure and redundancy gate

Author: Uncle Ted.

Independent attempt on [actual frozen v66 choice](https://github.com/wwwourstudio/Axiom/commit/fcc2d12567a43895fbf27a493a9415a5e09c2d10), extending checked [v64 two-entering-link neutral relative-cycle exposure](https://github.com/wwwourstudio/Axiom/commit/bbbc83050d60061a2c2ade8accbf8b807f43f316), audit 04f3e8f7, to genuine degree-three outgoing corners. New result: each selected old link exposes a polynomial fraction of the actual canonical variance **conditional on the other two links' retained neutral relative product**, and this compares collective disjoint triads with their common retained relative cycles. A new exact source-specific redundancy gate identifies why this is not yet the full degree-three variation. No local inverse frame or source-relative lower assumed.

## 1. Actual three-entering-link outgoing geometry

Original stationary unpinned Wilson SU(2) μ, β≥2, finite even dyadic spatial periods≥4, all original Euclidean times. True nonwrapping outgoing-origin cube with B_old, old sufficient shell S_R, one-halo enlarged B, reduced E=B∨S_R. Canonical F_i centered neutral, f=P_E F_i=P_Bold F_i, g=P_B F_i, J=||g||², D=||f−g||². Actual v59 matched classes after v63 gauge leaf deletion and retained denominator K; y_c full raw complement of undeleted pairs, T_R=Σ_c E Var(f|y_c).

Take a genuine old interior head v at all three negative spatial faces of a nonwrapped nonsaturated ordinary cube, with actual source halo. Exactly three old exterior raw links q_1,q_2,q_3 enter v (positive orientations from the respective outside normal origins). No old exterior outgoing link or temporal incoming link incident at v, since v and its temporal neighbors are in the spatial base; all other incident raw edges hidden by the outgoing definition. Each q_i lies in S_R because of a genuine crossing plaquette with an adjacent hidden outgoing link, e.g. in the time direction. Any pair q_i,q_j shares exactly one elementary plaquette, the square with common head and other three vertices outside; all four positive-oriented raw origins in that square are outside. Thus the three pairwise plaquettes are old, and no one plaquette contains all three. All other terms for a selected q_i involve only it among the selected three, and have other raw arguments fixed. These two-link shared plaquettes are genuine corners, not synthetic triangles or an assumption of flat gauge field.

Condition y on full original raw complement of q_1,q_2,q_3. At fixed y, their actual positive finite DLR density relative product Haar is

    π_y(q_1,q_2,q_3) ∝ exp β[
        A_1·q_1 + A_2·q_2 + A_3·q_3
        + Σ_(i<j) Re(q_i q_j^-1 C_ij)],                    (1)

where |A_i|≤4 (four other incident plaquettes), C_ij genuine fixed unit quaternion connector products determined by y (orientation/cyclic conjugation chosen consistently). Each Re(q_i q_j^-1 C_ij) is the actual closed common-head plaquette trace. The conditional exterior geometry need not make C_ij aligned or commute.

Local gauge at v acts by simultaneous right multiplication q_i→q_i k^-1 and fixes every other old exterior raw link. Thus actual f, gauge invariant under the original local action, depends at fixed y only on z_2=q_2 q_1^-1,z_3=q_3 q_1^-1, not on v0=q_1:

    f = φ_y(z_2,z_3).

As in the checked degree-two result, choose bounded measurable old-coordinate version of f, transfer each fixed group invariance to Haar-a.e. conditional coordinates by true positive finite DLR, and average over the compact actual gauge group using Fubini. In transformed coordinates this average removes v0 and equals original f a.s. No assumed independence of hidden fields or arbitrary source neutrality beyond actual canonical gauge invariance. This version extends jointly to finitely many distinct such heads by averaging their disjoint old-exterior actions.

## 2. Retaining one neutral relative product leaves a genuine pair channel

The change (q_1,q_2,q_3)=(v0,z_2 v0,z_3 v0) preserves product Haar on all three factors. Fix z_3. The first and third fixed-field terms combine as L(z_3)·v0 with L(z_3)=A_1+z_3^-1 A_3, |L|≤8. Two plaquette terms involving q_2 become linear in z_2 (one involves q_1, another q_3), with sum C(z_3)·z_2, |C|≤2; third plaquette fixed. The remaining q_2 field is A_2·(z_2 v0). If A_2≠0 set c=|A_2|≤4, a=A_2/c, w=a v0^-1. Quaternion cyclic trace gives A_2·(z_2 v0)=c z_2·w, and L(z_3)·v0 becomes L'(z_3)·w, |L'|≤8, via fixed Haar-orthogonal map. If c=0 the same with arbitrary isometry and zero interaction. Hence the **actual conditional law given y,z_3** is a bounded-coupling two-quaternion channel

    π(dz_2,dw|y,z_3) ∝ exp β[C(z_3)·z_2+L'(z_3)·w+c z_2·w] σ(dz_2)σ(dw).

No integration of an arbitrary fake exterior: this is exact conditional change of variables in (1). At fixed y,z_3 canonical f depends only on z_2. Retaining w and z_3 is exactly retaining the actual original pair (q_1,q_3), since the maps are invertible at fixed y. Thus q_2-only innovation conditioned on actual other raw data equals this genuine z_2→w conditional channel loss.

The already checked v58 uniform all-row polynomial channel extends to these bounded coefficients by the same constants argument (also used in v64): the actual marginal w log-density is βL'·w+logZ(β|C+c w|); radial factor increasing concave in its axis coordinate, and its one-sided outward radial derivative bound on nonnegative directions is ≤β min(|C|,c), linear field ≤8β. Same disk/circle marginal PI Cβ with absolute constants for these bounded fields; posterior derivative bound βc Cov with bounded c. Thus centered squared-correlation norm ≤1−εβ, εβ≥c₀β^-3, and no good-field assumption. This is not a new PI proof. Applying it to true φ_y(·,z_3) and integrating actual y,z_3 yields

    **E Var(f|raw complement of q_2) ≥ εβ E Var(f|y,q_3 q_1^-1).** (2)

The analogous inequality holds for each selected q_j by choosing a different common pivot among the other two; the retained neutral product is between those other two. No assertion that it pays full three-link joint variance. The conditioning on that retained relative cycle is essential: in degree two there is only one relative variable, but here the source can genuinely depend coherently on both.

## 3. Collective conditional relative-cycle exposure with actual matched classes

Distinct degree-three interior heads have disjoint incoming exterior raw triples (positive head unique). Color their triple blocks to avoid any shared raw link or cross-block plaquette incidence: each raw link has neighborhood of ≤19 including self and each belongs to at most one triple, so closed block conflict neighborhood ≤57. A deterministic countable greedy coloring uses ≤57. Refine by original actual matched class c of a selected q_j within each star. Since each pair of three shares a plaquette, at most one selected link from a star belongs to any one original matched class. Such a group (c,k) thus has one chosen q per star, all chosen q among the actual undeleted class c; stars conflict-free within group. Distinct groups may share a star or raw complement; no independence between groups asserted.

Given y=full raw complement of all three-link stars in this group, actual finite DLR factors into their genuine rows (1), countably by finite cylinder marginals and true tower. Within each star choose the other two links as the retained pair, one common pivot and their relative product t_i. Further conditioning on all t_i retains product across star rows, since t_i depends only on that star's variables conditional on y. In each transformed row the actual canonical source is independent of the common orientation w_i and depends on the list of unretained relative coordinates z_i and retained t_i. The group is a collection of the genuine bounded-coupling pair channels of §2; the actual canonical mixed dependence among z_i is unrestricted.

The checked v58 product centered-channel comparison via conditional ANOVA yields

    I_(c,k)=E Var(f|y, all retained raw pairs in this group)
       ≥ εβ E Var(f|y, {t_i retained relative products}).

For countable groups apply finite relative-coordinate cylinder approximations in L² given y,{t_i}, then pass using conditional contraction; actual full original time is retained. The left conditioning field is exactly full raw complement of chosen q_j from these stars, and contains the actual y_c (which removes all class selected old/private variables). Thus E Var(f|y_c)≥I_(c,k). Taking average over at most 57 refinements per class and summing c gives the actual collective criterion

    **T_R ≥ (εβ/57) Σ_(c,k) E Var(f|y_(c,k), all retained pair relatives).**  (3)

No summing incompatible singleton full complements or treating distinct relative cycles as independent outside the true product conditional geometry. This covers degree-three actual conditional-cycle variation, not a lower on the full neutral source variation J. If an actual weighted collective variance fraction of J were established for these groups, it would give the known paid matched-class decrement; no such fraction inferred here.

## 4. Exact genuine relative marginal and the remaining canonical redundancy

For one star, the joint marginal of both relative quaternions z_2,z_3 after integrating the true common orientation v0 follows directly from (1):

    π_y(dz_2,dz_3) ∝ exp β[Re(z_2^-1 C_12)+Re(z_3^-1 C_13)
                                      +Re(z_2 z_3^-1 C_23)]
                      Z(β|A_1+z_2^-1 A_2+z_3^-1 A_3|) σ(dz_2)σ(dz_3).

Here Z is the true unit S³ vMF partition function, all field factors in y. This is a genuine correlated relative-cycle distribution. There is no reason to factor it into independent neutral relative rows, and the previous pair-conditioned inequality does not assert one.

At fixed y let h=f−E[f|y], V_y=E[h²|y]. The three retained relative products t_j=q_k q_l^-1 (other two indices for each j) correspond to z_2,z_3,z_2 z_3^-1 up to inverses. Write h_j=E[h|y,t_j], Δ_j=E[(h−h_j)²|y]. These are actual conditional canonical redundancy directions. Each §2 q_j innovation lower bounds εβ E Δ_j. Their ordinary conditional L² correlations satisfy exact elementary constraints:

    ||h_j||²=V_y−Δ_j,
    ||h_j−h_k||≤√Δ_j+√Δ_k,
    **⟨h_j,h_k⟩_y ≥ V_y−Δ_j−Δ_k−√(Δ_jΔ_k).**                (4)

Thus when V_y>0 and Δ_j,Δ_k≤η V_y with η<1/3, their normalized conditional correlation is at least 1−3η (since numerator nonnegative, denominator ≤V_y). On the single star, q_j belong distinct original match classes (each pair shares a plaquette), so T_R≥εβ Σ_j EΔ_j using separate class upper budgets without adding within a class. Consequently if full actual neutral source variation on these star variables is large but the paid three conditional innovations small, its conditional projections onto these genuinely different relative products must be almost the same canonical predictor in the precise sense (4). This is a source-specific redundancy gate, not an exhibited example of such redundancy in the true law. The stronger bound on conditional covariances in the actual displayed relative-pair law, or another physical exposure method, is necessary before replacing the RHS of (3) by full joint neutral variance. Do not assume product or generic approximate tensorization of relative cycles just because the common orientation has been removed.

## Remaining physical gate

Actual degree-three corner conditional neutral exposure is now a true bounded-coupling pair comparison, collectively paid with bounded grouping where applicable. The source response may still be redundant through the retained relative products, and the actual conditional variance fraction relative J is not proved. Anchored tangential and winding sectors remain separate. No assumed J/A_h floor, generic field gap, artificial independence, repeated inverse-conditioning claim, training or Lean merge. Physical alltime matching and cumulative q>3, cap/hidden/continuum and mass gap remain open. Independent review requested.
