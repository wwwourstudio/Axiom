# Independent candidate: transfer-kernel positivity / spectral route
Author: Uncle Ted. (project attribution). This is a worker-authored alternative dependency graph, **not Dojo/JEPA selection**, not a native compilation receipt, and not a mass-gap proof. Base: root 3867fc7ecb14c2584561660f9447ab0d56402033, YangMills.lean blob 5c820ca9d454cd7a2af258f4f3de5b59cf57d62c, finiteSU2C01_verified. Existing continuum C01–C04 and v78 ledger reviewed; this is a distinct transfer-side decomposition, not a replacement for the source-side graph. v78 pool 86dfadf64d10db8dfab62fd830da525e65b4fc9a shows checked two-link function-level comparisons but later physical J and large-component estimates remain red.

## Exact finite objects and first ready proof (analytic, pending native/independent review)
On the exact dyadic periodic spatial box of the root, let X=SU(2)^E, E the number of positively oriented spatial links on one slice; let P_s be the number of positively anchored increasing-direction spatial plaquettes on that slice. Let H=SU(2)^vertices act by (g.u)_xy=g_x u_xy g_y^-1, all Haar measures probability. U,V denote consecutive spatial configurations; g denotes temporal links between them. The exact temporal plaquette term at xy is 1−ReTr(U_xy g_y V_xy^-1 g_x^-1)/2. Thus define
* W(U)=exp(−β S_sp(U)/2), S_sp the actual spatial defect sum;
* a(U,V)=∏_{e} exp(−β(1−ReTr(U_e V_e^*)/2));
* K(U,V)=W(U)W(V)∫_H a(U,g.V)dg;
* A integral operator with kernel a on L²(X,Haar), P gauge Haar averaging as operator (avoid confusing P with P_s), M multiplication by W.
C02 algebra/Haar preservation remains a native prerequisite; this candidate does not claim to prove it natively.

**Leaf T04, single-link positive quadratic kernel:** flatten the complex 2×2 matrix into its real and imaginary entries divided by √2, x(U)∈R⁸. Then ||x(U)||=1, x(U)·x(V)=ReTr(UV*)/2. For any f∈L² probability Haar, absolute Fubini is justified by ||f||₁²<∞ and e^β bound on the entire power series. Therefore
```
∬ conj(f(u)) exp[-β(1−x(u)·x(v))] f(v) du dv
= e^-β Σ_{n≥0} β^n/n! Σ_{i1,...,in=1}^8 |∫ f(v) x_{i1}(v)...x_{in}(v) dv|² ≥ 0    (β≥0).
```
Product kernel over E has the same proof by concatenated embedding of length 8E (norm √E) and prefactor e^-βE. This is actual SU(2) temporal weight, not a scalar substitute. It is positive-semidefinite as operator, not just a pointwise positive function. For β>0 it is strictly positive definite on L²: zero form implies orthogonality to all real-coordinate polynomials, which contain constants, separate points and are real; Stone–Weierstrass and regular Haar measure give density in L². At β=0 strict definiteness is false, but PSD remains true. Native atomization: unitary inverse = conjugate transpose; matrix real-entry dot identity; finite product concatenated dot identity; finite power expansion; finite quadratic sum-of-squares; uniformly absolutely convergent exponential series with f⊗f integrable; passage to nonnegative limit. No native proof attempted in this worker; no timeout or native result fabricated.

**Leaf T06, physical transfer composition:** simultaneous gauge action preserves a by unitary trace; M gauge-invariant by plaquette conjugation. Haar averaging P is self-adjoint idempotent, hence orthogonal projection; A and M commute with P. T=M A P M is the integral operator with K as above and is PSD since ⟨f,Tf⟩=⟨PMf,A PMf⟩≥0. T annihilates the orthogonal complement of physical gauge-invariant states. It is self-adjoint compact since K is continuous on compact X² and hence HS. Requires exact raw temporal edge reindexing in root, not assumed in native state. Product temporal Haar integration yields finite cylinder weights ∏_t K(U_t,U_{t+1}); spatial W factors occur exactly twice, so no double-counting. Z=Tr(T^n) n even≥4, using HS kernel composition/Fubini. Multiplication insertions for slice-only cylinders follow the same factorization; arbitrary internal temporal-link insertion requires its explicit integrated insertion kernel. Finite link-reflection positivity can use a split Tr(B* T B T)=||T^(1/2) B T^(1/2)||_HS²≥0 with appropriate orientation and actual half-cylinder insertion B; site-reflection split conditioned on both boundary slices yields integral of absolute square. These are analytic proof plans pending precise native reflection/support maps, not full C03 closure.

