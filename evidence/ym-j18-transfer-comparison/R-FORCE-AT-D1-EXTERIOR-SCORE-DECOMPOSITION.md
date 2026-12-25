# Model-routed R-FORCE-AT-D1: exterior score decomposition of actual collective covariance

Author: Uncle Ted.

**Provenance:** saved immutable checkpoint SHA 835165a7088de4a6236f6bb8d33e7ccd11458e2a3d8f59a9ea30bdeeb4f89d81, model-selected next compatible rank 2, action 116 (D8 conditional force class), score 7.970780884679449; prior action 101 excluded. Exact directive trace: Axiom commit 5c8e8b8393d4c4de116a378a6dd6a97396cd3eca, `evidence/neo-wilson-backward-20-million-v1/red_doubled_directives.json`. This is human-frozen action registry and learned proxy routing, not free-form autonomous proof generation. Worker-authored independent analytic result. Inherited actual path amplification and support-limited force estimate: e1e463f, evidence/ym-thin-path-score-variance/CONDITIONAL-ROW-OSCILLATION-FORCE.md.

**Status:** exact new volume-uniform bound for *within-selected-fiber* fluctuations of collective force and exact reduction to residual exterior mean-force covariance. Does not prove residual uniform covariance, full force-class AT or actual mass gap. No new native Lean compilation.

## 1. Geometry: globally noninteracting selected path interiors, selected-only lift

Use actual pure SU(2) finite Wilson Gibbs, normalized product Haar, periodic nondegenerate G.7 independent straight retained path geometry of common length L. For source time-zero spatial coarse paths, choose all fine edges except a fixed number r0=O(1) at each path's combined endpoints (e.g. first and last two, L sufficiently large). Independent straight mesh paths run along coarse coordinate axes; different paths are separated by ≥L transversely, except near shared coarse vertices; plaquettes touching different directions near a common vertex only involve endpoint-adjacent links. After trimming fixed endpoint neighborhoods, no fine plaquette contains two selected links of any paths. Collinear consecutive edges of same straight side cannot both belong to an elementary nondegenerate plaquette. Require this exact geometry; handle nonstandard/path-overlap cases separately. Same statement holds if additionally other retained coordinates on disjoint future slices are included in exterior; source selected links at time zero.

For each path c, m_c=L−r_c selected links, r_c≤r0 (take L≥2r0). Condition on all nonselected fine variables ξ. Given ξ, actual raw selected links are independent vMF factors (Wilson plaquette linear in each quaternion; no shared plaquette), with endpoint product V_c of selected links multiplied by fixed path segments. Other retained variables depending only exterior stay fixed. Conditional V_c|ξ has exact positive Haar density q_c; joint source V|ξ product ∏_c q_c(V_c|ξ). Conditional selected fibers given (ξ,V) factor **across paths**, not within a path once its endpoint pinned. This product is actual raw conditional law, not an assumed weak-dependence approximation.

For source direction X_c unit tangent at V_c, standard path prefixes P_j=U_1...U_j. Let w_j=1/m_c for selected j, 0 otherwise, c_j=Σ_{h≤j}w_h (c_0=0,c_L=1). Change P_j(t)=exp(c_j t X_c)P_j. Then U_j(t)=P_{j−1}^{−1}exp(w_j t X_c)P_j; unselected U_j untouched exactly. On raw selected variables this is triangular Haar-preserving left multiplication determined by earlier original path links, and transforms V_c to exp(tX_c)V_c. Thus it transfers pinned product Haar fiber measures for fixed exterior and acts on q_c conditioning only. All paths simultaneously, exterior remains fixed. Define F_X^{sel}=D_X S along this selected-only lift (S Wilson action includes β), for arbitrary collective X=(X_c).

## 2. Actual conditional per-path near-Haar and derivatives

From inherited note e1e463f actual conditional product path amplification, with L−O(1) selected independent links and one reserved smoothing link, each q_c conditional on any genuine exterior satisfies α≤q_c≤u relative normalized Haar, with uniform log oscillation δ=log(u/α). Under β=O(log L) and L→∞, δ is stretched-exponentially small (see actual inherited local density argument; constants from bounded incidence). Fixed unselected path endpoint multipliers preserve Haar and the oscillator bounds. This uses the conditional raw selected law **before** pinning V_c; after pin we use smooth integrated endpoint density derivatives.

