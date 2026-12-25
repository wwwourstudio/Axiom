# JEPA unpinned cumulants: exact conditional CT transport and dynamic tree-merger hierarchy

Author: Uncle Ted.

**Provenance:** actual saved learned JEPA v7 problem-only directive [28a24d12ef1c950aa4074b995f3b879a1bd75138](https://github.com/wwwourstudio/Axiom/blob/28a24d12ef1c950aa4074b995f3b879a1bd75138/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v7/teacher-unpinned-cumulant-problem-decision.json), registry frozen 97d6575134b34c869258565aa268c55d40b7068a, R-FORCE-AT proxy score 0.2811744920025052 (not probability of physical success). Exact target actual unpinned weak-coupling Wilson exterior ν all-order tree cumulant CT(K_L) for bounded gauge-invariant marks on coarse path-star networks, including overlaps/repetitions, weight ω(U,W)=Σ_{x∈U,y∈W}(1+d_coarse(x,y))^{-s}, s>3, K_L volume independent with required small products. Worker independently derives conditional cumulant combinatorics, exact CT transfer through independent elimination and dynamic cumulant hierarchy. No prescribed method, no native compilation.

**Status:** exact all-order CT conditional on an actual independent exterior-link elimination, propagation of CT through that elimination **if** the true remaining exterior law CT established on conditional marks, exact tree localization of instantaneous heatbath cumulant mergers, and actual repeated-pair conditional variance obstruction. Does not establish weak-coupling unpinned CT or anchored/direct full physical covariance, common physical time decay, or mass gap.

## 1. Actual unpinned exterior and conditional independent elimination

Use pure finite SU(2) Wilson, normalized product Haar, nondegenerate periodic lattice. Actual ν unpinned exterior marginal after integrating selected independent straight-path interiors (no fixed retained endpoint V). Exact density product of local bare Wilson factors not touching selected links and local partition normalizers N_e from each selected raw vMF link. Each factor fixed fine stencil and bounded incidence, log oscillation O(β), possibly strong; gauge invariant. All exterior correlations remain physical. The coarse tube networks here include the fixed path-star halo needed for these local stencils; any halo enlargement at a later scale must be accounted, not silently dropped.

Choose an additional independent set I of exterior raw links in this actual factor graph: no potential factor contains two I variables. Condition on the remaining exterior ξ. Actual conditional I law product (each single-coordinate density may include generated N_e factors, not necessarily vMF; independence exact). For bounded gauge-invariant marks F_1,...,F_n on coarse path-star networks U_j, conditional ξ-fixed marks are functions of subsets of independent I variables. Conditional dependency graph G on labels 1,...,n joins labels if their variable supports in I overlap. Repetitions separate labels, same support joined. Disjoint label groups with no edges across independent conditionally ξ. This is one genuine independent elimination, not a claim full ν product.

## 2. Exact dependency-graph cumulant bound with exponential tree constants

For any bounded random variables X_1,...,X_n with dependency graph G, define τ(G) spanning tree count (zero if disconnected), norm product N=∏||X_i||∞. We prove
**|κ(X_1,...,X_n)| ≤ 2^{n−1} τ(G) N.**
This is the standard bounded dependency-graph tree inequality (cf. Féray–Méliot–Nikeghbali tree cumulant bounds; the following elementary partition/graph proof supplied here). Include n=1 with τ=1.

Start exact cumulant partition formula Σ_σ (-1)^{|σ|-1}(|σ|-1)! ∏_{B∈σ} E∏_{i∈B}X_i. Within any block B, G[B] connected components are independent groups, so moments factor. Refine σ into partition π of connected induced components. Group terms by π (each π block connected). For fixed π, quotient multigraph H=G/π (remove loops, retain parallel edges if desired). Those σ giving π are precisely partitions of H into independent vertex sets (merge components with no graph edge). Its coefficient is
Σ_{proper partitions of H} (-1)^{k-1}(k-1)! = [t] χ_H(t),
because chromatic polynomial χ_H(t)=Σ_{proper partitions k}(t)_k and falling factorial linear coefficient (-1)^{k-1}(k-1)!.
Absolute coefficient ≤τ(H). Proof by deletion-contraction on underlying simple graph: disconnected graph with ≥2 components has zero linear coefficient; connected graph choose edge. For nonbridge, deletion and contraction connected and coefficient alternating sign by vertex count, so magnitude additive and bounded by spanning tree deletion-contraction recurrence. For bridge deletion coefficient zero, contraction bound; single vertex base coefficient1. Parallel edges contraction may reduce simple graph spanning trees, always ≤multigraph count, so safe. (This is equivalently chromatic/Tutte coefficient bound.)
Thus |κ|≤N Σ_{π connected-block partition} τ(G/π). Since each block connected, τ(G[B])≥1. Exact counting:
Σ_π τ(G/π) ∏_{B∈π}τ(G[B]) = 2^{n−1}τ(G).
Indeed choose spanning tree in each block and quotient tree with original edge identities, union yields spanning tree of G. Conversely choose a full spanning tree and a subset of its n−1 edges to cut; components give π, internal trees and quotient tree uniquely. Disconnected G vanishes by independence. This proves bound with constant exponential n, not factorial.

Apply conditional ξ to F_j. If G edge, supports overlap at some selected I coordinate, hence corresponding coarse networks within fixed path-star halo distance r0; ω(U_i,U_j)≥c_s=(1+r0)^{-s}>0 (use actual coarse network geometry). Therefore conditional cumulant C_B(ξ)=κ(F_i:i∈B|ξ) satisfies
||C_B||∞ ≤ c_in^{|B|-1} ∏_{i∈B}||F_i||∞ Σ_{tree T on B} ∏_{ij∈T}ω(U_i,U_j),
c_in=2/c_s, singleton norm usual. This is **actual conditional CT** at arbitrary β, repeated marks allowed. C_B depends only exterior source coordinates plus incident local factor stars of involved selected variables, so contained in bounded enlarged network halo of union U_i; its gauge invariance follows conditional covariance of true gauge-invariant law. No assertion C_B exterior correlations.

## 3. Exact law of total cumulance + CT propagation through independent elimination

Let ν_ext true remaining exterior marginal after this elimination. Exact law total cumulance:
κ_ν(F_1,...,F_n)=Σ_{π partition [n]} κ_{ν_ext}( C_B(ξ):B∈π ).
Proof formal squarefree coefficients: conditional generating log L_ξ(t)=log E[e^{Σ t_iF_i}|ξ] has zero constant and mixed coefficients C_B. Outer log E_ξ exp L_ξ expands in cumulants of L_ξ; coefficient of t_1...t_n picks ordered disjoint blocks, factorial cancels to partitions. Finite bounded marks analytic near zero, or formal finite coefficient identity.

**Conditional implication:** suppose actual ν_ext has CT(K') on these conditional cumulant marks (and their actual enlarged support networks), K'≥1, same fixed s>3. This is an extra physical input, not established. Each enlarged block support Ũ_B lies in bounded coarse halo of union U_i. For uniform halo degree and radius, triangle inequality for (1+d)^{-s} gives
ω(Ũ_B,Ũ_C)≤C_h Σ_{i∈B,j∈C} ω(U_i,U_j),
C_h fixed (if expansion geometry grows, track C_h). Apply outer tree CT on blocks, use Section2 conditional norm bound. Expand each within-block tree and each block-tree edge sum into choice of original label pair. Their union is a spanning tree T on [n]. Conversely every T and subset of its edges chosen as cross-block cuts gives unique connected-block partition and internal/outer trees, same combinatorial gluing. For m blocks, coefficient c_in^{n-m} (K')^m C_h^{m-1}; singleton outer cumulant expectation bounded with K'≥1. Sum cut subsets:
Σ_{m=1}^n binom(n−1,m−1)c_in^{n-m}(K')^m C_h^{m-1}
=K'(c_in+C_h K')^{n−1}.
Therefore
**CT_ν(K_new) follows with K_new=c_in+C_h K'≤C K'.**
No extra factorial or support-size powers beyond tree weights. This is an actual all-order transfer through independent elimination, preserving gauge invariance and repeated marks. More generally conditional independent regions give dependency graph with adjacency if marks share a region, with constants determined by region coarse diameters and support enlargement.

This removes an artificial all-order combinatorial loss in a possible RG route: a sequence of O(log L) actual independent local/coarsened block eliminations with uniformly controlled halo constants and a verified terminal CT would yield polynomial K_L, compatible tiny δ, B, ε. But actual weak-coupling Wilson generated factor graph and large-field history do not establish such an elimination schedule or terminal CT; eliminating arbitrary regions may create factors across increasingly large physical scales, and halo weight constant grows. No proof by setting terminal empty exterior while ignoring geometry. Actual conditional CT plus one transfer is a rigorous scoped reduction, not full CT.

## 4. Actual paired conditional variance marks: why centering is not all-order CT

A genuine ν example of remaining physical cumulants. In fixed-width enlarged tube geometry choose a free raw exterior link away from selected-link partition-factor dependencies (sufficient fine stencil clearance, e.g. offset a few fine links from source path, still bounded halo). Its conditional law given other raw variables is bare Wilson SU2 vMF exp(κ a·q), κ=β||H||, true staple H. Choose a preferred local unit staple a0 transforming covariantly, define centered bounded gauge-invariant mark
f_e=q·a0−m(κ)(a·a0),
with m=E_{vMF} a·q (κ=0 mean0). Support local link+staples, halo as required; if exact network class omits such widened locations, use any noninteracting free exterior links with true local conditional mean subtraction (variance formula below then only vMF sites). True conditional variance
v_e=(a·a0)^2 Var(x)+[1−(a·a0)^2] E(1−x²)/3,
x=a·q. Rotational symmetry gives decomposition. At H=0, v_e=1/4; aligned staples H=6a0, κ=6β large, radial variance O(κ^{-2}) by Haar cap integral (u=1−x numerator u² e^{-κu} sqrt(u(2−u)) ≤sqrt2 Γ(7/2)κ^{-7/2}, denominator ≥2/(3e)κ^{-3/2}). Thus v_e genuinely nonconstant for large β; actual local exterior canceled vs aligned staple configurations exist by independently varying opposite parallel links (away selected dependencies), ν positive full-support neighborhoods. This is actual Wilson local variance mark, not engineered latent variable.

Choose m such pairwise noninteracting free exterior links at distinct coarse paths, condition all other variables. The f_i are independent centered given exterior. For each two occurrences (formal parameters s_i,t_i),
log E[e^{Σ(s_i+t_i)f_i}|ξ]=Σ_i log E[e^{(s_i+t_i)f_i}|ξ],
zero linear coefficients, pair squarefree coefficient v_i. Outer squarefree coefficient therefore gives exact
**κ_ν(f_1,f_1,...,f_m,f_m)=κ_{ν_ext}(v_1,...,v_m).**
For m=2, pair covariance E f_1f_2=0 but fourth cumulant equals actual covariance of conditional variances. This is a genuine needed physical correlation, not proof it is large.

For distinct single coarse path sites, w_ij=ω(U_i,U_j), w_ii=1; s>3 gives bounded row Σ_j w_ij in spatial coarse graph. Tree sum on 2m duplicated labels with interpair weights w_ij and within pair w_ii is exactly
τ_{2m}=2^{2m−2} τ_m ∏_i (w_ii+Σ_{j≠i}w_ij),
by weighted matrix-tree theorem: Laplacian on pair-symmetric subspace is 2L_m, pair-antisymmetric eigenvalues 2(w_ii+Σ_{j≠i}w_ij); products nonzero eigenvalues divided by 2m. Thus if selected actual CT(K_L) holds for repeated f_i, then actual variance marks must obey tree bounds with constant ≤C_s K_L² (using ||f_i||∞≤2). This is an explicit necessary physical subfamily: exact local centering/zero pair covariance does NOT remove high-order cumulant obstruction. No claim actual variance covariance violates requested CT; it remains unproved.

## 5. Actual dynamic cumulant hierarchy and tree-localized instantaneous mergers

Use rate-one single-free-coordinate heatbath on actual unpinned ν, L=Σ_x(E_x−I), P_t=e^{tL}, all conditional laws true local factors. Finite product positive smooth density, finite-volume uniform ergodicity by conditional positive lower bounds and full sweep (constants can depend volume/β). Stationary, reversible. t auxiliary update time, NOT physical transfer time. For bounded F_i set f_i(t)=P_tF_i. Let Γ_{x,I}(t)=E_{update x|current}∏_{i∈I}(f_i(t,new)−f_i(t,current)), |I|≥2. Exact (formal squarefree coefficient):
**−d/dt κ_ν(f_1(t),...,f_n(t)) = Σ_x Σ_{I⊆[n], |I|≥2} κ_ν(Γ_{x,I}(t), (f_j(t))_{j∉I}).**
Derivation: F_t(z)=Σ z_i f_i(t); ∂_t log E e^{F_t}=E[e^{F_t} L F_t]/E e^{F_t}. Stationarity E L e^{F_t}=0 and jump generator give
−∂_t log E e^{F_t}=Σ_x E[e^{F_t} E_x(e^{Δ_x F_t}−1−Δ_x F_t)]/E e^{F_t}.
Squarefree coefficient z_1...z_n picks each I with at least2 increments (multinomial cancels factorial); other variables differentiate tilted expectation to cumulant. Exact for finite volume, ≥2 cumulants vanish at t→∞ by finite-volume mixing; integrate hierarchy over t to recover requested κ_ν(F). n=2 gives Dirichlet covariance identity. Constants in convergence not uniform, so no quantitative infinite-time control assumed.

Actual finite propagation: unpinned ν local factor graph bounded fine degree, influence c_xy≤1 local neighbors, 0 otherwise (no small Dobrushin sum required). Coarse-scaled fine metric d_b=d_fine/L. Weighted row/column Σ_y e^{κ d_b} C_xy bounded fixed K, actual rate-one coupling gives oscillations δ_x(P_t F)≤Σ_y (e^{tC})_{yx} δ_y(F), weighted rows ≤e^{Kt} as prior finite propagation proof (simpler no orientation tails). For I of size r≥2,
||Γ_{x,I}(t)||∞≤∏_{i∈I}δ_x(P_t F_i).
Expand supports; for fixed original fine coordinates y_i, weighted matrix row sums give
Σ_x ∏_i (e^{tC})_{y_i x} ≤ e^{K r t} exp[−κ ℓ_MST(y_i)/2],
since star distance Σ_i d_b(y_i,x) at least half complete-metric spanning-tree minimum (walk via center and shortcut); drop common x by product of row sums. Replace exponential of minimum tree length by sum over all label trees, each edge e^{−κ d_b/2} ≤ C_s(1+d_coarse(u_i,u_j))^{-s} when y_i in path-star of coarse u_i (bounded metric halo), and ≤C L fine coordinates per path. Summing over original support choices, dropping repeated-node consistency across tree edges overcounts by ∏ω. Therefore exact actual **instantaneous merger tree localization**:
Σ_x ||Γ_{x,I}(t)||∞ ≤ (C L e^{Kt})^r ∏_{i∈I}||F_i||∞ Σ_{trees on I}∏_{ij}ω(U_i,U_j).
Uniform finite volume, all orders r, arbitrary fixed β (local influence bounded, no weak-activity assumption). This is the tree geometry needed in dynamic cumulant hierarchy. But e^{Krt} grows, not decays, and lower-order cumulants on Γ and remaining evolved marks still require actual localized relaxation. Infinite-time integral cannot be bounded by this short-time estimate alone. A physical/localized all-order relaxation bound or other anchored cumulant estimate remains needed; do not equate auxiliary heatbath with physical transfer.

## Outcome and exact red leaf

Actual conditional CT on independent eliminated variables, exact CT propagation with constant factor K loss (tree gluing), and actual dynamic merger tree structure all established. Ultimate weak-coupling unpinned ν correlations of conditional cumulant marks (already repeated-pair physical variance marks), or long-time localized relaxation in exact dynamic hierarchy, remain unproved. No all-order CT of actual ν, anchored alternative, uniform pinned covariance, actual physical-time decay or Yang–Mills mass gap inferred. No engineered countermodel labeled Wilson.

Sources: machine v7 trace above; actual prior TEACHER-SPATIAL-MARK-CENTERED-COVARIANCE-FINITE-PROPAGATION.md, R-MARKED-TRANSPORT-D2-LOCAL-EXTERIOR-MARKS.md, actual D5 large-field cancellation note 0919254, R-FORCE-AT-PATH-CONDITIONAL-FORCE-CLASS.md. Standard dependency-graph background [Féray, Weighted dependency graphs](https://arxiv.org/abs/1605.03836); partition/tree proof included above. Author: Uncle Ted.
