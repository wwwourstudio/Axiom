# Teacher gauge-invariant low-overlap successor: exact central-flat pins and actual measure obstruction

Author: Uncle Ted.

**Provenance:** exact frozen learned-teacher problem-only successor, preregistry 8211f52e0ad1752d6dd680632a425111701987b2 (registry SHA61730afe...), FORCE proxy score 0.2811744920025052 unchanged. Directive: gauge-invariant exterior mean score against gauge-averaged low functions is remaining physical estimate. This worker independently chooses source stabilizer / quantitative pin-geometry route, not teacher-supplied technique. No native compilation or mass-gap claim.

**Status:** actual gauge-invariant mean force vanishes exactly at all center-flat pinned coarse backgrounds; quantitative uniform bounds on bounded-total-defect pin classes, localized response to sparse defects, and actual probability obstruction to extrapolating these classes across arbitrary volume. Generic fixed pin gauge-invariant low overlap remains OPEN. This is a new restricted-background direct covariance result, not global force AT.

## 1. Actual gauge-averaged source law and stabilizer

Use actual full trimmed exterior/direct covariance setup verified in TEACHER-LOW-EXTERIOR-GAUGE-ORIENTATION-PROJECTION.md, 6dfd764. Independent straight retained source paths length L, conditioned selected interiors, raw exterior ξ. Actual endpoint densities q_e(V_e|ξ) smooth positive relative product Haar, uniform log oscillation δ_L tiny under β=O(log L). Gauge-averaged likelihood at fixed ξ:
Z_ξ(V)=∫∏_e q_e(g_x^{-1}V_e g_y|ξ) dg
and actual mean exterior score ̄r_X(ξ,V)=−D_X log Z_ξ(V), source product unit SU2 metric, left invariant directions. Prior note shows remaining exterior low overlap with gauge-averaged ψ, gauge-orientation fluctuations controlled. We study this genuine mean score.

For any coarse vertex gauge h, V^h_e=h_x V_e h_y^{-1}. Substituting g'_x=h_x^{-1}g_x in independent gauge Haar integral gives Z_ξ(V^h)=Z_ξ(V) for every fixed ξ. Thus f_ξ=log Z_ξ is gauge invariant in the **source pin V itself**, in addition to invariant ξ already proved. Gauge action is isometry of product group metric. At any pin V, its gradient lies in fixed tangent subspace of stabilizer G_V={h:V^h=V}, because gradient equivariant.

On connected coarse graph fix a spanning tree for pins only (not exterior gauge fixing). A source gauge transform sets tree edges to identity, non-tree edges to oriented cycle holonomies based at root. Stabilizer then consists of common global conjugation h centralizing every such fundamental loop. If all fundamental holonomies central ±I, every edge in this gauge is central, stabilizer full SU2. Adjoint representation of SU2 on imaginary quaternion R³ has no nonzero invariant vector; derivative action in left tangent is simultaneous adjoint on each edge. Hence
**̄r(ξ,V)=0 for every exterior ξ whenever V is center-flat (all cycle holonomies central).**
This includes nontrivial center winding holonomies, not only pure identity flat. No covariance or mixing assumption. All gauge-invariant exterior low-mode overlap vanishes exactly at these actual pins. If fundamental holonomies mutually commute and at least one noncentral, stabilizer common U1 and gradient tangent components lie on its fixed axis after tree transport. Transverse source directions vanish. Generic noncommuting pins have only discrete center stabilizer, no tangent constraint. For disconnected graph apply per component.

## 2. Actual uniform source Hessian bound for fixed exterior

Let ε_run be uniform sup-norm error of conditional vMF product convolution along a long untouched run (prior actual amplification; stretched exponential for β=O(log L)). For each q_e, unit source directional second derivative acts on first/last factor of convolution (fixed exterior pre/suffix shifts are isometries). Differentiated local factor has L¹ norm ≤Cβ² and Haar mass zero; untouched convolution of remaining L−O(1) factors differs from Haar ≤ε_run, so constant integrates out. Similarly first derivative ≤Cβ ε_run. Since q_e≥1/2 for large L, get
||Hess log q_e||op≤Cβ² ε_run
uniform every ξ,V (Riemannian Hess along product unit SU2 geodesics, polarization). This is actual differentiated convolution estimate, not inferred from log oscillation alone.

