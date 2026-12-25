# Independent teacher-problem sibling: gauge-pruned endpoint expansion and the exterior cycle covariance obstruction

Author: Uncle Ted.

**Provenance.** Independent second execution of the exact learned predictive teacher's problem-only directive [52084c2d5c8b33ae815c527a72ead6c641b282ab](https://github.com/wwwourstudio/Axiom/blob/52084c2d5c8b33ae815c527a72ead6c641b282ab/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v1/teacher-next-problem-decision.json), R-FORCE-AT: actual conditional Wilson fiber force-class AT with \(C=o(L/\beta^2)\), or exact obstruction. The teacher supplied the problem, not this proof method. This is a worker-authored independent analytic attempt, not a continuation of a queued tactic-selected sibling. Actual geometry and conditional endpoint factorization from [R-FORCE-AT-D1](R-FORCE-AT-D1-EXTERIOR-SCORE-DECOMPOSITION.md) are used at their proved scope. No new native Lean compilation.

## 1. Actual marginal expansion and gauge pruning

Use the pure SU(2) finite periodic Euclidean Wilson law, full spacetime gauge variables (no gauge-fixing substitution), source retained disjoint straight paths of length \(L\) with globally noninteracting selected interiors after endpoint trimming. Let \(\xi\) denote exterior nonselected link configuration. Under exact disintegration the source endpoint products \(V_c\) are independent conditional on \(\xi\), with smooth positive Haar densities \(q_c(V_c\mid\xi)\) obtained from actual independent vMF selected links and fixed exterior path multipliers. Let \(\nu(d\xi)\) be the *actual marginal exterior law before pinning the source endpoint variables*. Then the actual pushforward density of source retained links is

\[
p(V)=\int\prod_{c\in E} q_c(V_c\mid\xi)\,d\nu(\xi).
\]

Retained graph \(E\) consists of oriented coarse path edges; the normalized Haar reference is the product over those edges. Set \(\phi_c(V_c,\xi)=q_c(V_c\mid\xi)-1\); each centered in its own Haar variable. From the proved path amplification, if the one-coordinate conditional log oscillation is at most \(\delta\) and the normalized density integrates to 1, then

\[
e^{-\delta}\le q_c\le e^\delta,\qquad
|\phi_c|\le\varepsilon:=e^\delta-1.
\]

At fixed exterior, the selected-only endpoint twist gives the earlier slope bound \(\|\nabla\log q_c\|\le G:=\sup_c\sqrt{12\beta\delta/m_c}\), where \(m_c=L-O(1)\) is selected-path length. Consequently \(\|\nabla_{V_c}\phi_c\|\le B:=e^\delta G\). These actual constants tend very rapidly to zero in the stated amplification regime \(\beta=O(\log L)\).

Introduce **formal interpolation markers** \(t_c\), not time or additional physical coupling:

\[
p_{\mathbf t}(V)=\int\prod_c(1+t_c\phi_c(V_c,\xi))\,d\nu(\xi)
=\sum_{S\subseteq E}t_S\psi_S(V_S),\qquad
\psi_S=\mathbb E_\nu\prod_{c\in S}\phi_c,\quad t_S=\prod_{c\in S}t_c.
\]

This is an exact finite polynomial. Each \(\psi_S\) vanishes upon integrating any one edge in \(S\) against its Haar law, and \(\|\psi_S\|_\infty\le\varepsilon^{|S|}\). For a coarse vertex gauge choice \(g=(g_x)\), source endpoints transform as \(V_c\mapsto g_xV_cg_y^{-1}\). Extend \(g\) to a genuine fine spacetime gauge transformation, identity at other vertices. The retained path products are gauge covariant. The original Wilson/Haar law is invariant and the selected set of links is preserved. Thus the exterior marginal \(\nu\) is invariant; conditional density covariance follows by the actual Haar variable change and exact smooth density version:
\[
q_c(g_xV_cg_y^{-1}\mid g\xi)=q_c(V_c\mid\xi).
\]
Consequently \(\psi_S(V_S)\) is invariant under independent gauge rotations at the incident coarse vertices. This statement uses the unpinned exterior marginal; if additional pins or gauge conditions are imposed, one must separately check the gauge transformations preserve them.

**Exact leaf cancellation:** if the subgraph \(S\) has a degree-one vertex, a gauge rotation there changes only the sole incident edge variable within the arguments of \(\psi_S\). Haar left/right action is transitive, so \(\psi_S\) is independent of that edge. Its Haar mean is zero; hence \(\psi_S\equiv0\). In particular every nonempty forest support vanishes. The retained marginal on any forest subfamily is exactly product Haar. More generally nonzero expansion terms have no degree-one vertices. This does *not* eliminate arbitrary bridge edges joining cycles: relative conjugacy between two loops can depend on the bridge. The support condition is the absence of leaves, not necessarily a union of vertex-disjoint cycles.

## 2. Disconnected-cycle coefficient = actual exterior mark covariance

