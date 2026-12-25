# Low-energy observability: weaker backward gap target

Author: Uncle Ted.

This is an analytic spectral reduction, not a proof of the physical Yang–Mills gap, not a native Lean certificate, and not a claim that the actual Wilson observability premise holds. It refines the earlier [all-vector hidden recovery criterion](BACKWARD-FORWARD-HIDDEN-RECOVERY.md) by asking only about low-energy spectral subspaces. The full continuum endpoint is in the [52-gate map](../ym-continuum-atomic-map/README.md).

## 1. One-step gap plus low-energy detection

Let H≥0 be the actual physical self-adjoint generator at a fixed cutoff/volume (or a fully reconstructed limiting theory), Ω its chosen normalized invariant vacuum, S=e^(−τH) for actual physical τ>0. Work on Ω⊥. Let Π be the orthogonal projection onto the centered retained observation space, assumed to be an exact closed physical subspace. Suppose genuine retained covariance/step-energy estimate

    ⟨h,Sh⟩≤(1−A)||h||²,  h∈Ran Π, 0<A<1.

This is the retained compression gap, not the full gap. For a proposed physical threshold m₀>0 define E the spectral projection 1_[0,m₀](H) restricted to Ω⊥, including any extra zero states. For f∈Ran E of norm one, set h=Πf and p=||h||². Because Π is orthogonal, ⟨f,h⟩=p. Since Ef=f, Cauchy–Schwarz gives ||Eh||²≥p². The spectral theorem yields

    e^(−τm₀) p² ≤ e^(−τm₀)||Eh||² ≤ ⟨h,Sh⟩ ≤ (1−A)p.

If p=0 no contradiction follows; otherwise divide by p:

    ||Πf||² ≤ (1−A)e^(τm₀).

Thus if an **independent low-energy observability estimate** gives ||Πf||²≥ρ>0 uniformly on normalized f∈Ran E, and

    ρ > (1−A)e^(τm₀),

then Ran E={0}. One can certify any m₀<τ⁻¹ log(ρ/(1−A)) when ρ>1−A. This excludes extra zero-energy states as well as positive states up to m₀. No estimate on Qf for high-energy f is required.

A strong all-vector estimate ||Qf||²≤C⟨f,(I−S)f⟩ would imply low-energy detection ρ≥1−C(1−e^(−τm₀)); this illustrates why observability is a potentially weaker requirement. Conversely a proof of low-energy detection need not bound the high-energy vectors. The premise must follow from genuine physical observable coverage, not from assuming E=0. For instance a uniform low-energy approximation error ||Qf||²≤q< A at m₀=0 gives a strictly positive certified threshold for sufficiently small m₀ if it persists over that energy window.

## 2. All-time retained covariance needs only qualitative spectral visibility

An even weaker coverage condition suffices when the forward side gives an all-time common exponent. Assume for every centered h in a linear dense subset of Ran Π,

    ⟨h,e^(−tH)h⟩≤C_h e^(−m₁ t), t≥0, m₁>0,

where C_h is finite but may depend on h, cutoff and volume. By positivity of the scalar spectral measure, if h had positive weight in [0,s] for s<m₁, its covariance would be at least e^(−st)||1_[0,s](H)h||², contradicting the upper estimate as t→∞. Countable s↑m₁ and boundedness of spectral projections extend the exclusion to every retained h. The whole low spectral subspace is therefore orthogonal to Ran Π.

To rule out that low subspace one only needs the **qualitative spectral-detection condition**:
    
    whenever E_[0,s](H)|_{Ω⊥} is nonzero for s<m₁,
    some retained centered test h has E_[0,s](H)h≠0.

No quantitative overlap or uniform detection amplitude is needed. A stronger convenient sufficient statement is spectral cyclicity: the closed span of {F(H)h : h retained centered, F bounded Borel} is the entire physical Ω⊥. If the spectral projections of all h vanish on low windows, all such generated vectors vanish there and density rules out the spectral windows. This is weaker than equal-time slice surjectivity, but is a genuine physical coverage requirement. Mere existence of one nontrivial smeared loop does not prove it; an independent hidden physical sector can carry a low eigenvalue invisible to that loop.

At finite spatial volume, if actual positive transfer is compact/injective as in the fine Wilson construction, positive transfer eigenvalues are discrete with finite multiplicity, corresponding to finite-energy eigenvalues of H. For a candidate low eigenvalue, it suffices to show its eigenspace is not entirely orthogonal to the retained family. Different vectors in the same eigenspace need not all be observable: detection of one vector already contradicts the proposed low eigenvalue. With an arbitrary continuum spectral component, use detection of nonzero low spectral windows rather than eigenvectors.

The literal compressed operators P_n=J*S^n J must be the observed two-time correlations. They need not equal P_1^n. Iterating a retained one-step compression estimate does not establish this hypothesis.

## 3. Finite-time detection bound with exact constants

For a finite collection of centered tests h_j and a candidate low window E=1_[0,m₀](H)|_{Ω⊥}, positivity gives

    Σ_j⟨h_j,e^(−tH)h_j⟩ ≥ e^(−m₀t) Σ_j||Eh_j||².

If nonzero E would force the test set's total spectral weight at least η>0, whereas a true observed covariance estimate is

    Σ_j⟨h_j,e^(−tH)h_j⟩≤C e^(−m₁t),  m₁>m₀,

then one observation time satisfying

    t>log(C/η)/(m₁−m₀)

rules out the low window. Quantitative errors must be added to the upper bound before this comparison; an empirical fit or finite Monte Carlo noise is not an exact upper estimate. If η is cutoff/volume dependent and tends to zero, the necessary observation time can diverge. It is therefore incorrect to infer global support from small fixed-time amplitudes.

