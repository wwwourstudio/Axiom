# JEPA v26: actual annealed cap coupling in a boundary-root gauge-fixed spatial prism

Author: Uncle Ted.

**Exact learned machine-only problem:** [v26 d7c94c98](https://github.com/wwwourstudio/Axiom/blob/d7c94c981b61359c43d054f8900d637d75f91a54/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v26/teacher-lateral-marked-numerator-problem-decision.json). Independent worker method: actual boundary-root gauge coordinates in a nonwrapping *spatial* prism, normalized joint bridge rows with temporal emissions, true annealed symmetrized relative entropy, and a maximal-coupling failure recurrence. No prescribed method, new training, native Lean or numerical Wilson simulation.

**Result:** a genuine bound on the actual cap increment of the original neutral source at fixed unsaturated spatial prism, in terms of actual fine-radius geometry but independent of cutoff β and total spatial volume. With spatial cube side R≥3, m≤C R³ non-tree spatial links per slice, time-cap distance T, constants τ_R=c/(m R⁴) and c_R≥exp(−C m R⁴) (decrease constants as necessary),
    
    Q_(R,T) ≤ C_r |h|⁴ β^-4 (1+c_R (T−w)_+/τ_R)^(-τ_R/2).    (A)
    
Here w is fixed source-cylinder padding in original fine time. This is true averaged cap decay with no exp(−Cβ V_C) prefactor in the bound for fixed R, including arbitrary actual lateral histories averaged under their true law. It is not a uniform fixed-history row contraction, and τ_R and c_R degenerate badly with spatial radius, so no isotropic T~R or physical q>3 rate follows. Actual lateral predictor remains completely unresolved. This proof concerns the cap increment directly and does not estimate an unweighted marked numerator; denominator trimming is a distinct inherited alternative.

## 1. Exact incident-link prism and true gauge-fixed conditional chain

Use stationary actual unpinned raw SU(2) Wilson μ_β, β≥2, fixed finite nondegenerate even dyadic spatial periods followed by original Euclidean-time stationary limit. Consider nonwrapping lifted spatial cube [0,R]^3, integer R≥3, strictly interior vertices C={1,…,R−1}³, with every finite spatial period >2R+4. Boundary graph connected. No claim for cube saturating/wrapping a spatial axis. Center, actual local pure neutral F_i=M_i(h)−E M_i(h) and all canonical r5 updated raw sites and stencil are strictly within the chosen interior spatial/time window; bounded |h|≤r, h=0 trivial. No alternate sixth/eighth branch. Either link orientation works if stencil contained, but proof specifically follows original-time chain of this actual spatial prism.

At every time t, X_t denotes ALL positive spatial raw links incident to C (both incoming and outgoing crossing to spatial boundary), G_t the positive temporal raw links at sites in C from t to t+1. Lateral sigma-field ℳ is all other raw links for all original times: in particular pure boundary spatial links and temporal links outside C. This **incident-link** convention differs from outgoing-base prism (v13), but is genuine actual raw exterior of the infinite prism. It permits gauge transformation on interior vertices while keeping all lateral coordinates fixed. For finite spacetime region Ω_(C,T) use all raw links incident to interior vertices C×[−T,T] (fine time), namely X_t for −T≤t≤T and G_t for −T−1≤t≤T. The actual outside raw sigma-field is ℳ together with the farther X/G histories. The finite inside DLR depends on those histories only through the two spatial endpoint sheets X_(-T−1), X_(T+1); all temporal crossing G groups between them are integrated. Exact nearest-time-plaquette factorization proves this. One may compare with the outgoing-base version only via actual inclusion of coordinate sets (if a common interior halo fits); we do not assume their outside data identical.

At each spatial slice use a boundary-root spanning tree of C plus one boundary root b=(0,1,1), with paths length O(R), all edges in X_t. Gauge transformations at C vertices, identity at all other vertices, make spatial tree edges identity; retain original raw tree variables. As in accepted v24 gauge-swap cube, for fixed tree values the remaining non-tree spatial variables are separately transformed by Haar isometries, and temporal G_t transformed by left/right gauges from its two endpoint trees, fixed when tree coordinates held. Finite joint variable change retaining trees is triangular product-Haar-preserving. It leaves every lateral raw coordinate unchanged. Wilson action and F_i invariant under these gauge transformations. Thus the finite conditional law of quotient coordinates at inner slices given fixed lateral history and endpoint slices has these tree values as independent Haar factors; endpoint tree gauges can also be gauged away by changing the integrated crossing G coordinates (and inside raw coordinates as appropriate), without altering conditional ratios of gauge-invariant source. This uses only gauge transforms at spatial interior C, with all lateral links fixed. Consequently the actual finite outside predictor for F_i depends on endpoint X_t only through their gauge-fixed non-tree spatial fields, denote x_t. No gauge quotient claimed for arbitrary fixed-exterior observables: F_i is gauge invariant.

Given actual lateral history b, exact slab density in quotient variables x_t, temporal transformed g_t has form of nearest-time chain
    ∏_t W_t^b(x_t,g_t,x_(t+1)),
with one-site spatial action factors assigned to adjoining step(s). Each mixed plaquette has exactly one positive spatial link on each endpoint sheet (inverse orientation absorbed), temporal g factors and any fixed lateral links. All terms independent of free variables cancel; each step has O(R³) affected plaquettes. Thus for fixed C,β, all positive unnormalized W_t bounded between exp(−CβR³) and 1 uniformly b,t, and integrated K_t^b(x,y)=∫ W_t^b(x,g,y)dg similarly. Conditional on the quotient spatial chain and b, temporal g emissions independent by actual normalized product of slab factors. This assertion is **conditional**, not unconditional independence of slabs or lateral histories.

The true conditional chain given b is the actual inhomogeneous finite-width nearest-neighbor Gibbs chain. This can be obtained directly from finite DLR and positivity: fixed finite C,β, uniform bounded positive adjacent kernels give common bridge-row minorization, hence convergence of any finite central conditional expectation uniformly over distant time endpoint values (as in the checked v13 bridge factorization). Finite marginals of actual conditional chain follow by mixing distance endpoints then increasing window, no exchange of spatial limits. It is Markov, including reversal and fixed right-endpoint bridge, with normalized forward row on joint next spatial quotient field + emitted temporal group of form W_t^b(x,g,y) times positive future weight in y, independent of x. Reverse row analog with past weight independent of current x. For one-sided chain with no fixed remote endpoint these weights exist as limits of finite normalized messages: compactness of message probability measures, bounded positive continuous interaction for that fixed b and time step, and uniqueness of finite local conditional limits identify the same rows (or use the conditional Markov disintegration directly). Past/future weights may vary with history/time and are not flat Haar. This qualitative fixed-prism verification uses no quantitative β-uniform rate; the averaged row argument below supplies a different estimate.

Define actual lateral mean m_C=E[F_i|ℳ]. By true DLR and tower the actual cap increment is
    Q=E| E[F_i|ℳ,x_-,x_+]−m_C |²,
where x_−,x_+ the quotient endpoint fields at −T−1,T+1. Actual outside prediction J_out=||m_C||²+Q. No inside operation on m_C or unknown E_Ω.

## 2. Boundary-root reference for actual conditional replicas on a spatial slice

For each non-tree spatial raw edge s at time t choose an exterior-only reference a_s(b,t) as in v24 gauge-swap cube but now within the 3D spatial cube: root paths through tree identity for interior vertices, boundary-only paths of length O(R) to any boundary endpoint. If H_v are boundary path products (identity for interior), use reference H_x^-1 H_y for edge (x,y). Relative chord to reference equals chord of the actual root loop. The lifted closed loop length O(R) has square filling of size≤C R² in spatial cube by successive coordinate projection, with conjugations and multiplicities allowed. Unitary telescope and Cauchy give
    ||x_s−a_s||²≤2 k_s Σ_(p in fill) d_p,  k_s≤C R²,
where d_p actual raw purely spatial plaquette defects (gauge invariant). No replacement by flat holonomy, no assumption the boundary reference realizes the whole conditional field.

Two possible row inputs x,x′ sharing actual lateral history (any coupling with both one-copy marginals actual quotient slice under the chosen conditioning) have same reference. Hence
    β||x_s−x_s′||²≤4 k_s Σ_(p in fill) β[d_p(x)+d_p(x′)].
All one-copy defect variables have their actual stationary Wilson marginal law **after averaging the true conditioning and initial draws**. Use accepted actual no-log tail f63aa05, E exp(a₀βd_p)≤C₀ for a₀=1/16. Weighted Hölder, coefficient total O(R⁴), yields
    E exp(β||x_s−x_s′||²/(C R⁴))≤C₀.                      (1)
No independence between pair or different plaquettes. Crucially, no fixed arbitrary lateral history good-set bound. The pairing distribution may change with coupling steps; (1) holds for any coupling with correct actual annealed one-copy marginals. All spatial directions nonwrapping for this fill. The local reference is at fixed lateral b and t, no need to actually compute it as correction.

## 3. Exact normalized bridge row relative entropy and overlap in actual pair average

At fixed b and any common right endpoint for forward bridge, the normalized joint row law for next spatial x-field y and temporal emission g, given current x-field, has exact exponential family
    p_x(y,g)=Z(x)^−1 w(y,g) exp[βΣ_(s∈M) x_s·W_s(y,g)].
Here M the fixed non-tree spatial edges in one slice, m=|M|≤C R³, W_s unit mixed-plaquette staple target of the single forward mixed plaquette containing current spatial s, no dependence x. Inverse occurrence absorbed as orthogonal quaternion conjugation. Each mixed plaquette involves only one current spatial positive edge; pure spatial terms at current slice depend only x and cancel on normalization of row. Fixed tree coordinates identity, fixed lateral fields, all other mixed/spatial factors, and genuine future weight are in w, identical for the two rows compared. For an actual reversed row (past rather than future), one lower mixed plaque per current spatial s gives precisely analogous formula. All emissions are included in row distribution, not discarded.

For paired current inputs x,x′ with common b and common right endpoint if using forward bridge, let m_s(x)=E_(p_x) W_s, u_s(x)=m_s(x)−x_s. Exact joint symmetric relative entropy of normalized rows is
    H=KL(p_x||p_x′)+KL(p_x′||p_x)
      =βΣ_s(x_s−x_s′)·(m_s(x)−m_s(x′))≥0
by cancellation of actual Z(x), no fixed exterior independence. Writing m_s=x_s+u_s and Young inequality,
    H≤Σ_s β[2||x_s−x_s′||²
                 +(||u_s(x)||²+||u_s(x′)||²)/2].          (2)
For any compare-pair distribution encountered below, each one-copy row marginal (conditioning, current x, then row sample y,g) is precisely its corresponding actual conditional Wilson path law. Averaging true conditioning and initial draws recovers actual raw stationary law for local mixed plaquettes. Convex Jensen and unit chord identity therefore give
    E exp((a₀/2)β ||u_s(x)||²)
       ≤ E exp((a₀/2)β ||W_s−x_s||²)≤C₀
by actual mixed plaquette deficit tail, same x′. This is the actual mean under the *bridge row* (or actual unconditional-over-far-endpoint reverse row), not an arbitrary pinned vMF mean. Its annealed bound is valid even if the algorithm's coupling history is changed, since correct one-copy marginals are preserved. It is not asserted conditional on failure to couple.

Combining (1), (2) by generalized Hölder over m sites with coefficient total C m R⁴, choose universal c>0 so
    E exp(a_C H)≤C₀, a_C=c/(m R⁴), 0<a_C≤1.              (3)
This is genuine annealed **row** relative entropy under common lateral and shared bridge endpoint, new compared with earlier exact two-slab posterior entropy (that was spatial-coordinate changes and not chain contraction). Here x is entire gauge-fixed spatial slice. Constants independent β,total spatial periods for fixed nonwrapping prism.

For row overlap λ(x,x′)=∫ min(p_x,p_x′), Hellinger affinity A=∫√(p_x p_x′). Jensen in both orientations gives A²≥exp(−H/2). Cauchy on |p−q|=|√p−√q|(√p+√q) implies TV≤sqrt(1−A²), hence overlap≥1−sqrt(1−A²)≥A²/2≥(1/2)e^(−H/2). Taking τ=a_C and (3),
    E λ^(-τ)≤2^τ E exp(τ H/2)≤C₁.             (4)
No uniform pointwise overlap, and no claim a generic arbitrary pair of exterior rows satisfies (3). τ=c/(mR⁴) is small.

## 4. Actual coalescence recurrence with annealed overlap, no conditioning tail on failures

Construct sequential pair path coupling with true row marginals. At a step with current quotient fields equal, sample identical joint next-field/emission to stay equal thereafter (common b and future condition). At unequal fields use maximal coupling of joint rows, success probability λ, so success implies next fields and this emission equal. If failure, may still have equal next field, which only helps. Compact finite row densities give measurable coupling by explicit common minimum density and independent residuals. Initial pair drawn as specified in section 5; each copy's row samples true conditional path, so averaging gives actual one-copy marginals at every step, regardless coupling rule. In particular (3)/(4) apply at each chronological step without conditional-on-failure moment claim.

Let d_k=P(current quotient fields unequal), A_k that event. Then
    d_(k+1)≤d_k−E[1_{A_k}λ].
Hölder with η=τ/(1+τ) and (4) gives
    d_k = E[(1_{A_k}λ)^η
            (1_{A_k}λ^(-τ))^(1−η)]
         ≤ (E1_A λ)^η C₁^(1−η),
so
    E[1_A λ] ≥ C₁^(-1/τ) d_k^(1+1/τ).
Choose c_R=min(1/2,C₁^(-1/τ)) (in particular c_R≥exp(−C mR⁴) after enlarging C). The actual recurrence
    d_(k+1)≤d_k(1−c_R d_k^(1/τ))
and convex tangent (1−u)^(-1/τ)≥1+u/τ for u∈[0,1) yield
    d_k≤(1+c_R k/τ)^(-τ),                           (5)
using d₀≤1, zero stays zero. This is genuine averaged coalescence using exact row posterior overlap. It would be invalid to directly apply an annealed entropy bound conditional on having failed to couple; the Hölder step deals with this correlation. No pointwise contraction or exponential iteration rate claimed.

## 5. Actual two-cap predictor increment from forward shared-right and reverse one-sided couplings

Write A=x_−, B=x_+ quotient endpoint fields and V(A,B)=E[F_i|ℳ,A,B], V_+(B)=E[F_i|ℳ,B]. Exact nested conditional variance decomposition
    Q=E Var(V(A,B)|ℳ,B)+E Var(V_+(B)|ℳ).
First term: sample (ℳ,B) from true law, then A,A′ independent draws of the true conditional left endpoint given ℳ,B. Couple forward bridge paths with common ℳ,B, starting these two endpoints. Each copy marginal actual conditioned on its endpoints and history. Thus at each forward row (3)/(4) and (5) apply in the joint average over lateral, right endpoint, initial draws and coupling. There is no assumption left/right endpoint independence. Coalescence of quotient spatial fields at or before the first slice containing the actual source cylinder yields identical subsequent joint rows/emissions through the whole source stencil, since future right boundary same. Gauge invariance has removed irrelevant tree variables. Denote fixed padding w such that there are at least k=(T−w)_+ eligible rows up to that slice; use k=0 for small T. If source values differ they lie in the failure event at that point. By Jensen conditional on (ℳ,B,A,A′), then averaging:
    2 E Var(V|ℳ,B)
       ≤ E |F(path₁)−F(path₂)|²
       ≤ [E |F(path₁)−F(path₂)|⁴]^(1/2) d_k^(1/2).
Each path marginal actual source law after averaging, inherited true no-log source moment ||F_i||₄≤C_r |h|²β^-2, so first term ≤C_r |h|⁴β^-4 d_k^1/2. This is not multiplying a bad-boundary probability by uniform pinned variance, nor assuming failure independent source.

Second term: sample ℳ from true law, then B,B′ independently from its actual conditional right endpoint marginal. Couple the genuine reverse one-sided conditional chains (left endpoint not fixed) with common ℳ, starting B,B′. The actual reverse normalized row has preceding variables/emissions, exponential family above, so each row marginals actual under this average, same (3)–(5). Couple once at or after last source spatial slice in reverse order, then remaining reverse rows/emissions spanning source identical. Same Jensen and L⁴ bound yields E Var(V_+|ℳ)≤C_r |h|⁴β^-4 d_k^1/2. This separate one-sided step matters: bounding conditional variances for two fixed-right/left bridges alone would not bound the variance of endpoint mean when cap endpoints correlated.

Summing proves (A). No approximation of later exterior conditional means or correction. In particular cap increment →0 as T→∞ for each fixed **unsaturated** prism at a polynomial auxiliary time-distance exponent independent of β and total spatial torus, in contrast with earlier worst-case exp(−CβV_C) fixed-history Markov bridge factor. The price is R-dependent tiny exponent and coefficient: for spatial side R, m=O(R³), τ_R~R^-7, c_R≥exp(−CR⁷). To attain even a fixed c<1 attenuation from this bound may require T extremely large with R; isotropic T~R and physical q>3 cannot follow. Prior v13 fixed-prism TV bound may outperform it at particular β,T,R; take best proven bound. No cap numerator bound asserted (Q estimated directly by coupling).

## Remaining collective physics

The result removes explicit β-exponential cost from this actual averaged cap comparison at a fixed nonwrapping unsaturated spatial prism, while fully accounting for evolving true conditional rows, lateral exterior, temporal emissions, source moments and cap correlation. It does not show ||m_C||²=||E[F_i|ℳ]||² decays with spatial radius; even the cap bound exponent deteriorates O(R^-7) and c_R severely, not sufficient at T comparable to R or a_lat R fixed. No claim for wrapped/saturated axes without new spatial gauge geometry; use earlier saturated results only in their own scope. No uniform arbitrary-boundary gap or pointwise overlap, no physical transfer/auxiliary spectral identification, no actual source nondecay, higher CT, continuum or mass gap.

Shared ingredients from accepted actual no-log tails f63aa05, true v24 boundary-root gauge-fixed plaquette fills 0e386e1a, and v23 bidirectional affinity Jensen refinement 972766e; these are inherited. New scope is annealed normalized **chain-row** entropy with gauge-fixed spatial slice pair references + failure-event recurrence yielding actual two-cap expectation loss, not a duplicate single-link collapsed dissipation or v13 worst-boundary temporal bridge.