For unit X_c and f_c(t)=log q_c(exp(tX_c)V_c|ξ), source differentiation at fixed exterior yields
f_c'=−E[F_c|ξ,V_c],
f_c''=−E[S_c''|ξ,V_c]+Var(F_c|ξ,V_c).
Because each selected link in ≤6 plaquettes and path derivative weight 1/m_c, normalized plaquette derivative magnitude for unit group generator ≤w_j^p at order p=1,2,3 (trace of product unit quaternions; only one selected link per plaquette). Hence
|S_c'|≤6β, |S_c''|≤R_c=6β/m_c, |S_c'''|≤6β/m_c².
Thus f_c''≥−R_c. For any point, Taylor lower semiconvex bound at t=f_c'/R_c gives |f_c'|≤G_c=sqrt(2R_c δ)=sqrt(12βδ/m_c). For β=0 the score trivially zero.

Third derivative identity from differentiating log integral:
f_c'''=−E S''' +3 Cov(S',S'')−E[(S'−E S')³].
Using above gives |f_c'''|≤J_c=6β/m_c²+216β²/m_c+1728β³. Indeed |Cov(S',S'')|≤2||S'||∞||S''||∞ and central third moment magnitude ≤(2||S'||∞)^3. If f_c''(0)=A>0, f_c'(t)−f_c'(0)≥At−J_c t²/2; take t=A/J_c (J_c>0) and both slopes bounded by G_c to get A≤2 sqrt(J_c G_c). Nonpositive f_c'' satisfies it too. Therefore
**Var(F_c|ξ,V_c) ≤ R_c + 2 sqrt(J_c G_c) =: k_in,c.**
Scale for nonunit X_c by ||X_c||². With m_c≥L−r0, β≥1, k_in :=max_c k_in,c = O(β/L+β^{7/4}(δ/L)^{1/4}), tending zero under the stated amplification regime. Crucially only *one path* considered at a time, no third derivative support-size factor M.

## 3. Exact collective variance decomposition and removal of volume factor inside fibers

Let pinned conditional fine Gibbs μ_V. Given (ξ,V), force contributions F_c depend on disjoint selected path fibers and exterior; product conditional law implies conditional independence across c. Hence for collective X with ||X||²=Σ_c||X_c||²,
E_{ξ|V} Var(F_X^{sel}|ξ,V) = Σ_c E Var(F_{X_c}|ξ,V_c) ≤ k_in ||X||²,
uniform V and number of paths. This is the actual volume-independent collective variance bound for the conditionally centered fluctuation part, not a full covariance estimate.

Define residual r_c(ξ,V_c)=−∇_{V_c} log q_c(V_c|ξ), vector in source tangent; r_X=Σ_c⟨X_c,r_c⟩=E[F_X^{sel}|ξ,V]. Each component vector norm ≤G_c (uniform all directions) but posterior exterior ξ|V may correlate them. Law of total variance:
**Var_{μ_V}(F_X^{sel}) ≤ k_in ||X||² + Var_{ξ|V}(r_X).**
This isolates the sole remaining collective covariance obstruction in the *exterior conditional mean force*, an explicit score of independently amplified path endpoint density given exterior. No bound on it asserted by the product conditional fibers. For M support, trivial variance ≤M G_max² ||X||²; not volume-free. Actual force-class AT denominator sum of conditional single-link variances not compared here; direct spectral route sufficient if total operator covariance controlled instead.

## 4. Standard spread score differs by small exact fiber derivative

Original spread prefix coefficients j/L. Difference d_j=c_j−j/L vanishes at j=0,L and |d_j|≤r0/(L−r0)≤2r0/L. In full pinned-product prefix Haar coordinates P_j, j<L independent base Haar at fixed retained endpoints. Difference of score lifts is D_Y S with fixed-in-prefix tangent Y_{c,j}=d_j X_c (linearity of first derivative at t=0). This is a genuine fiber tangent vector field; divergence-free with respect to product Haar, since each prefix coordinate left multiplication by fixed Lie generator, different coordinates independent. Therefore Haar integration by parts at fixed V gives
E D_Y S=0, Var(D_Y S)=E D_Y² S.
For fine link U_j=P_{j−1}^{−1}P_j under simultaneous prefix variation, up to two prefix generators enter, and each generator appears in up to two fine links, each in ≤6 plaquettes. At most 8 generator occurrences per plaquette; second derivative magnitude bound by square of sum, ≤8 sum squares. Hence |D_Y² S|≤96β Σ_{c,j}||Y_{c,j}||² (coarse safe constant). This gives
Var(D_Y S)≤384 r0² β/L ||X||².
By centered L² triangle,
sqrt Var(F_X^{spread}) ≤ sqrt(k_in||X||²+Var_{ξ|V}(r_X)) + sqrt(384 r0² β/L)||X||.
Thus controlling residual exterior score uniformly would suffice for the actual original spread score operator. Difference remains mean zero with additional future target pins if these depend only on exterior (fiber derivative preserves all those pins); observed score projection identical for both lifts.

## 5. Observed physical conditional channel sees only residual exterior means

For source B=V and future retained or other future observable target A measurable in source exterior ξ (selected source links time-zero only; A at nonzero time), actual conditional score ∇_B log p(A|B) =−E[F^{sel}|A,B]+E[F^{sel}|B] by same source twist (actual joint stationary law, source/target matching). By tower, E[F^{sel}|A,B]=E[r(ξ,B)|A,B]. Therefore
**Cov_A(E[F^{sel}|A,B] | B) ≤ Cov_{ξ|B}(r),**
and same for spread lift by fiber integration by parts. Within-path fluctuations are absent entirely from observed-channel covariance numerator, though matter in source curvature. This is sharper than bounding observed score by all fine-force variance; pairs exactly with FORWARD-BACKWARD-PINNED-SCORE-MEETING.md's relative/resolvent weighted criterion. Actual conditional future law smooth and source pin twist leaves future variables intact; no compression-semigroup assertion.

### Exact averaged fixed-direction bound, and why it is insufficient

Unconditional joint law of (ξ,V) has V|ξ=∏q_c. For X fixed left-invariant tangent coefficients (not varying with V), ∫ D_X log q_c q_c dHaar=∫ D_X q_c dHaar=0. Thus r_{X_c} centered given exterior before V pin and conditionally independent across c, so
E_{ξ,V} r_X² = Σ_c E r_{X_c}² ≤ G_max²||X||².
In particular E_V Var_{ξ|V}(r_X)≤G_max²||X||², volume-independent and exponentially small. But physical integrated gradient form uses X=∇g(V), varying with V; cross terms no longer vanish and gradients may concentrate on rare V where posterior exterior scores align. A fixed-direction average is not the required uniform conditional operator or physical-gradient weighted form.

Logical obstruction persists even after product conditional endpoint independence: latent σ=±1 with q_i(v|σ)=1+εσ φ(v), φ bounded smooth centered, can have all individual endpoint oscillations tiny and conditional independence, but at V with all φ(V_i)=0 and derivatives aligned, residual vector scores have common σ and covariance eigenvalue proportional to ε² N. This is a counterexample to inference from conditional product structure and coordinate bounds alone, **not** actual Wilson exterior correlation. True Wilson locality/physical gauge structure may suppress it, but must be proved.

## 6. Exact remaining D1 leaf and possible weaker targets

All within-path fine fluctuations now have actual volume-independent covariance O(β/L+β^{7/4}(δ/L)^{1/4}) by conditional endpoint amplification and selected block independence. Remaining red object is
K_ext(V)=Cov_{ξ|V}[(−∇_{V_c}log q_c(V_c|ξ))_c].
Seek uniform operator bound or actual integrated physical-gradient / resolvent form on this residual only. Each score depends on bounded-incidence exterior staples along its path, extended length L; conditional exterior law after integrating selected links is actual Wilson local factors times exact selected-link normalizers and weak endpoint q_c factors. No proven spatial covariance decay/influence for that exterior law at weak coupling. Tiny q_c modulation alone does not imply uniform collective covariance. Can seek residual-specific forced low-mode overlap or actual conditional martingale estimate; no generic AT claimed.

If K_ext small, §4 gives spread force K small for source curvature and §5 directly gives observed future conditional score small. If only relative weighted observed form bounded, backward resolvent route may suffice for retained gap, but actual hidden complement, physical full-field recovery/all-time decay and continuum reconstruction remain separate. This note does not close R-FORCE-AT-D1 red target; it makes the unresolved object explicit and eliminates within-path fluctuations as an independent volume-growing problem.

Sources: e1e463f inherited conditional path amplification/force note, prior actual straight-path minorization and relative-density notes, FORWARD-BACKWARD-PINNED-SCORE-MEETING.md. Author: Uncle Ted.
