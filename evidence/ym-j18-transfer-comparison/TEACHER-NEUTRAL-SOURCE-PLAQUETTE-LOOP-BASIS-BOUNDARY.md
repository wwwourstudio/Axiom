# JEPA v9: actual neutral paired source, plaquette-energy reduction, loop basis and spatial boundary prediction

Author: Uncle Ted.

**Provenance:** actual saved learned JEPA v9 problem-only directive [85eb8307ee9b9005e07edea094861508ca60c7f9](https://github.com/wwwourstudio/Axiom/blob/85eb8307ee9b9005e07edea094861508ca60c7f9/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v9/teacher-neutral-response-problem-decision.json), R-FORCE-AT proxy .2811744920025052 (native conditional-curriculum acceptance proxy, not probability of physical proof). Exact target actual unpinned stationary weak-coupling SU2 Wilson exterior ν, separated pure free exterior links i,j, chosen plaquette trace A_i, M_i(h)=E_i exp(h A_i) E_i exp(−h A_i), R_{ij}(h,k)=log E M_iM_j−log E M_i−log E M_j, uniform-in-volume distant real source decay s0>3 with inherited cutoff constants or comparably strong actual bound. Worker independently selected exact vMF weak-coupling amplitude reduction, analytic two-scalar loop basis, and spatial reflection conditioning. No prescribed proof method, native Lean compilation or training.

**Status:** exact new physical asymptotic reduction to ordinary elementary plaquette energy covariance with one additional power of β^-1 in error; sharper actual source Taylor moments; exact convergent local two-scalar Wilson-loop polynomial expansion with explicit degree/cutoff transfer cost (conditional decay implication); exact spatial boundary-prediction identity and reduction of arbitrary separated pairs to reflected single-source variance. No distant actual covariance decay proved. All remainder and source amplitudes uniform volume, but nondecaying in separation unless actual new physical premise. No full CT or mass gap.

## 1. Actual measure, free-link source and prior no-log bound

Use the exact v9 geometry: homogeneous nondegenerate dyadic periodic spatial SU2 fine lattice, temporal stationary limit of raw finite even periodic Wilson law, β≥2, normalized product Haar, d_p=1−ReTr U_p/2. Entire argument applies also even spatial periods ≥4 by independently audited even-torus extension bba9478, b544653. Keep dyadic as directive scope. ν actual unpinned exterior marginal after integrating selected raw links; pure free link has no generated normalizer incident, so its conditional q_i true bare vMF, H_i=sum six unit staples, preferred a_0 among them, A_i=q_i·a_0. All staples transform together by quaternion left-right orthogonal action, scalar observables gauge invariant. ν expectation of exterior observables equals raw stationary Wilson expectation μ. At two separated free links require no mutual staple dependence (automatic outside fixed fine star range); their joint conditional law given remaining exterior is product and their local conditional means do not involve the other's link. No fixed retained endpoints or arbitrary generated-link conditional asserted.

Accepted v8 result f63aa05, even-period audit b544653: for each actual raw plaquette and every fixed integer m≥1, E_μ d_p^m≤C_m β^-m, P_μ(d_p≥t)≤C_*exp(−βt/8). Uniform spatial volume. Transfer-normalized no-log estimate valid after stationary temporal limit, not all finite temporal aspect ratios. Let s_i=6−|H_i|. Pointwise s_i≤Σ_{p∋i} d_p for every q, since |H_i|≥q·H_i. Thus Eν s_i^m≤C_m β^-m and Pν(|H_i|<3)≤6 C_*exp(−β/16) (six defects sum >3 forces one >1/2). On good staple set |H_i|≥3 define a=H_i/|H_i|, c=a_0·a, κ=β|H_i|. Then 1−c≤s_i because Σ_{all six}(1−a_j·a)=s_i. Below any fixed L^p estimate constants depend on p but not cutoff or volume; β≥2. Bad event can use bounded observables and exponentially small probability.

## 2. New leading variance identity: actual elementary plaquette energy

For SU2 vMF, x=q·a, u=1−x, density of u∈[0,2] proportional e^(-κu)√(u(2−u)). For r=0,1,2 and κ≥1, expand √(2−u)=√2(1+O(u)) on [0,1], bound remaining integrals exponentially for u≥1, use Gamma integral. The normalized moments are
E u^r=Γ(r+3/2)/Γ(3/2) κ^-r[1+O_r(κ^-1)].
The denominator ≥(2/3e) κ^-3/2 by restricting u≤1/κ, so ratio error uniform κ≥1. Hence
m(κ)=E x=1−3/(2κ)+O(κ^-2),
Var(x)=E u²−(E u)²=3/(2κ²)+O(κ^-3),
E(1−x²)/3=1/κ+O(κ^-2).
All exact estimates with absolute errors, not a formal Gaussian approximation.

Write b_i=E_i[d_{p_i}]=1−c m(κ), actual chosen plaquette conditional defect; Q_i=Var_i(A_i)=c² Var(x)+(1−c²)E(1−x²)/3. On |H|≥3, since κ=β(6−s_i), c∈[-1,1], 1−c≤s_i≤3,
|b_i−[(1−c)+1/(4β)]|≤C(β^-2+s_i/β).
Indeed |c/|H|−1/6|≤C s_i. Similarly
|Q_i−[(1−c)/(3β)+1/(24β²)]|≤C(β^-3+s_i β^-2+s_i²/β):
radial term c²·3/(2κ²) differs from 1/(24β²) by O(s_i β^-2), tangent main (1−c²)/κ differs from (1−c)/(3β) by O(s_i²/β) as |(1+c)/|H|−1/3|≤C s_i; tangent remainder O(s_i β^-2).
Combining and using no-log s_i moments, and on bad event bounded b_i∈[0,2], Q_i∈[0,1], gives for every fixed p≥1:
**Q_i = b_i/(3β) − 1/(24β²) + e_i,  ||e_i||_{L^p(ν)}≤C_p β^-3.**
Also ||b_i||_p≤||d_{p_i}||_p≤C_p β^-1 by conditional Jensen, ||Q_i||_p≤C_p β^-2. Deterministic subtraction is essential: at perfectly aligned six unit staples c=1, κ=6β, Q_i≈1/(24β²), b_i≈1/(4β), both consistent. No statement b_i is deterministic at weak coupling.

For separated pure free links, actual conditional independent q_i,q_j and no cross-star dependency imply
E_μ[d_{p_i} d_{p_j}]=E_ν[b_i b_j], E_μ d_{p_i}=E_ν b_i.
Thus exactly Covν(b_i,b_j)=Covμ(d_{p_i},d_{p_j}). Expanding Q covariance with L² Cauchy and constants:
**Covν(Q_i,Q_j) = Covμ(d_{p_i},d_{p_j})/(9β²) + O(β^-5),**
uniform all such positions and volume. This isolates the leading fluctuation from a simple elementary plaquette energy-energy correlation of the original raw Wilson measure. Error is uniform amplitude, NOT spatially summable. Even proving actual energy-energy clustering alone with no error localization would not finish the exact neutral source. This is not replacing conditional measure by an independent Gaussian field.

## 3. Sharper conditional-copy source moments and neutral response

Let q,q' independent actual conditional vMF given exterior (replicas only for one local integral). A=q·a_0=c x+√(1−c²)Y, with transverse unit direction component |Y|≤√(1−x²)≤√(2u), similarly A'. For integer m≥1, |A−A'|^{2m} bounded by C_m[u^{2m}+u'^{2m}+(1−c²)^m(u^m+u'^m)] using sum power inequality. On good event conditional average ≤C_m(β^-2m+s_i^m β^-m) from exact vMF radial moment bound (all fixed m by Gamma numerator). On bad event ≤2^{2m}. With no-log s_i moments this proves
**||E_i[(A−A')^{2m}]||_{L^p(ν)}≤C_{m,p} β^-2m** for all fixed p≥1.

Exact M_i(h)=E_i cosh(h(A−A')) (independent copy, hence even); G_i(h)=(M_i(h)−1)/h² removable at zero equals Q_i. For fixed small complex |h|≤r≤1, Taylor tail denominators controlled by |A−A'|≤2; after terms through h^{2m−2} in G, remainder ≤C_m |h|^{2m} E_i |A−A'|^{2m+2} pointwise. Consequently
||G_i(h)||_p≤C_p β^-2,
||G_i(h)−Q_i||_p≤C_p |h|² β^-4,
and general source Taylor remainder L^p≤C_{m,p}|h|^{2m} β^(-2m−2).
This improves prior f63aa05 source-amplitude derivative estimate from O(h²Q) to actual integrated O(h²β^-4). These constants per fixed order; no all-order CT.

As in f63aa05, R=h²k² H with analytic H near fixed polydisc (complex covariance bilinear), exact R=log(1+h²k² Covν(G_i,G_j)/(E M_i E M_j)). Here E M_i=1+O(h²β^-2) and |Cov(G_i,G_j)|≤Cβ^-4; take r small independent volume/cutoff for analytic log and denominators. Difference between H and Cov(Q_i,Q_j) ≤ Cβ^-6(|h|²+|k|²) from Cauchy on G−Q, normalization correction O(β^-6(|h|²+|k|²)), and log remainder O(β^-8 |h|²|k|²) absorbed. Hence
**R_{ij}(h,k)/(h²k²) = Covμ(d_{p_i},d_{p_j})/(9β²) + O(β^-5)**
uniform fixed real |h|,|k|≤r (zeros via removable) and separated pure free links. If the actual ordinary energy covariance is tiny at far distance, this gives a better amplitude O(β^-5) but not distance decay, cannot sum over infinite volume. For bounded multiplicity per coarse spatial site, total remainder on radius R is O((1+R)^3 β^-5), tending to zero when R=β^γ, γ<5/3; this is a conditional decomposition of near-field contribution, not an improved full near-field covariance unless leading energy term also controlled.

## 4. Exact convergent local two-scalar Wilson-loop polynomial basis

To avoid a nondecaying asymptotic remainder entirely, reduce exact actual sources to a particular countable family of bounded ordinary local loop polynomials. Define u=|H_i|²/36 ∈[0,1], v=a_0·H_i/6 ∈[-1,1] (now u denotes Gram scalar, not radial defect). Both are sums of local relative-staple loop traces: u=Σ_{l,m} a_l·a_m/36, v=Σ_l a_0·a_l/6. Pairwise scalar products correspond to real normalized trace of closed relative-staple holonomy, both constituent paths have common endpoints; gauge invariant and fixed fine star support. These two scalars contain all dependence of M_i on local field.

Normalized Haar radial vMF integral for quaternion field vector B with squared norm z is the entire function
F(z)=Σ_{n≥0} z^n/[4^n n!(n+1)!]
(derive by integrating exp(√z x), using normalized S³ coordinate moments E x^{2n}=(2n)!/[4^n n!(n+1)!]; extend analytic). Therefore, for real physical u,v and any amplitude,
M(h;u,v) = F(36β²u+12βhv+h²) F(36β²u−12βhv+h²) / F(36β²u)^2.
The complex formula is analytic continuation, not physical complex probability.

For real x≥0, F(x)>0 and termwise F^{(m)}(x)≤4^-m F(x) since F^{(m)} coefficient 4^(-n-m)/[n!(n+m+1)!]. Consequently |F(x+z)−F(x)|≤F(x)(exp(|z|/4)−1), |F(x+z)|≤F(x)exp(|z|/4). If complex u has dist(u,[0,1])≤c_1 β^-2 with c_1 fixed sufficiently small, choose x=36β² times closest real point in [0,1]; |36β²u−x|≤36c_1, hence denominator magnitude ≥F(x)/2 and no zeros there. If complex v stays within fixed distance of [-1,1] and |h|≤r1 (fixed), numerator arguments differ from x by at most 36c_1+C β|h|+|h|². Thus |M(h;u,v)|≤C exp(Cβ) on this complex neighborhood. Evenness and M(0)=1; Cauchy in h on fixed larger disk gives |G=(M−1)/h²|≤C exp(Cβ) for |h|≤r<r1, with removable h=0. This intentionally loose bound on analytic continuation is uniform volume; sharper real physical amplitude from Section3 remains available.

Let t=2u−1∈[-1,1]. Choose Bernstein complex ellipses for t and v with radii ρ_1=1+c_2 β^-2>1 and ρ_2=constant>1 sufficiently small enlargement, so images remain inside those neighborhoods (ellipse thickness O(ρ−1)). Standard Laurent/Cauchy expansion via t=(z+z^-1)/2, v=(w+w^-1)/2 gives double Chebyshev series
G_i(h)=Σ_{p,q≥0} a_{pq}(h;β) B^i_{pq}, B^i_{pq}=T_p(2u_i−1) T_q(v_i).
Specifically analytic function composed with Joukowsky maps is analytic on product annuli ρ_j^-1<|z|<ρ_j; Laurent coefficients bounded by sup times inverse radii powers on slightly smaller annuli, and symmetry z↔1/z identifies ±p terms with Chebyshev. Shrink constants in ρ_j to absorb boundary choice. Hence |a_{pq}|≤C e^{Cβ} ρ_1^-p ρ_2^-q, uniformly |h|≤r. B^i_{pq} are bounded by 1 on real physical fields, local gauge-invariant polynomials of degree p+q in two explicit loop Gram scalars, fixed spatial support independent p,q. Absolute convergence allows expectations and covariance termwise. Constant modes irrelevant to covariance.

**Actual sufficient predecessor (not proved):** suppose on the true raw Wilson law, for exactly this polynomial family at separated free link stars,
|Covμ(B^i_{pq},B^j_{ab})| ≤ A'_L (1+p+q+a+b)^d (1+D)^(-s0),
s0>3 fixed, d fixed nonnegative, A'_L volume-independent, with actual coarse supports D and bounded multiplicity. Then double summation gives
|Covν(G_i(h),G_j(k))| ≤ C_d e^{Cβ} (1+β)^(4+2d) A'_L (1+D)^(-s0)
uniform small sources. Indeed v-degree sums converge with exponential ρ_2^-q; t-degree sums each O(β²), with total polynomial degree factor cost O((1+β)^(2d)) (bound the d-th moment of geometric series). Real M_i≥1 and bounded ≤e^{2r}, E M_i M_j/(E M_i E M_j) stays in [e^-4r,e^4r], so log Lipschitz on that interval; exact identity then gives
|R_{ij}(h,k)|≤C_d |h²k²| e^{Cβ}(1+β)^(4+2d) A'_L (1+D)^(-s0).
This is stronger than unnormalized real response criterion and exact, no residual. It reduces all arbitrary strong source derivatives to a two-scalar family of ordinary bounded local loop polynomials with explicit cutoff transfer cost. If β=O(log L) this cost grows at most polynomial in L, but actual A'_L and inherited δ,B,ε products must be checked, not inferred. Requiring polynomial degree prefactor is a real extra restriction; arbitrary exponential cost per degree cannot be summed against shrinking ρ_1 without further decay. No physical covariance estimate for this polynomial family established. It is a narrower mark class, not assumed universal CT.

## 5. Exact spatial reflection and boundary prediction; reduce pair to single source

Lift each actual M_i to full raw stationary μ as a local scalar function of raw staples, even at reflected links that need not be free in original selected layout (the same raw local bare-star observable, not a false claim generated conditional type). Gauge invariance and local stencil retained. For two sources with fixed bounded fine stars and spatial fine displacement choose coordinate of maximal circular distance d on periodic spatial torus, d≤n_axis/2. For d sufficiently greater than star widths, choose site plane a nearest midpoint along shortest circular path and opposite plane a+n_axis/2. Stars in opposite closed halves, each at distance at least d/2−C from both planes (rounding and star width). For bounded coarse tube labels, coarse D far implies this physical fine separation at least c L D−C L in the standard matching path geometry; or state bound in actual fine d and convert using exact support map. No assumption time-axis decay; original temporal stationary law retained.

Finite periodic raw site-plane conditional independence and reflection invariance proved in bba9478/f63aa05: condition B on all tangential plane raw links, includes full temporal history of the two planes in stationary limit. Need ensure conditional product remains true after temporal limit rather than interchange conditional expectations unjustified. Here fixed finite spatial torus allows direct proof:

* The actual stationary infinite temporal Gibbs state μ is the local weak limit of finite temporal-period Wilson laws at fixed spatial periods, hence obeys finite-window Wilson specifications (finite-range continuous positive density, local conditional test function identity passes to limit).
* Condition on plane-link history B and interior-exterior raw links outside temporal window [−T,T]. The remaining left/right open-half raw link variables in this window have conditionally independent densities: site-plane plaquettes never cross both strict halves, plane-only action fixed. Within each half, group variables by original temporal slice, including temporal links from t to t+1 in block t, spatial links at t in block t, with plane links excluded as fixed. All plaquettes couple at most neighboring time blocks. Assign within-block and adjacent terms to kernels K_t(x,y) with normalized Haar products, varying with B. Finite spatial volume and bounded defects yield 0<a=exp(−Cβ V)≤K_t(x,y)≤1 uniformly B, t, endpoints. Boundary factors treated as endpoint conditions or bounded slab endpoint kernels; no assumption uniform a in spatial V.
* For such 1D chain with arbitrary fixed right endpoint/future weight, forward bridge transition has density K_t(x,y) g_{t+1}(y)/∫ K_t(x,z)g_{t+1}(z)dz ≥ a g_{t+1}(y)/∫g_{t+1}; preceding steps use positive future weight even if terminal endpoint fixed. Thus differences from two left endpoints with same right endpoint contract in TV by (1−a) each step. Same reversed argument controls right endpoint with fixed left. For any bounded central-cylinder observable, conditional expectation oscillation over both far endpoint configurations ≤C||F||∞ (1−a)^(distance to window ends, adjusted one block). This uses bridge minorization at fixed V only for qualitative uniqueness.
* For increasing time windows, inner expectation in larger window is mixture over smaller-window endpoints by local Markov property. Uniform oscillation shrinking implies expectations converge uniformly over all endpoints to a measurable function of B alone, separately for each half. Since raw μ conditional finite-window products factorize, conditional on B and taking limit gives Eμ(FG|B)=Eμ(F|B)Eμ(G|B) for opposite-half bounded local cylinder marks (extend by bounded approximation). Reflection leaves B links fixed and maps halves with same law; μ invariant under spatial reflection from finite periodic limits. Hence Eμ(θF|B)=Eμ(F|B). Raw conditioning may include gauge-variant plane links; invariance of F and law under gauge transformations makes resulting predictor covariant/invariant on B, no gauge-orbit restriction discarded.

Therefore actual stationary centered F=M_i−E M_i, G=M_j−E M_j, opposite-half:
Covμ(M_i, M_j)=Eμ[E(F|B) E(G|B)],
Covμ(M_i, θM_i)=Varμ(E[M_i|B])≥0, and analogous j.
Cauchy gives
**|Covν(M_i,M_j)|² ≤ Varμ(E[M_i|B]) Varμ(E[M_j|B]).**
This also follows by reflection CS without stationary conditional passage; the direct proof above establishes its exact boundary-predictor interpretation in actual μ. For fixed neighborhoods original real sources satisfy M_i=1+h²G_i, hence each predictor variance ≤C h^4 β^-4 by conditional Jensen and Section3. To get distance, a sufficient actual single-source condition is:
Varμ(E[G_i(h)|two spatial plane-link histories at distance ≥r_f from star]) ≤ A''_L (1+r_f/L)^(-s0),
for spatial axes, all positions/local types, real |h|≤r, fixed s0>3, volume-independent A''_L with proper cutoff. This is about only the special neutral local source and boundary prediction, not all functions, and does not assume a physical time gap. Via max-coordinate reflection and log response Lipschitz, implies |R_{ij}|≤C |h²k²| A''_L (1+D)^(-s0), stronger than required unnormalized F(D). Far boundary prediction decay is unproved; the time bridge minorization above is merely fixed finite volume conditional factorization, not a cutoff-uniform bound in spatial separation. No use of exponential smallness in original temporal direction to assert spatial decay.

## Outcome and physical red leaf

Three new scoped actual advances: (i) explicit leading elementary plaquette covariance relation and sharper local source moment expansion, no log in β, (ii) convergent exact bounded two-loop-Gram-scalar polynomial basis with explicit analytic transfer cost, (iii) exact stationary spatial plane prediction identity and reflected-single-source sufficiency. Neither actual polynomial covariance decay nor actual far boundary-predictor decay obtained. Small local amplitude cannot by itself control arbitrarily many remote sites. No all-order CT, full-field spectral or continuum claim.

Source chain: exact v9 teacher directive above; f63aa05 TEACHER-MOMENT-FIELD-NOLOG-CHESSBOARD-NEUTRAL-SOURCE.md, bba9478 TEACHER-MOMENT-FIELD-EVEN-TORUS-CHESSBOARD.md, b544653 independent audit, 9375a06 W2-STATIONARY-ACTION-BOUND.md. Derivations included directly. Author: Uncle Ted.
