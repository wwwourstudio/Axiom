# Coverage team: ten ordered dependency groups from Wilson transfer to physical spectral detection

Author: Uncle Ted.

Ten independently assignable groups, not ten claims of solved model-specific hypotheses. Step order means no downstream group may consume an unresolved premise as a verified lemma. This is the coverage half of the two-team physical proof attempt; the separate decay team must supply actual common physical covariance decay on the eventual detecting class. Source [pinned conditional manuscript](https://arxiv.org/html/2612.30552v1), Appendix C/P and appended projected-row test, and [Clay official description](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf). No native Lean compilation of these coverage results is claimed.

## 01. Actual configurations and base metric

**Inputs:** compact group G, fixed smooth faithful representation (where invoked), finite nondegenerate spatial graph, product normalized Haar ν on G^N, product bi-invariant metric, spatial vertex gauge action. **Base checks:** compactness, action invariance, smooth trace derivative, link/plaquette incidence. **Acceptance:** explicit pure Wilson temporal-gauge kernel K and actual physical invariant sector, no substitute chain. **Status:** source/inherited finite-volume framework (P.9–P.11 and C.9–12).

## 02. Actual normalized stationary transfer

**Depends 01.** Positive smooth symmetric K, strictly positive vacuum Ω, λ₀>0, π=Ω²ν and genuine Doob P(x,dy)=K(x,y)Ω(y)/(λ₀Ω(x))ν(dy). Fine physical generator H=−a⁻¹log P; normalized P=e^(−aH), vacuum 1. Gauge invariance/physical Markov and stationary identities exactly identified, injective compact operator on finite volume. **Status:** inherited P.13/P.15/P.23, conditional on actual kernel representation and source representation assumptions. Full continuum not inferred.

## 03. Local score derivative and physical smoothness

**Depends 01–02.** On ordinary spatial graph each link contributes at most four spatial plaquettes and one kinetic term; product metric C=3 max normalized trace gradient bounds each ||∇_e log K||≤Cβ. Gauge-averaged positive kernel keeps this estimate. Positive Perron equation gives ||∇_e log Ω||≤Cβ and actual Doob score ≤2Cβ. Therefore global squared product score ≤4C²β²N. **Status:** derived analytic; [full proof](FORWARD-CONSTRUCTIVE-MODE-COVERAGE.md). No assumption of spectral gap.

## 04. True low-energy norm and gradient

**Depends 02–03.** For normalized centered f in 1_[0,m₀](H), write u=e^(aH)f, f=Pu, norm u≤e^(am₀). Actual stationary Jensen yields ∫||∇f||²dπ≤B_low=4C²β²N e^(2am₀). This holds simultaneously on the whole low subspace, not just one eigenstate. **Status:** analytically derived at fixed cutoff/volume; bound grows with N.

## 05. Constructive finite approximation in invariant coordinates

**Depends 01–04.** Product-group Casimir cutoff Q_R at eigenvalue R has finite matrix-coefficient basis and commutes with gauge action (product isometries). Ω pairwise ratio≤e^M, M=2β(n_s+N), so π density ratio≤e^(2M). Haar cutoff error converted to stationary norm is ≤e^(2M) B_low/R. Alternative shape-regular product cell mesh with actual log density oscillation ≤O(βNδ) gives error ≤C_Gδ²e^(CβNδ)B_low, then gauge-average indicators contractively. **Status:** analytic; both sizes potentially huge. The source's Appendix projected-row tests (2607–2616) already construct a stronger finite row family for detecting the lowest eigenmode via temporal polynomial relative error; cite it as inherited, not novelty.

## 06. Actual low spectral-projector overlap

**Depends 04–05.** Center approximants in π, preserving gauge invariance and decreasing approximation error. The actual π projection Π_R onto U_R∩1⊥ obeys ||Π_Rf||²≥1−e^(2M)B_low/R for all unit low f. Thus choose explicit R for prescribed error; low states cannot evade every basis witness in that finite subspace. **Status:** derived finite cutoff, no small dimension or volume-uniform complexity claim. This provides exact test family to the decay team, including winding/charged sectors if retained.

## 07. Symmetry-sector and support audit

**Depends 01–02.** For periodic compact group with nontrivial center, noncontractible seam twist commutes with Wilson kernel, transfer and π. Gauge-invariant polynomials supported in contractible regions are seam invariant (move seam outside region by center vertex gauge transform); winding loop in nontrivial central character is charged and nonzero. Charged sector orthogonal to all such local tests, contains actual finite-energy transfer eigenvectors, not known low. **Status:** actual analytic obstruction; [proof](FORWARD-CONSTRUCTIVE-MODE-COVERAGE.md). Must include winding-sensitive coverage or prove independent lower charged-sector spectrum. No analogous assertion for centerless G without analysis.

## 08. First OPEN physical leaf: smaller low-mode detecting support / degree

**Depends 03–07.** Find a genuinely spectral-detecting family with support/degree substantially smaller than full finite volume, or prove separate uniform exclusion of modes missed by a proposed family. Two exact diagnostics delimit this work.

**A. Actual weighted-support test.** Let w=Ω², unit centered invariant low f, F=w f, λ_G>0 first nonzero Casimir on the fixed compact group. Suppose f is orthogonal in π to all gauge-averaged coefficient polynomials supported on any subset B of at most k links. Since gauge averaging preserves support and π symmetry, this implies orthogonality to every coefficient polynomial on B, and hence E_ν[F|X_B]=0. (Conversely these conditional expectations imply that orthogonality.) Product Haar Fourier expansion then has only assignments with at least k+1 nontrivial factors, giving

    ∫||∇F||²dν ≥ (k+1)λ_G ||F||²_ν.

On the other hand ||F||²_ν≥w_min; by product rule, Minkowski and the true gradient bounds,

    ||∇F||_ν
      ≤ sqrt(w_max)[sqrt(B_low)+2Cβ sqrt(N)].

Therefore any such invisible low vector forces

    (k+1)λ_G ≤ (w_max/w_min)·4C²β²N·(e^(am₀)+1)²
               ≤ e^(2M)·4C²β²N·(e^(am₀)+1)².

This is an exact finite-volume necessary condition. It is generally vacuous as a guarantee of **small k**, since the RHS can exceed N by a huge factor. Replacing F with Ω f removes the global density ratio, but the corresponding test functions are φ_B/Ω, globally vacuum-weighted and not local physical polynomials; even that bound is of order β²N. Neither trick produces uniform bounded physical support. Center obstruction in 07 further shows that contractible support cannot see every symmetry sector.

**B. Independent team angular cutoff test, SU(2).** The local kinetic convolution has normalized character multipliers θ_k=I_k(β)/I₁(β), with θ₁=1 and θ₂ largest nontrivial. For a retained product assignment with ∏θ_{k_e}≥r, nontrivial support count s≤log(1/r)/(−log θ₂). The team derives 1−θ₂≥c/β for β≥1 by the Bessel integral/positive-density estimate, hence s≤(β/c)log(1/r) (using −log θ₂≥1−θ₂). The currently justified error cutoff has log(1/r) at least order N (plus target error and vacuum tail terms), so this support cap is of order βN, also not nonvacuous at weak coupling. The proof and exact assumptions are being preserved separately by that team; no low physical spectral conclusion is inferred. The promising next directions are relative excitations above actual vacuum angular support, true conditional thick-mode detection and independent charged-sector coercivity, not more arbitrary polynomial degree.

**Status:** independent model-specific quantitative/qualitative reduced-class observability remains OPEN. Derived diagnostics above fail to close it. Complete growing finite family of step 06 is still a valid alternative.

## 09. Weakest precise meeting interface to decay team

**Depends 06 (complete finite family) or 08 (genuine reduced family).** For exact centered Π on actual physical Hilbert, retained one-step bound A with actual physical timing τ and low eigenvector f yields ||Π f||²≤(1−A)e^(τm₀). A genuine uniform lower overlap ρ exceeding this excludes low states. Alternatively if the decay team gives, on a spectrally determining retained class, common positive all-time covariance exponent or weighted susceptibility summability, qualitative overlap in each nonzero low spectral window suffices; no uniform amplitude requirement. At finite volume even one detectable vector in each low eigenspace suffices. Exact [backward proof](BACKWARD-LOW-ENERGY-OBSERVABILITY.md). **Status:** abstract analytic implications derived; actual common covariance decay and reduced visibility remain OPEN. The immediate guaranteed observation family is finite product invariant coefficient polynomials as in 06 (allow degree/support size depend a,V), with positive-time full algebra if blocked OS space is not Markov. Genuine correlations use P^n or exact physical e^(−tH), not powers of single-slice compression.

## 10. Exact continuum relation and recovery

**Depends 09 plus source physical continuum construction.** A chosen thick or augmented observable family must have gauge-invariant reflected/support-preserving pushforward and same stationary states, true physical time and exact OS isometric matching. For continuum need independently renormalized local composites, full Schwinger extension/contact terms, generation of physical cyclic space, nonzero local witnesses, matching to actual fine and limit form/semigroup, and cutoff/volume-uniform common spectral threshold. Positive resolution raw or smeared observations do not automatically supply unflowed local construction. **Status:** OPEN; see [52-gate map](../ym-continuum-atomic-map/README.md). Do not infer continuum from finite coverage.

## Real work allocation

Coverage lead: steps 01–07 are available at their stated analytic/inherited scope; attack 08 first with actual conditional physical mode coverage, share exact test-space class from 06 with the decay team rather than wait. Parallel coverage agent attacks angular cutoff/relative vacuum support, genuine center-sector handling, and thick-mode coordinates. Decay team can work independently on the full finite invariant polynomial family from 06 and on candidate reduced classes, with each result stating which class is covered. The two teams can meet at 09 only when the observable space, physical transfer, stationary measure, metric, support and exact time agree. No claim of ten independent live agents or any mass-gap completion.