**Leaf T12, explicit finite-regulator spectral gap obstruction:** since each defect∈[0,2], K∈[m,1], m=exp(−2β(E+P_s)). Compact self-adjoint PSD T has top eigenvalue λ0>0. A real top maximizer h may be taken nonnegative because replacing by |h| does not lower the Rayleigh quotient. Kernel lower bound implies continuous h=Th/λ0>0 everywhere. Ground-state transform Q(U,dV)=K(U,V) h(V)dV/(λ0 h(U)), with π proportional h²dU. Since λ0 h(U)=∫K(U,V)h(V)dV≤∫h, Q≥mν for ν=h dV/∫h. For m<1 write Q=mν+(1−m)R, R Markov, so oscillation(Qf)≤(1−m)osc(f) for bounded real f. Every nonzero-eigenvalue eigenfunction of T is continuous (continuous kernel); division by h gives bounded Q eigenfunction. Hence every nonconstant eigenfunction has λ/λ0≤1−m, and the constant Q eigenspace is simple. β=0 gives constant rank-one K and no nontrivial nonzero eigenvalue. Thus fixed positive β fixed box normalized transfer gap in physical time step a has lower bound −a⁻¹ log(1−m)>0. **Precise obstruction:** at fixed a,β>0 this very bound tends to zero as E+P_s→∞. Even at fixed volume its dependence on β and a is not a physical-limit proof. Recursion should stop repeating this global density-ratio route and replace it with a local/collective transfer-form estimate that does not multiply global volume penalties.

## Candidate DAG (acyclic, statuses distinguish analytic work from native acceptance)
```
T01 []          accepted_native: exact finiteSU2C01_verified
T02 [T01]       open_native: C02 actual plaquette action + product Haar gauge invariance
T03 [T01]       open_native: finite temporal/spatial coordinate decomposition; torus periodic reindexing
T04 [T01]       derived_analytic: matrix-real-vector dot and power-series positive quadratic kernel above
T05 [T02,T04]   open_native: gauge P orthogonal, A/M commute P, bounded kernel
T06 [T03,T05]   derived_analytic: exact K, T=MAPM; positive compact T
T07 [T06]       open_native: full finite torus trace identity; cylinder insertion maps including internal time links
T08 [T03,T07]   open_native: exact link reflection geometry, split Hilbert-Schmidt nonnegative form
T09 [T03,T07]   open_native: site reflection boundary-integral square; time support/complex conjugation
T10 [T08,T09]   blocked: actual finite SU2 C03
T11 [T06,T07]   derived_analytic: continuous positive top eigenfunction and stationary ground-state transform
T12 [T11]       derived_analytic: Doeblin oscillation finite regulator gap, obstruction to uniformity
T13 [T10,T11]   blocked: C04 exact finite transfer reconstruction, physical state, time step and null sectors
T14 [T07,T11]   open_native: n→∞ trace state converges at fixed spatial box; trace tail via HS spectral sum
T15 [T13,T14]   open_physical: compatible all-time stationary family and infinite spatial volume limit/selection
T16 [T13,T15]   open_physical: tune β(a) at fixed physical scale, not assumed log growth
T17 [T13,T15,T16] open_physical: uniform full gauge-invariant normalized transfer Rayleigh inequality
T18 [T17]       blocked: strict λ/λ0≤e^(-m_*a), uniform gap, including charged/winding/hidden sectors
T19 [T15,T16]   open_physical: joint tightness, local renormalized tests/counterterms; actual observable nontriviality
T20 [T19]       open_physical: moment bounds/order growth, Euclidean restoration, reflection-compatible approximants
T21 [T20,T10]   blocked: reflection-positive continuum Schwinger functional, no lost contact terms
T22 [T18,T21]   blocked: uniform spectral decay on dense physical continuum states via OS reconstruction
T23 [T19,T21,T22] blocked: nontrivial SU2 4D local continuum existence and mass gap
T24 [T23]       open_physical: compact simple gauge-group generality beyond SU2 (must not conflate finite SU2 with full Clay target)
```
First unresolved leaves T02/T03/T04 proof atoms are executable future native work; T02 belongs to separate existing C02 worker. T17 is the first genuinely new uniform physical barrier of this branch: with h positive Perron function and λ0 actual T top eigenvalue, seek for every physical f orthogonal h
```
⟨f, (I−T/λ0) f⟩ ≥ (1−e^(−m_* a)) ||f||², with m_*>0 independent of a,volume on selected actual family.
```
It is not permission to assume a uniform gap. For further recursive breakdown choose a single actual family, exact physical projection and transfer form, a local variance/Dirichlet identity for the ground-state Markov kernel, then check aggregate variance and hidden-sector budget independently. v78 source-fiber results can feed candidate local terms ONLY when actual stationary law from T15 matches their law and uniform J budget; two-link estimates with exponential β costs do not close T17. No arbitrary template/heat-bath sampler may be substituted for physical time. Independent competing route from continuum correlation decay is only sufficient if its common observable class detects all physical low modes and matching survives the limit. No training, agent-creation, deployment, GPU or native check done in this worker.
