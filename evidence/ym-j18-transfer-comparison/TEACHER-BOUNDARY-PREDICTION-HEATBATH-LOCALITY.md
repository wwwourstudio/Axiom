# Teacher v10 boundary prediction: exact Gibbs heat-bath finite propagation and local correctors

Author: Uncle Ted.

Provenance: [actual learned v10 problem-only decision, 6335d8909217176de1df32ea7a7cc4117bc3356c](https://github.com/wwwourstudio/Axiom/blob/6335d8909217176de1df32ea7a7cc4117bc3356c/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v10/teacher-boundary-prediction-problem-decision.json). Independent method chosen here: exact graphical Gibbs heat-bath dynamics and its finite propagation, with stationary amplitude in the localization error. **Partial conditional reduction.** This auxiliary dynamics is not physical Wilson transfer time. No uniform mixing assumption, physical gap or far-field estimate is supplied.

## 1. Same Wilson mark and conditional planes

Start with the true periodic nondegenerate dyadic pure four-dimensional SU2 Wilson raw measure μ_T on finite spatial periods and original Euclidean time period T. Use its genuine unpinned exterior marginal ν_T. At an actual pure free exterior link i, no generated factor touches i, and the normalized local trace A_i=q_i·a_0 has genuine vMF conditional law. Its paired neutral source
M_i(h)=E_i exp(hA_i) E_i exp(−hA_i)
is a bounded local function of the actual exterior star, gauge invariant. Lift its precise formula unchanged to the raw law, define F_T=M_i(h)−E_{μ_T} M_i(h), and fix |h|≤r independent of β≥2 and volume. The exact checked no-log bound from [v8](TEACHER-MOMENT-FIELD-NOLOG-CHESSBOARD-NEUTRAL-SOURCE.md) supplies limsup_{T→∞} ||F_T||²_{L²(μ_T)}≤C h^4 β^−4 uniformly at each finite spatial geometry. Finite-T cap-trial bound is C h^4 log²(1+β) β^−4; boundedness alone also gives finite uniform in T amplitude. No arbitrary pin condition is assumed.

Select opposite spatial site-reflection planes. Let B_T be all raw tangential links on both planes, at every finite original-time slice. Let H be all raw links of the closed half containing the entire local star, except the plane links; H contains normal links touching a plane from inside this half. Let O be the sigma-field of all links outside H (B_T plus opposite half). Site reflection plane geometry ensures every plaquette belongs to one closed half or entirely to plane(s). The true μ_T thus has exact conditional independence of the two variable halves given B_T, by the product Haar density and splitting the Wilson action. In particular E[F_T|O]=E[F_T|B_T]. Use raw measure even if not all plane links are retained in ν_T; no reconstruction of missing raw links from exterior labels is presumed.

## 2. Actual local heat bath and deterministic schedule invariance

For each raw link e, E_e is μ_T conditional expectation given all other raw links. It is a self-adjoint orthogonal projection in L²(μ_T). Define bounded positive self-adjoint finite-volume operators

    A_T = Σ_all raw links (I−E_e),       A_{H,T}=Σ_{e∈H}(I−E_e).

Here rates are one per link; no division by volume. Their semigroups P_t=exp(−t A_T), P_t^H=exp(−t A_{H,T}) are the actual reversible Gibbs heat-bath processes: independent rate-one Poisson clocks and each selected link redrawn from its true μ_T conditional given all others. The frozen process omits clocks outside H. Existence on finite lattice follows either from the convergent bounded-generator exponential or from the finite total clock rate; sampling from the smooth positive compact single-link densities can be implemented with common independent uniform randomness via measurable kernels. Each single-site update preserves μ_T exactly, so both full and frozen trajectories initialized with X∼μ_T have marginal μ_T even **conditional on an entire deterministic clock schedule**. This last fact follows by composing the invariant E_e kernels, not by asserting independence between spins and random update values. The original Wilson law does not change.

Let π_B be conditional expectation onto B_T. Since B_T excludes every updated e∈H, π_B E_e=π_B by the tower property, giving

    π_B P_t^H F_T = π_B F_T.                            (1)

The stronger half Markov identity above identifies this projection with equilibrium outside the frozen region. Only (1) is needed for the estimate below.

## 3. Volume-free graphical finite propagation, weighted by true stationary variance

Define the raw link adjacency graph: e∼e' when e≠e' share a plaquette. Maximum degree D_*=18 (six incident plaquettes, three other links per plaquette). A link's conditional kernel depends only on its graph neighbors, and its exact dependence on β does not affect this graph. Let S be the actual support of M_i(h) (a bounded set of fine links), and d=dist_graph(S,H^c)≥1. Couple full and frozen chains starting from identical X with the same Poisson schedule and update uniforms. At an interior update with identical neighbor configurations, the two redraws agree. An interior discrepancy can only originate at a suppressed outside update, then propagate along the ordered clocks on successive graph neighbors. Consequently if one of the links in S differs at time t, there exists a backward causal chain of at least d neighbor steps from S reaching H^c. To bound its probability it suffices to ask for the first d ordered updates on some path, dropping the outside-update requirement. One can use exactly d clock sites (the d interior links before crossing the outside boundary). For a fixed sequence of d sites, the expected number of strictly time-ordered d-event tuples in (0,t] is t^d/d!, by the Poisson factorial moment formula even when a site repeats (events have distinct times). At each step there are ≤D_* options, so the bad causal event C_t depends **only** on clock schedules, and

    Pr(C_t) ≤ min(1, |S| (D_* t)^d/d!).                 (2)

The estimate does not count possible exterior configurations, update values, or total number of clocks. It is independent of β and full volume. Standard nearest-plaquette geometry implies one step changes the coordinate midpoint of a raw link by at most one fine lattice unit. For planes with graph boundary H^c, d≥r_f−C where r_f is fine distance of the entire support to the nearer plane (fixed additive geometry constant, taking integer floor); if the selected star touches planes, use near field directly.

The following stronger leakage estimate is useful. Conditional on schedule, the two terminal marginals are μ_T by Section 2. Also on C_t^c the S configurations agree exactly, so for the centered F_T,

    E_{μ_T,clocks,updates}|F_T(X_t)−F_T(Y_t)|²
       ≤ 2 E[(|F_T(X_t)|²+|F_T(Y_t)|²) 1_{C_t}]
       = 4 ||F_T||²_{L²(μ_T)} Pr(C_t).

This does not assert the two terminal states independent. It uses clock-only event C_t and exact one-trajectory invariance even for each deterministic schedule. Conditional Jensen given X yields

    ||(P_t−P_t^H)F_T||²_2 ≤ 4 ||F_T||²_2 Pr(C_t).       (3)

This stationary amplitude factor, rather than the worst-case source range, persists at weak coupling. Choose t=d/(e² D_*). The factorial bound d!≥(d/e)^d gives Pr(C_t)≤|S| e^−d. Using (1), contraction of π_B, and self-adjointness,

    ||π_B F_T||² ≤ 2||P_t F_T||²+8||F_T||² Pr(C_t)
                = 2〈F_T,e^(−2t A_T) F_T〉
                      +8||F_T||² Pr(C_t).             (4)

Thus v10 single-source boundary prediction is bounded by the **unconditioned local neutral-mark relaxation in true auxiliary Gibbs dynamics**, plus an actual exponentially small-in-fine-distance error with stationary weak-coupling amplitude. This did not require a mixing estimate with arbitrary boundary configuration, a union over the complete plane histories, or a conditional density uniformly close to Haar.

## 4. Explicit sufficient auxiliary spectral input, not a physical energy gap

Let λ≥0 denote the spectrum of the finite-volume A_T, and η_{F,T}(du)=〈F_T,1_{A_T∈du}F_T〉 its positive spectral measure. Total mass is ||F_T||²_2. This generator is the sum of conditional projections, not the Hamiltonian −a^−1 log of physical transfer. At λ=0 the finite connected strictly positive Gibbs law has only constants (a density bounded above and below relative to Haar at fixed finite regulator, so an invariant function of every coordinate is constant). Centered F_T has no finite-volume atom there, but near-zero contributions can remain in limits. A direct sufficient statement is the following **unproved** uniform estimate for all admissible pure stars and |h|≤r at fixed finite spatial circumference n in the chosen direction, as T→∞:

    limsup_{T→∞} η_{F,T}([0,u])
       ≤ C A_L (L u + L/n)^s0,      0≤u≤1,  s0>3.     (5)

A stronger all-u estimate without finite-size floor works as well. Here n is the fine period, L matching fine/coarse ratio, r_f≤n/2, and A_L is a volume-independent cutoff-dependent constant meeting the v10 source extrapolation tolerance. Equation (4) uses t≈r_f, fine-link diffusion clocks, not physical time. Integrating the positive measure, using cumulative [0,u] including atoms and reverse Fatou on the unit interval with uniform total masses, gives

    limsup_T 〈F_T,e^(−2t A_T)F_T〉
       ≤ C_s A_L [L^{s0}(1+t)^−s0 + (L/n)^s0]
           + C h^4 β^−4 e^−2t,

where for simplicity use t≥1; if t<1 use actual total mass. Indeed integration by parts on [0,1] bounds the mass by endpoint e^−2t η_total plus 2t∫_0^1 e^−2tu η([0,u])du, and tail u>1 by e^−2t η_total; constants absorb both. At fixed spatial n, t and L, total mass is uniformly bounded before the original temporal limit, justifying reverse Fatou; no uniform temporal convergence rate is required. For r_f≥C L, n≥2r_f, this gives ≤C(A_L+h^4 β^−4)(1+r_f/L)^−s0. The actual finite propagation error (3) has limsup ≤C h^4 β^−4 e^−d, absorbed by the same bound. For near field use limsup ||F_T||²≤C h^4 β^−4. A_L may be chosen to dominate near-field amplitude by fixed constants, but must still obey the teacher tolerance. No derivation of (5) is supplied.

An equivalent *sufficient* formulation is an actual correlation bound 〈F_T,P_{2t}F_T〉≤C A_L (1+t/L)^−s0 in the stationary temporal limsup at t proportional to available r_f. No statement is made that (5) is necessary for v10: boundary projection may be small while a mark retains auxiliary diffusion modes that do not communicate with planar histories.

## 5. Complete stationary Euclidean-time histories, not just finite windows

Let μ be the genuine stationary limit at each finite spatial period. The target is π_{B∞}F, with B∞ the full tangential-plane sigma-field along all original Euclidean-time slices. To pass the bound do not identify conditioning on complete histories with conditioning on a finite window. For bounded cylinder functions b on finitely many plane links, centered finite F_T and local expectations converge to the genuine stationary ones, so

    2 E_μ(F b)−E_μ b² = lim_T [2 E_{μ_T}(F_T b)−E_{μ_T} b²]
                       ≤ liminf_T ||π_{B_T}F_T||².

Use bounded continuous cylinder b here, dense in L² of the plane-link marginal by compact finite-product approximation and the martingale limit over windows. Taking the supremum gives exactly ||π_{B∞}F||² (projection variational identity). This yields the full-history boundary estimate from uniform finite-volume estimates or a limsup bound, not merely finite-window prediction. Omitted variables in the genuine exterior can be integrated out; conditioning in μ equals conditioning in ν only when B retained, as v10 specifies.

If (5) with acceptable A_L were proved, (4) and this passage would give the requested endpoint for all axes at fixed spatial geometry. Opposite-half conditional product and Cauchy in the actual stationary measure then yield pair-localization at midpoint planes with r_f≥c L D−C L; fixed geometry and log constants transfer to R_{ij}, and the checked v8 real-source extrapolation gives the necessary pure trace Q pair inequality. No all-order CT or physical-time bound follows.

## 6. Exact local coboundary criterion and its limitation

Another consequence of the same conditional projections is elementary but identifies an attainable proof target. If U is any square-integrable function (possibly depending on frozen exterior variables), and J⊂H is any finite set of updated links, then

    E[Σ_{e∈J}(I−E_e)U | B_T]=0.

More generally a sum of separate link differences (I−E_e)U_e vanishes by tower. Thus if one can construct a *genuine local approximate divergence* of the neutral mark,

    F_T = Σ_{e∈J}(I−E_e)U_e + R,       J⊂H,

then prediction variance is ≤||R||². Solving the heat-bath Poisson equation locally with controlled residual would suffice; a formal infinite-volume inverse A^−1 or assuming uniform global gap does not count. The candidate is gauge invariant if the U_e are; no artificial chart needed. In the actual mark here E_i F_T=F_T identically, since it depends only on exterior staples, so (I−E_i)F_T=0. The exact one-link vMF gap at i cannot itself turn this source into such a centered local divergence. Different neighboring-link integrations or larger genuine correctors would be needed. Exact mean-zero innovations at interiors are genuinely invisible to boundary projection, but the neutral conditional variance is an exterior mean, not one of those innovations.

## Remaining physical gate

Conditional exact graph locality and clock-weighted weak-coupling amplitude suppress any finite-distance influence reaching the support before auxiliary time of order r_f. The remaining term is relaxation of this **specific** neutral source over that time under the actual full unpinned Gibbs dynamics, or an actual local divergence approximation with summably small residual. Neither follows from one-link vMF coercivity, finite-range dependence, or tiny local variance alone. This is an alternate route to v10, not a duplicate spatial transfer-energy-difference measure and not a claim of uniform weak-coupling mixing. No far-field physical decay, higher CT or continuum mass gap established.