At fixed ξ,V, conditional gauge spin measure π_g∝∏q_e(g_x^{-1}V_e g_y|ξ), Dobrushin θ=Δ tanh(δ_L/2)<1 as 6dfd764. Unit directional log q score bounded G_L=O(sqrt(βδ_L/L)) (or derivative bound). For collective unit X, ∑ log q terms direct Hess diagonal in source coordinates, absolute ≤Cβ² ε_run||X||². Log integral Hess = E direct Hess + Var_g(source score). Gauge orientation covariance bound in prior note gives Var≤2Δ G_L²/(1−θ)||X||² by exact weak gauge conditional variance factorization. Therefore
**||Hess f_ξ(V)||op≤η_L:=Cβ² ε_run + 2Δ G_L²/(1−θ),**
uniform ξ,V and total coarse volume. η_L→0 rapidly under stated regime. Positive and negative eigenvalues bounded since covariance PSD, direct Hess absolute. This is a fixed-exterior Hessian, not Hess of exterior-integrated density; the latter still includes unknown covariance.

## 3. Quantitative center-flat distance and sparse pin response

Let C_cf set of all center-flat source configurations (all independent cycle products central), compact closed and gauge invariant. Product metric distance d_cf(V)=inf_{W∈C_cf} d_2(V,W), attained in finite compact volume. Choose W minimizing, join to V by product geodesic. Gradient at W=0 by Section1. Along geodesic, covariant derivative of gradient equals Hess applied velocity; parallel transport isometric, so
**||̄r(ξ,V)||≤η_L d_cf(V).**
Uniform in exterior ξ. Therefore for unit collective X under actual gauge-averaged exterior posterior ρ̄_V,
Var_{ρ̄_V}(̄r_X)≤η_L² d_cf(V)^2.
And any centered gauge-averaged low test ψ of norm≤1 has pairing ≤η_L d_cf(V). This gives direct retained source covariance closure on pin subclass d_cf(V)≤R_L with η_L R_L→0, independent total volume. Combine with prior actual gauge fluctuation/within-path/trimmed fiber correction bounds (6dfd764), all tending zero. Does not supply hidden complement, and does not meet uniform arbitrary fixed V. If V agrees with a center-flat W except on M edges, d_cf²≤π² M. Finite (or sufficiently slowly growing) localized pin-defect count suffices even in huge boxes.

### Off-diagonal source Hess localization at fixed exterior

For distinct coarse edges e,f, mixed source Hess of f_ξ equals Cov_g(s_e,s_f), no direct derivative, where endpoint score s_e depends only g_x,g_y and bounded G_L in unit tangent. Conditional gauge Dobrushin θ<1. Condition on endpoint gauges of f; compare two fixed boundary choices by actual gauge heatbath coupling on other vertices. Worst TV influence matrix C, row/column sum≤θ; mismatch p satisfies p≤Cp+b with b supported on neighbors of fixed boundary and ≤1. At a free vertex graph distance d≥1 from boundary, p≤θ^{d−1}/(1−θ). Difference of conditional E s_e bounded by 2G_L times endpoint mismatch sum. Since s_f bounded and fixed under its boundary conditioning, covariance bound
|D_eD_f f_ξ|≤ C G_L² θ^{max(d(e,f)−1,0)}/(1−θ),
where d(e,f) min vertex distance, overlap d=0 use trivial covariance. For vector directional blocks same uniform bound. This is actual gauge conditional coupling, not exterior law mixing. For δ=0 all factors Haar and score zero; θ=0 interpret limits.

If V differs from center-flat W only on defect edges S, take product geodesic moving only S. For e outside S, source tangent space at that edge unchanged, derivative of gradient along path sum mixed Hess blocks; integrate:
||̄r_e(ξ,V)|| ≤ [C G_L²/(1−θ)] Σ_{f∈S} θ^{max(d(e,f)−1,0)} d_f(V_f,W_f).
Thus exterior mean score response to sparse *pin defects* is localized in coarse graph, uniformly fixed ξ. This is new pin-geometry response, distinct from prior localization in exterior variables ξ at fixed V. Again no spatial exterior covariance claim.

## 4. Actual raw source measure obstruction: near-flat global pins are atypical in arbitrary volume

