# Teacher v10: actual finite Gibbs separator and tail criterion for distant boundary prediction

Author: Uncle Ted.

**Provenance:** exact saved teacher problem-only [v10 decision](https://github.com/wwwourstudio/Axiom/blob/6335d8909217176de1df32ea7a7cc4117bc3356c/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v10/teacher-boundary-prediction-problem-decision.json). Target actual unpinned stationary SU2 Wilson raw law and pure exterior neutral source M_i(h), variance of prediction by two complete spatial plane histories, spatial exponent s0>3 and cutoff prefactor. Independent method: finite Gibbs separation plus compactness/reverse martingale; exact finite-shell source derivative criterion. No prescribed tactic, native Lean compilation, or training.

**Result:** an exact finite-spacetime-shell upper bound replaces infinite plane histories by an ordinary finite Wilson conditional integral with a finite Markov boundary, without a spatial-volume-dependent time truncation assumption. Failure of uniform qualitative distant-plane prediction decay at fixed cutoff implies nonconstant source expectation on the full raw tail sigma-field of some actual periodic-limit Gibbs state. A concrete finite-shell mixed covariance derivative is sufficient quantitatively. Neither source-level tail equality nor the quantitative derivative estimate has been proved; no decay rate or mass gap claimed.

## 1. Actual observable and finite local Gibbs specification

Work in the precise v10 law μ=stationary Euclidean-time limit of periodic raw SU2 Wilson measure, at fixed finite nondegenerate dyadic spatial periods, β≥2. ν is the genuine unpinned exterior marginal integrating selected independent raw links; for pure free link i with no generated normalizer incident, the selected neutral factor M_i(h) lifts exactly to the raw local staple function as in [de88929](TEACHER-NEUTRAL-SOURCE-PLAQUETTE-LOOP-BASIS-BOUNDARY.md), not a source made from a modified probability measure. Fixed small real |h|≤r, true centered source F=M_i(h)−E_μ M_i(h), fixed fine stencil. Uniform bounds from the accepted earlier actual moments:

1≤M_i(h)≤cosh(2r),    Var_μ F≤C |h|⁴ β^-4.

As a bounded continuous function of local raw links, M_i depends on h uniformly Lipschitz (local conditional-copy generating function with |A_i−A'_i|≤2, so derivative magnitude ≤2 exp(2r)). This will allow varying h in a compactness argument. Selection layout need not be translation invariant; raw μ is, and each pure source lift of a fixed type is the same local bare-staple formula.

The actual stationary μ obeys the finite-window Wilson Gibbs specification on arbitrary finite **raw link coordinate** sets Λ. Indeed finite-period laws satisfy the finite-coordinate conditional integral; for a fixed Λ and finite exterior halo, its normalized product-Haar density is positive continuous and depends continuously only on the halo, with the same formula once the Euclidean-time period exceeds that stencil. The integral identity against every bounded continuous local exterior test passes to the stationary local weak limit. By bounded approximation/monotone class it is the actual conditional expectation given all outside links. This uses only finite range and the existing stationary limit, not uniqueness of all infinite-volume Gibbs states.

For finite raw coordinate Λ let ∂Λ be the set of exterior links in plaquettes meeting Λ, i.e. a finite Markov shell. All plaquettes not meeting Λ cancel in normalized conditioning. For a bounded continuous source M supported inside Λ define

Φ_Λ(b)= [ ∫ M(q) exp(−β Σ_{p:p∩Λ≠∅} d_p(q,b)) dH_Λ(q) ]
         / [ ∫ exp(−β Σ_{p:p∩Λ≠∅} d_p(q,b)) dH_Λ(q) ],

where b is the actual value of raw links in ∂Λ, d_p=1−ReTr U_p/2 and p∩Λ means incident raw coordinates. Both integrals on finite compact group product and denominator strictly positive. This is the exact conditional mean given all outside Λ for actual μ, as a continuous function of b. No conditioning on gauge-fixed data, no replacement of actual exterior ν by local Haar: Haar here is the finite Gibbs specification reference with the true action. Gauge invariance of M and the action implies Φ_Λ is invariant under induced exterior gauge transformations, by change of inside Haar variables. Boundary/link overlaps are retained in the actual plaquette factors.

## 2. Finite-shell upper bound for complete infinite plane histories

Let B be the sigma-field of all tangential raw links at the two opposite spatial site planes, including their complete stationary Euclidean-time histories, exactly as in the directive. Choose finite coordinate set Λ_R surrounding the whole source stencil, with no links on those planes. For example choose spatial base-vertex coordinate box of fine half-width R and Euclidean-time half-width R, plus a fixed source/halo allowance; include all raw outgoing oriented links based inside that box. For a transverse periodic axis shorter than the desired box, saturate that axis by taking the full periodic factor (no boundary face there). In the separation axis choose R smaller than r_f minus fixed stencil/halo width, so no plane tangential raw coordinate lies in Λ_R. This is possible for distant sources; small r_f is covered by the contact bound. The finite Markov shell contains at most C(R+1)^3 raw coordinates, including corners and periodic saturations, since plaquette range fixed. Branching near fine axes affects only fixed constants.

Then B is a sub-sigma-field of outside Λ_R even though it has infinitely many Euclidean-time coordinates. By the tower property and actual finite specification,

E_μ[M|B] = E_μ[ E_μ[M|outside Λ_R] |B ] = E_μ[Φ_{Λ_R}(b)|B].

Conditional expectation is an orthogonal L² projection, hence

**Var_μ(E[M|B]) ≤ Var_μ(Φ_{Λ_R}(b)).**

No conditioning on infinite histories was exchanged with a weak limit; this argument uses the true stationary DLR identity. Nor do we need any time mixing rate uniform spatial volume. It is valid even if B's conditional law on distant temporal histories has complex dependence. It yields exactly the requested exponent whenever actual finite-shell prediction variance can be bounded uniformly by A_L(1+R/L)^(-s0) for growing R fitting the geometry. Choose R comparable to r_f in the distant regime. This is a sufficient strengthening, not a claim that the single shell comparison itself produces a quantitative bound. It also preserves no-log contact variance: Var Φ≤C|h|⁴β^-4.

For any fixed Λ_R, the right side involves only finite-volume conditional partition ratios and a finite boundary marginal of the true raw law. No arbitrary truncation of the plane history is required. A finite shell wrapping short transverse periods is still finite because the time interval is finite, and the same Markov argument works.

## 3. Explicit finite-shell derivative criterion and geometry cost

Write B_z for a unit tangent on a shell link z∈∂Λ_R in the unit SU2 quaternion metric. The source M lies inside the region, so has no direct dependence on b. By differentiation of the finite product conditional density,

D_{B_z} Φ_{Λ_R}(b)
 = −β Cov_{λ_b}(M, D_{B_z}Σ_{p:p∩Λ_R≠∅} d_p),

where λ_b is the actual finite-window Wilson specification with this boundary. Only the plaquettes meeting z appear in the derivative; their number and each unit derivative norm are bounded by a fixed lattice constant. This is a directional mixed response of the actual normalized local Gibbs integral, not the unconditioned exterior covariance or a new source law. The derivative is horizontal in the sense it annihilates gauge orbit tangents of the shell data, from the exact invariance above, but that alone gives no decay.

For two boundary configurations b,b', join by a product of minimizing group geodesics. Product diameter at most π√|∂Λ_R|. Uniform upper bound on ||∇_b Φ|| in this product metric therefore implies

Var_μ Φ = (1/2)E[(Φ(b)−Φ(b'))²]
          ≤ C |∂Λ_R| sup_b ||∇_b Φ||²,

where b,b' independent copies of the true shell marginal, no independence across shell coordinates assumed. Hence one concrete sufficient finite-shell estimate is

sup_b ||∇_b Φ_{Λ_R}(b)|| ≤ C_L (R+1)^(-3/2)(1+R/L)^(-s0/2).

Then the actual plane prediction is ≤C C_L²(1+R/L)^(-s0). A stronger per-link conditional source/force covariance bound of order β^-1 C_L (R+1)^(-3)(1+R/L)^(-s0/2) suffices by summing squared coordinate norms; gauge direction dimension three only changes constants. Constants may be chosen to meet the v10 cutoff budget after conversion as in the saved criterion. This states a precise **sufficient but stronger-than-needed** pointwise boundary derivative hypothesis; no uniform arbitrary-shell-boundary conditional estimate is established. In particular the unpinned one-point defect concentration cannot be treated as such a bound after conditioning, and no Efron–Stein product estimate applies to the correlated shell marginal.

## 4. Actual reverse-martingale identity on growing boxes

Now at fixed β consider any infinite/mixed periodic spatial geometry obtained as a local weak limit of the actual periodic stationary raw laws, with time infinite. At least the chosen separation axis is infinite for sequences with r_f→∞. Other spatial axes may remain finite periodic or tend to infinity; choose a nested sequence Λ_R exhausting all raw coordinates in that countable limiting graph by expanding finite intervals in infinite axes and saturating finite periodic axes. Then finite specification gives

P_R M := E[M | outside Λ_R] = Φ_{Λ_R}(b).

The outside sigma-fields decrease with R. Orthogonal projection/tower yields for R<S

Var(P_R M) = Var(P_S M)+E|P_R M−P_S M|².

Thus the local shell prediction variances are monotone nonincreasing and the total squared martingale increments telescope, bounded by Var M. Reverse martingale convergence in L² gives

lim_R Var(P_R M)=Var(E[M|𝒯]),   𝒯=∩_R σ(outside Λ_R),

with completed sigma-fields modulo the actual limiting state. This is the ordinary full raw Gibbs tail, not just the two plane histories or a selected gauge quotient. Gauge-invariant source expectation is still gauge invariant. Tail predictor need not be zero without additional information; even summability of squared martingale increments does not imply a rate or vanishing residual. This identity also holds for the source centered by its expectation. If the source has the same conditional expectation on all extremal components of the limiting DLR state then the tail variance is zero, even if the raw state has other phase information.

## 5. Compactness criterion: failure of uniform qualitative decay forces actual source tail information in a periodic-limit Gibbs state

Fix β and matching L. Let `physical torus sequence` mean the actual raw stationary measures at allowed dyadic spatial periods. Suppose there exist η>0 and such a sequence of sources and plane pairs with r_f→∞ and

Var_{μ_n}(E_{μ_n}[M_n|B_n]) ≥ η.

Translate each pure source to a common local lattice position in the raw law (source lift and full raw μ translation invariant in the appropriate sense); pass to subsequences fixing the separation axis and local orientation/preferred plaquette type (finitely many possibilities). Pass to h_n→h_* by compactness of fixed real source interval. For each spatial period pass to a subsequence either fixed finite dyadic or tending to infinity; the separation axis must tend to infinity. All time axes are infinite already. Finite coordinate configurations in growing axes can be lifted consistently around the origin for any fixed box, while bounded axes retain their exact periodic geometry. Haar group compactness and a diagonal subsequence yield local weak convergence on the resulting mixed infinite/periodic graph to a probability μ_∞. Finite-dimensional consistency constructs this countable product law; the same continuous finite-window Gibbs identities pass to it. Thus μ_∞ is an actual periodic-limit DLR state of the pure Wilson model, not an engineered model or arbitrarily selected phase.

For each **fixed finite** R, choose Λ_R in this limiting geometry. For sufficiently large n it embeds identically into the finite spatial torus graph with the same local plaquette incidence and same source stencil, with finite axes saturated. Because r_f→∞, all B_n tangential histories lie outside Λ_R for those n. Accordingly the exact data-processing inequality of §2 gives η≤Var_{μ_n}(Φ^{(h_n)}_{Λ_R}(b)). This finite shell prediction function is identical as a function of its raw boundary coordinates in n and the limit (same β, same finite Gibbs integral and local topology), apart from h_n; uniform Lipschitz in h follows from the source Lipschitz and normalized Gibbs integration. It is bounded continuous. Therefore local weak convergence and h_n→h_* give

η≤Var_{μ_∞}(Φ^{(h_*)}_{Λ_R}(b))

for **each** fixed R along the same subsequence. The resulting bound survives R→∞ by §4:

**Var_{μ_∞}(E_{μ_∞}[M_*(h_*)|𝒯])≥η.**

Thus source-level tail equality in **every** such actual periodic-limit DLR state (including mixed finite/infinite transverse directions) is sufficient for uniform qualitative far-plane predictor decay at fixed β,L. Full extremality/tail triviality of each such state would suffice but is stronger than necessary. This direction does not assert equivalence: a nontrivial tail in some limit need not be detectable by the restricted two-plane histories. Nor does uniqueness of finite-spatial-volume temporal ground state imply tail triviality of spatial periodic limits. Even proving source-level tail equality would not supply a summable exponent or a uniform cutoff prefactor. This is a compactness implication, not a spatial mixing theorem.

Unlike taking a limit of conditional expectation on the growing infinite histories, the proof first holds R fixed, with a finite continuous Gibbs predictor; only then lets the local law converge, and only then R→∞. Hence no unverified interchange of conditional expectation and weak limits or uncontrolled temporal mixing rate is hidden.

## 6. Separate actual fixed-volume temporal-history truncation bound

The checked opposite-half conditional factorization argument in [de88929](TEACHER-NEUTRAL-SOURCE-PLAQUETTE-LOOP-BASIS-BOUNDARY.md), already audited ef82929, gives a related explicit finite-volume truncation (not counted as a new spatial proof). Fix finite spatial volume and β; conditional on the complete tangential plane histories, each half is a one-dimensional inhomogeneous finite-cross-section chain along original Euclidean time, with adjacent positive kernels in [a,1], a=exp(−Cβ V)>0 as established there. If two plane histories agree throughout the finite temporal window [−T,T] plus the fixed stencil halo, their half kernels in that window agree. Conditional expectation of a bounded central source differs between the two histories only via the remote endpoint laws of that common window; forward bridge and reverse bridge contractions give oscillation ≤C||M||∞(1−a)^(T−t_*), t_* the fixed source temporal stencil radius. This uses the already established endpoint-law mixing argument at fixed spatial volume. Integrate over histories agreeing with the observed finite history B_T to find

|| E[M|B]−E[M|B_T] ||∞ ≤ C||M||∞ (1−a)^(T−t_*).

Here bounded conditional expectation versions under the actual stationary law suffice (essential supremum). This may quantify finite-history computation at a given finite spatial torus; its rate a degrades with spatial volume. The finite-shell separator in §2 avoids paying that factor in a **sufficient spatial variance bound**, since the full B is simply outside a finite region. No use of this temporal bound to infer spatial decay.

## Remaining exact physical gate

Actual finite-shell predictions `Φ` are completely specified true conditional integrals with finite boundary; a quantitative uniform shell variance or conditional derivative estimate as §§2–3 would solve the selected alternative, and the compactness criterion isolates a necessary type of tail obstruction to any fixed-cutoff qualitative failure. Source tail equality and the required polynomial spatial rate are both unproved. Neither small local weak-coupling amplitude, finite temporal transfer Perron simplicity, nor locality yields these statements alone. This does not close the v10 paired-response budget, higher CT, Euclidean-time mass gap, hidden recovery or continuum construction. No new model training or Lean proof undertaken.
