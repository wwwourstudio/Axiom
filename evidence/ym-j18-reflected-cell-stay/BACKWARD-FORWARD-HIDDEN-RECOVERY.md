# Backward physical gap to forward pinned-score interface

Author: Uncle Ted.

This is a rigorous conditional reduction and one actual raw-anchor recovery obstruction, not a completed Wilson physical gap or native Lean proof. The backward and forward teams have the same stationary physical Hilbert norm and time units only if the exact path pushforward and OS realization conditions below are checked.

## 1. Start from the intended full spectral target

The actual fine stationary Markov pair (X,Y) at separation τ has reversible edge law, normalized physical slice π and positive self-adjoint Markov transfer S. Work first in its fine physical L², or in a closed exact retained OS image for which the fine pair represents the same compressed form on its vectors. In either case D(f)=⟨f,(I−S)f⟩=½E|f(X)−f(Y)|² is the dimensionless true physical form (for an OS image, interpret the original fine operator paired on that image). The physical target is a uniform dimensionless positive gap with τ fixed in physical matching units; J.33 still requires its own scale/transfer interfaces. See [J33 matching complement](J33-MATCHING-COMPLEMENT.md) and [52 continuum gates](../ym-continuum-atomic-map/README.md).

Choose a gauge-invariant, measurable time-zero observation W=w(X), Π the L² conditional expectation given W. On a retained OS image, Π must be the genuine projection onto the exact retained slice subspace and preserve that image. Let Q=I−Π. For centered f, write h=Πf and g=Qf. A sufficient alternative to separately controlling the complement and cross term is two **independently derived** inequalities:

    (R) ||g||² ≤ C D(f) for all relevant f,
    (S) D(h) ≥ A ||h||² on centered retained functions h, A>0.

Since S is positive, D(g)≤||g||². The energy seminorm triangle implies sqrt(D(h))≤sqrt(D(f))+sqrt(D(g))≤(1+sqrt C)sqrt(D(f)). Orthogonal variance decomposition gives

    ||f||²≤[C+(1+sqrt C)²/A] D(f).

Thus the full gap is at least [C+(1+sqrt C)²/A]⁻¹/τ in physical units. This is not assuming the full gap: (R) only controls the energy needed to hide a vector from W, and (S) only controls the retained functions. However neither is known for full actual thick observables. Alternatively one can use the direct matching complement matrix (1324) once its three true operator constants hold. A direct full-space form estimate would bypass that intermediate comparison only for the exact same space, form, and time, not a reduced observable space.

## 2. Exact forward/backward meeting equation

For every hidden g with E[g(X)|W]=0, define ψ_w(y)=E[g(X)|Y=y,W=w] under the actual stationary two-time joint. Define the residual and captured powers

    R_h=E Var(g(X)|Y,W), V_h=E|ψ_W(Y)|².

Then ||g||²=R_h+V_h. A uniform true hidden-channel estimate V_h≤r²||g||², r<1, yields (R): because f(X)=g(X)+h(W),

    (1−r²)||g||² ≤ E Var(f(X)|Y,W)
                   ≤ E|f(X)−f(Y)|²=2D(f),

where the second inequality is projection optimality against the admissible predictor f(Y). In particular C=2/(1−r²).

For a differentiable actual conditional receiving law ν_w=Law(Y|W=w), suppose the conditional density of X on the pinned source fiber has a score s_{w,y} in the receiving y directions. Require a common reference or a verified differentiable fiber transport including its Jacobian so that derivative of ψ is exactly

    ∇_y ψ_w(y)=Cov(g(X),s_{w,y}(X)|Y=y,W=w).

Here g(X) is fixed under that receiving differentiation. If the operator norm of the conditional centered score covariance is bounded by L uniformly over w,y,a,V, then

    ||∇ψ||² ≤ L Var(g|Y=y,W=w)

by Cauchy–Schwarz in every unit receiving direction. If actual ν_w has Poincaré constant C_P in the SAME metric, gradient and full receiving quotient directions uniformly, then

    V_h ≤ C_P L R_h.

Putting K=C_P L gives r²≤K/(1+K) and C≤2(1+K). A dimension-independent norm is essential; an O(volume) Fisher trace estimate does not suffice. A uniform bound on the product C_P L suffices even if the two constants separately scale, and metric rescaling changes them reciprocally.

