# Exact partial-tree localization of transported Wilson scores and polynomial spatial criterion
Author: Uncle Ted.

## Scope: the actual red leaf

At finite Euclidean lattice cutoff, selected straight disjoint coarse paths of length L=b/a have coarse holonomy V_i (product of fine links, oriented). The exact conditional fine law given all selected V_i appears when differentiating the coarse marginal. At matching scale the desired source-locality is a uniform row-summable mixed derivative bound for log of that marginal, potentially feeding stationary cell factorization. This note derives an exact local marked-source representation and geometric sufficiency estimate; it does NOT prove its remaining conditional covariance decay hypothesis or W3/full Wilson gap.

Archived H.13 (ScaleClosure.lean, ScaleGauge.lean, ScaleTuning.lean) and H.19 (ScaleHistory.lean, ScaleClosure.lean) are explicitly open physical estimates in frontier-notebooks.json. ScaleClosure.tuned_gauge_history assumes the separate contractions, exact measure push, gauge covariance and polynomial history penalty; ScaleHistory.uniform_history assumes each history polymer norm <=rho^{card}, with D²rho exp(alpha)<1. Their unmarked activity tails are not termwise derivative bounds for arbitrary fine conditional local score sources. Archive SHA256 9823b58b2e788c9ce8f56d095c032837ce427bb02f69a735c6ca8348b0b6850e. Related source ClusterNextMixed and ClusterNextSource implements strong-coupling marked series with small-activity conditions, not established in the asymptotically-free bare limit.

## 1. Exact removal of prefix nonlocality

Assume a periodic nondegenerate rectangular fine torus, coarse spacing L in lattice units, each period a multiple of L, and the selected paths are ordinary straight coordinate segments, with pairwise disjoint **interiors** and endpoints at coarse vertices. Shared endpoints are allowed. In stationary time-slice scope the selected paths are spatial at time 0; all other fine links in all times remain integration variables. Select any subset of these paths.

For a path i with ordered fine link variables U_k (k=1,...,L), write P_k=U_1...U_k, P_0=1, P_L=V_i. Product normalized Haar gives the exact coordinate change from path U to its prefixes (P_1,...,P_{L−1},V_i), by successive left-invariant translations. Conditional on V_i, the remaining reference prefix measure is product Haar. Define vertex gauge transformation g(v_k)=P_k for internal path vertices k<L and g=1 at every other vertex (in particular all coarse endpoints). By disjoint interiors this is unambiguous. With U_e→g(src)U_e g(tgt)^−1, the first L−1 path links become identity; last becomes V_i. Every nonpath link W_e transforms into Y_e=g(src)W_e g(tgt)^−1. Conditional on prefixes and coarse V, this is a product of left/right Haar translations, hence exactly preserves product Haar for W. By gauge invariance, Wilson action on U,W becomes the original local plaquette action evaluated on fixed path links (1,...,1,V_i) and free Y. It no longer depends on prefixes; integrate those out with unit mass. Therefore the exact coarse conditional fine law on Y is
dμ_V(Y)=Z(V)^−1 exp(−S(U_pinned(V),Y)) dHaar(Y),
a **finite-range plaquette Gibbs law with pinned path links**, no added Jacobian or unseen nonlocal prefix potentials. The local coordinate transformation is not an assumption of independence under the Gibbs law.

For a unit Lie algebra generator X_i, use the symmetric path twist
U_k(t)=P_{k−1}^−1 exp(tX_i/L) P_k for k=1,...,L.
The resulting coarse product is exp(tX_i)V_i. Keep the original gauge g at t=0 fixed (do not differentiate g). It transforms all first path links U_k(t) to exp(tX_i/L), final to exp(tX_i/L)V_i; nonpath Y unchanged. Exact equality of the marginals follows either from the Haar prefix coordinate transformation at each t or directly by fixed local gauge invariance. Hence the normalized marked derivative is genuinely plaquette-local in these gauge-fixed fine variables, rather than a nonlocal function of the original prefixes. Straight paths have no repeated links; obvious tiny degenerate torus cases are excluded. This argument also treats any selected subset, given its actual values.

## 2. Exact mixed-source identity and direct term

Let Z(V) be the finite coarse Gibbs density relative to product coarse Haar (normalization constant independent of V). In local symmetric-twist coordinates, let D_i differentiate along unit X_i. If i≠j the twists act on disjoint path link sets and commute. Plaquette action S=β∑_p s_p with smooth bounded single-plaquette function (fixed compact group representation and invariant metric). Differentiating under the finite compact integral gives
D_iD_j log Z(V)=−E_V[D_iD_j S]+Cov_V(D_i S,D_j S).
Writing T_i for all plaquettes touching path i,
D_i S=(β/L) ∑_{p∈T_i} F_{i,p},
where F_{i,p} is the bounded normalized directional differential of the plaquette action in local pinned coordinates. Its support is precisely the links of p; the generator X_i is expressed in fixed path gauge. For nondegenerate D-space-time dimensional cubic geometry each fine link belongs to 2(D−1) plaquettes, so |T_i|<=c_0 L, c_0=2(D−1) in the usual unoriented count.

Direct mixed action:
D_iD_j S=(β/L²)∑_{p∈T_i∩T_j} G_{i,j,p},
with |G|<=C_2 independent cutoff or volume from compact smooth plaquette action. If no shared plaquette this term vanishes. Each plaquette has only four edges and each edge belongs to at most one selected path, so for fixed i and p∈T_i, at most three other selected paths j can occur (a coarser constant four also suffices). Thus
sup_i∑_{j≠i}|E_V[D_iD_j S]| <= 3 c_0 C_2 β/L.
This bound is unconditional for the finite pinned Gibbs law, even all exterior coarse values. The same direct bound applies to arbitrary selected path families and unit generators, and any expectation. It does not presume sign.