For a single normalized low f and h=Π f, the same argument gives a direct overlap cap ||Πf||²≤C e^(−(m₁−m₀)t) if the covariance upper estimate is ≤C||h||² e^(−m₁ t). This generalizes section 1 to longer true time with the actual transfer.

## 4. Weighted susceptibility as a weaker forward target

One need not prove a pointwise exponential upper bound if a linked-cluster method naturally yields summability. Let h be centered and let m>0 be common. A sufficient positive spectral condition is

    ∫₀^∞ e^(m t) ⟨h,e^(−tH)h⟩ dt <∞,

or, on the true stationary lattice-time sequence,

    Σ_{n=0}^∞ e^(m nτ) ⟨h,S^n h⟩ <∞.

The spectral integrand is nonnegative. Tonelli exchanges time and the scalar spectral measure; for E≤m the inner integral/sum diverges. Hence each such h has no weight in [0,m]. If the h's are spectrally detecting as above, the low interval is absent. Finite weighted sums on arbitrary fixed horizons do not give this conclusion without a proven tail. The convergence prefactors need not be uniform, but the exponent m and actual physical time scale must be. Thus weighted summability is a noncircular forward target if derived from Wilson connected-correlation estimates.

## 5. A complete physical observable algebra: exact sufficient coverage

At fixed finite group-link lattice and actual fine Wilson Markov slice realization, gauge-invariant matrix coefficient polynomials provide a concrete dense physical test class. The unaveraged algebra of products of matrix coefficients and their conjugates on the finite product of compact groups separates points and contains constants (e.g. use a faithful representation or all Peter–Weyl representations). Stone–Weierstrass makes it uniformly dense in continuous functions. Averaging over the compact lattice gauge group is a contraction and fixes invariant continuous functions, so the gauge-averaged polynomials are dense in continuous invariant functions. Continuous functions are dense in L² of the stationary probability; gauge averaging gives density in the physical invariant subspace. These are finite spin-network type polynomials; we do not assume traces of a single chosen loop representation alone span them for all G.

Therefore a genuinely uniform common physical all-time covariance exponent or weighted susceptibility bound for every centered such polynomial gives a **direct fine-space gap**, with no matching complement. It may be hard to prove because the class includes arbitrary products/support sizes/representations, and constants may depend on a vector. This direct route still needs the source's tuned family and continuum identification; finite lattice density by itself implies no gap.

For a blocked non-Markov OS path space, equal-time functions need not be dense. A coverage route that avoids assuming equal-time surjectivity is to use its full positive-time polynomial/cylinder algebra with the exact reflected covariance pairings. Cyclicity of that completed OS algebra is built into the physical reconstruction, provided the chosen observables truly generate the full intended physical sector. The same applies to the continuum local field construction at C24–C39 of the 52-gate map. Bounds on just isolated single-field or smeared loop two-point functions need not extend to every polynomial vacuum vector. The full physical operator algebra/time-separated word structure, or a proved spectral-generating subfamily, is the minimal required coverage. If invoking general cyclicity of local algebras in a relativistic theory, first establish the reconstruction axioms rather than assume that result for the unconstructed Wilson limit.

## 6. Does raw anchor loss defeat the weaker criterion?

For r fixed separated raw thin-loop anchors the independently derived conditional density comparison gives

    ||Π_Z f||₂ ≤ δ(a)||f||₂,   δ=(u/α)^r−1→0,

for every centered f measurable in the exterior of the selected fine edges, with finite L² at that cutoff. This estimate applies to normalized separated local observable approximants, including rescaled ones if such physical limits exist. It is not a statement about all growing-volume loop families or a proof that one such vector has low energy.

It reveals a concrete failure mode for the quantitative low-energy observability of section 1: if a normalized low-energy vector lies in this exterior-supported class, its squared retained mass ≤δ², which cannot meet a fixed positive threshold ρ as a→0. More generally if a normalized E-vector is close to an exterior vector f in L² (distance ≤e), then ||Π Evector||≤δ||f||+e. Thus a *physical low-energy approximation theorem* locating slow modes on exterior fields would also obstruct fixed raw anchors. Such a theorem is not established here.

Importantly, a small nonzero overlap does **not** disprove qualitative spectral visibility. A common exact all-time exponent would detect arbitrarily tiny positive low-mode weight. Hence the retained raw route is not logically excluded just by ultraviolet Haarization; it is inadequate only as a quantitative recovery argument absent independent visibility, and finite-time tests may require diverging horizons to see vanishing weight. For renormalized/thick observable coverage, the exact matching, gauge and conditional-law prerequisites in [the previous interface](BACKWARD-FORWARD-HIDDEN-RECOVERY.md) remain.

## 7. Handoff: two honest alternatives for the backward team

- **One-step route:** prove uniform spectral low-window visibility ρ>(1−A)e^(τm₀) for the actual enlarged observation projection. Requires noncircular physical low-energy approximation/observability estimates, not an all-energy hidden gap.
- **All-time route:** prove common positive weighted summability or exponent on a spectrally determining physical covariance class, e.g. the full gauge-invariant fine polynomial class or genuinely generating positive-time reconstructed algebra. At finite volume, visibility of each low eigenspace suffices; at continuum, visibility of every nonzero low spectral window suffices.

The remaining Wilson physical input is substantial: no common all-time exponent on that generating class, no independent low-energy observability, and no full thick reconstruction have been established by this note. The [official Clay target](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf) and [conditional source](https://arxiv.org/html/2612.30552v1) remain the standard. This result refines what the forward team must actually prove without assuming the desired mass.