Let \(C,D\) be vertex-disjoint simple cycles, each finite in the coarse graph. Select only the squarefree monomial supported on \(C\cup D\) in the formal Taylor series \(\log p_{\mathbf t}\) about all \(t_c=0\); the constant term is 1, so this is algebraically well-defined at any finite volume. Among proper nonempty subsets of a simple cycle every subset has a degree-one vertex. Among subsets of \(C\cup D\), the only nonempty leafless ones are \(C,D,C\cup D\). The coefficient of \(t_{C\cup D}\) is therefore exactly

\[
[t_{C\cup D}]\log p_{\mathbf t}=\psi_{C\cup D}-\psi_C\psi_D.
\]
Indeed only the linear and quadratic terms of the formal log contribute; two possible ordered decompositions in the quadratic term cancel its factor \(1/2\). Repeated powers cannot contribute to a squarefree monomial.

To identify genuine gauge-invariant **exterior marks**, define
\[
A_C(V_C,\xi)=\int\prod_{c\in C}\phi_c(V_c,g\xi)\prod_{x\in\mathrm{Vert}(C)}dg_x
\]
(where \(g\) is identity away from those coarse vertices), and similarly \(A_D\). At any fixed \(V_C\), \(A_C\) is invariant under arbitrary fine spacetime gauge transformations of the exterior coordinates: covariance of \(q_c\) at endpoints makes transformations away from them leave factors unchanged; endpoint transformations are integrated by independent Haar. Each \(q_c\) depends on exterior staples of its selected path links and fixed unselected path segments, not on distant exterior coordinates. Gauge averaging changes values only on this existing set, so \(A_C\) is a bounded local gauge-invariant exterior mark supported on the fine plaquette-star neighborhoods of paths in \(C\). For a single coarse elementary plaquette this support is of bounded physical scale \(La\) (and one fine-time layer on either side for temporal staples).

Because the two coarse vertex sets are disjoint, the independent endpoint gauge averages factor when applied to their joint product. Invariance of the actual exterior marginal gives \(\psi_C=\mathbb E_\nu A_C,\ \psi_D=\mathbb E_\nu A_D,\ \psi_{C\cup D}=\mathbb E_\nu(A_C A_D)\). Hence

\[
\boxed{[t_{C\cup D}]\log p_{\mathbf t}
=\operatorname{Cov}_\nu(A_C(V_C,\xi),A_D(V_D,\xi)).}
\]

This is a genuine reduction to an actual exterior covariance; no fictional edge-independent exterior law. Uniform norm bounds are
\[
\|A_C\|_\infty\le\varepsilon^{|C|},\qquad
\|D_e A_C\|_\infty\le B\varepsilon^{|C|-1}\quad(e\in C,\ \|D_e\|=1).
\]
Differentiation under compact finite Haar expectation is legitimate. For \(e\in C,\ f\in D\), the mixed directional derivative of the displayed coefficient equals \(\operatorname{Cov}_\nu(D_e A_C,D_f A_D)\), bounded in absolute value by \(2 B^2\varepsilon^{|C|+|D|-2}\). The bound is very small in \(L\), but does not decay with the separation of disjoint cycles at fixed regulator. Connected leafless supports spanning the distance are separately suppressed by their length; **disconnected cycle coefficients need exterior spatial covariance control**, even at the first possible nonlocal order.

## 3. Matching exact unresolved force operator, not just formal marks

At \(\mathbf t=\mathbf1\), the true fixed-source posterior is
\[
d\nu(\xi\mid V)=p(V)^{-1}\prod_c q_c(V_c\mid\xi)d\nu(\xi),
\qquad r_c=-\nabla_{V_c}\log q_c(V_c\mid\xi).
\]
For distinct edges \(e\ne f\) and fixed unit left-invariant directions,
\[
D_eD_f\log p(V)=\operatorname{Cov}_{\nu(\xi\mid V)}
(D_e\log q_e,D_f\log q_f).
\]
This follows by exact normalized differentiation; no direct mixed derivative of \(\sum_c\log q_c\). It is precisely an off-diagonal entry of the exterior residual force covariance isolated in R-FORCE-AT-D1. Thus the vertex cancellation and cycle coefficients identify an actual first connected-exterior-covariance gate, not a new substitute transfer.

The formal log expansion near zero does **not** establish convergence at \(\mathbf t=\mathbf1\) uniformly in arbitrary volume: fixed small per-edge amplitudes do not control the sum of disconnected correlated clusters or complex zeros. A uniform summable bound on actual exterior connected marked cumulants and their derivatives (or directly the posterior covariance operator above) would be enough to revisit a gauge-pruned cluster estimate. No such weak-coupling bound obtained here. In particular \(\sum_f|\operatorname{Cov}(r_e,r_f\mid V)|\) is the real nonuniform summation, not controlled merely by an arbitrary fixed number of very small coefficients.

## 4. Exact structural countermodel with genuine vMF-convolution path factors

The following is **not the Wilson exterior law**; it tests whether the proved structural inputs alone can imply volume-free residual covariance. It strengthens a generic latent mixture by requiring every endpoint factor to be an actual product of vMF-link convolutions and exact local endpoint gauge covariance.

