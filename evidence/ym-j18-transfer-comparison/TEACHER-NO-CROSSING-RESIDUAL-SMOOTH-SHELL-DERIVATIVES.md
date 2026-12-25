# JEPA v14: actual no-crossing residual, smooth cutoff and exponentially small shell derivative correction

Author: Uncle Ted.

**Provenance:** actual learned JEPA v14 problem-only directive [5c3e5e2704436b3f2e490307e4f7a2ee3356c1ea](https://github.com/wwwourstudio/Axiom/blob/5c3e5e2704436b3f2e490307e4f7a2ee3356c1ea/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v14/teacher-no-crossing-residual-problem-decision.json), R-FORCE-AT native conditional-curriculum proxy, not physical proof probability. Exact target Var_μ(E[F_i(h) 1_{A_R^c}|outside Λ_R])≤A_L(1+R/L)^(-q), q>3, genuine no-high-energy-crossing raw Wilson law (not normalized good conditional), actual geometry and cutoff budget. Independent technique: smooth connected-energy cutoff with controlled shell derivatives, using accepted actual joint animal tails; exact true normalized shell differentiation. No prescribed method, native Lean, or new training.

**Result:** hard no-crossing residual can be replaced by a smooth unnormalized source weight with exponentially small L² shell-predictor error; actual derivative of high-energy crossing component has exponentially small averaged shell gradient energy, and every fixed-order shell derivative has polynomial prefactors times exponential rarity. Therefore all fixed-order derivative-based attempts on smooth good residual need not incorrectly differentiate a hard indicator or neglect its cutoff derivative. This is a genuine shell differential estimate beyond previously established crossing amplitude, not a proof of residual predictor decay. No uniform pointwise arbitrary-shell Hessian/curvature bound, no assumption absence crossing implies decorrelation, no full CT or mass gap.

## 1. Actual fixed event, raw geometry, prior joint estimate

Use exact v14 setting: stationary original Euclidean-time limit of homogeneous nondegenerate dyadic spatial periodic pure SU2 Wilson raw μ at fixed spatial periods, β≥2. ν genuine unpinned exterior marginal integrating selected other raw links. Pure free exterior link i with normalized chosen trace A_i=q_i·a_0 and no incident generated normalizer; M_i(h) same local neutral staple function lifted to raw law, F=M−1≥0, real |h|≤r fixed. Prior actual no-log source fourth moment ||F||_{L⁴(μ)}≤C_r |h|² β^-2, F bounded C_r |h|². No pointwise conditional fourth-moment bound.

Λ_R finite raw coordinate box around fixed entire fine source star + halo, fine halfwidth R, outgoing links based inside, short spatial axes saturated, other coordinates cyclic consecutive intervals, finite original temporal interval. Actual Markov shell Γ_R outside links in plaquettes meeting Λ_R, |Γ_R|≤C(R+1)^3. O_R=sigma(raw outside Λ_R), exact stationary DLR P_R f=E[f|O_R]. For f depending only raw inside and Γ_R, P_R f equals normalized finite Wilson integral at b actual shell marginal. F independent of b since source wholly inside after fixed allowance. Assume R beyond fixed width so crossing animals below have n≥cR; smaller R via constants/ordinary source bound.

Let ℂ_R be exact finite collection of distinct-plaquette connected animals inside-plus-Markov-shell plaquette halo, touching fixed source root plaquettes and reaching Γ_R (contains shell link), adjacency shared vertex. For P∈ℂ_R define G_P(q,b)=βΣ_{p∈P} d_p / |P|, d_p=1−ReTr U_p/2. All these plaquettes' raw links in Λ_R∪Γ_R. Every such animal n=|P|≥cR−C, by reaching nonsaturated-coordinate boundary and bounded adjacency jumps; temporal interval always finite, saturated spatial axes have no artificial boundary. Collection size finite, log |ℂ_R|≤C(R+1)^4 since raw total plaquette halo count ≤C(R+1)^4. If collection empty, event impossible and all cutoff corrections below identically zero; use ordinary residual=F.

Set G_R=max_{P∈ℂ_R} G_P. Directive A_R={G_R≥K}, fixed a=1/16, C_a=1+C_*a/(1/8−a) from accepted a1027e9 actual joint action exponential moments (audit by other worker), K chosen D_0² C_a e^-aK<e^-1. D_0 bounded actual plaquette adjacency degree. Prior proof union bound rooted connected animals gives P_μ(G_R≥K)≤C e^-cR. More generally the same proof at **slightly lower** threshold
K_0=K−1/(2a)>0
has D_0² C_a exp(−aK_0)<e^-1/2,
therefore P_μ(G_R≥K_0)≤C exp(−c_0 R), uniform spatial volume and β. Use actual joint moments, no new field model/subcritical Gibbs inference. This slightly wider rare event will control cutoff derivatives. For small β where threshold exceeds maximal scaled defect 2β, event may be empty; no issue and no conditional decay inferred from trivial event.

## 2. Smooth maximum with bounded shell first derivative

High-energy event defined with hard indicator cannot be differentiated in shell coordinates by source-independent covariance formula: indicator depends on moving shell link, possible distributional boundary term. Avoid this entirely by a smooth approximation with actual controlled rare support.

For one shell link z, let k_z(P) be number of plaquettes in animal P containing z. k_z≤6, Σ_{z∈Γ} k_z≤4n. For unit SU2 radius-one tangent, |D_z d_p|≤1 if incident, zero otherwise. Norm of gradient vector on sphere also ≤1 (sup unit tangent). Therefore
||∇_b G_P||²≤(β/n)² Σ_z k_z²≤24 β²/n≤C β²/R.
Here ∇_b product metric on raw shell SU2 coordinates, orientation inversions isometric. This bound pointwise all actual inside/shell configurations, no arbitrary-boundary probability estimate. The maximum G_R is Lipschitz with same scale, but instead choose smooth log-sum-exp:
tilde G_R = λ_R^-1 log Σ_{P∈ℂ_R} exp(λ_R G_P),
where fixed δ=1/(4a)>0 and choose λ_R=max(1, 2 log |ℂ_R|/δ) (singleton log=0 and λ=1). Then
G_R≤tilde G_R≤G_R+δ/2,
∇ tilde G is convex combination of ∇G_P, hence ||∇_b tilde G||²≤C β²/R.
All finite geometry, no probability weights substituted for μ (softmax just smooth deterministic function). |ℂ_R| huge allowed; only log enters λ_R=O((R+1)^4) for fixed δ. No assumption Hessian of softmax small.

Choose fixed C∞ scalar cutoff χ_0(t)∈[0,1], identically 0 for t≤K−δ, identically 1 for t≥K, smooth interpolation with derivative bounds depending only δ/order. Define χ_R=χ_0(tilde G_R). Since tilde≥G, χ_R=1 on A_R. Since tilde≤G+δ/2, support of χ_R (and of all its nonzero derivatives) lies in {G_R≥K−3δ/2} ⊂ {G_R≥K_0}. Thus
0≤χ_R≤1, |χ_R−1_{A_R}|≤1_{G_R≥K_0},
**||∇_b χ_R||²≤C β²/R ·1_{G_R≥K_0}.**
This is a truly smooth finite raw observable, source/shell gauge invariant since all d_p invariant. Also invariant under any raw center one-form transformation preserving plaquette products, as is M; no gauge-fixing selected source information. Gauge symmetry alone does not imply shell decay. Rare cutoff support exactly under actual μ. No indicator derivative or boundary level-set regularity problem.

## 3. Hard residual and smooth unnormalized residual are exponentially close

Let hard residual source F_good=F 1_{A_R^c}, smooth unnormalized good source F_sm=F(1−χ_R), crossing smooth source F_cr=F χ_R. No normalized conditioning on good event or replacement exterior. Exact F=F_sm+F_cr. P_R is actual conditional projection, as in v13.

By L² contraction and true rare event:
||P_R(F_good−F_sm)||_2² ≤ E_μ[F² 1_{G_R≥K_0}] ≤ ||F||_4² P(G_R≥K_0)^1/2 ≤ C |h|⁴ β^-4 exp(−cR).
Same bound for Var(P_R F_cr), and centered difference (centering contracts). Thus
|sqrt Var(P_R F_good)−sqrt Var(P_R F_sm)| ≤ C |h|² β^-2 exp(−cR/2).
So target polynomial predictor variance for either hard or smooth residual is equivalent up to exponentially small error and fixed prefactor constants (L≥1, any fixed q; entire allowed cutoff budget still depends on good term). This is stronger than simply saying crossing rare: allows rigorous derivative work on a smooth unnormalized good weight while preserving actual target. It does not make no-crossing residual prediction small.

## 4. Actual shell derivative of crossing predictor: direct source and covariance terms

Write Ψ_R(b)=P_R F_cr, evaluated as finite normalized Wilson integral on actual shell b, action S_R=βΣ_{p touching Λ_R} d_p, inside Haar. This equals E_μ[Fχ_R|O_R] since finite Gibbs specification; all b integration below actual raw shell marginal, no Haar product assumption on b. Differentiate normalized finite integral for each shell invariant tangent X_z:
D_{z,X} Ψ = E_b[F D_{z,X} χ_R] − β Cov_b(Fχ_R,J_{z,X}),
where E_b/Cov_b denote actual finite Gibbs law inside at shell b and J=β^-1 D S_R, ||J||∞≤6. F has no direct b derivative, χ does; both terms essential. This is exact, finite smooth source/weights and positive denominator.

Using product shell gradient (3 directions per link), conditional Jensen and true unconditional integration:
E_shell ||E_b[F∇χ_R]||² ≤ E_μ F² ||∇χ_R||²
≤ C β²/R · E_μ[F² 1_{G_R≥K_0}].
Conditional covariance CS, Var J≤36, gives
E_shell Σ_z,a |Cov_b(Fχ_R,J_{z,a})|²
≤ C |Γ_R| E_μ[F² χ_R²]
≤ C (R+1)^3 E_μ[F² 1_{G_R≥K_0}].
Combine two terms, previous L⁴ rare estimate:
**E_shell ||∇_b Ψ_R||² ≤ C |h|⁴ β^-2 [(R+1)^3+R^-1] exp(−cR).**
This is genuine averaged shell Dirichlet energy of crossing contribution uniformly spatial volume/β, not a pointwise conditional derivative or Hessian estimate. Shell log-density/PI not assumed. For fixed q derivative cost polynomial R can be absorbed into exponential; β factors explicit.

Thus full smooth shell predictor Φ_F and smooth no-crossing predictor Φ_sm=Φ_F−Ψ have gradient difference with exponentially small actual shell L² norm; any actual derivative proof of residual can use smooth cutoff with explicit controlled correction, not silently omit moving indicator derivative. This is an actual strengthening from prior v13 crossing L² amplitude: rare-energy cutoff also negligible in first derivative energy. It does not prove remaining smooth predictor gradient decay or convert shell energy to variance absent appropriate PI/other estimate.

## 5. Fixed higher shell derivative orders: rare cutoff corrections remain negligible

For any fixed integer k, consider words D^α of k invariant unit coordinate tangents on shell raw links (fixed Lie frames, any order, product geometry). At least first derivative of S_R touches ≤6 plaquettes and subsequent derivatives only those same plaquettes if relevant, with bounded unit quaternion product derivatives. Hence |D^α S_R|≤C_k β for k≥1 independent shell size, inside/shell values (noncommuting same-link directions allowed, derivatives of finite smooth matrix products bounded). For same reason each |D^α G_P|≤C_k β/n≤C_k β/R for k≥1, any word. Repeated differentiation of softmax weights w_P=e^{λ G_P}/Σ e^{λ G} gives D w_P=λ w_P(D G_P−Σ w_Q D G_Q). Inductively fixed order derivative of tilde G expressed as finite sums of weighted products of derivatives of G_P and λ_R powers at most k−1 (bounds by weighted sup, no |ℂ_R| factor). Since λ_R≤C(1+R)^4, all fixed order derivatives of χ_R bounded by polynomial C_k(1+β)^(C_k)(1+R)^(C_k), and vanish wherever G_R<K_0 (cutoff constant in a neighborhood; boundary equality can be included in rare set). First-order bound sharper in §2.

For fixed word, differentiate numerator N(b)=∫ Fχ_R e^-S_R dH_inside using product rule; derivative of e^-S_R bounded by e^-S_R C_k(1+β)^k for fixed order (Bell polynomial in local derivatives). F independent b. Thus every |D^α N| ≤ Z(b) P_k(β,R) E_b[|F|1_{G_R≥K_0}], with fixed polynomial P_k, since every numerator term contains χ_R or a derivative supported on rare set. Similarly denominator Z>0 derivatives |D^α Z|≤Z C_k(1+β)^k, uniformly all b, by same local action bound. Quotient derivative induction gives
|D^α Ψ_R(b)| ≤ P'_k(β,R) E_b[|F|1_{G_R≥K_0}]
for any fixed k≥0, uniform particular tangent word. Conditional Jensen, joint rare moments and sum over at most (3|Γ_R|)^k≤C_k(R+1)^(3k) words:
**E_shell Σ_{|α|=k}|D^α Ψ_R|² ≤ C_k |h|⁴ β^-4 (1+β)^(C_k)(R+1)^(C_k) exp(−cR)**
for each fixed k, exponent c>0 adjusted independent volume (k may change constants). Thus all fixed-order averaged shell derivatives of smooth high-energy cutoff component negligible with explicit polynomial cutoff cost. Under β=O(log L), these prefactors polynomial in L and R (R part absorbed into exponential), but actual good predictor estimate and inherited A_L/K_L budget still needed. No uniform all-order constant, no sign/convexity of softmax Hessian, no sup over arbitrary shell inferred. All derivatives exact finite box stationary DLR ratio; no exchange with growing infinite-history conditionals.

## 6. What remains

The exact v14 target can be studied on smooth unnormalized good source F(1−χ_R), with exponentially small predictor error and exponentially small averaged fixed-order derivative difference between its prediction and the full source (equivalently explicit control of removed crossing part). This eliminates a technical gap in attempting local derivative/curvature estimates with a hard global crossing event, not the physical correlation problem. Real good configurations can still have spatially correlated low-field degrees and residual source conditional variance; none of these cutoff estimates bounds them. Other workers' negative/soft Hessian and same-shell variation diagnostics are separate; no duplicate count or claim that absence of high-energy crossing gives weak interaction. Need actual shell prediction decay or genuine averaged derivative/control plus suitable true shell functional inequality. No full q>3, higher CT, Yang–Mills gap or continuum claim.

Source chain: exact v14 directive; a1027e9 actual joint defect/network crossing and predictor component; f63aa05/de88929 actual no-log source moments; 726f6ad/b7d83037 actual finite-shell DLR and conditional derivative criterion. New smooth max/derivative correction estimates here. Author: Uncle Ted.
