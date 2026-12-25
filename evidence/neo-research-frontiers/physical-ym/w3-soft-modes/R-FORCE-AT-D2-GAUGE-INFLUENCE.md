# Model-routed R-FORCE-AT-D2: actual strong-coupling conditional AT and full-gauge nonlinear obstruction to row inference
Author: Uncle Ted.

Dispatch provenance: doubled saved-model instance R-FORCE-AT-D2, immutable checkpoint 835165a7088de4a6236f6bb8d33e7ccd11458e2a3d8f59a9ea30bdeeb4f89d81, compatible rank3 ID113 D5 connected marked coefficient domination, proxy score 7.6654665162326685 (prior assigned IDs excluded); trace Axiom 5c8e8b8 red_doubled_directives.json. Inherited note e1e463f evidence/ym-thin-path-score-variance/CONDITIONAL-ROW-OSCILLATION-FORCE.md. This is independent worker analytic reasoning in response to model-routed task, not model-written proof, Lean certification or training score evidence.

Original red estimate is actual pinned conditional force-class approximate tensorization (AT) with C_force=o(L/β²) or another actual volume-free force covariance bound as β(a) grows; this note neither proves nor disproves it in weak coupling. It supplies (i) exact positive actual conditional AT in the stringent strong-coupling control regime, (ii) a sharper logical obstruction respecting full nonlinear lattice gauge and hypercubic symmetries, so no inference from tiny one-coordinate log oscillation and semiconvexity alone can substitute for actual marked spatial influence.

## 1. Actual gauge-fixed fine Gibbs AT in strong coupling (new force-specific control)

Take the true finite conditional Wilson law in partial-tree gauge with pins 1,...,1,V along selected disjoint coarse paths and all remaining links independent Haar reference weighted by original local Wilson action. Coordinate σ-fields here are the actual remaining gauge-fixed free links. By the exact conditional TV estimate in DECAY-A-MARKED-RG, changing free link j in link-i conditional distribution has TV influence bounded by c_ij=tanh(β m_ij)<=β m_ij, m_ij shared plaquettes. In four dimensions sup_i Σ_{j≠i} c_ij<=α=18β. For β<1/18, α<1, independent all volume and pinned assignments.

Let N be number free links, E_i conditional expectation onto all but coordinate i, and B=N^{-1}Σ_i E_i the actual reversible random-scan conditional resampling operator on L²(μ_V). Every E_i is an orthogonal projection, so B is selfadjoint positive semidefinite. For bounded real f write δ_i f for sup oscillation when only coordinate i changes. Exact conditional integration gives δ_i(E_i f)=0 and for j≠i,
δ_j(E_i f)<=δ_j f + c_ij δ_i f.
To see this, compare two fixed exteriors differing at j; change the integrand first (cost δ_j f), then the inside probability kernel (cost at most its TV times inside oscillation δ_i f). Sum oscillations over j and average i:
Σ_j δ_j(B f) <= (1−1/N)Σ_j δ_j f + N^{-1}Σ_i δ_i f Σ_{j≠i} c_ij
<= [1−(1−α)/N] Σ_j δ_j f.
Since total variation of a bounded function across all coordinates is at most the sum of its coordinate oscillations via a coordinate path, for centered bounded f, ||B^n f||∞ <=ρ^n Σ_i δ_i f with ρ=1−(1−α)/N. Centering preserved by B. The resulting <f,B^n f> bound excludes spectral mass above ρ by positivity and spectral theorem; bounded centered functions are dense in L², so the entire centered spectrum lies ≤ρ. (Complex functions follow by real/imag decomposition.) Therefore
Var_{μ_V}(f) <= [N/(1−α)] <f,(I−B)f>
= (1−α)^{-1} Σ_i E_{μ_V} Var(f | all other free links).
This is actual all-volume conditional AT, not just local PI or a finite-dimensional grid numerical check. For N=0 the variance is zero. It applies in this coordinate system to the actual bounded smooth conditional Wilson force F_X and any f.

It does **not** apply on the asymptotically-free trajectory β(a)→∞. At fixed β<1/18, C_force bounded independent L so C_force=o(L/β²) holds trivially as L grows; no extrapolation. Nor does the AT sum automatically transport across arbitrary raw-prefix coordinate choices: partial-tree gauge transformation yields actual free-link Gibbs fibers (additional pure gauge Haar prefixes may be retained as independent variables, with gauge-fixed force independent of them). If a separately defined ξ mixes original off-path links with prefixes, its individual conditional residuals must be compared in the actual fibers rather than assumed identical. This distinction preserves true measure and normalization.

## 2. Full lattice gauge-symmetric nonlinear countermodel to row-to-operator inference

The inherited force note gives genuine tiny coordinate log density oscillation δ and semiconvexity for actual retained Wilson density, plus a logical mixture counterexample with separate coordinate class invariance. Here we strengthen the obstruction to **full lattice vertex gauge symmetry, center symmetry, translation/reflection/rotation-invariant local source geometry**, with actual nonlinear plaquette functions. This is still consciously a countermodel, NOT the actual conditional Wilson law.