Use \(M\) mutually vertex-disjoint identical simple coarse cycles of length \(\ell\ge3\) in a large finite graph. Other edge factors may be Haar. Draw one global latent \(\sigma\in\{0,1\}\) with fixed probability \(1/2\) each, and independent SU(2) Haar vertex gauges \(g_x\). Let \(h_\kappa\) be the strictly positive central vMF density \(\propto\exp(\kappa\,\mathrm{Re}\mathrm{tr}(u)/2)\) for any fixed \(\kappa>0\). For each cycle edge \(c:x\to y\), define
\[
q_c(V_c\mid \sigma,g)=
\begin{cases}
1 &\sigma=0,\\
h_\kappa^{*L}(g_x^{-1}V_c g_y)&\sigma=1.
\end{cases}
\]
Conditional on \((\sigma,g)\), endpoint variables are independent. Each density is exactly the convolution of \(L\) vMF factors with endpoint rotations (rotated vMF remains vMF by orthogonal left/right quaternion multiplication). It obeys the same local gauge covariance and convergence to Haar: for fixed \(\kappa\), \(h_\kappa\ge c H\) with \(0<c<1\); the residual weight in \(h_\kappa^{*L}\) is \((1-c)^L\), and retaining one smoothing factor gives proportional sup-norm decay. Thus even extremely close-to-Haar conditional path laws do not prevent this example.

Integrating independent \(g_x\) around a simple cycle, the resulting density relative to product Haar of its edge variables is \(P(W_C)=h_\kappa^{*\ell L}(W_C)\), where \(W_C\) denotes its oriented product. One can see this by generating independent \(u_e\) with central law \(h_\kappa^{*L}\), setting \(V_e=g_xu_eg_y^{-1}\), and integrating: the gauge action is transitive on fixed cycle conjugacy classes, the product has central convolution law, and the reference Haar product has Haar holonomy. Equivalently repeated changes of gauge variables give the convolution identity. Vertex-disjoint cycles are independent conditional on \(\sigma\) after integrating gauges. Their distributions are product Haar when \(\sigma=0\), product cycle densities \(P\) when \(\sigma=1\).

The smooth central probability density \(P\) is nonconstant: the fundamental normalized SU(2) character \(\chi(u)=\operatorname{Re}\operatorname{tr}u/2\) has strictly positive \(h_\kappa\)-expectation for \(\kappa>0\) by pairing \(\chi=x\) and \(\chi=-x\) under Haar. For central law, its representation Fourier multiplier is scalar \(\mathbb E\chi>0\); the \(\ell L\)-fold convolution has multiplier \((\mathbb E\chi)^{\ell L}>0\), whereas Haar multiplier is zero. Thus \(\min P<1<\max P\). By the regular value theorem and Sard's theorem, choose a small \(s>0\) such that both \(e^s,e^{-s}\) lie in the range of \(P\) and are regular values (critical values are null, the smooth inverse-exponential change preserves null sets on a compact neighborhood of 1). Choose \(W_\pm\) at these levels. Then
\[
b:=\min(\|\nabla\log P(W_+)\|,\|\nabla\log P(W_-)\|)>0.
\]

For even \(M\), pin the actual cycle products in this countermodel with half \(W_+\), half \(W_-\) (choose one path edge accordingly, all others identity). The likelihood product under \(\sigma=1\) is exactly \(\prod_C P(W_C)=1\), so the posterior of the fixed-prior latent conditional on this endpoint configuration is exactly \(1/2\). Positive smooth densities make this a legitimate pointwise conditional version.

Take a single edge in each cycle and an actual unit left-invariant tangent direction there whose action on \(-\log P(W_C)\) is at least \(b\) (the cycle product map in a single edge is an isometry). Form the collective direction \(X\) with component that unit direction divided by \(\sqrt M\), zero elsewhere; \(\|X\|=1\). Conditional mean residual of this direction, given \(V,\sigma=0\), is zero. Given \(V,\sigma=1\), it is at least \(b\sqrt M\), by the exact Fisher identity after integrating endpoint gauges. Total covariance then gives
\[
\operatorname{Var}(r_X\mid V)\ge
\operatorname{Var}\big(\mathbb E[r_X\mid V,\sigma]\mid V\big)
\ge\frac14 M b^2.
\]
For each fixed \(L\) the number \(b>0\) may be extremely small, but \(M\) can grow arbitrarily large. Hence no bound uniform in arbitrary volume follows from local vMF convolution amplification, zero-tree gauge pruning, product conditional factorization and gauge covariance alone. The cycles can all be contractible, so winding blindness does not explain this obstruction. This is a **logical countermodel**, not actual weak-coupling Wilson exterior correlations or a counterexample to the desired mass gap; extra physical locality/mixing of \(\nu\) may yield the needed estimate.

## 5. Outcome

Proved exact actual Wilson gauge pruning, exact disconnected-cycle marked covariance coefficient and its mark norm/geometry, and identification of the true posterior residual covariance entry. The remaining force-class AT/volume-uniform physical decay claim is not proved. The obstruction shows why even the additional true gauge covariance and path convolution structure do not remove the exterior correlation gate without actual control of gauge-invariant exterior cycle mark cumulants/posterior correlations. No physical-time uniform exponent derived, no full-field gap or continuum existence claim.
