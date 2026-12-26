# JEPA v43 — robust no-crossing conditioning under actual finite raw pins

Author: Uncle Ted.

Exact selected problem: [6b4622d, v43](https://github.com/wwwourstudio/Axiom/blob/6b4622dabd3641885396056f5dc27a57e1c69e56/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v43/teacher-no-crossing-gram-susceptibility-problem-decision.json). Independent method: remove the pinned plaquette contributions from the high-energy animal test, compare true conditional exterior laws through the finite-volume DLR density, and transfer the resulting robust estimate to the actual thermal boundary source contrast. No training, new Lean result, or mass-gap claim.

**Result:** absence of a large rooted high-mean animal is a very weak restriction on any prescribed finite raw window when its reach R is much greater than beta times the number of pinned links. Unlike a generic rare-event estimate, this assertion holds uniformly in the values of the pins, even very unlikely coherent boundary pins. In particular the actual no-crossing restricted law still admits the thermal Dirichlet source contrast at order h²/beta² below. This is an obstruction to a pointwise low-field/conditional-source shortcut, not an estimate or counterexample for the requested averaged complete B–C–B response relative to J.

## 1. Actual all-original-time event and robust modification

Use the actual stationary raw SU(2) Wilson measure of v43, finite even dyadic spatial periods >=4, then original Euclidean-time stationary limit, beta>=2. On the countable actual graph of plaquettes sharing vertices write d_p=1-ReTr U_p/2 in [0,2]. Let H_R(K) be the event that a finite connected animal of distinct plaquettes, rooted in the fixed source stencil, reaches actual nonsaturated lateral distance R and has beta sum_p d_p >= K n, n its cardinality. Count only genuine periodic shortest distances with no artificial seam. For such animals n>=c_g R-C_g, and the actual audited v13/v42 joint scaled-defect moment and bounded rooted animal count give P(H_R(K))<=C exp(-cR) for sufficiently large fixed K. Choose K0 so that K0/2 also satisfies the threshold. This is the inherited tail calculation, not a new independent decay claim.

Let D be any finite set of m distinct raw links (possibly a prescribed spatial or time-local boundary window). Let I_D be the plaquettes incident to D; |I_D|<=6m. Each changed completion of D can change the beta energy of any fixed distinct-plaquette animal by at most 2 beta |I_D|<=12 beta m. This counts each plaquette once, including if multiple links are pinned. Define an **exterior-only measurable event** E_D as the existence of an admissible rooted reaching animal with
    beta sum_{p in animal outside I_D} d_p >= K0 n - 12 beta m.
The sum depends only on U_(D^c), and the union ranges over the actual countable finite animals. For every completion U_D,
    H_R(K0) subset E_D.
If 12 beta m <= (K0/2)(c_g R-C_g), E_D is a subset of H_R(K0/2) for EVERY completion, since uncounted defects are nonnegative. Thus the true exterior marginal P(E_D)<=C exp(-cR). This robustification is crucial: an arbitrary event of small unpinned probability need not have small probability under fixed local pins.

## 2. Uniform true DLR pin law, including rare pins

At each fixed beta and finite D, the actual original-time stationary DLR law of U_D given U_(D^c)=x is normalized Haar^(m) with density
    k_x(u) = exp(-S_D(u,x))/int exp(-S_D(v,x))dHaar(v),
where S_D is beta times the sum of distinct defects incident to D. Its oscillation in the D coordinates is at most 12 beta m. Hence e^(-12 beta m)<=k_x(u)<=e^(12 beta m) simultaneously for all u and x (choose continuous finite conditional kernels where necessary). The unconditional Haar density k(u)=int k_x(u)dmu_(D^c)(x) has the same bound. Bayes defines the actual conditional exterior law at fixed u by
    dmu_(D^c | u)/dmu_(D^c)(x)=k_x(u)/k(u) <= exp(24 beta m).
This is a legitimate version at every u using finite DLR, not a division by the probability of a shrinking pin neighborhood. Finite-energy comparison is valid for fixed finite D in the actual stationary limit: only finitely many incident plaquettes appear. All exterior events here may depend on infinitely many original times.

Using the robust event from section 1, for every such u
    P(H_R(K0)|U_D=u) <= P(E_D|U_D=u)
                          <= eps_D(R,beta) := min(1,C exp(24 beta m-cR)).
This same estimate holds for a pin event measurable in U_D, regardless of how rare, by integration; it is not a bound for an all-time infinite pin set or the complete exterior B. It is uniform in total spatial volume and original stationary time whenever geometry admits the actual reaching distance R and the displayed finite pin/radius condition.

Let mu^nc=mu(.|H_R(K0)^c), whenever the event has positive mass. For eps_D<1, conditional laws given U_D=u differ in total variation by at most eps_D:
    ||mu^nc(.|u)-mu(.|u)||_TV = mu(H_R|u)<=eps_D.
Here condition on the **same actual raw configurations**, not an independent field or changed dynamics. The local pin marginal also satisfies
    (1-eps_D)/(1-P(H_R)) <= dmu^nc_D/dmu_D <= 1/(1-P(H_R)).
All these statements follow directly from Bayes and norm conventions TV=sup_A |P(A)-Q(A)|. The conditional no-cross law is not asserted to be DLR or product. For bounded real Y with range length b, the conditional means differ by at most b eps_D, and for fixed event A of pins the same bound applies conditioning on A. In particular for actual canonical mark M_i(h) in [1,1+C_r h²] the discrepancy is <=C_r h² eps_D. The source centering under mu or mu^nc changes only a constant and cannot remove a contrast of conditional means at two fixed pins.

## 3. Actual no-cross thermal boundary contrast (fixed local radius, expanding reach)

Use the independently audited actual Wilson finite Dirichlet calculation [5f35cc8, v25](https://github.com/wwwourstudio/Axiom/blob/5f35cc82d438f7d79b8ce90dbd5bb610f7237500/evidence/ym-j18-transfer-comparison/TEACHER-NEUTRAL-OUTSIDE-CUBE-THERMAL-DIRICHLET-FLUX.md). Fix a nonwrapping 4D inner cube radius r0>=6 with full canonical source stencil. Its finite set D of exterior boundary links meeting an interior plaquette has m<=C(r0+1)^3. The genuine DLR conditional expectation of M_i is a function only of D, so conditioning on D alone yields the exact same mean. Compare identity pins u0 and affine Abelian thermal pins uc,beta described in v25. At fixed r0 and c0 nonzero, as beta→∞,
    (beta²/h²) [ E_mu(M_i|uc,beta) - E_mu(M_i|u0) ] → c0²/6,
uniform bounded nonzero real h. This is the inherited finite-cube contrast with all boundary-only defects O(1/beta); no claim of typical coherent pin configurations.

Now choose an admissible outer reach R=R(beta) with actual spatial periods large enough, satisfying
    12 beta m <= (K0/2)(c_g R-C_g),
    cR-24 beta m-2 log beta → +∞.
The two normalized conditional expectation errors in mu^nc are each <= C_r beta² eps_D →0 by section 2. Consequently **the very same no-cross restricted actual raw law** satisfies
    (beta²/h²) [ E_mu^nc(M_i|uc,beta) - E_mu^nc(M_i|u0) ] → c0²/6.
Use the continuous DLR Bayes version specified above; there is also a positive-measure witness: the v25 sufficiently small boundary neighborhoods retain their original contrast by its actual continuity bound, and their mu^nc probabilities are at least (1-eps_D) times their positive mu probabilities. For these neighborhood contrasts the same error bound holds, without relying on null point pins.

The inner radius stays fixed during the beta limit; no uniform large-inner-cube Gaussian limit is asserted. One can choose any fixed r0 as a first step, then R and periods much larger as above. These are finite local Dirichlet pins, **not the complete lateral exterior at the outer R**. They show that the removed high-energy crossing event cannot by itself eliminate local coherent thermal source sensitivity; the robust finite pin stability is the distinct new estimate, while the thermal source contrast and animal tail are inherited and counted once.

## 4. Exact remaining gate

This does not bound, or disprove, the actual averaged no-cross residual after complete B–C–B with actual all-time exterior. In particular:
- m for complete B is infinite; the finite-energy comparison cannot be applied to that law.
- The propagated no-cross mark is centered under the original mu, not the conditioned mu^nc; changing the source law and recomputing its dynamics would be a different problem.
- The Dirichlet witness is a rare and finite inner-window contrast, not a lower bound relative to surviving J at the outer matched radius.
- No termwise polynomial cancellation, joint angular response, physical common decay rate, timeline truncation, or bound on J is obtained.

The first red fact remains the true source-relative normalized no-high-energy-crossing angular/cumulant attenuation through original complete B–C–B, or a compatible direct actual decrement. Pointwise conditional smallness cannot be inferred merely from this event exclusion and thermal-size local defects. The result is analytic and source-bounded; independent review still required.