The above exact pin subclass cannot be taken as all/typical pins without checking actual source law. Choose M edge-disjoint elementary coarse plaquette cycles C_j in a sufficiently large nondegenerate spatial mesh (packing positive fraction, distinct edge sets, sharing vertices allowed). Conditional on actual unpinned exterior ξ, source V_e independent q_e with q_e≤e^{δ_L} relative Haar. Each 4-edge oriented plaquette product W_j has Haar-reference distribution of one Haar SU2 under independent edge Haar (inversions preserve Haar), and conditional probability of central neighborhood B_t={U:dist(U,{±I})≤t} bounded
Pr(W_j∈B_t|ξ)≤e^{4δ_L} H(B_t)=p_t<1
for fixed small t>0 and L large. Different edge-disjoint plaquettes are **independent conditional ξ** because use disjoint V_e; not assumed unconditionally independent. Bound uniform ξ sufficient.

If d_cf(V)≤R and center-flat W minimizes distance, product holonomy distances satisfy
dist(W_j(V),{±I}) ≤Σ_{e∈C_j} d_e(V_e,W_e)
by bi-invariant metric and telescoping product/inversions (center-flat W loop is ±I). If loop W_j(V) outside B_t then sum>t, Cauchy's ≤4 Σd_e² implies Σ_{e∈C_j} d_e²> t²/4. Edge-disjoint loops give #outside ≤K=floor(4R²/t²), independent actual W minimizer choice. Thus event d_cf≤R implies at least M−K of these loops in B_t. Conditional independence and union bound give
**Pr(d_cf(V)≤R) ≤ Σ_{j=0}^{min(K,M)} binom(M,j) p_t^{M−j}.**
(Sharper choose exactly M−K specified good subset; displayed sufficient.) Integrate exterior. For fixed R, M→∞ polynomial × exponential→0. If K/M small enough, entropy bound still exponential. For any L, η_L tiny but fixed, and R_L allowed large finite; arbitrary large spatial box can make M≫R_L²/t². Therefore center-flat/finite-total-defect pin subclass has no uniform lower stationary mass in arbitrary volume of raw thin source law. This is a genuine actual measure obstruction to extrapolating the special-pin result or treating near-flat total distance as typical good cell. Does not contradict physical near-flat fields in a different renormalized coordinate scheme (thin bare coarse holonomies contain UV fluctuations); source matching must be exact.

## 5. Attempted local loop recursion: exact obstacle, not theorem of failure

For a free fine exterior link e not constrained by retained products, under actual full Wilson conditional law given all other fine variables, one-link vMF yields E[U_e|rest]=m(β||H||)H/||H||, H=sum six unit quaternion staples, H=0 mean0. This follows rotational symmetry; m(k)=E_{vMF(k)} x. A Wilson loop linear in e can thus be conditionally substituted by sum of neighboring staple-deformed loop terms with coefficient m(β||H||)/||H||. For maximally aligned staples ||H||=6, total absolute coefficient sum m(6β)<1 (single local gain). But at cancellation ||H||→0, m(k)/k→Var_Haar(x)=1/4 by differentiability, total coefficient sum tends to 6β/4>1 at weak coupling. Actual cancellation exterior is allowed (local D5 obstruction). Moreover coefficient depends on other links, so subsequent loop substitutions are not fixed-coefficient linear recursion. Thus no uniform contracting local-loop transport or low-mode covariance bound can be asserted from this identity alone. Need actual weighted bad-staple/exterior conditional estimate and generated mark control. This is a precise limitation of proposed method, not proof that mass gap or actual covariance target false.

## Outcome and red leaf

Machine-selected gauge-invariant exterior mean residual has exact symmetry-zero and quantitative bounded-total-defect subclasses, plus genuine pin-space local response. Actual coarse source distribution shows these subclasses inadequate in arbitrary volume, so generic noncommuting pinned background gauge-invariant low covariance remains OPEN. No full force AT, uniform retained gap on all V, physical full-field gap or continuum mass gap inferred. Existing low gauge-orientation projection and exterior high-mode bounds remain valid at their own scope.

Sources: TEACHER-LOW-EXTERIOR-GAUGE-ORIENTATION-PROJECTION.md (6dfd764), TEACHER-EXTERIOR-FORCE-LOW-MODE-DECOMPOSITION.md (5dd5da7), actual conditional path amplification e1e463f, gauge-cycle obstruction 3c50637, actual D5 mixed local large-field obstruction 0919254. Author: Uncle Ted.