This is the exact requested meeting interface. Forward score-covariance/locality work on the true conditional density must meet the whole receiving norm, including hidden fine modes, or supply an independent reconstruction of missing directions. The retained task is separately

    E[bar h(W(X)) bar h(W(Y))] ≤ (1−A)||bar h||²

for every centered retained L² function (or dense core with continuous extension), in the same true pair and physical scale. A score bound for raw retained receiving coordinates alone bounds neither (R) nor the full thick retained condition.

## 3. What the actual forward pinned Wilson geometry currently supplies

The parallel forward team derives the raw retained coarse path-pin representation with local spread marks:
- SU(2) straight path spread derivative is a β/L sum of normalized local marks;
- a summable spatial covariance estimate of these marks with exponent >3 would give operator K_score=O(β²/L) (the covariance decay itself remains an open model-specific premise);
- the direct simultaneous Hessian contribution is bounded by 24β/L in that raw metric. With product S³ Ricci 2, a sufficient receiving retained Poincaré coefficient is 1/(2−24β/L−K_score) when denominator positive, for the correctly identified raw retained marginal;
- conditional projection of the score can preserve the covariance bound for source observables fixed under the receiving pin change.

These are retained raw-coordinate results and conditional estimates. They do not supply the full fine receiving density bound used in section 2, and no volume-uniform thick conditional score bound is claimed. The forward team has separately established bounded local raw two-slice block comparisons, not global physical conditional contraction. All future proofs must match the actual class, metric, conditioning, and stationary state.

## 4. Concrete actual receiving local Poincaré and global obstruction