Take an even periodic D-dimensional coarse cubic torus, D>=2 (D=3 stationary spatial or D=4 spacetime), with nondegenerate sizes >=4. Let V_e∈SU(2), represented as unit quaternions, product Haar reference. Let
A(V)=Σ_{all unoriented plaquettes p} φ_p(V), φ_p=Re tr U_p(V) with normalized trace in [-1,1].
A is invariant under full independent vertex gauge transformations (plaquette holonomy conjugated at its base), all periodic center flips, translations, coordinate reflections and lattice rotations which preserve the torus geometry (sign/orientation of plaquette reversed does not alter real trace). Choose
f(V)=log cosh(ε A(V)), ε>0,
and normalized density ∝ exp(f(V)) product Haar.
It is an exact positive smooth mixture of two local plaquette action weights exp(+ε A), exp(−ε A), associated with a single latent sign S. The component actions are local and invariant; the mixture effective action has global latent dependence. It can be taken on a cubic torus with equal even periods for full lattice rotations. Not the standard pure Wilson measure at any prescribed β.

### Exact coordinate oscillation and semiconvex lower bound

Each link belongs to 2(D−1) plaquettes, and each trace oscillation ≤2. Since |(log cosh)'|≤1,
osc_e f <=4(D−1) ε
uniformly all exteriors and number of sites.

Use unit S³ bi-invariant product metric. Along product geodesic with tangent directions X_e, derivative norm of a unit quaternion link or its inverse is ||X_e||, second derivative norm ||X_e||²; product differentiation of four factors bounds absolute second directional derivative of normalized trace by (Σ_{e∈p}||X_e||)²<=4Σ_{e∈p}||X_e||². Therefore
||Hess A||op <=8(D−1).
Exact Hessian chain formula yields
Hess f = ε² sech²(εA) dA⊗dA + ε tanh(εA) Hess A >= −8(D−1) ε I.
Thus arbitrarily small one-coordinate oscillation and lower Hessian bound matching any requested δ and r can hold simultaneously, uniformly volume.

### Exact physical-direction collective positive Hessian

Construct commuting but nonlinear staggered configuration on even periods:
V_j(x)=exp(I (π/2) Σ_{i<j} parity(x_i)),
where I is a fixed unit imaginary quaternion, parity=0 or1. For oriented plaquette i<j, Abelian flux is
Δ_i θ_j−Δ_j θ_i=(π/2)(parity(x_i+1)−parity(x_i))=±π/2
including periodic wrap because periods even. Hence every normalized trace φ_p=0 and A=0.

Consider tangent variation at any direction-2 link V_2(x) along the unit I phase direction. In the sum A, the two adjacent (1,2) plaquette fluxes have opposing ±π/2, and phase derivative enters outgoing and incoming with opposite signs; their cos derivatives add to ±2. For every plane (2,k), k>2, the adjacent flux values are identical because depend on x2, not x_k, so derivatives cancel. No other plaquettes involve this link. Thus at every vertex x the direction-2 unit gradient component has magnitude 2. If N_v is total vertices,
||∇A||² >=4 N_v.
Gauge invariance implies ∇A orthogonal to infinitesimal vertex gauge orbit tangents at this actual configuration; this nonzero direction is not a pure gauge variation. At A=0, Hess f=ε² dA⊗dA has eigenvalue ε²||∇A||²>=4ε² N_v in gauge-horizontal collective direction. Thus even with full gauge/center/hypercubic symmetries and tiny row oscillation/lower Hessian, collective **positive** Hessian can grow linearly in volume.

This also has exact latent source identity. For S=±1 with component action S_latent(V)=−S ε A(V), log partition over S is f(V), so Hess f=−E Hess S_latent+Cov(∇ S_latent). At A=0 the latent signs equiprobable and conditional force covariance rank-one ε² dA⊗dA. The direct Hess term has uniform small bound above. All this is a genuine nonlinear gauge-compatible counterexample to **the proposed inference from those marginal/semiconvex/symmetry facts to a volume-free operator bound**, not a physical counterexample to the actual conditional Wilson force-class AT. Latent mixture is deliberately not pure Wilson; its correlations are precisely the collective hidden feature that true spatial locality would need to suppress.

## 3. Remaining physical connecting marked estimate

The strong-coupling proof identifies what exact influence control would accomplish in the actual pinned law. The countermodel proves why gauge Ward constraints and very small single-path endpoint row oscillation alone do not establish it in unrestricted volume. The actual conditional Wilson action is finite-range in free-link variables, unlike the globally mixed effective action, but elimination can produce nonlocal effective interactions; finite-range bare interactions by themselves do not furnish decay at β(a)→∞. To resolve actual D5/force-AT, one needs a genuine uniform weak-coupling spatial marked covariance/influence estimate or force-specific conditional variance inequality in the exact pinned measure. The previously established local cancellation large-field example shows one cannot replace that by uniform small local derivatives over all backgrounds without properly weighted large-field analysis.

No new actual marked weak-coupling estimate obtained here, no new Lean check, no raw lattice mass gap claim.
