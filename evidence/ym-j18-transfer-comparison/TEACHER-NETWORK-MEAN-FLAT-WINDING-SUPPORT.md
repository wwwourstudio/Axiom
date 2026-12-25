# Teacher network-mean successor: exact noncentral-cycle support at flat pins
Author: Uncle Ted.

**Provenance:** actual frozen learned teacher problem-only selection preregistration d8c2d2547e293d32daa0560f3ffc8d49c104f11a, teacher-next-problem-routing-v5 decision, exact red: “Uniform smallness of this collective conditional mean covariance is not proved: the physical exterior may correlate far disjoint networks.” Independent solver chose the subgraph stabilizer and winding-length support argument. Uses the accepted actual gauge orientation and connected-network low-energy reduction, not an invented physical polymer expansion. No new training/native Lean or mass-gap proof.

**Result:** actual conditional outside-network mean pairing is uniformly small for a precise real pin subclass with geometric weighted noncentral-cycle support, including all SO(3)-flat coarse pins with arbitrary noncentral periodic torons on bounded-aspect regular tori of unbounded size. This is direct norm control without assuming physical exterior mixing, not arbitrary fixed-pin/cutoff/volume full closure.

## 1. Actual network marks and exact additional vanishing condition

Use the accepted all-path trimmed actual SU(2) Wilson exterior law at fixed source pins V, actual augmented gauge integration, and exact convergent connected **orientation-only** polymer expansion of TEACHER-GAUGE-MEAN-CYCLE-NETWORK-LOW-ENERGY.md. At fixed actual exterior ξ, gauge orientation edge factors φ_e(g,V)=q_e(g_x^{-1}V_e g_y|ξ)−1 have |φ|≤ε and unit endpoint derivative bound B=e^δ G. Each connected leafless coarse edge set γ has activity
z_γ(ξ,V)=∫∏_{e∈γ} φ_e(g,V) dg,
with independent Haar on its vertices. For fixed ξ this activity is a **gauge-invariant function of the retained pins on its subgraph γ**, by substituting g_x→u_x g_x under any independent vertex gauge change u_x of V. This does not require gauge invariance of fixed ξ itself. D_e z_γ extends smoothly across all pins by compact smooth integration.

If every loop holonomy of V restricted to the connected γ is central ±I, choose a spanning tree of γ and transform its tree links to identity. Every remaining edge equals a rooted fundamental loop holonomy up to orientation, hence central. In that representative global SU2 conjugation fixes all edges and acts by Ad on every left Lie tangent. A smooth invariant scalar function has derivative invariant under that full adjoint action; only zero invariant covectors exist on su2. Therefore
**D_e z_γ(ξ,V)=0 for every e,ξ whenever V|γ has only central loop holonomies.**
This is exact nonlinear all-configuration subgraph symmetry, not a linearization or exterior correlation hypothesis. It applies to the connected marked root of each differentiated cluster term; all other activity factors can be arbitrary.

For each coarse edge e define the pin-dependent minimum root size
s_e(V)= min{|γ| : γ is connected leafless edge set, e∈γ, and V|γ has a noncentral loop holonomy},
with s_e=∞ if none, t^∞=0 for 0<t<1. This is at least actual graph girth g0 when finite. For any differentiated cluster term marked at e with root γ failing the condition, the actual signed term is zero pointwise ξ, and its conditional exterior mean is zero exactly.

## 2. Actual outside-network conditional mean bound by noncentral root count

In the accepted orientation KP expansion, a differentiated term T=(Γ,j,e) (root occurrence γ_j containing e), union U, total size K=Σ|γ_j|, contributes a_T times ||X_e|| to actual gauge-invariant mean score. Its absolute bound b_T=(B/ε)|u(Γ)| ε^K/n!, with usual ordered tuple n!. Conditional outside-network mean E_T a_T in actual gauge-averaged posterior ρ̄_V obeys ||E_T a_T||∞<=b_T because conditional expectation is a contraction, and equals zero for vanishing root terms identified above. No support or independence of outside conditional means asserted.

For fixed e, reroot marked occurrence; accepted enlarged activities (sqrtε)^{|γ|} and rooted derivative sum Π_γ≤e^{|γ|} by the orientation-only KP criterion. Count connected root sets γ∋e of size k by C_Δ^k, and restrict k≥s_e. Thus both actual absolute derivative term sum and absolute sum of outside-network mean terms obey
Σ_{T marked at e, nonzero} b_T
 <= (B/ε) Σ_{γ∋e, |γ|≥s_e} (sqrtε)^{|γ|} Π_γ
 <= C(B/ε) t^{s_e(V)},    t=C_Δ e sqrtε <1/2
for sufficiently large L in β=O(log L). Ordered occurrence counting is same as accepted rooted expansion (marked occurrence choices turn n! into rooted series). Constants fixed bounded degree; ε=0 case all scores zero.