For the covariance term the exact identity is
Cov_V(D_i S,D_j S)=(β²/L²)∑_{p∈T_i,q∈T_j} Cov_V(F_{i,p},F_{j,q}).
No cancellation or absolute value estimate is hidden here.

## 3. A polynomial conditional score bound would be enough for the row sum

Unproved physical hypothesis M(s,A): for actual conditional fine Gibbs law μ_V with its selected pinned path link family, all selected distinct paths i,j, normalized direction generators of norm <=1, plaquettes p∈T_i,q∈T_j,
|Cov_V(F_{i,p},F_{j,q})| <= A (1+d_f(p,q))^{-s}
uniformly in cutoff a, finite spacetime volume/time extent, all admissible coarse assignments V and, if needed for marginalization/conditioning operations, all selected subfamilies. d_f is periodic fine graph distance between plaquette centers (equivalent up to fixed O(1) to corner distance). One could also use conditional covariance operator bounds rather than pointwise M; here we prove the implication of M transparently. Importantly M concerns local score variables in the **exact pinned conditional law**, not ordinary unconditioned Wilson loop correlators. Locality of the Gibbs interaction alone does not prove M.

Let d be the dimension of the anchor grid for selected paths: d=3 for stationary time-zero spatial links, d=4 if all spacetime coarse links are selected. Define d_b(i,j) as periodic coarse-grid distance of their starting anchors. Orientation count is a bounded multiplicative constant. Near anchors d_b<=6 are bounded in number by C_d independent volume. Each T_j is a straight tube of fixed fine width, with O(1) plaquettes per longitudinal coordinate; for any fixed p and any k>=0, at most a fixed constant number of q∈T_j have axial periodic distance exactly k from p (fixed width and two orientations along the axis), including wrap. The fine graph distance is bounded below by axial distance minus a fixed constant; hence
∑_{q∈T_j}(1+d_f(p,q))^{-s} <= C_{D,s}
for every s>1, with no L factor, even near endpoints and crossings. Summing p gives <=C c_0 L. Therefore the near-anchor row contribution after (β²/L²) normalization is <=C_near A β²/L.

Far anchors d_b>6: each marked plaquette is at distance at most L+O(1) from its own anchor. Periodic coarse anchor distances lift exactly to L times fine axial graph distances. Triangle inequality gives
d_f(p,q) >= L d_b(i,j)−2L−O(1) >= c L d_b(i,j)
for absolute c>0 (adjust fixed near threshold if needed). There are <=c_0²L² pairs. Thus the per-j term after normalization is <= C A β² L^{-s} d_b(i,j)^{-s}. The number of coarse edge anchors in distance shell r is <=C_d (1+r)^{d−1}; rectangular torus periodic distances do not exceed the corresponding lattice shell count up to fixed multiplicity. Hence when s>d, summing over all far j is bounded by C_far A β²/L^s, independently of cutoff and volume.

Combining direct and covariance terms gives the exact conditional implication
sup_{V,i}∑_{j≠i} sup_{unit X_i,X_j} |D_iD_j log Z(V)|
 <= C_direct β/L + C_near A β²/L + C_far A β²/L^s,  s>d.
For β=O(log L), fixed A,s>d, this tends to zero uniformly. In particular the stationary time-zero row sum only needs s>3; no exponential mass-type decay is presumed. A hypothetical critical-like s=4 can suffice for spatial coarse variables, but not for the absolute row estimate on the full 4D spacetime anchor grid. This is a geometry and derivative sufficiency estimate, not a proof of such a critical decay for actual normalized marked variables.

For selected time-zero coarse links, the finite Euclidean transfer trace laws converge at fixed finite spatial volume/cutoff to the stationary time-slice law under the archived positive transfer assumptions. Any uniform mixed finite-difference bound obtained by integrating the mixed derivative over invariant coordinate curves survives this convergence if the positive coarse density limits are controlled. For fixed finite cutoff/volume the first derivative bound |D_i log Z|<=Cβ and compact normalized positive density yield bounded equicontinuity and lower density bounds independent time extent (constants may depend on fixed cutoff and volume); uniform derivative finite-difference inequalities can then pass to the limiting marginal without needing interchange of two derivatives. This does not establish uniform continuum stationarity, arbitrary refined-cell geometrical support, the fine-field W3, nor compatibility with W1/W2. If cells are non-product subsets, additional hard conditional constraints need explicit treatment; local near-Haar density and mixed derivatives alone cannot automatically prove all within-cell variance estimates.

## 4. What remains genuinely missing

M(s,A) is the new physical red leaf, not a conclusion from H.13/H.19 or local geometry. A marked-cluster expansion must control the two inserted local score observables in the exact pinned conditional Gibbs measure, with all coarse assignments and enough summable **spatial** decay. Conditional fine-link correlations may be collective even with finite-range interactions; no bare high-temperature expansion applies without small-activity proof at β(a)→∞. The pinned scalar Gaussian low-mode obstruction demonstrates why naive cutoff-independent high-mode coercivity of the thin-path fiber is false. The score marks are gradient-like, so derivative correlations may decay polynomially without a spectral mass in special Gaussian systems, but the nonlinear non-Abelian conditioned law, gauge interaction, large fields, and uniform phase control would require a new estimate. This argument identifies an exact nonexponential target that avoids assuming the same statement as the Yang–Mills mass gap, not a solution. Local positive reflection of the transfer does not itself give pointwise spatial mixed-score decay; reflection positivity concerns a different bilinear form and cannot replace the missing conditional covariance estimate.
