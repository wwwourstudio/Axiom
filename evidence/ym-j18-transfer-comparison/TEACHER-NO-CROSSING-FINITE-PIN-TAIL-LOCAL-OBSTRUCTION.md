# Teacher v14: true finite-pin crossing tails and good-event local-field obstruction

Author: Uncle Ted.

Provenance: [actual learned v14 problem-only directive 5c3e5e2704436b3f2e490307e4f7a2ee3356c1ea](https://github.com/wwwourstudio/Axiom/blob/5c3e5e2704436b3f2e490307e4f7a2ee3356c1ea/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v14/teacher-no-crossing-residual-problem-decision.json). Independent method: actual DLR finite-pin comparison of crossing events, and explicit local Wilson configurations and Hessians inside the no-crossing event. The result proves an actual conditional rare-crossing estimate with finitely many pins and an obstruction to uniform local-small-field/convexity inferences. It is not a counterexample to the desired shell prediction decay, or a claim that the good residual stays correlated.

## 1. Same genuine crossing event and true DLR law

Use the genuine stationary original-time limit μ_β of periodic raw SU2 Wilson, finite nondegenerate dyadic spatial torus, β≥2; its exact finite-coordinate DLR specification is already checked. Pure free exterior source M_i(h) lifts identically to the actual local raw paired conditional mgf, F_i(h)=M_i(h)−1≥0, |h|≤r fixed. The fine outgoing-link box Λ_R and halo/shell Γ_R are exactly those of the directive, saturating any short periodic spatial factors. Its finite plaquette halo is the one in v14. Let A_R^K be the event of a rooted crossing connected animal of n distinct elementary plaquettes, adjacent if sharing a vertex, with βΣ_{p∈animal}d_p≥Kn, d_p=1−ReTr U_p/2. Root plaquettes from source star fixed finite stencil and animal must touch an actual exterior shell link. Every crossing animal has n≥ℓ_R≥cR−C, by nearest-vertex adjacency and distance from whole source star to any actual shell face. A saturated direction has no such face, and original time remains finite in the box. All constants fixed independent of volume and cutoff.

The directive supplies the accepted actual joint action moment with a=1/16 and C_a, and the counting bound D_0² C_a per plaquette in the animal sum. The fixed K satisfies D_0² C_a exp(−aK)<e^−1. The same union argument at the slightly relaxed level K'=K−1/(2a)>0 therefore gives

    P_μ(A_R^{K'}) ≤ C exp(−c R).                          (1)

Indeed the exponential expectation for each set of n distinct plaquettes is ≤C_a^n at coefficient aβ; Markov and rooted animal count give at most fixed root multiplicity times Σ_{n≥ℓ_R}(D_0² C_a exp(−aK'))^n≤C exp(−cR). If necessary choose the weaker positive slack Δ=min(K/2,1/(2a)), K'=K−Δ, which still has this strict geometric convergence. No independent plaquettes or arbitrary-boundary joint action estimate claimed.

## 2. Genuine uniform crossing bound conditioned on any fixed finite pin patch

Let P be ANY finite set of m raw links, for example the entire source stencil or an arbitrarily prescribed nearby patch; p their values. Let z comprise all other raw links, which may form an infinite history. Under exact finite DLR, p conditioned on z has normalized density

    f_p(z)=exp(−S_P(p,z)) / ∫ exp(−S_P(p',z)) dH_P(p'),

where S_P is β times deficits of all plaquettes meeting P and H_P normalized product Haar. At most 6m such plaquettes, each deficit in [0,2]. Thus for every p,p',z,

    e^(-12βm) ≤ f_p(z)/f_p'(z) ≤ e^(12βm).

Let ν_rest be the actual marginal of z and \bar f(p)=∫ f_p(z)ν_rest(dz)>0 its strictly bounded finite-coordinate pin density. The canonical Bayes version of the law of z given p has density r_p(z)=f_p(z)/\bar f(p) against ν_rest. Integrating the ratio bound over z gives the same ratio bound for \bar f(p)/\bar f(p'). It follows that the two genuine conditionals obey

    dμ(z|p)/dμ(z|p') ≤ exp(24βm)                          (2)

for all p,p' with the canonical version. All dependence is the actual Wilson DLR action; no assumption that pin values are typical, Haar independent or unconditioned. The finite-coordinate density also justifies these conditionals at every fixed p, even for measure-zero exact values.

Changing p to p' while keeping z the same changes scaled energy βΣ_{animal}d_p by absolute amount at most 12βm, even when P overlaps the animal; only plaquettes meeting P can be affected. If ℓ_R≥12βm/Δ, every animal witnessing A_R^K(p,z) also witnesses A_R^{K'}(p',z). Its connectivity and shell/source contacts are geometric and do not depend on the field. Combining event inclusion with (2), then integrating p' over its actual pin marginal, proves

    sup_p μ(A_R^K|U_P=p)
       ≤ exp(24βm) μ(A_R^{K'})
       ≤ C exp(24βm−cR).                                (3)

The trivial bound 1 applies below the size threshold. In particular there are fixed geometry and K constants C_1,c_1>0 such that for R≥C_1(βm+1),

    sup_p μ(A_R^K|p) ≤ C exp(−c_1 R).

This is a genuine local-pin weighted crossing estimate, uniform over *every* finite pin value, spatial periods, and stationary temporal history. It holds equally with pins at arbitrary locations; no assumption of their being mutually independent. For any bounded nonnegative measurable test of these pins, (3) may be multiplied by its actual unpinned expectation via tower. This is not uniform over the whole shell of order R³ pins; the exponential cost in m is explicit. It also does not bound the dependence of F on a distant shell.

A useful consequence for interpretation of the good event: for fixed local pins and R≫βm, the probability of no crossing tends uniformly to one under the genuine conditional law, even if the fixed pin values create an atypical local high-field defect. Thus no-crossing cannot itself impose local alignment on that finite patch. This statement uses the unnormalized event indicator throughout; no normalized good law is substituted for the desired residual expectation.

## 3. Explicit same-shell, no-crossing source cancellation versus alignment

Choose any actual pure free source link i=(x,x+e_1), with local six unit staple orientations a_j for transverse directions ±e_ν, ν=2,3,4. Rotate lattice axes for other link types, with orientation inversion harmless. In the raw configuration assign identity to all links in Λ_R and its finite halo, except set three distinct shifted parallel links at bases x±e_ν in direction 1 to −I, one for each of three of the six staples. All transverse links are identity. These six shifted parallel links are distinct in the nondegenerate periods (≥4), and chosen parallel links occur in the corresponding individual staples only. Staple orientation inversion leaves ±I unchanged. Hence three staple quaternions equal +1, three −1, and H=Σ a_j=0 at source i. Source star contains these links; no generated normalizer touching i by the pure free assumption. The actual local vMF conditional density is then Haar for q_i, and the normalized preferred plaquette trace A_i=q_i·a_0 has variance 1/4. By the genuine conditional-copy cosh identity,

    F_i(h)=E_i cosh(h(A_i−A_i'))−1 ≥ h² Var_i A_i = h²/4.

This holds for any real h, equality bound at h=0 trivial. Compare the all-identity configuration, same exterior shell b=identity. All six staples identical, H=6, κ=6β. The exact earlier radial moment bound Var_i(A_i)≤C κ^-2 and bounded-source cosh estimate give F_i(h)≤C_r h² β^-2. Thus for sufficiently large β there is parametrically different source amplitude, both configurations at identical shell, one of them with complete staple cancellation. No arbitrary local source function used.

At the cancellation configuration every nontrivial plaquette touches one of the three central flipped links, so at most 18 plaquettes have nonzero deficit, total deficit ≤36. All-identity has zero total. Every crossing animal has length≥ℓ_R. If Kℓ_R>36β, the two configurations are strictly in A_R^c. This is uniform over crossing animals, including ones visiting the local defect patch. Finite halo means there are finitely many such animals, and action, source and finite configuration dependencies are continuous; strict inequality leaves open neighborhoods of both configurations inside A_R^c, and for fixed sufficiently large β, h≠0 their differing source amplitudes persist by shrinking neighborhoods. They have positive conditional Wilson probability under the genuine finite normalized DLR integral with identity exterior halo (including the identity shell), because its density is strictly positive relative to inside Haar. If the animal halo includes additional outside links beyond the Markov shell, fix those finite outside coordinates at identity too; these local configurations still have identical actual shell. Identity pin values denote a valid conditional density version, not an event of positive unconditioned mass. Small open shell neighborhoods also have positive actual shell marginal, and the strict inequalities persist for nearby shell values. No uniform lower mass estimate as β or R grows is asserted. Alternatively fixing these finitely many patch links in (3) proves that every local cancellation pin pattern is compatible with overwhelmingly likely no-crossing at larger R.

This exact construction disproves any inference from no crossing to a **pointwise** uniform pure-source F=O(h² β^-2), positive staple-resultant lower bound, or uniformly small local curvature/defect. It does not disprove the actual already-proved unpinned source moment bound, which averages rare configurations. Importantly both configurations have the same shell; they exhibit conditional **interior** variability, not a lower bound on variability of E[F 1_good|shell] across shell configurations.

## 4. Exact good-domain Hessian obstructions (shared independently)

Two companion v14 workers independently found the isolated central defect and transverse soft-mode obstructions; count each obstruction only once. The following direct checks explain why an unconditional convexity argument on the no-crossing support cannot repair Section 3.

(a) Put one free interior raw link equal −I, all others identity with same identity shell. At most six plaquettes have deficit 2, total≤12, thus good if Kℓ_R>12β. Every plaquette is central, so first variation of its real trace along any generator vanishes; this is a critical point of actual action. Vary only the flipped link by q(t)=−exp(tX) for unit X. Its six plaquettes have deficit 1+cos t, giving actual second derivative S''(0)=−6β. A gauge tangent cannot account for this variation: every central incident plaquette holonomy has zero variation under gauge conjugation, whereas the link curve changes its holonomy by a nonzero generator. At critical point gauge invariance also makes gauge directions Hessian-null, hence negative curvature persists on the quotient. The curve remains good (all affected defects supported on the same finite six plaquettes). Strict good open neighborhood and negative curvature survive by continuity in finite raw variables. This is a local nonconvexity obstruction on actual good support, not an actual gap counterexample.

(b) Even excluding **all** individually bad plaquettes gives no volume-independent microscopic quadratic coercivity. At the flat identity configuration, with identity shell frozen, let A_e be real Lie algebra coefficients along a fixed unit X, U_e(t)=exp(t A_e X) on interior only. Entire curve is commuting, so every plaquette holonomy is exp(t(dA)_p X), and true action Hessian at identity is

    S''(0)=β Σ_p |(dA)_p|²,    tangent norm²=Σ_e |A_e|².

Gauge tangents at identity are discrete vertex gradients; summation by parts identifies their orthogonal complement by zero discrete divergence. Consider first boxes long and unsaturated in all spatial directions, with time interval also of scale R. Choose a fixed smooth nonconstant compactly supported real bump φ on (−1/2,1/2)^4 with derivative in x_2 bounded away from zero on some open subbox. Set φ_R(x)=φ(x/R) supported strictly inside the box (translate origin as needed), let A_1=D_2^-φ_R, A_2=−D_1^-φ_R, A_3=A_4=0, where D^-_j f(x)=f(x)−f(x−e_j). Forward outgoing conventions give divergence Σ_j D^-_j A_j=0 by commutation. Thus A lies in actual gauge-horizontal tangent, supported away from the fixed shell. On a proportional subbox |A_1|≥c/R for large R by the mean value theorem, so norm²≥cR²; second differences of φ_R bounded C/R² and summed over O(R⁴) plaquettes give Σ|dA|²≤C. Therefore

    S''(0)/||A||² ≤ C β/R².

This nonzero horizontal direction cannot be a pure gradient: if A=gradient u, pairing against divergence zero would force norm²=0. For mixed boxes with at least one saturated spatial axis, choose vector potential in that saturated link direction independent of that coordinate and of all other saturated coordinates, multiplied by a fixed compact bump of the unsaturated coordinates (including original time). It is divergence free because no variation along its link direction; norm²≥c times its support volume, gradient differences ≤C/R in unsaturated directions, same Rayleigh ratio. In fully saturated geometry one can simply use a spatially constant component varying slowly in time and vanishing at temporal endpoints. All these directions obey fixed-shell boundary conditions.

For small enough t, every deficit 1−cos(t(dA)_p)≤K/β (indeed arbitrarily small), so all animals have mean below threshold; whole curve locally belongs to good domain. This excludes an argument relying only on uniform positive Euclidean Hessian coercivity of the microscopic good-support Wilson action after quotienting gauges. It neither excludes generated physical mass from nonlinear fluctuations nor implies actual low eigenstates of the physical reconstructed Hamiltonian. It is an instantaneous action Hessian, not transfer spectrum or a proof of nondecay.

## 5. What remains open for v14

The actual finite-pin inequality (3) is new quantitative even under arbitrary fixed local patch; the same-shell source cancellation (Section 3) is a precise local configuration obstruction. The Hessian examples are shared structural failures of naive support/convexity methods. None furnishes a lower bound on the residual prediction variance across actual distant shell values. Interior gauge-invariant source fluctuations and existence of deterministic soft directions can coexist with spatial clustering of the stationary law. Nor does a bound uniform for m fixed pins solve the shell with m≈R³. The actual residual conditional expectation of F_i(h) times the unnormalized good indicator still needs a uniform distance estimate, with q>3 and permissible A_L cutoff growth. Its bad-crossing piece is exponentially small as already proved; eliminating that piece cannot by itself imply real far-response localization. No CT, physical-time gap or continuum construction established.
