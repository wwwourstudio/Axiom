# JEPA v55 — actual old-source adjoint derivative: connector-frame stabilizer restriction

Author: Uncle Ted.

Independent attack on [actual v55 selection](https://github.com/wwwourstudio/Axiom/commit/d2853aed7d28b3159ad31d0776fa578cc932bdc1), inheriting [true old-shell derivative criterion](https://github.com/wwwourstudio/Axiom/commit/aa8fb398954f40d042067fc8a683c499509a040c). Chip independently obtained the fixed-frame forgotten-vertex gauge selection; see [bb9a40f8](https://github.com/wwwourstudio/Axiom/commit/bb9a40f8bb4e97c45b8bbaf881b8078fb52cdace). Count that local gauge annihilation once. Here apply the conditional stabilizer at the **joint frame information** B,C, not just B, to actual old predictor derivatives. This identifies exactly why an unanchored finite connector forest cannot rescue the fixed-frame derivative and gives a rank-sensitive necessary survival condition for legitimate connector-dependent frames. Inherited compact graph-stabilizer mechanism, not a new physical gap or independent contraction.

## 1. Actual old exterior derivative and admissible frame information

Original stationary unpinned Wilson SU(2) μ, finite even spatial periods, original Euclidean-time stationary limit. Exact canonical neutral gauge-invariant F_i, true nested raw exteriors B⊂B_old; f=P_Bold F_i, g=P_B f, J=||g||², D=||f−g||². Choose eligible true finite old-shell proper-color E⊂B_old\B, disjoint actual original source stencil, as in v54. For each oriented e=(x,y)∈E, write p_e=∇^L_e f in fixed imaginary quaternion basis, existing smooth finite-coordinate posterior version or weak derivative. Invariance of actual F_i, B_old and μ makes f invariant; differentiation gives p_e(kω)=Ad_(k_x)p_e(ω). This can be checked at the smooth representative by differentiation of q_e→k_x q_e k_y^-1, and also for weak derivatives by Haar change of variables. At fixed β the eligible bounded-source posterior derivatives are integrable.

A forgotten vertex means no incident retained raw B edge. Gauge transformations supported on finitely many forgotten vertices fix B pointwise. Hence at forgotten start x, E[p_e|B]=0 exactly by averaging Ad_k over SU2 (no nonzero invariant imaginary vector). In actual separated old/new geometry with a full one-link halo, each old-shell start may be forgotten, so fixed-coordinate projected sum vanishes; for J>0 no positive κβJ fraction can result. This is shared chip selection, neither claim J>0 at every radius nor a conclusion about a genuine random anchored frame.

Now let C be the raw configuration of a **finite graph of actual connector edges outside E** sufficient, together with B, to determine the chosen orthonormal frames R_e=R_e(B,C) (columns imaginary left directions). Any additional gauge-invariant input may also be conditioned on without affecting the argument, but if there are additional noninvariant raw frame inputs they must be included in C. Outside-E condition is essential for the true v54 hidden score eligibility; all frame inputs fixed under every varied E coordinate. No artificial independent connectors or chosen noise. Consider connected components of C with vertices touching B designated anchored: we restrict the compact gauge family to hidden/forgotten vertices, identity at any B-incident vertex. This fixes B pointwise, regardless all original time. The finite family may also act on unconditioned raw links, which is legitimate in actual μ.

## 2. Exact conditional frame-information stabilizer selection

Let m_e(B,C)=E[p_e|B,C] and let K be the finite product SU(2) of gauge rotations at forgotten vertices in C, plus x if x is not already included, identity elsewhere. K acts measurably on C (componentwise by endpoint rotations), fixes B, and actual joint law equivariant; p_e transforms by Ad at x (identity if x not in K). Conditional equivariance for each fixed k gives a simultaneous version via the compact average of any regular conditional expectation m⁰:

    m_eq(B,C)=∫_K Ad_(k_x)^−1 m⁰(B,k·C) dk.

This equals m_e almost surely by the joint change-of-variables conditional identity and Fubini. For completeness, for each fixed k, m⁰(B,k·C)=Ad_(k_x)m⁰(B,C) a.s. under actual joint law; integrate over K. Integrability of m⁰ and compact averaging hold a.s.; the set of finite orbit integrals is gauge invariant, assign zero off it. At every data point admitting the average, change variable k v gives m_eq(B,v·C)=Ad_(v_x)m_eq(B,C). Thus B,C-dependent stabilizers can be used without exchanging a fixed transformation's null set over uncountably many k.

At each actual C, take its stabilizer in K. On the connected component of x, root a spanning tree at x. Along tree edge oriented u→v, data preservation k_u q_uv k_v^-1=q_uv forces k_v=q_uv^-1 k_u q_uv, with corresponding inverse orientation. Thus all component rotations are determined by k_x. For each non-tree edge, consistency iff k_x commutes with the actual based cycle holonomy h_c in the x frame. If there is an anchored vertex, its k must equal identity, so k_x=1 under this restricted compact family. If there is no anchor, every k_x in the common centralizer of the true cycle holonomies is allowed; take rotations identity outside the component. This describes the full relevant stabilizer image at x, not an assumption of simultaneous independent holonomies.

It follows pointwise from equivariance that m_eq lies in the common fixed adjoint subspace of this stabilizer at x. Let P_e(C) be its orthogonal projection. For an anchored component set P=I, which is the no-restriction case of this gauge family. An isolated forgotten x is a one-vertex unanchored tree. The finite unanchored cases are:

- **Tree (or all cycle holonomies central):** root stabilizer all SU2, adjoint fixed subspace zero. Thus m_e=0.
- **Noncentral cycles sharing a common imaginary axis:** centralizer a circle, adjoint fixed subspace that one-dimensional axis; m_e=P_e m_e. The axis is the actual transported holonomy axis, not a prescribed direction.
- **Two noncommuting actual holonomies:** common centralizer is center, adjoint fixed subspace all R³; this selection alone imposes no restriction. The assertion is pointwise conditional on actual holonomies, not a statement that arbitrary chosen cycles must fail to commute.

The projection is measurable: in the unanchored case classify all central, then choose first noncentral axial vector, test commutation with remaining finite holonomies and use its rank-one orthogonal projection if common; otherwise I. These operations on actual raw finite graph data are B,C-measurable.

## 3. Actual frame-dependent projected derivative and necessary rank-sensitive energy

For the true complement-of-E frame R_e, the projected old derivative in that frame is

    p_e^R(B)=E[R_e(B,C)^T p_e|B]
             = E[R_e^T m_e(B,C)|B].

A random frame cannot be pulled outside the conditional expectation. From the stabilizer restriction and P_e B,C-measurable,

    **p_e^R = E[R_e^T P_e p_e|B].**                         (1)

In particular for an unanchored connector tree, any such frame R_e gives p_e^R=0 exactly even if it varies with all tree connector data and even if p_e has nonzero unprojected energy. No finite tree path confined strictly to forgotten vertices can manufacture a gauge-invariant rank-three surviving quantity merely by selecting orientations. With a single common noncentral cycle axis, only the axial component survives; the frame may rotate this fluctuating axis into arbitrary coordinates, so this does not assert a fixed rank-one conditional subspace in B alone. If the finite connector graph contains a true B-anchored path from x (using no varied E edge), the above gauge restriction disappears, not evidence of actual nonzero response.

Conditional Jensen and orthogonality of R_e give the exact necessary energy ceiling

    **Σ_(e∈E) E|p_e^R|² ≤ Σ_(e∈E) E|P_e(C) p_e|².**       (2)

For finite E this is immediate termwise; for a countable E with each actual finite eligible frame graph and valid v54 proper-color support, apply finite subsets and monotone sums, not an infinite gauge product. This is distinct from the previous DLR cost Σ E|p_e^R|²≤6βD: it screens the actual old derivative energy before projecting into B. If all chosen graphs are unanchored trees then the LHS is exactly zero, obstructing the proposed κβJ survival criterion whenever J>0. For unanchored common-axis cyclic families a necessary condition is actual axis-projected old gradient energy Σ E|P_e p_e|²≥κβJ. This condition need not suffice because (1) still averages a genuine signed joint source/connector response. No assertion such a geometry covers the actual whole shell or that any source energy is quantitatively large.

## 4. Scope

The fixed-frame selection is shared with bb9a40f8 and compact stabilizer geometry inherits earlier gauge selection. The distinct refinement is conditional on the **complete finite frame information B,C**, allowing actual unanchored random connector forests and rank-one cycle tests, with exact rank-filtered canonical derivative survival ceiling (2). No independence, arbitrary gauge pin, or proxy source. Actual B-anchored or sufficiently cycle-sensitive frame covariance may survive; its J-relative fraction, genuine physical-scale step coverage, q>3 matching/cap/hidden/continuum all remain open. No physical nondecay or mass gap, no new training/Lean. Independent audit requested.
