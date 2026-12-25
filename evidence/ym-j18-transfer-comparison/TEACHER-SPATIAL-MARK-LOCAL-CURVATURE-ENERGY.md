# Teacher spatial-mark problem: local curvature energy controls the actual collective gauge-mean score

Author: Uncle Ted.

**Provenance:** actual saved learned teacher problem-only selection, immutable v6 decision [0761c90e](https://github.com/wwwourstudio/Axiom/blob/0761c90e33424c1ab11d2f0fdc983b4e55bdbc1a/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v6/teacher-spatial-mark-problem-decision.json). Exact alternative sought: an actual fixed-pin covariance estimate on the collective gauge-mean score, volume-independent and small at matching L. Independent chosen technique: local gauge flattening on injective boxes, quantitative root-activity Hessian comparison, spatial incidence summation. No new training, native Lean proof, or model-authored proof claimed.

**Result:** actual direct covariance on a broad class of nonflat pins with controlled total adjoint curvature energy, including sparse defects and arbitrary periodic torons on bounded-aspect tori. Does not assume any exterior covariance decay. The estimate is valid at generic fixed pins too, but may be volume-extensive there, so the full selected problem remains open.

## 1. Inherited actual setting and derivative inputs

Use the actual complete trimmed Wilson source-path setup of [18ca2bfe](TEACHER-GAUGE-MEAN-CYCLE-NETWORK-LOW-ENERGY.md), with normalized conditional endpoint densities q_e(W|ξ), actual gauge-averaged fixed-pin exterior posterior ρ̄_V, and exact orientation-only connected Mayer series for log Z_ξ(V). Uniform pointwise in all exterior and endpoint values, let

- |q_e−1|≤ε, ||∇q_e||≤B,
- ||Hess q_e||op≤H=Cβ² ε_run, where ε_run is the safe inherited untouched-run envelope from [3776395](TEACHER-CYCLE-MEAN-CENTER-FLAT-PINS.md), independently accepted with the actual conditional convolution bounds.

Riemannian metric is the unit S³ SU2 metric, product over coarse edges. Orientation transformations preserve this metric. ε, B, H→0 in matching regime β=O(log L). Assume ε>0 (zero implies identically Haar and zero force). The prior rooted KP estimate remains valid with unweighted activity majorants ρ_γ=ε^{|γ|}: indeed these are smaller than the already accepted enlarged (sqrt ε)^{|γ|}, hence Π_γ(ρ)≤e^{|γ|} by absolute-series monotonicity. A connected edge set of size k containing a prescribed edge has count ≤C C_Δ^k, independent of volume; choose t=C_Δ e ε<1/2 for large L. Work on regular periodic coarse 3D graph n_j≥4, girth 4 (parallel/degenerate small meshes excluded), n=min n_j, bounded aspect max n_j≤A n for the uniform winding remainder below.

Let c_p=d_SU2(V(∂p),{±I}) for each elementary spatial coarse plaquette p, and κ₂(V)=(Σ_p c_p²)^{1/2}. This is exact gauge-invariant adjoint phase curvature in the matching coarse pins; no small-field assumption made. It is not the fine Wilson action or a random averaged curvature. We seek an upper bound pointwise in V.

## 2. Gauge-flatten any short connected root up to its local curvature

For each connected root γ containing edge e, size k<n/4, every edge lifts consistently to the universal cover inside a cubical integer box B_γ with side lengths ≤2k+2 and contained within coarse distance C k of e. More precisely lift a spanning tree from e; every tree displacement length≤k, and all remaining edges agree with their lifts since each fundamental cycle length≤k<n and so cannot wind. The smallest axis-aligned box of these lifted vertices has coordinate extent≤k in each axis (total paths ≤k) and projects injectively, including its internal plaquettes. Thus box links/plaquettes are true coarse variables, not formal copies. The loose Ck distance and polynomial volume bounds suffice.

Choose one corner r of B_γ. For each vertex x use the coordinate-ordered monotone edge path P_x from r to x (positive axes in fixed order). Regard P_x also as its SU2 holonomy. Gauge-transform by u_x=P_x, so for f:x→y the transformed edge is P_x V_f P_y^{-1}; vertex gauges outside the box may be arbitrary, since only γ enters its activity. For a positive coordinate edge x→x+e_j, the closed path P_x f P_y^{-1} is contracted by commuting the final j-step to its coordinate-ordered position and canceling backtracks. All swaps use elementary plaquettes in the box, at most Ck² swaps (in fact O(k) here). In the group each elementary swap contributes a conjugated plaquette holonomy or inverse. Distance to the center is invariant under conjugation and inversion and subadditive under products: pick nearest central factors and apply the bi-invariant triangle inequality. Thus, including negative edge orientation by inversion,

d_SU2(P_x V_f P_y^{-1},{±I}) ≤ C k² Σ_{p∈B_γ} c_p =: D_γ.

(The loose k² factor also bounds any repeated plaquette occurrence.) Replace each transformed root edge f by a nearest central element, and join along product geodesics with respective speeds at most D_γ. The exact vanishing of all root derivatives at this central assignment follows from [d71af66](TEACHER-NETWORK-MEAN-FLAT-WINDING-SUPPORT.md): the root activity is invariant under independent gauges of the retained V alone at fixed ξ by change of Haar orientation variables; global SU2 conjugation fixes the central assignment, so its invariant covectors are zero. The path does not vary exterior ξ, and we are comparing root activities, not changing the actual physical ensemble or integrating a new pin law.

## 3. Root gradient quantitative comparison

Root activity z_γ=∫∏_{f∈γ}(q_f(g_source^{-1}V_f g_target|ξ)−1) dg. Each factor depends on precisely one retained edge and orientations fixed in this derivative.

At every configuration, the same-edge Hessian block in edge e has op norm ≤H ε^{k−1}; the mixed block with a different f is bounded ≤B² ε^{k−2}. Indeed differentiation either differentiates one factor twice or one derivative in each factor; the remaining factors retain their absolute ε bound. Compact smooth Haar integration preserves the inequalities. Along the product geodesic above, parallel transport a unit tangent on edge e, so its pairing with the gradient varies by the Hessian applied to geodesic velocity; no gauge or coordinate derivative term omitted. Since that pairing is zero at the central endpoint, transport and integrate. Gauge action is a product isometry, so returning to original V yields for every direction of unit length on e:

|D_e z_γ(ξ,V)| ≤ [H ε^{k−1}+(k−1)B² ε^{k−2}] D_γ
 ≤ C k² [H ε^{k−1}+k B² ε^{k−2}] Σ_{p:d(e,p)≤Ck} c_p.

This is pointwise in actual ξ and valid even when D_γ exceeds the group diameter (then a loose bound); no comparison of conditional exterior measures. For all large/winding roots we retain the unconditional inherited bound B ε^{k−1}, with no local flattening.

## 4. Rooted cluster summation without volume factor for the local part

Each differentiated Mayer term has one root occurrence γ, marked on e; all non-root activities bounded by ε to their total sizes. Summing absolute values of terms with prescribed γ,e costs ≤ |D_e z_γ|_sup Π_γ(ρ) with ρ_γ=ε^{|γ|} and Π≤e^{|γ|}. Rooting the differentiated occurrence accounts exactly for the ordered tuple multiplicity as in the accepted expansion. This estimate also applies to termwise true outside-network conditional expectations E_T a_T, since absolute supremum bounds contract under that actual conditional expectation.

Let l_e be the resulting bound for short-root absolute sum. Counting connected roots, with t=C_Δ e ε, gives

l_e ≤ C Σ_{4≤k<n/4} k² (H/ε+k B²/ε²) t^k Σ_{p:d(e,p)≤Ck} c_p.

The rectangular incidence matrix 1_{d(e,p)≤Ck} has both row and column sums ≤C(1+k)^3 on the periodic 3D graph: there are finitely many orientations per site and the torus ball is the image of a universal-cover ball. Hence its Euclidean operator norm is at most C(1+k)^3 by rectangular Schur or weighted Cauchy. Minkowski over k and the uniform geometric-polynomial sum Σ_{k≥4} k^j t^k≤C_j t^4 for t≤1/2 imply

||l||₂ ≤ C (H/ε+B²/ε²) t⁴ κ₂(V)
       ≤ C(H ε³+B² ε²) κ₂(V).

No fixed-volume number of local roots enters this bound, only actual total adjoint curvature.

The long-root bound per edge is at most C(B/ε)t^{m}, m=max(4,ceil(n/4)). There are N_e=3∏n_j edges and √N_e≤C_A n^{3/2} for fixed aspect A. Since n^{3/2}2^{−(m−4)} is uniformly bounded across integer n≥4,

||long||₂ ≤ C_A (B/ε)t⁴ ≤ C_A B ε³.

Without bounded aspect, the exact long-root remainder stays C(B/ε)√N_e t^m, not automatically small. This estimate deliberately uses unconditional nonlocal root bound, allowing arbitrary winding holonomies without a topological constraint. No pin-dependent probability is used to suppress them.

Cauchy against the actual product tangent vector X then gives the promised exact actual uniform-in-exterior estimate, including the collective outside mean M_X:

**||bar r_X||∞, ||M_X||∞ ≤ C[(H ε³+B² ε²) κ₂(V)+C_A B ε³] ||X||.**

For fixed V the actual gauge-averaged law ρ̄_V is a probability, hence

**Var_{ρ̄_V}(bar r_X) ≤ C[(H ε³+B² ε²)² κ₂(V)²+C_A B² ε⁶] ||X||².**

The same variance bound holds for M_X and Cauchy controls its selected covariance with any gauge-averaged low ψ. In particular this directly bypasses the low-mean problem on any class where (H ε³+B² ε²) κ₂(V)=o(1), uniformly fixed pins in that class. Actual orientation variance ≤C G² ||X||² and the inherited selected/spread centered triangle then give direct small full retained source score covariance on that class, preserving the earlier physical channel scope; not a full edge-denominator comparison.

For example with K noncentral plaquettes, κ₂(V)≤(π/2)√K; no restriction on their strength, shape or separation. The estimate works uniformly for K growing with L so long as (H ε³+B² ε²)√K→0. Approximate flat pins may have nonzero curvature everywhere provided their total squared curvature satisfies the same condition. Exact SO3-flat pins have κ₂=0, while arbitrary allowable torons stay covered by the long-root remainder. This extends exact center-flat and sparse root-support analysis to a continuous curvature quantity without assuming that a single global gauge places V near center-flat in product distance.

## 5. Exact remaining limitation

At fixed cutoff, a positive density of noncentral plaquette angles gives κ₂ of order √volume; so this bound cannot yield arbitrary-volume smallness at general fixed pins. No concentration of actual retained pin law or low physical spectral states on the controlled classes is shown, and no general Wilson exterior decorrelation is proved. The structural ferromagnetic countermodels are consistent with this limited direct result. To close the selected problem one would need additional actual information preventing far local curvature contributions from coherently aligning through the correlated exterior, or a valid uniform alternative. Physical hidden complement, uniform all-time decay, full mass gap and continuum identification remain open. This is analytic scoped evidence, not a native Lean proof.
