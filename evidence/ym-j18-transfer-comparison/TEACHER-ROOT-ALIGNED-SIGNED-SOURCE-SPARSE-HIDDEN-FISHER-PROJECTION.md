# JEPA v54 — actual root-aligned source score and sparse hidden Fisher projection

Author: Uncle Ted.

Independent attack on [actual saved v54 decision](https://github.com/wwwourstudio/Axiom/commit/5730c5120e9efa056c612431844867d33542f0a1), inheriting the genuine original-law [single-root collar ladder](https://github.com/wwwourstudio/Axiom/commit/5a7f3b2fdf5ccbb2b079a23968f64421a7d03fdf) and [v52 signed collar](https://github.com/wwwourstudio/Axiom/commit/5540bf962091bbf5b25257fe7cabb2520fcce941). A source-tested root direction avoids cancellation of different exterior signed signals. Hidden DLR score addition leaves that true source pairing unchanged, but its conditional squared cost is an exact sparse Fisher quadratic, rather than an absolute sum of all side torques. Its optimal projection and a genuine single-root stiffness obstruction are below. No actual relative source lower or physical decay theorem.

## 1. Actual source-aligned test, no hidden derivative of its coefficient

Original stationary unpinned Wilson SU(2) μ, β≥2, finite even dyadic spatial periods and original Euclidean-time stationary limit. True nested old f=P_Bold F_i, g=P_B f=P_B F_i, D=E V, V(B)=Var(f|B), J=||g||². Use genuine flat nonsaturated outgoing exterior root e₀ (positive tangent direction2) with exactly one inward crossing p₀ meeting hidden e₁ and five other fully B-known returns. Choose finite nonwrapping H of genuinely hidden parallel direction2 links including e₁ but disjoint actual old sufficient-shell support; e₀ and H coordinates do not enter f functionally. The old source and g are measurable in Y=full raw complement of H, B⊂Y. All transverse connectors for the parallel edge graph are fixed in Y. H may be the v53 single-root ladder; no claim any physical thickness is admissible.

Let G(B) be the actual 3-vector of ∇_(e₀)g in the fixed orthonormal left-Killing tangent basis. Define measurable unit direction x₀(B)=G/|G| on |G|>0, zero otherwise, and root skew generator L_(x₀). This is a genuine test *of the actual source*, not a preassigned coherent directional sum. At fixed B freeze x₀ and define S₀=βD₀ τ_(p₀) with that root generator. The actual separated Bayes derivative gives

    E[(f−g) S₀|B]=|G(B)|.                                  (1)

The B-dependent vector is only a pointwise tangent pairing, not differentiated. It is fixed under all H variations, so hidden DLR identities incur no derivative of x₀ even if this root test is merely measurable. Root itself is never integrated by parts. In particular there is no unaccounted derivative of a source-aligned root coefficient in the calculations below.

For hidden links u∈H, let X_u be any bounded imaginary-quaternion coefficient measurable in Y (potentially depending on actual full connectors, actual B, and fixed old source); set A_u=L_(X_u), D_H=Σ_u D_u. Each is a Haar divergence-free Killing field and its coefficient is constant when *any* varied link in H changes. Let Φ_H=Σ_(p incident H) τ_p with each plaquette once. The actual conditional H law given Y has density proportional to exp(βΦ_H) against product Haar. Define S_H=βD_H Φ_H. Then E[S_H|Y]=0 by compact Haar integration by parts, so E[(f−g)S_H|B]=0 (f−g Y-measurable). Thus (1) holds also with S₀+S_H. Conditional Cauchy gives

    |G|² ≤ V(B) E[(S₀+S_H)²|B].                            (2)

This does not equate actual signed response with its upper variance cost. It preserves a noncancelling actual root signal on the LHS. No new dependence of old f on hidden variables is allowed.

## 2. Exact conditional score squared identity and sparse optimal projection

Conditional on Y all coefficients are fixed. For any smooth H-variable Z, actual normalized DLR/Haar IBP is E[Z S_H|Y]=−E[D_H Z|Y]. Hence

    E[(S₀+S_H)²|Y]
       = E[S₀²−2D_H S₀−β D_H²Φ_H|Y].                     (3)

The root derivative below is *only frozen-coefficient algebra at the current Y*, not a differentiable vector field on exterior B or an exterior IBP. Root e₀ touches H only through p₀, and X₀=x₀ has frozen norm 0 or1. Its frozen second derivative is D₀²τ_(p₀)=−|x₀|²τ_(p₀). Since frozen D₀ and hidden D_H commute on raw coordinates, 2 D_H S₀=2β D_H D₀Φ_H. Rearranging (3) yields

    **E[(S₀+S_H)²|Y]
       = E[S₀²−β |x₀|² τ_(p₀)+β Q_X |Y],**
    Q_X=−(D₀+D_H)²Φ_H                                  (4)

using only frozen coefficients for this last algebraic Hessian. Equation (4) is a source-aligned *squared* score cost with a genuine subtraction of the root trace. It is not the sum of absolute face costs of v53.

There is an exact optimal conditional choice. Use the fixed three left basis generators per hidden link indexed i=(u,a), and define actual scores S_i=βD_iΦ_H. Set

    M_(i,j)(Y)=E[S_i S_j|Y] = −β E[D_i D_j Φ_H|Y],
    b_i(Y)=E[S_i S₀|Y] = −E[D_i S₀|Y],
    C₀(Y)=E[S₀²|Y].

All hidden S_i centered; M positive semidefinite. M is exactly sparse on the actual parallel-link transverse nearest-neighbor graph: if u≠v and no plaquette contains both, D_i D_jΦ_H=0 pointwise. The diagonal/same-coordinate blocks are the actual conditional generator response; no commuting same-coordinate derivative assumption is needed, since the covariance formula makes the entries symmetric. Likewise b is supported on e₁ because that is the sole hidden link in p₀. In the actual transported root generator direction at e₁, the identity D₁D₀τ=|x₀|²τ gives the corresponding b component −β |x₀|² E[τ_(p₀)|Y]. Other components are genuine conditional directional responses, not discarded.

For fixed Y, b is in range M: any null vector a has E[(a·S)²|Y]=0, so a·b=0 by actual CS. The conditional constrained score cost therefore has exact infimum

    **C_*(Y)=inf_X E[(S₀+X·S)²|Y]
            = C₀(Y)−b(Y)^T M(Y)^+ b(Y) ≥ 0.**            (5)

This is the actual Schur-complement/pseudoinverse residual of the hidden score family. M may degenerate; no uniform inverse, gap or exchange of optimizer limits is assumed. To justify applying (2) to its infimum without unbounded coefficients, enumerate rational vectors with zero first, take finite minima successively with a measurable first minimizing index given Y. Each finite choice is bounded, Y-measurable, legitimate for hidden DLR and costs ≤C₀. Continuity of the finite quadratic gives pointwise decreasing minimum to (5). Conditional tower in (2) and dominated convergence (C₀≤β², V integrable) yield

    **ℰ=E|G|² ≤ E[V(B) C_*(Y)].**                         (6)

No need for each optimized X to be smooth in the other raw variables: only held-fixed H variation appears. A necessary true condition for actual ℰ≥cβJ is E[V C_*]≥cβJ; actual upper on this genuine cost would conversely bound ℰ. Since f−g is Y-measurable, the signed source pairing is unchanged for every such choice, but (5) alone supplies no lower on that pairing. In particular hidden score projection does not remove the actual conditional mean E[S₀|Y] (each S_i has mean zero); C_*≥|E[S₀|Y]|² by Jensen. The mean-source correlation still needs control, not just private variance. Formula (5) is a genuine new finite sparse source-tested criterion; neither M nor its inverse has been replaced by a free spin model or assumed uniform coercivity.

## 3. Actual covariant stiffness and the single-root geometric obstruction

For each actual parallel-link edge p joining u,v (u or v in H), write τ=q_u·O_uv q_v, O=L_aR_b actual true transverse connectors, q_w unchanged for exterior w. Use x_u=X_u if hidden, x₀ at root, zero other exterior. Let y=Ad_a x_v so O L_(x_v) O^-1=L_y and w=Oq_v. For this single edge the frozen Hessian contribution in (4) is exactly

    −D_total²τ
      = (|x_u|²+|y|²)τ − 2(L_(x_u)q_u)·(L_y w)
      = |x_u−y|² τ + 2 q_u·L_(x_u×y)w.                 (7)

The last equality follows from the imaginary quaternion product x_u y=−x_u·y+x_u×y and skewness. The cross term is bounded by 2|x_u×y|√(2d_p) because L_(cross)w tangent to w. Matching transported generator coefficients yields exactly zero internal contribution; boundary X=0 yields scalar stiffness |x_u|²τ. All fields actual in the original law.

The exact conditional score criterion thus pays actual signed cross terms and weighted trace stiffness. A simple uniform pointwise upper is

    Q_X ≤ Σ_p |x_u−Ad_a x_v|²
                +2√2 Σ_p |x_u×Ad_a x_v|√d_p.

It cannot be made arbitrarily small merely by choosing a long smooth root taper with all other exterior coefficients zero. There is a genuine local graph obstruction even before dealing with cross terms. Because root is on the ordinary flat face, away from corners in transverse direction3, take its neighboring exterior parallel link e₀' one step direction3 and adjacent inward e₁'. These are actual distinct links; e₀' is B-retained and unvaried. The three shared edges of the transverse square path

    e₀ → e₁ → e₁' → e₀'

are actual Wilson plaquettes. e₁' may or may not belong to H, but a vertex not varied has coefficient zero. If e₁' not varied the last edge contributes zero and can be included as such. Every other path edge has a varied hidden endpoint except that harmless zero edge. For each, adjoint transport is orthogonal and

    ||x_u−Ad_a x_v|| ≥ ||x_u|−|x_v||.

Telescoping scalar norms along the path from |x₀| to zero then Cauchy give

    **Σ_(p incident H) |x_u−Ad_a x_v|² ≥ |x₀|²/3.**      (8)

This holds for arbitrary actual connector-dependent choices and any admissible finite patch size with a single source-aligned nonzero exterior root and zero neighboring exterior coefficients. In the v53 ladder with only spine link at layer1, the immediate side boundary is even present; the path argument also covers wider hidden patches. No conditional distribution or proxy graph replaces the actual Wilson plaquette geometry.

Equation (8) is a precise obstruction only to driving the *deterministic nonnegative stiffness envelope term* to o(1) by collar depth/width taper. It is NOT a lower bound on the signed Q_X of (7), on the actual conditional M or on C_*: traces may be negative, cross terms may cancel and the root trace subtraction in (4) matters. It does not rule out actual sparse Fisher cancellation or source-tested multiple exterior roots. Aligning multiple roots would require genuine B-measurable directions and paid coherent source pairing and geometry; one cannot simply infer it from each separate gradient. This distinction avoids interpreting a true geometry obstruction as a physical nondecay theorem.

## 4. Scope

New root-aligned actual conditional score test and exact local sparse Fisher projection are independent of the previous absolute curvature×face bounds, and retain the actual signed hidden mean. The genuine effective stiffness/Schur residual under true original measure, and especially the correlation of old source with remaining hidden mean or another true source-relative decrement, remain unproved. No supposed J/A_h floor, physical shell coverage, q>3 matching/cap/hidden/continuum or mass gap. No new training or Lean. Independent audit requested.