The actual remaining network conditional collective mean in previous reduction is
M_X=Σ_T ||X_{e(T)}|| E_T a_T,
with sign inside a_T and predetermined source direction. Absolute term sum and Cauchy over e give
**||M_X||∞ ≤ C(B/ε) [Σ_e t^{2s_e(V)}]^(1/2) ||X||.**
The same bound holds for full gauge-averaged score `bar r_X` before outside conditional expectations, since both term sums bounded by same absolute series. Consequently for any actual gauge-averaged low test `barψ`,
**|Cov_{ρ̄_V}(M_X,barψ)| ≤ C(B/ε) [Σ_e t^{2s_e(V)}]^(1/2) ||X|| ||ψ||_{L²(ρ_V)}**
by norm contraction of conditional orientation average and centered L²/Cauchy. This is actual fixed-pin bound even for arbitrarily correlated outside law, with no physical exterior mixing estimate. It is useful when the displayed weighted geometric sum is controlled independently of volume/cutoff. It does not assert that sum is bounded at generic pins.

## 3. SO(3)-flat coarse pins with noncentral winding

Take full regular periodic spatial coarse graph of dimension d=3 (same argument fixed dimension d), periods n_1,...,n_d≥4. Allow all elementary plaquette holonomies of V to be central ±I (not necessarily identity), i.e. SO(3)-flat pins. Project to SU2/{±I}=SO3: every plaquette is then identity. Holonomy of contractible loops is identity in SO3 by elementary plaquette deformation/backtracking (equivalently on universal cover cubical complex flat connection transports independently of contractible path). Thus it defines a homomorphism π_1(torus)=Z^d→SO3 by global winding generator holonomies. Let J be directions whose full winding generator has nonidentity SO3 image, equivalently noncentral SU2 lift. This classification is basepoint-independent up to conjugation. If J empty, all loop holonomies central, s_e=∞ and entire network mean vanishes exactly, consistent with prior center-flat result 3776395.

If J nonempty, let ℓ_nc=min_{j∈J} n_j. Any noncentral loop has nonzero winding component in at least one j∈J (otherwise its SO3 holonomy identity). Any simple closed edge loop with winding component k_j nonzero has fine coarse graph length≥n_j (lift to universal cover: displacement k_j n_j in that axis, each edge moves coordinate at most1). If connected γ contains some noncentral loop, then at least one fundamental spanning-tree cycle is noncentral, because if all fundamental holonomies central then every loop word central. Such fundamental cycle is simple and uses ≤|γ| edges. Therefore every eligible root γ has |γ|≥ℓ_nc; all e satisfy s_e(V)≥ℓ_nc. Crucially, generic noncentral *global toron holonomy* does not require central V, so this extends beyond center-flat or near-center ℓ² class. Local noncentral winding support is the source of surviving gauge-averaged force marks.

Let N_e=d∏ n_j. From Section2,
||M_X||∞, ||bar r_X||∞ <= C(B/ε) sqrt(N_e) t^{ℓ_nc} ||X||.
For bounded aspect ratio max n_j / min n_j ≤A fixed, N_e≤d A^d ℓ_nc^d because ℓ_nc≥min n_j. For t≤1/2 and ℓ_nc≥4,
ℓ_nc^{d/2} t^{ℓ_nc} <= C_d t^4
uniform all integer ℓ_nc (bound ℓ^{d/2}2^{-(ℓ−4)} by its finite supremum). Thus
**||M_X||∞, ||bar r_X||∞ <= C_A B ε ||X||**
since t=C_Δ e sqrtε. This is genuine arbitrary-size-volume uniform direct smallness on these flat pins, includes arbitrary allowed SO3 commuting toron values, no assumption their group angles near identity. Same bound for actual covariance of remaining network mean against gauge-averaged low tests, times ||ψ||₂. The accepted local-centered network error + gauge orientation low overlap bounds close the selected low-overlap estimate on this pin class. Alternatively since full gauge-averaged residual mean itself is uniformly tiny, exact orientation variance decomposition gives actual direct selected residual variance <=C G²||X||²+C_A B² ε²||X||²; accepted within-path and selected/original spread fiber derivative difference then yields small full original retained source force covariance DIRECT alternative on this class, no full denominator ratio claimed.

For unbounded aspect ratio, Section2 still applies with precise condition (B/ε) sqrt(N_e) t^{ℓ_nc}→0. It allows extensive tori under the condition but is not uniform if a short noncentral winding direction is held fixed while transverse volume grows arbitrarily. In that case the orientation root suppression alone cannot bound sum of many parallel winding marks. No claim actual exterior correlations align; this is the limitation of the bound.

## 4. Remaining red scope

Generic retained pins with noncentral local plaquettes may have s_e=g0 on a positive density of links; weighted sum grows with volume and the bound does not close original fixed-pin arbitrary-volume target. Neither actual stationary pin concentration on SO3-flat nor β(a) scaling itself implies this class contains typical pins. Exact conditional mean covariance for generic fixed pins still needs genuine physical exterior decorrelation or another uniform low-mode criterion. The prior structural countermodel does not establish failure of pure Wilson; this note instead proves an actual class-specific positive estimate exploiting exact gauge invariance and topology of the accepted orientation network expansion. Neutral/charged hidden recovery, full physical-time decay and continuum existence remain independent. No physical mass-gap claim.
