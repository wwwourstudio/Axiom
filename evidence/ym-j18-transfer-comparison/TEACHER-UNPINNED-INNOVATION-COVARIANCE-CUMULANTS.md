# Teacher v7: actual local innovation covariance and unpinned repeated-mark cumulant reduction

Author: Uncle Ted.

**Provenance:** actual frozen teacher problem-only [v7 decision](https://github.com/wwwourstudio/Axiom/blob/28a24d12ef1c950aa4074b995f3b879a1bd75138/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v7/teacher-unpinned-cumulant-problem-decision.json), actual unpinned weak-coupling Wilson CT(K_L) or a sufficient direct covariance alternative. Independent chosen technique: exact conditional oscillation through the weak orientation interaction, and conditional cumulant generating functions. No prescribed tactic, new training, or native Lean proof.

**Result and novelty correction:** Sections 1–3 independently reproduce the actual locally centered covariance theorem already proved by v6 worker [7f83446](TEACHER-SPATIAL-MARK-CENTERED-COVARIANCE-FINITE-PROPAGATION.md) and audited 27404ef. The interpolation proof and two-anchor incidence envelope are minor alternative formulations, not a separate new physical advance; do not count it again. The new v7 contribution is Section 4: exact unpinned repeated-mark conditional cumulant identities and explicit necessary boundary-field estimates even when innovation pair covariances are identically zero. Neither establishes the remaining exterior correlations.

## 1. Actual setting and inherited incidence

Use the actual complete trimmed all-path geometry, fixed coarse n_j≥4 ordinary periodic 3D mesh, and notation of [18ca2bfe](TEACHER-GAUGE-MEAN-CYCLE-NETWORK-LOW-ENERGY.md) and [3cfbbbdd](TEACHER-SPATIAL-MARK-UNPINNED-CUMULANT-STABILITY.md). Before pin the actual exterior marginal ν has local factors: all Wilson plaquette factors with no selected link and local normalizers for individually integrated selected links, each bounded fine range and bounded incidence. **This is a local Gibbs index statement, not mixing.** The actual gauge-averaged fixed-pin exterior is exactly

ρ̄_V(dξ) = exp(H_V(ξ)) ν(dξ) / E_ν exp(H_V),   H_V=Σ_α h_α(V,ξ),

the orientation-only connected log-partition Mayer expansion. Each h_α has actual exterior path-star support indexed by a connected coarse edge set S_α. For fixed a>0 and large matching L the proven undifferentiated bound is

δ=sup_x Σ_{α:x∈S_α} ||h_α||∞ exp(2a|S_α|) ≤ C_a ε^(g₀/2).

The actual gauge-mean selected score S_X=−D_X H_V=Σ_T |X_{e(T)}| a_T, with directional mark a_T gauge invariant, |a_T|≤b_T and actual exterior support within tube B_{U_T}, U_T the connected coarse union of the cluster's paths. From the inherited rooted and unrooted incidence certificates,

sup_e Σ_{T:e(T)=e} b_T |U_T| ≤ C A,
sup_x Σ_{T:x∈U_T} b_T ≤ C A,     A=B ε^(g₀/2−1)→0.

These are weaker forms of the already audited exponentially weighted estimates. All series converge absolutely in each finite volume. Tube B_U is the actual union of local exterior path-star neighborhoods enlarged by a fixed fine stencil/endpoint halo as in 18ca2bfe. In the regular separated straight-path geometry there is a fixed coarse distance C₀ such that if B_U,B_W overlap, or one unpinned local factor meets both, then d(U,W)≤C₀. Similarly if the raw support of h_α meets B_U, some x∈S_α has d(x,U)≤C₀. These implications follow from locality and fixed-width tubes: different path interiors separated by more than the fixed fine range cannot meet; shared endpoints or nearby coarse paths cost only bounded coarse distance. The inherited geometry excludes degenerate overlapping paths. No volume factor or aspect restriction in these local implications.

Let E_U=E_{ρ̄_V}[·|outside B_U], the true conditional expectation; define the innovations r_T=a_T−E_{U_T}a_T and mean M_X=Σ_T |X_{e(T)}| E_{U_T}a_T. Thus S_X−M_X=Σ_T |X_{e(T)}|r_T exactly. The earlier low-mode estimate bounds the latter against low-energy tests using tube PI. Here we instead bound its full variance, not just low pairing.

## 2. Exact conditional oscillation from the weak orientation interaction

Take two mark supports U,W with d(U,W)>C₀, and bounded a_U,a_W supported in B_U,B_W, with norms b_U,b_W. Alter the values of raw exterior coordinates in B_U arbitrarily, leaving every other coordinate fixed. The true conditional distribution inside B_W under ρ̄_V has density proportional to local ν factors meeting B_W times exp of tilt terms meeting B_W. Terms not meeting B_W are independent of its inside variables and cancel. The local ν factors meeting B_W are unchanged because none meets B_U. The only possible change in this log conditional density, up to an irrelevant additive constant, is Δ due to those h_α whose raw supports meet both regions. Uniformly in both outside configurations and every inside configuration,

||Δ||∞ ≤ 2 Σ_{α: support h_α meets B_U and B_W} ||h_α||∞ = 2 D(U,W).

There is no comparison of full-volume likelihood ratios. Interpolate the two finite-dimensional positive conditional densities by multiplying the first by exp(tΔ) and renormalizing for 0≤t≤1. The derivative of conditional expectation of a_W is exactly Cov_t(a_W,Δ), of magnitude at most 2 b_W ||Δ||∞. Smoothness in t follows from boundedness, even for bounded measurable a_W. Hence changing B_U changes E_W a_W by at most 4 b_W D(U,W), uniformly, with **no** exponential large-volume penalty. This statement applies whether or not the unconditional exterior is mixing.

The function a_W itself is unaffected because B_W disjoint B_U. Thus r_W=a_W−E_W a_W has oscillation in B_U at most 4 b_W D(U,W). Since E_U r_U=0, |r_U|≤2b_U, both innovations centered under ρ̄_V, exact conditional orthogonality gives

|Cov_{ρ̄_V}(r_U,r_W)|
 = |E_{ρ̄_V} r_U(r_W−E_U r_W)|
 ≤ 8 b_U b_W D(U,W).

Conditional densities defined pointwise by positivity on compact product coordinates give valid versions, including when outside configurations themselves have zero point probability. Gauge invariance of each innovation follows because the measure and coordinate-complement sigma fields are gauge stable.

For close or intersecting regions use the trivial bound |Cov|≤4 b_U b_W. Thus it remains only to bound the bridge D from the already proved orientation tilt, not physical interactions.

## 3. Volume-free bridge sum and actual collective innovation variance

Every tilt term counted by D(U,W) has some x∈S_α within C₀ of U and y∈S_α within C₀ of W. For any such x,y, connectedness gives |S_α|≥d(x,y). The exact weighted incidence therefore gives

Σ_{α:x,y∈S_α} ||h_α||∞ ≤ δ exp(−2a d(x,y)).

Sum over all candidate x,y; each bridge term counted at least once. Each individual coarse halo around u∈U, w∈W has bounded size and d(x,y)≥d(u,w)−2C₀. So

D(U,W) ≤ C δ Σ_{u∈U,w∈W} exp(−2a d(u,w)).

For close regions the condition d(U,W)≤C₀ is bounded by Σ_{u∈U,w∈W} 1_{d(u,w)≤C₀}. Put

k(u,w)=1_{d(u,w)≤C₀}+δ exp(−2a d(u,w)).

This symmetric nonnegative kernel has uniform row sum ≤C(1+δ) on any ordinary periodic 3D coarse mesh, by dyadic ball growth. Combining Section 2 gives, for every pair including repeated/overlapping marks,

|Cov_{ρ̄_V}(r_T,r_R)| ≤ C b_T b_R Σ_{u∈U_T,w∈U_R} k(u,w).

No trees of physical cumulants or exterior mixing assumptions used. Define nonnegative incidence matrix M_{u,e}=Σ_{T:e(T)=e,u∈U_T} b_T. Its column sums ≤CA by rooted size-weighted incidence, row sums ≤CA by unrooted incidence, hence ||M||₂≤CA. For Y=M|X|, absolute variance summation and Schur again yield

**Var_{ρ̄_V}(S_X−M_X) ≤ C Σ_{u,w}Y(u) k(u,w)Y(w) ≤ C'(1+δ) A² ||X||².**

Limits over cluster truncations valid by absolute bounded convergence in each finite volume; the estimate remains uniform. All constants depend on fixed geometry and a, not on V, spatial volume, time extent, or β apart from inherited ε,B,δ. In particular A²=B² ε^(g₀−2)=o(1) in the matching weak-coupling regime.

This is an actual direct covariance bound for the whole local innovation component at arbitrary fixed pins, including distant regions and every connected cluster size. It is the same previously checked v6 conclusion, not a further advance over 7f83446. It controls all centered L² unit tests by Cauchy, without needing within-tube PI or auxiliary spectral projection. Since centered L² is a seminorm and S_X=M_X+(S_X−M_X),

**| sqrt(Var_{ρ̄_V} S_X) − sqrt(Var_{ρ̄_V} M_X) | ≤ C A ||X||.**

Thus the full gauge-mean direct covariance target is equivalent to small collective outside-network mean covariance at this scale (up to the explicit vanishing error). We do NOT infer that M_X has the same summable pair bound: these are conditional mean observables depending on the physical outside law, and their correlations are the exact surviving term. The separate selected/spread and physical-channel interfaces remain in their earlier scopes.

## 4. Actual unpinned conditional cumulants: why repeated innovations still require physical information

The same proof under ν uses H_V=0, so D=0 and sufficiently distant innovation pairs have covariance exactly zero. More generally in the actual unpinned local Gibbs law take finitely many regions B_i pairwise disjoint and no local factor spanning two regions (e.g. separated tube neighborhoods). Condition on their joint outside O, all other raw exterior variables. Conditional density factorizes into the product of the individual region densities because each local factor meets at most one region. Let a_i be bounded real gauge-invariant mark on B_i, r_i=a_i−E_ν[a_i| outside B_i]. Their conditional laws given O are independent and have zero means; the conditional mean given outside B_i is a local Markov-boundary function included in O in this setup. These are actual local observables, even though unconditionally their distributions can be correlated via O. One may choose e.g. a_i equal to a local normalized plaquette trace supported in such a region; no artificial hidden field is introduced.

Put c_{i,j}(O)=κ_j(r_i|O), conditional cumulants, c_{i,1}=0. For finite region collection and t_i sufficiently small, the joint log generating function is exactly

log E_ν exp(Σ_i t_i r_i)
 = log E_ν exp(Σ_i log E_ν[e^{t_i r_i}|O])
 = log E_ν exp(Σ_i Σ_{j≥2} t_i^j c_{i,j}(O)/j!).

For bounded r_i the expansions about zero have a uniform positive radius for each finite collection (conditional complex mgfs lie near one since |E e^{tr}−1|≤e^{|t| sup|r|}−1; choose the analytic branch around one). This validates coefficient extraction, without assuming a uniform big-volume expansion. Consequently:

- A joint cumulant with any one region appearing exactly once is zero, since there is no t_i¹ term. In particular all cumulants of mutually distinct singleton innovations vanish.
- For any m distinct regions, each mark repeated exactly twice, coefficient of ∏ t_i² followed by multiplying all 2! gives the exact identity

**κ_ν(r_1,r_1,...,r_m,r_m)=κ_ν(v_1,...,v_m),    v_i(O)=E_ν[r_i²|O].**

Indeed every factor contributing to that multidegree uses the degree-two term for its region exactly once; the outer log generating series then gives the joint cumulant of those variance fields. For m=2 this is κ(r_i,r_i,r_j,r_j)=Cov_ν(v_i,v_j) even though Cov_ν(r_i,r_j)=0. These v_i are genuine gauge-invariant local Markov-boundary functions in the physical unpinned marginal, not constants guaranteed by locality.

### 4b. Exact necessary fourth-order bound on genuine conditional variance fields

For two distant regions with allowed support labels U_i,U_j enlarged to include the actual local Markov boundary of the innovations, let A_i=ω(U_i,U_i), A_j=ω(U_j,U_j), C_ij=ω(U_i,U_j). The spanning tree sum for four vertices with two repeated labels of each type is exactly 4 A_i A_j C_ij + 4(A_i+A_j) C_ij² + 4 C_ij³: four trees have one cross edge and both within-label edges, eight have two cross edges and one of the two within-label edges, and four span the bipartite K2,2 with three cross edges. Therefore the v7 CT hypothesis would necessarily imply

|Cov_ν(v_i,v_j)| ≤ 4 K_L⁴ ||r_i||∞² ||r_j||∞² [A_i A_j C_ij+(A_i+A_j)C_ij²+C_ij³].

For fixed-size coarse labels this requires actual summable spatial covariance of the conditional variance fields, not just of original centered marks. The factor K_L⁴ is stated explicitly; this is a necessary condition, not a sufficient direct alternative or a claim it fits the required cutoff budget.

A concrete Wilson boundary field is available wherever the support includes a raw link e with no selected link in its adjacent plaquettes (so no selected-link normalizer depends on e; such links exist in fixed widened stencils away from the selected path interiors). Under ν conditional on all other raw links, its six fundamental Wilson staples sum as a quaternion vector, and the conditional link law is exactly S³ vMF with concentration κ=β||staple sum||, up to the accepted Wilson normalization convention, and unit direction u. Take a normalized plaquette trace involving e, which is a unit linear quaternion functional w·q at fixed other links. With m(κ)=E[u·q] under that conditional law, rotational symmetry and differentiation of log ∫exp(κ u·q) give the exact conditional variance field

v_e = (w·u)² m'(κ) + [1−(w·u)²] m(κ)/κ,

interpreted continuously as 1/4 at κ=0. The formula follows from the radial Hessian of the log partition in the stake-vector parameter, or differentiating along parallel and orthogonal directions. It is invariant under the underlying vertex gauge transformations, which act as orthogonal changes of quaternion coordinates. At aligned staples w=u and κ large, v_e=m'(κ)→0 by concentration on the unique maximizer of u·q. At canceled staples κ=0 the conditional law is Haar and the variance is 1/4. Both are actual local link configurations (set the other links in the six distinct neighboring plaquettes so their ordered three-link products agree or cancel pairwise; each staple has an independent opposite parallel edge available in nondegenerate geometry), with open neighborhoods of positive probability at each finite β by positivity. Hence for sufficiently large β this explicit variance field is not constant. This is not proof of nondecay of its long-distance correlations; it shows the conditional moment fields left by the repeated-cumulant identity are real local Wilson variables, not necessarily deterministic artifacts. The precise CT requirement concerns their actual covariance, and likewise higher conditional moment fields.

This identifies a precise obstruction to using only independence/centering of private link interiors to prove CT(K_L): repeated separated innovation marks carry the correlations of their physical conditional variances and higher local cumulants. CT requires repeated and overlapping marks, so proving all singleton distant cumulants zero is insufficient. This does not prove those real variance-field correlations fail to decay; it locates what still requires a Wilson estimate.

## 5. Outcome and red scope

The actual all-pin innovation covariance already solved in v6 is independently reproduced with its volume-free vanishing coefficient B² ε^(g₀−2). The new result is the actual unpinned singleton and repeated conditional cumulant reduction, including the necessary fourth-order conditional variance covariance criterion and explicit local field. Neither establishes all-order CT(K_L), the anchored alternative, or uniform small covariance of M_X on arbitrary fixed pins. The actual unpinned boundary-field connected correlations and the physical outside-network conditional mean covariance remain open; no structural toy model substituted. No claim uniform physical-time mass, equivalence of auxiliary and physical gap, hidden-sector recovery, continuum OS existence, or Clay theorem.
