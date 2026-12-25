# JEPA v25: actual source-specific nonzero outside-cube atom under two Dirichlet neighborhoods

Author: Uncle Ted.

Provenance: exact saved learned [v25 problem-only directive b8e246f0](https://github.com/wwwourstudio/Axiom/blob/b8e246f05481d09519979383ccf8115307e09b17/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v25/teacher-neutral-outside-cube-problem-decision.json). Independent worker chose actual finite-cube boundary-root gauge quotient, two explicit Dirichlet data (identity and small constant Abelian curvature in the preferred source plane), quantitative relative-Hessian and actual conditional Gibbs concentration. Analytic proof, no training or native Lean.

**Result (source-specific atom obstruction, not a decay upper):** for each fixed nonwrapping raw cube containing the actual neutral source and canonical update stencil, sufficiently large β depending explicitly on its fine size R, the actual outside-cube conditional mean has strict positive variance for all fixed bounded 0<|h|≤r. Construct actual boundary neighborhoods with quantitatively separated conditional neutral-source expectation, using unique conditional ground configurations modulo interior gauge and genuine raw law, with an explicit supertiny lower bound. Therefore even the exact source's outside atom cannot be set to zero at each finite cube by any inside-only refresh/spectral palindrome. This lower bound deteriorates enormously as R or β grows and is compatible with the desired physical upper bound; it is not a physical nondecay theorem, a q>3 upper, or Yang–Mills mass gap.

## 1. Actual source, cube and DLR

Use actual unpinned stationary weak-coupling SU(2) Wilson raw μ_β on finite even dyadic spatial periods≥4 followed by original Euclidean-time stationary limit. Write a_lat for actual fine spacing and L for matching fine/coarse scale, so R here is an integer fine cube side length, physical side a_lat R, dimensionless R/L. Restrict finite periodic axes to a nonwrapping lifted [0,R]^4 cube, e.g. periods>2R+4. R sufficiently large fixed to contain source i, all its raw staple halo and canonical e,i,f,g,f0 updates strictly inside. Original time can be infinite. Source i in direction μ, preferred transverse unit signed step ν. Any orientation handled by local relabeling/reflection; no saturated or wrapping cube conclusion. Genuine pure free source ensures the local M_i is the actual raw one-link conditional paired mgf, same lift as in prior audited notes. F_i=M_i−EμM_i, real 0<|h|≤r (h=0 zero).

Use v24 whole-cube geometry 0e386e1a/audit 673d845: Ω all positive raw links incident to strictly interior vertices, pure boundary raw links and all external links outside Ω. Every plaquette containing Ω stays inside cube. Let `S_c=Σ_{p incident Ω} d_p` with β times it the true conditional action; d_p=1−ReTr U_p/2. Finite DLR at actual exterior gives normalized exp(−β S_c) product Haar, depends only on finitely many pure boundary links c relevant to incident plaquettes. Let B_∂ be **all** pure boundary edges in cube, count M_∂≤C R³ (overinclusion harmless); full exterior may include more, but conditional kernel inside Ω depends only on this boundary set. M_i as a raw function has all its relevant links in Ω by the stated halo and therefore does not change if only boundary links change while raw interior held fixed. Its true one-link conditional integration is compact local, not an exterior source definition.

Define ψ(c)=E_{μ}[M_i−1|outside Ω]. Then J_out(R)=Var_μ ψ. The true r₅ exterior projection has same centered ψ by tower; any sequence of actual inside-Ω projections, including localized palindrome, preserves it. No use of this unknown conditional expectation as correction.

## 2. Finite gauge quotient and quantitative identity Hessian

Use boundary-root tree D as audited v24: root b=(0,1,1,1), one edge to (1,1,1,1), then tree spanning all strict interior vertices, root paths length≤1+4(R−2). Gauge transformations at interior vertices identity on boundary send tree links to 1. For fixed raw tree values, all non-tree links z_e are transformed by left/right unit quaternion multiplication; retaining original tree coordinates gives triangular product-Haar isometry (no determinant density). Actual conditional action gauge invariant, so conditional law in z is normalized exp(−β S_c(z)) Haar on m non-tree variables, independent Haar tree variables; any gauge-invariant source descends to this quotient. Here number n of incident raw links and m satisfy ≤C R⁴.

At identity boundary c₀, flat z=1 is a zero-action ground. Use real Lie coordinates X_e∈ℝ³ near identity, z_e=exp X_e for non-tree links, X=0 on tree and on pure boundary. Normalize su2 norm so Re exp X=cos|X|. At flat the Hessian of S_c₀ in X is exactly quadratic form Σ_{p incident Ω} |dX_p|², where dX_p is the oriented linear sum of raw X along its plaquette. Indeed d_p=|dX_p|²/2+O(|X|³) and trace linear term zero. For each non-tree e, root loop with tree and exterior boundary paths as in audited v24 has length O(R), elementary square fill ≤C R² with multiplicities. At linear order all tree and boundary X vanish, hence its oriented sum is X_e=Σ_{p in fill} ± dX_p (elementary cochain telescoping). Boundary-only plaquettes have dX_p=0. Cauchy allowing repeated squares gives
```
|X_e|² ≤ C R⁴ Σ_{p incident Ω}|dX_p|²,
Σ_e |X_e|² ≤ C m R⁴ Σ_{p incident Ω}|dX_p|².
```
Thus the actual gauge-fixed identity Hessian has lower bound λ_R I, λ_R=c R^-8, using m≤C R⁴. This is local Dirichlet geometric linear coercivity modulo finite tree gauge, not an infinite-volume Wilson Hessian or mass gap.

Uniform Hessian perturbation estimate: each plaquette is a product of at most four unit exponentials (or fixed boundary matrices); the first three derivatives of its normalized real trace in a fixed small coordinate ball are bounded by a universal power-independent constant in its finitely many (at most four) variables. Each term's Hessian operator difference from flat bounded by C times sum deviation of its local factors in such coordinates. Summing ≤C R⁴ actual terms gives the conservative global bound
```
||Hess S_c(X)−Hess S_c₀(0)||_op ≤ C R⁴ (||X||₂ + max_boundary chord(c,1)).
```
Use e.g. exponential/log chart near identity with uniform comparability of coordinate norm and chord. Consequently choose fixed δ_R=c₁ R^-12 such that for ||X||₂≤δ_R and boundary chord≤δ_R (or a smaller fixed constant multiple), Hess S_c(X)≥(λ_R/2) I. The constants universal and may be decreased; only small convex coordinate ball claimed, not arbitrary pinned configurations.

## 3. Actual constant-curvature Dirichlet data and unique quotient ground

Fix unit imaginary quaternion T. Choose sign orientation of coordinate labels so preferred source side is +ν. On the lifted cube define commuting unit background on every positive raw edge
```
U_μ(z)=exp(θ z_ν T),    U_λ(z)=1 for λ≠μ,
θ=c₂ R^-18>0 ,
```
where z_ν is ν-coordinate in [0,R]. Use corresponding pure boundary values c_θ from this background. All μν plaquettes carry exp(±θT) (sign by orientation), every other orientation identity. On either sign of preferred side the cosine is same. Candidate conditional action S*≤C R⁴ θ². Each Ω link variable has both incident plaquettes in every transverse direction within cube, including edges reaching boundary from interior. For the commuting constant field, varying a link by exp(tZ) gives first derivative of normalized trace proportional to the signed sin of its oriented plaquette angle times the component of Z along T (orthogonal imaginary components give zero). In each incident pair the oriented circulation signs are opposite, and constant plaquette angles cancel contributions; identity plaquettes contribute zero. Equivalently exact discrete divergence of constant sin(θ) plaquette field is zero. This holds for arbitrary Lie algebra variation, because other commuting factors preserve T by conjugation. Hence the background is an exact stationary point for all Ω coordinates under fixed c_θ. Interior gauge transform to tree-fixed coordinates gives a stationary point there too. No appeal to limiting Yang–Mills equations or assume an Abelian global minimizer.

We now show it is the unique **global** gauge-fixed ground for this small θ, not just a local stationary field. The boundary-root references z_e^*(c) of v24 obey ||z_e−z_e^*||²≤C R² Σ_(fill e) d_p, with ≤C R² plaquettes counted with multiplicity, including boundary-only. Since every pure boundary edge of c_θ has chord≤Rθ to identity, exterior boundary root paths length O(R) give ||z_e^*(c_θ)−1||≤C R²θ. All boundary-only plaquette defects carry θ or zero and total ≤C R⁴θ². For any z whose conditional action ≤S*+ε, the full sum of cube plaquette defects (including boundary-only) is ≤C R⁴θ²+ε. Allowing filling multiplicity ≤C R² gives for each e
```
||z_e−z_e^*||² ≤ C R⁴(C R⁴θ²+ε).
```
Using m≤C R⁴ and reference closeness, all these coordinates satisfy near-identity log chart (once RHS small) and
```
||X||₂ ≤ C(R⁶θ + R⁴ sqrt(ε)).
```
To justify chart: first bound Euclidean chord vector, hence each coordinate small; then log norm ≤C chord on fixed near-identity ball. Choose c₂ small in θ=c₂R^-18 and ε₀=c₃R^-32 with c₃ small so every z with S_c(z)≤S*+ε₀ lies in ||X||₂≤δ_R/2. Boundary chord ≤Rθ≪δ_R by these choices. This is a quantitative consequence of actual boundary and lattice fill, not initial global convexity. Every global minimizer has conditional action ≤S*, so all in same convex gauge-coordinate ball. Candidate background also in this ball and critical there. Hess lower on the ball implies at most one critical point and strict lower bound relative candidate:
```
S_cθ(X)−S_cθ(X*) ≥ (λ_R/4)||X−X*||₂²
```
for all X in ball, by Taylor along straight segment (gradient zero). Outside near-min set action >S*+ε₀. Hence candidate is unique global minimizer in quotient. Identity c₀ is the same argument with θ=0 and candidate X*=0. Gauge-related raw ground configurations are irrelevant because M_i and all action are invariant. No global nonconvex pinned estimate extrapolated beyond these two explicitly chosen boundary configurations.

At flux ground the preferred μ-staple is one of the two ν side staples, aligned with actual local q_i up to commuting phase ±θ, the other five directions sum so that total H_i=(4+2cosθ) q_i. Indeed the opposite ν phases sum 2cosθ and four other staples equal q_i; conjugating to tree coordinates preserves these dot and norm identities. Thus c_angle=Hhat_i·a₀=cosθ and geometric source coefficient
```
g_θ=(1−c_angle²)/|H_i|=sin²θ/(4+2cosθ) ≥ c θ² .
```
Identity ground g₀=0. These are exact genuine boundary-forced conditional ground configurations, not a source proxy on a disconnected temporal full-sheet model.

## 4. Explicit fixed-geometry Gibbs concentration and actual source response

For either c=c₀ or c_θ, let X* be the corresponding unique tree-fixed minimum. Choose ζ=c₄ θ²≤δ_R/4 with c₄ sufficiently small. The action gap to configurations not within chart distance ζ of X* is at least
```
Δ_R = min(ε₀, (λ_R/4) ζ²) ≥ c R^-80 
```
with fixed chosen θ constants (exponents λ_R~R^-8, ζ~R^-36); outside chart near-min condition handles globally. To obtain quantitative normalized conditional concentration, take a product of Haar chord balls around z*_min of radii c/√(β m) per link. For β large enough that these are inside the chart ball, their full coordinate Euclidean radius≤C/√β. The Hessian upper bound ≤C R⁴ there and zero gradient at min give action ≤S*+C R⁴/β on this product set. Product Haar probability≥(c/(β m)^{3/2})^m (unit S³ small-ball density). Consequently conditional bad-event probability is bounded
```
P_c(dist_chart(X,X*)>ζ or outside chart)
 ≤ e^(C R⁴) (C β m)^(3m/2) exp(−β Δ_R).
```
This is a finite actual normalized conditional partition comparison; no uniform spectral gap or low-temperature expansion presumed. For example require β large enough that product-ball fits chart, the displayed bound times (1+β) is ≤c θ², and β^-1≤c θ². These are explicit conditions involving R,m,β (m≤C R⁴, Δ_R≥c R^-80), satisfiable beyond a very large geometry-dependent threshold. No assertion they hold on physical a_lat→0 trajectory with R growing.

Use previously audited v21 conditional neutral mark estimate (ea3dde27/audit c3afd742), valid for true local one-link vMF and |H_i|≥2, bounded real 0<|h|≤r:
```
β(M_i(h)−1)/h² = (1−(Hhat_i·a₀)²)/|H_i|+O_r(β^-1).
```
Derivation is log normalizer Hessian covariance and symmetric finite difference in h; local tangent variance m(κ)/κ=κ^-1+Oκ^-2, radial Oκ^-2, uniformly for |H|≥2. On all other configurations actual bound 0≤M_i−1≤C_r h² (conditional-copy cosh; |A−A′|≤2), hence scaled term≤C_r β. Near either actual ground all |H_i| close to 6, local geometric coefficient is uniformly Lipschitz in local raw coordinates (or the tree-fixed coordinates in the gauge-invariant expression, since source star finite inside cube). Chart distance ζ to ground makes its difference≤Cζ independently of R. Choose c₄ and β threshold above so errors from Cζ, O_r(β^-1), and C_r β times bad probability together < a fixed fraction g_θ, e.g. g_θ/4. Integrating true conditional law gives
```
E_{c₀}[β(M_i−1)/h²] ≤ g_θ/4,
E_{cθ}[β(M_i−1)/h²] ≥ 3g_θ/4 .
```
Normalizers exact, estimate uniform bounded nonzero h (constants can depend r). Therefore exact conditional expectations at the two deterministic boundary data differ by at least c h² θ²/β. These boundary values are evaluated via the explicit continuous finite conditional Gibbs version; no claim they themselves have positive raw probability. Next transfer to positive-probability neighborhoods.

## 5. Transfer separation to true outside-cube conditional atom

Only boundary links of B_∂ affect the inside conditional. At fixed raw Ω coordinates, perturb each pure boundary link by chord≤d from either target. Each incident plaquette real trace changes by at most sum of perturbed link chords in its word; every boundary link occurs in ≤6 such plaquettes. Hence conditional action βS_c perturbation≤6β M_∂ d and normalized conditional density ratio between exp(−12β M_∂ d) and exp(+12β M_∂ d), due normalizer following same bounds. This continuity comparison can be made directly in original **raw interior** coordinates: no boundary-dependent tree transform ambiguity. M_i−1 is independent of boundary at fixed Ω by source halo and bounded by C_r h². Thus when β M_∂ d≤1, conditional expectation change ≤C_r h² β M_∂ d. Choose
```
d=c_r θ²/(β² M_∂)
```
with small constant, also d≪θ. The two product chord neighborhoods around c₀ and c_θ then retain conditional source separation Δ_ψ≥c_r h²θ²/β. They are disjoint because some pure boundary μ link at zν≥1 has flux target chord≥cθ from identity (take other spatial/transverse coordinates on boundary). Every boundary data point within either neighborhood has separated true conditional expectation, regardless other exterior coordinates.

True finite DLR of the M_∂ selected spatial/temporal boundary links given all remaining raw variables (this argument covers arbitrary orientation) has density ≥exp(−12β M_∂) relative product Haar: at most six incident plaquettes per link, normalized defects in [0,2], exponent in [−12β M_∂,0]. Average the conditional lower. Haar chord ball volume≥c d³ on unit S³ at small d. Thus each actual outside-exterior neighborhood event has true probability at least
```
p_R,β = exp(−12β M_∂)(c d³)^(M_∂)>0 .
```
No favorable-boundary probability assumed. Using two independent draws of the **actual exterior law** (ordinary variance identity) and the two cross events proves the source-specific lower bound
```
**J_out(R)=||E[F_i|outside Ω_R]||₂²
              ≥ p_R,β² (c_r h² θ²/β)² >0 .**
```
Here θ=c₂R^-18, M_∂≤C R³, β beyond actual geometry-dependent threshold above. R in fine units, physical a_lat R; none of the constants implicitly identify R with physical scale. This lower bound is exceedingly small (exponential in number of boundary coordinates, β, powers of θ and d), and not a uniform positive floor as R grows. It cannot refute J_out≤A_L(1+R/L)^−q on physical scaling. It establishes that for every fixed such cube and sufficiently large β the exact neutral source atom is genuinely nonzero, not merely a generic center-sector test. Since all canonical inside updates and inside-local corrected residuals leave this exterior conditional expectation unchanged by tower, a localized exact palindrome covering Ω has strictly positive source atom at eigenvalue 1 in this regime (using audited v24 source spectral identity). No claim for nonatom near-one mass.

## Remaining actual gate

The two neighborhoods force weak Abelian curvature through actual finite conditional Wilson minimization and yield source-specific outside conditional variance. This is a quantitative **lower** obstruction to assuming source atom exactly zero at finite cube, not a lower incompatible with physical decay. We still need a source-specific upper bound on its actual averaged outside conditional mean, or adequate combined atom/near-one spectral profile with cutoff budget. The concentration threshold depends strongly on R (explicit small-field λ_R and Δ_R above) and the positive neighborhood probability is tiny; no useful uniform physical lower, no nonwrapping-to-saturated extension, no unbounded spatial-directed time-transverse mixing inference. This does not replace the actual stationary law by Abelian approximation: only two imposed finite boundary configurations, exact critical/minimizing conditional arrangements at these data, actual normalized concentration and positive true exterior neighborhoods are used. No assumed global gap, unknown shell correction, training, higher CT, physical-time or continuum mass-gap result.

Independent sibling AUDIO found the same fundamental identity-vs-Abelian Dirichlet boundary witness, with a different thermal-scaled θ∼β^-1/2 finite-cube Laplace treatment. Count the source-specific nonzero atom witness once, not as two physical advances. The fixed small θ_R proof above gives explicit strong-convexity/ground-isolation and concentration constants; the thermal-scaled comparison is a separate quantitative formulation of the same boundary mechanism, not a serial correction. Neither supplies the desired upper or a physical-scale obstruction.
