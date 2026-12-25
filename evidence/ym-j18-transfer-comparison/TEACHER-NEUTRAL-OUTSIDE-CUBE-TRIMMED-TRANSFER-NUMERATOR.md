# JEPA v25: density-trimmed actual outside-source transfer numerator and low sum-energy profile

Author: Uncle Ted.

Provenance: exact actual frozen machine problem [b8e246f0](https://github.com/wwwourstudio/Axiom/blob/b8e246f05481d09519979383ccf8115307e09b17/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v25/teacher-neutral-outside-cube-problem-decision.json). Independent method: exact exterior-cap conditional numerator, remove small posterior denominators by true endpoint-law tail and actual source higher moments, then source-specific transfer spectrum for fully spatially saturated geometry. Analytic work only, no training/native Lean or numerical Wilson simulation.

**Result.** An actual source-specific sufficient estimate for the outside-shell predictor (saturated spatial torus) or for the cap increment (unsaturated lateral prism) in terms of an *unnormalized marked transfer numerator* Hilbert–Schmidt form, without the prior inverse Doeblin-density penalty. Actual two-cap joint density itself supplies the small-denominator tail and the genuine neutral-source amplitude supplies the energy on it. In saturated geometry this numerator has an exact nonnegative **sum-energy** source spectral measure, with zero vacuum-vacuum weight, and a low-weight profile would yield outside prediction at the required spatially saturated temporal radius; exponent and amplitude transfer explicit. In unsaturated geometry an analogous exact averaged **conditional inhomogeneous** numerator controls only the cap increment, not the surviving lateral prediction. No proof of the needed uniform spectral/numerator or lateral bound, physical q>3 or Yang–Mills gap.

## 1. Actual source and elementary two-boundary denominator trimming

Use actual stationary unpinned SU(2) Wilson raw μ at fixed finite even dyadic spatial periods≥4 and original Euclidean-time stationary limit, β≥2. Fixed real |h|≤r, original local neutral bare source F_i=M_i(h)−E_μM_i(h), canonical r5 as in directive. No other branch. Source true centered L^{2p} for every fixed finite p>1 obeys
    ||F_i||_{2p}² ≤ C_{p,r} |h|⁴ β^-4 = C_{p,r} A_h
by checked actual source moments f63aa05/de88929 (centered conditional-copy mgf and higher plaque-variance moments), h=0 trivial. All following variables are actual conditional marginals of μ, never independent exterior substituted.

The following observation controls an exact two-endpoint prediction even when its actual density relative to a product endpoint reference can be tiny. Let ℳ be a conditioning sigma field (may be trivial or actual lateral history). Actual endpoints x,y have joint conditional law η_ℳ and actual one-endpoint marginals η_ℳ^- and η_ℳ^+. Suppose joint density d_ℳ(x,y)=dη_ℳ/d(η_ℳ^-⊗η_ℳ^+) exists and is strictly positive a.e. (proved in Wilson geometries below). Define true conditional-centered source U=F_i−E[F_i|ℳ], and
    G_ℳ(x,y)=E[U|ℳ,x,y],
    B_ℳ(x,y)=d_ℳ(x,y) G_ℳ(x,y).
Denote
    Q=E_μ|G|²,
    S=E_ℳ ∫|B_ℳ|² dη_ℳ^- dη_ℳ^+.
The product reference only measures numerator norm, not the true endpoint law. Exact Q=E_ℳ∫|B|²/d dη^-dη^+.

For 0<ε≤1, on d≥ε the integrand integral ≤ε^-1 S. On d<ε **actual** conditional endpoint probability ≤ε, since it is integral of d over a subset of the reference product probability space. Hence by Hölder and true conditional Jensen,
    E_μ |G|² 1_(d<ε) ≤ ||G||_{2p}² ε^(1−1/p)
       ≤ ||U||_{2p}² ε^(1−1/p)
       ≤ 4||F_i||_{2p}² ε^(1−1/p).
This does not assume high source energy occurs on good endpoint pairs; the actual bad-pair energy bounded explicitly under the genuine law. All comparisons averaged if ℳ random, no uniform fixed-history source moment. Thus with b=1−1/p∈(0,1) and A=C_{p,r}A_h≥||U||_{2p}²,
    Q ≤ S/ε + A ε^b,     Q≤A independently.                 (1)
If 0<S≤A choose ε=(S/A)^(1/(1+b)); if S>A apply trivial Q≤A; zero case by ε→0. Therefore
    **Q ≤ min(A, 2 A^{1/(1+b)} S^{b/(1+b)}).**             (2)
At p=2, Q≤2 A^(2/3) S^(1/3); fixed higher p gives exponent approaching 1/2 from below, constants depend strongly on p/r. This is a true conditional-denominator estimate, no inverse lower bound on d, unlike outright pointwise bound 1/d≤exp(CβV). It uses only actual endpoint probability mass and actual source moment, not a minorization estimate. It also does not assert small S from small Q.

## 2. Fully spatially saturated raw shell: exact physical Markov endpoint/operator form

Choose Ω containing the original source stencil and canonical updated links and including all spatial axes, with temporal outgoing-coordinate interval [ℓ+1,u−1]. This is the exact fully saturated geometry from accepted TEACHER-FINITE-SHELL-SATURATED-TEMPORAL-BRIDGE audit; no lateral boundary. Actual raw exterior predictor equals conditional on full spatial raw sheets X_ℓ, X_u. The only additional lower crossing temporal U_ℓ in outside raw coordinates can be eliminated by inside-only slice gauge change with unchanged exterior spatial sheets and fixed-crossing change absorbed in finite integration. Both normalized source and partition ratios invariant; thus not dropping physical exterior information. If choose instead region of all raw links incident to strict interior time vertices, both crossing link sets integrated and same endpoints suffice directly. Entire spatial saturation necessary, not claimed for nonwrapping unsaturated spatial cube.

At fixed spatial torus V, genuine integrated temporal transfer kernel K(X,Y)=exp[−β(V(X)+V(Y))/2]∫ exp[−β W(X,Y,U)]dH(U), usual normalized Wilson action; positive continuous pointwise, positive selfadjoint operator (SU2 central character positivity and gauge-projection construction, already checked earlier). Strict positive Perron ψ, eigenvalue λ; normalized ∫ψ²dH=1, actual stationary Markov kernel
    P(X,dY)=K(X,Y)ψ(Y)/(λψ(X)) dH(Y),  π(dX)=ψ(X)² dH(X).
Reversible positive compact contraction on L²(π), eigenvalues p_α∈[0,1], unique p₀=1 with constant eigenfunction, possible zero subspace. Kernel r_n(X,Y)=dP^n(X,·)/dπ(Y) positive bounded for n≥1 in this fixed finite geometry. Actual temporal raw intervals have their genuine conditional normalized laws given consecutive sheets, not discarded. Gauge-invariant F_i may involve local raw temporal links; below insertion integrates them exactly.

Choose fixed central time endpoints a≤b₀ with width w=b₀−a≥1 containing full actual source and its adjacent raw variables (enlarge by fixed halo if needed). Define a real marked operator A_F by its kernel a_F(x,y) relative π product:
    ∫ φ(x) a_F(x,y) χ(y) dπ(x)dπ(y)
      = E_μ[φ(X_a) F_i χ(X_b₀)]                         (3)
for bounded test φ,χ. More explicitly, integrate the actual w-step P path conditional temporal-link factors with F_i inserted, divide terminal density relative π, no artificial raw conditional. Thus |a_F(x,y)|≤||F_i||∞ r_w(x,y). At each fixed V,β, r_w bounded by positive Perron ratios, so A_F Hilbert–Schmidt. F_i need not be temporally reflected or sign definite; A_F not assumed selfadjoint or positive. Actual source centered implies (A_F)_{00}=⟨1,A_F 1⟩=E_μF_i=0.

Put n=a−ℓ≥1, m=u−b₀≥1, N=n+w+m. True stationary endpoint joint law relative π⊗π is r_N. Actual normalized bridge prediction G(x,y)=E[F_i|X_ℓ=x,X_u=y] has exact numerator
    B(x,y)=r_N(x,y)G(x,y) = kernel of P^n A_F P^m.        (4)
Check by integrating test functions against initial and final endpoints: true stationary Markov factoring on either side of central marked slab, where actual raw temporal links in other intervals integrate to one conditional on spatial sheets, gives (4) with exact normalizers. This is equality of unnormalized conditional numerator, **not** substituting it for conditional mean. True saturated exterior mean is exactly G by endpoint gauge elimination; tower also equals exterior predictor of r5 if all actual canonical updated coordinates included.

Let S_{n,m}=||P^n A_F P^m||_{HS}². Formula (2) therefore yields genuine saturated outside prediction
    J_out(ℓ,u)=||E[F_i|actual raw exterior]||²
       ≤ min(A,2 A^{1/(1+b)} S_{n,m}^{b/(1+b)}).           (5)
No factor r_N^-1 worst-case bound in (5). This improves the *conditional numerator-to-actual prediction* step, not the unknown size of S. Valid even if endpoint density r_N very nonuniform, by actual low-density area bound. It uses true source moments, not supremum under arbitrary endpoint pins.

## 3. Exact source sum-energy measure and sufficient profile

Expanding in the genuine positive compact P eigenbasis,
    S_{n,m}=Σ_{α,γ} p_α^{2n} p_γ^{2m} |(A_F)_{αγ}|².     (6)
No thermal trace or transition energy difference: ordinary spatially finite original-time stationary Markov endpoints, both left/right propagation. Because source centered, vacuum-vacuum term vanishes exactly. Other modes may be close to one as volume/cutoff varies; no uniform gap assumed. Null modes with p=0 contribute zero for n,m≥1. For p_α,p_γ>0 define ω_{αγ}=−log(p_α p_γ)≥0, a **sum** of original-time transfer energies, not auxiliary palindrome eigenvalues. p₀ unique1 at each fixed finite geometry, so the only possible zero sum is (0,0), whose matrix element zero. Outer conditional spectral atom in local-cube auxiliary product is a different quantity; no identification assumed.

Let j=min(n,m). For matching length L≥1 choose integer j₀=max(1,ceil L) (alternative fixed offset allowed); for j≥j₀ define nonnegative anchored source measure
    σ_L=Σ_(p_α,p_γ>0) (p_α p_γ)^{2j₀}
                         |(A_F)_{αγ}|² δ_{ω_{αγ}}.
Then (6) gives S_{n,m}≤∫e^(−2(j−j₀)ω)dσ_L. At fixed β,V, σ_L finite and no atom at zero. No uniform total bound is assumed. In contrast to prior spatial-axis **thermal energy-difference** measure at finite original temporal period, this is a fully saturated original-time stationary two-sided **sum-energy** mark norm. The latter does not substitute for unsaturated spatial boundary correlation.

A concrete sufficient source-specific input (unproved) would be uniform across admissible β,V/source type/h,
    σ_L([0,t]) ≤ B_L (Lt)^s  for 0≤t≤1/L,
    σ_L total ≤ B_L,
for an exponent s>0 and actual B_L consistent with physics. Integrate by parts/Laplace survival identity:
    ∫ e^−kω dσ = k∫_0^∞e^−kt σ([0,t])dt,
k=2(j−j₀)>0. With that low-weight profile get ≤C_s B_L(1+j/L)^−s for j≥2j₀, high t via exp(−k/L). For j near j₀ use total. Then (5) yields
    J_out≤ C_s A^{1/(1+b)} B_L^{b/(1+b)}
                       (1+j/L)^(-s b/(1+b)).             (7)
Small j separately true Jensen ≤A. For q>3 target, choose s≥q(1+b)/b = q(2p−1)/(p−1) and ensure C_s A^{1/(1+b)}B_L^{b/(1+b)} meets the stipulated cutoff A_L after constants. At p=2 need s≥3q; higher fixed p approaches requirement 2q from above. Here j~R (fine original-time cap distance, fixed source width/halo), physical cap size a_lat R, matching scale L in fine units. All axes saturated; this is a genuine sufficient physical-profile implication only for that geometry. No hypothesis that arbitrary observable's low weight small. No need for unweighted Hilbert–Schmidt total norm uniform if anchored profile supplied.

For reference, the total anchored S_(j0,j0)=∫ r_N² |G|² dπ² can be bounded using higher source moments and a distinct *unmarked* density moment:
    S ≤ ||F_i||₄² [∫ r_N³ dπ²]^(1/2),
since S=E_actual_endpoints[r_N |G|²], actual G L⁴≤source L⁴ by Jensen. This merely exhibits a sufficient bridge-density integrability route for anchored total; the latter may depend badly on V and is not proved uniform. Denominator trimming (5) itself does not require this secondary bound. No hidden assumption that HS norm small because actual source variance small.

## 4. Unsaturated spatial region: conditional exact cap numerator, no homogeneous transfer substitution

Choose finite spatial base box C containing actual source and finite stencil; saturate short periodic axes if appropriate. Let x_t all raw outgoing links based at C×{t}, including temporal links and spatial crossing links, ℳ=all raw links based spatially outside C at every original time. This is the exact checked v13 lateral-prism box geometry; interior time interval [−T,T] with true raw outside ℳ plus cap histories. Wilson finite DLR conditional depends on the cap histories only through endpoint blocks x_{−T−1},x_{T+1} at fixed ℳ, since action couples adjacent block times only. The exact scalar variance splitting is inherited:
    J_out(C,T)=||E[F_i|ℳ]||²+Q_{C,T},
    Q_{C,T}=||E[F_i−E[F_i|ℳ]|ℳ,x_{−T−1},x_{T+1}]||².
Not assuming independent caps. Markov-shell and conditional equivalence proved earlier; we only refine cap increment.

Conditional on almost every actual ℳ, endpoint pair law and each single endpoint marginal have positive densities relative product endpoint Haar. Indeed finite joint raw block DLR given all remaining coordinates bounded above and below by e^{±12βk} with k number selected endpoint raw variables; averaging over other coordinates given lateral history preserves positivity and finite density bounds. Thus d_ℳ relative actual conditional marginal product is well-defined; we do not insert those crude bounds into (1). Apply (2) with S_{C,T}=E_ℳ ||B_ℳ||_{HS,π_left^ℳ→π_right^ℳ}², exact conditional numerator:
    J_out(C,T) ≤ ||E[F_i|ℳ]||²
                  + min(A,2 A^{1/(1+b)} S_{C,T}^{b/(1+b)}). (8)
Here HS simply integral |B_ℳ|² against conditional endpoint marginals, exact. Low-density event probability≤ε after averaging actual lateral histories, not uniform fixed b source moment. This separates the lateral predictor from the caps while avoiding the crude previous exp(−Cβ|C|) bridge rate in this conditional numerator criterion.

For completeness the numerator can also be expressed as exact inhomogeneous marked transfer sandwich. Given actual lateral history, the true interior variables form inhomogeneous nearest-neighbor chain on finite compact block space: finite DLR windows factor into positive nearest-block kernels; fixed-C conditional uniqueness/bridge endpoint comparison as previously checked v13 yields the actual conditional infinite chain. Equivalently conditional Markov separation across a time slice follows by factoring finite windows and taking endpoint-independent interior limits at fixed lateral history; no uniform time/spatial rate invoked. Let π_t^ℳ actual conditional one-block marginal, P_{s,t}^ℳ the conditional transitions between times s<t (operators L²(π_t)→L²(π_s)). Let central marked insertion on [a,b₀] be defined by true conditional test identity (3), replacing F_i by F_i−E[F_i|ℳ] and π by relevant conditional marginals; denote A_{F|ℳ}. Then exact actual conditional numerator B_ℳ is kernel of P_{−T−1,a}^ℳ A_{F|ℳ} P_{b₀,T+1}^ℳ, using conditional Markov separation. This is an operator composition between differing marginal L² spaces, no homogeneous powers or common eigenbasis assumed. For ℳ random, S_{C,T} is average HS² of these marked operators. A physical bound on S_{C,T} together with lateral prediction variance would suffice by (8) with explicit powers as (7); neither established. The full outgoing-coordinate box is a legitimate local raw exterior; transfer to interior-incident cube geometries whose exterior sigma-fields are nested may use tower with appropriate boundary halo, not identify nonmatching boxes automatically.

This is distinct from earlier v13 cap-TV bound: that bound estimated actual conditional law differences at fixed lateral history with constant exp(−96β|C|), good fixed-prism long time. Here no inverse endpoint density or such rate enters the conversion from numerator to actual source cap increment; all burden is genuine marked numerator operator plus the surviving lateral mean. No claim that this is already a better fully evaluated rate in growing spatial prisms.

## Remaining physics

Actual exterior-shell target remains red. Fully saturated spatial geometry gives exact source-specific sufficient low **sum**-energy measure with endpoint denominator handled by true source moments; vacuum atom zero but uniform low nonzero energy weight and anchored norm unproved. Unsaturated spatial geometry retains actual lateral predictor, and numerator spectral profile cannot be copied from homogeneous transfer because of fixed lateral history. The v24 outside-cube atom is not eliminated by inside conditional convergence; (5)/(8) are direct exterior prediction reductions, not local smoother estimates. No arbitrary source-sector gap assumed; generic center-even obstruction not applied to F_i. Physical uniform cutoff profile q>3, spatial-directed source geometry, CT, physical mass gap and continuum construction all unresolved. No native Lean, new training or simulation.