At fixed a,V, in the actual full spacetime pure Wilson law, choose one receiving fine spatial link e at time Y, distinct from the preceding X slice. Condition on all other fine links. Its normalized q_e has pairwise density ratio q_e(z)/q_e(z')≤exp(12β) since at most six plaquettes meet e and each contributes in [0,2β]. This bound holds uniformly in all exterior values. Conditioning only on all remaining receiving Y links and the source observation W=w(X) mixes those exterior conditional laws; their pairwise density ratio bound persists because each inequality compares the same z,z' before mixing. After the stationary trace-norm passage on continuous cylinder tests at fixed a,V and measurable disintegration (as in [the actual finite-energy proof](../ym-j18-large-field-finite-energy/README.md)), the same version of density-ratio domination holds for the true receiving conditional law. In normalized Haar comparison, the Holley–Stroock bounded perturbation inequality therefore gives a **genuine single-link conditional Poincaré constant ≤C_G exp(12β)**, where C_G is the compact fixed group Haar constant. This is independent of volume and W but not uniform as β→∞.

If one can prove actual conditional approximate tensorization for ν_w across these receiving links, with constant C_AT, then C_P≤C_AT C_G exp(12β); the product with L must still remain uniform. Neither C_AT nor a compensating full-score decay is established. This is static conditional geometry, not an assumption of the physical gap.

For a raw receiving coarse path link whose selected long interior fine edges are exclusive to that path and exterior of all other retained raw links and source W, our prior relative α≤density≤u proof also passes the additional conditioning. It gives a genuine local coarse group Poincaré constant ≤(u/α) C_G, tending to the Haar constant. This helps raw-coordinate tensorization only, not fine hidden recovery. If W includes new receiving variables sharing those selected edges, the conditioning argument no longer works. A thick coordinate geometry must be analyzed on its own.

A possible full-receiving curvature criterion can be stated exactly. In ordinary smooth positive fine Doob two-slice coordinates write the receiving conditional density proportional to Ω(y)∫_{W(x)=w} Ω(x) k_b(x,y) dλ_w(x). For U(x,y)=−log k_b(x,y), differentiation gives

    Hess V_w(y)=Hess(−log Ω(y))
                 + E[Hess_y U | y,w]
                 − Cov(∇_y U | y,w).

The normalization has no y-derivative; this expression presumes a common pinned source measure independent of y. The product-group Ricci curvature is volume independent. Thus verified Ric+Hess V_w≥κ>0 would imply C_P≤κ⁻¹ by Bakry–Émery under its smoothness/domain conditions. But the vacuum Hessian is unbounded by our current results; the last covariance is subtracted rather than added; the crude bare Wilson Hessian lower bound is −O(β), which cannot guarantee positive curvature in the asymptotically free cutoff regime. The raw spread coordinate 1/L gain cannot be copied to each hidden fine direction. At a quotient with singular gauge strata, manifold curvature criteria need a valid quotient/form or lifted invariant-gradient representation; no free gauge fixing is assumed.

## 5. Actual obstruction: raw anchor labels cannot recover separated physical observables

At fixed r selected raw straight paths, let E be the entire fine exterior excluding selected edges at the same slice. The prior pure Wilson conditional proof gives α^r σ≤Law(Z|E)≤u^r σ, and its stationary marginal p_Z obeys the same. The stationary passage applies to same-slice gauge-invariant continuous exterior tests as well as past tests, then regularity extends to measurable exterior observations. Consequently the conditional density versus p_Z lies in [c,c⁻¹], c=(α/u)^r→1, simultaneously almost everywhere.

For centered f measurable in that exterior (any finite L², not necessarily uniformly bounded or unrenormalized) and any g of Z with unit L²(p_Z) norm, use E f=0 and subtract the marginal p_Z in the mixed expectation:

    |E[f g(Z)]|
      ≤ (c⁻¹−1) E|f| ∫|g|dp_Z
      ≤ (c⁻¹−1)||f||₂.

It follows that ||E[f|Z]||₂≤(c⁻¹−1)||f||₂. In particular for normalized nonzero exterior-supported physical observable approximants, asymptotically all their norm is orthogonal to fixed raw-anchor functions. This does not assert such a physical observable limit exists; it says if the required nontrivial continuum witness does, raw thin-path anchor projection cannot recover that separated witness merely by rescaling its amplitude. No hidden-spectrum or mass-gap conclusion follows solely from this loss-of-information result.

## 6. Compatible thick / augmented candidate and exact prerequisites

A candidate augmented observation W'=(Z, E₁,…,E_m), with E_j gauge-invariant spatial block averages of plaquette curvature and/or spatial covariantly smeared loop observables, can use fixed positive physical-resolution supports. It remains a recommendation, not a verified matching theory. Use genuine time-zero spatial observables (no positive/negative time smearing across the reflection plane). The exact blocked path is their deterministic/reflection-covariant pushforward together with the specified original coarse path; stationary state and time translation must match the original pure Wilson measure. Its OS isometric pullback into the fine space follows only after support/reflection covariance of the chosen map and equality of pairings are verified. Enlarging the retained algebra shrinks hidden projection but expands the class required in (S); it does not automatically improve the full gap.

Hard pinning these thick observables changes the fine fiber geometry: curvature-average level sets need coarea disintegration, actual Jacobian, rank degeneracy and gauge-stabilizer control, and derivative transport terms in the score identity. Positive-resolution observables are not unflowed local composites merely by notation. A reflection-compatible stochastic/noisy observation kernel could avoid some hard pins, but would require an explicitly justified auxiliary exact OS pushforward and independent information recovery; it cannot be used to silently change the physical Hamiltonian or assumed to yield correct continuum fields.

Acceptance requirements, backward to forward:
1. Define actual W', gauge action, physical units, support, stationary pushforward and exact OS embedding.
2. Show nonzero renormalized local observables/continuum matching witnessed in the intended augmented algebra (separate 52-gate construction).
3. Prove true conditional receiving disintegration and score differentiation, including all Jacobian/fiber effects.
4. Establish volume/cutoff-uniform full physical receiving product C_P L or another full hidden-channel contraction for arbitrary centered hidden L² functions.
5. Establish retained covariance bound (S) on the enlarged observable class; raw version is insufficient.
6. Combine (R),(S) on the exact physical space or verify separate J.33 complement/reverse comparisons. Reconstruct the actual continuum local field Hilbert space with independently matched physical times.

The forward and backward teams meet at items 3–5: score covariance plus receiving Poincaré on the same actual conditional measure gives the required hidden variance recovery, while the observable covariance estimate closes the retained sector. None of these needed uniform full-field estimates has yet been proved.
