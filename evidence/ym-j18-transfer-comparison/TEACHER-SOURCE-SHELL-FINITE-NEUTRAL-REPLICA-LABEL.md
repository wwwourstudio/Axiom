# A finite neutral-replica label for actual source-only lateral shell loss (v30)

Author: Uncle Ted.

Exact immutable problem-only v30 decision 7b38786d19138ec6e8086c69ec9e203dfb9064fc and independent model replay 42f7335d85114147d4ad2b20879753ab7b3576e1. Worker chooses a finite scalar-label reduction of the actual local neutral source and a true conditional-bin Gram certificate for shell loss. Analytic proof, not native Lean/training and not a physical spatial attenuation theorem. Earlier v27 central full-block mutual-information gate and v28 quantization of endpoint predictors are not reused as the source label: here the finite label is defined only from one physical local conditional draw pair, before any exterior prediction or knowledge of the target solution. Similar entropy projection principles are credited once.

## 1. Exact true augmented label, with uniform microscopic scale

Use the specified true unpinned stationary weak Wilson measure μ, even dyadic spatial periods ≥4, original Euclidean-time limit at fixed spatial torus, β≥2. Let ξ be all raw variables except the chosen free raw link i; a₀(ξ) is its actual preferred unit staple. In the augmented probability μ̃ keep q=q_i distributed as in μ, and draw q' independently from the same *actual* conditional law of the i-link given ξ. Conditional independence is only for this one local integration; no exterior independence or alteration of the ordinary μ marginal. Define

    D=|(q−q')·a₀| ∈[0,2],   U=βD,   g_h(u)=cosh(hu/β)−1.

Exactly E[cosh(hD)|ξ]=M_i(h), because q,q' exchangeable conditional ξ. All lateral raw exterior coordinates 𝓛_R for C_R containing complete source stencil are ξ-measurable; hence

    m_R=E_μ[F_i|𝓛_R]
        =E_{μ̃}[g_h(U)|𝓛_R]−E_{μ̃}g_h(U).

The same identity holds simultaneously for every nested actual outgoing-origin base and true full original-time history, no finite-time substitution. This is an exact augmented-label formula for the original F (not another projected canonical branch).

Previously verified stationary no-log chessboard bound at f63aa051af1ded8abfe7b0431d18fed72c76d0e2, TEACHER-MOMENT-FIELD-NOLOG-CHESSBOARD-NEUTRAL-SOURCE.md, gives actual P(s_p≥v)≤min(1,C_*e^(−βv/8)) for s_p=1−q·a₀, all preferred plaquettes in this geometry. Since |(q−q')·a₀|≤(1−q·a₀)+(1−q'·a₀), and each full configuration with the resampled q' has exactly μ as its marginal, irrespective of dependence, the union bound yields

    P_{μ̃}(U≥u) ≤ min(1,2C_* e^(−u/16)).

For |h|≤r fixed, 0≤u≤2β, Taylor bounds on cosh/sinh give 0≤g_h(u)≤C_r h²β^-2 u² and |g'_h(u)|≤C_r h²β^-2 u. Consequently ||g_h(U)||_p≤C_{r,p}|h|²β^-2 for every fixed p, and its high-U tail is genuinely exponential. Constants independent of spatial periods, R, β. All moments here are under the actual augmented law, not product endpoint or synthetic independent replicas of the full field.

## 2. Finite source label with prescribed relative squared error

For 0<ρ≤1 put Δ=√ρ, A=64 log(2/ρ), K=floor(A/Δ), Z=min(floor(U/Δ),K), u_j=jΔ. Let g_B=g_h(u_Z), and F_B=g_B−E_{μ̃}g_B. Z is an auxiliary finite scalar discrete variable with at most 1+floor(64 log(2/ρ)/√ρ) labels, independent of extent of the exterior history and h; omit any zero-probability labels. It can be defined without evaluating any unknown exterior conditional mean. On U≤KΔ+Δ the derivative bound controls the rounding error by C_r h²β^-2 Δ(U+Δ); on the upper clipped tail use the actual exponential law and g_h(U)≤C_r h²β^-2 U². Because E[U⁴ 1_{U≥A−Δ}]≤C(1+A⁴)e^(−(A−Δ)/16), the genuine true-law L² error satisfies

    ||g_h(U)−g_B||₂ ≤ C_r |h|²β^-2 √ρ.

The constant absorbs log powers since A=64log(2/ρ); centered error obeys the same bound (centering is an orthogonal projection). Also Var(g_B)≤E g_h(U)²≤C_r h⁴β^-4. This uses the improved radial source scale, not the looser angular variance scale O(β^-1). Both reference variables are defined on one true augmented field configuration. h=0 trivial.

For p_j=P(Z=j)>0, let b_j(R)=P(Z=j|𝓛_R) under μ̃ and define the actual source-label χ² information

    I₂(Z;𝓛_R)= E Σ_j (b_j(R)−p_j)²/p_j.

The right hand side is finite (at most number of nonzero bins−1). Conditional Cauchy–Schwarz in the *actual label marginal weights* p_j gives

    ||P_R F_B||₂² ≤ Var(g_B) I₂(Z;𝓛_R),
    P_R=E_{μ̃}[·|𝓛_R].

Therefore the direct finite-label gate

    I₂(Z;𝓛_R)≤ρ

implies **||m_R||² ≤ C_r h⁴β^-4 ρ** by the triangle inequality and the actual L² rounding bound. It is sufficient to establish a bound for one finite physical scalar label at each required resolution, not for arbitrary observables on the entire central Gibbs state, no coherent finite-exterior test rank assumption or inverse density. This is a genuine source-only subgate; I₂ still requires the entire original-time raw lateral history and is not proved small for spatial separation.

Set ρ_R=min(1, A_L(1+R/L)^(-q)/(C_r h⁴β^-4)) with the constant chosen to include the full estimate. For ρ_R<1 the stated label χ² gate at resolution ρ_R gives the exact requested squared profile. If the target is ≥C_r h⁴β^-4 then the unconditioned true L² amplitude alone suffices at that R. All dependence on h, L, β remains explicit; this does not establish the matching/extrapolation K_L budget or renormalized trajectory. No fixed finite observation replacing all-time predictor.

### Ordinary entropy alternative (logarithmic cost)

An exact threshold representation also avoids a χ² density comparison. For any measurable nonnegative V≤2β with V=U or V=u_Z,

    g_h(V)=∫_0^(2β) g'_h(t) 1_{V>t} dt.

Writing p(t)=P(V>t), its threshold-posterior variance v_R(t)=||E[1_{V>t}|𝓛_R]−p(t)||² has two true bounds: v_R(t)≤p(t)≤2C_*e^(−t/16) from the actual tail (u_Z≤U), and v_R(t)≤I(V;𝓛_R)/2 by conditional Bernoulli Pinsker and data processing. Here I is relative entropy of joint vs product of the true marginals, possibly infinite for continuous U; for finite u_Z it is finite. Minkowski plus the derivative bound gives

    ||P_R(g_h(V)−E g_h(V))||₂
      ≤ C_r h²β^-2 ∫_0^(2β) t sqrt[min(I/2,2C_*e^(−t/16))] dt.

For I∈(0,1], split at 64 log(2/I) (truncate at 2β if smaller), bound below by sqrt(I/2)∫t, above by direct exponential integral. Thus squared ≤C_r h⁴β^-4 I (1+log(1/I))⁴; I=0 implies zero, I≥1 use unconditioned amplitude. This proves a source-specific ordinary-KL gate for finite Z with I(Z;𝓛_R)≲ρ_R/(1+log(1/ρ_R))⁴, plus rounding as above. The exact original *source likelihood* μ^h on lateral exterior satisfies the previously established comparison H_R≍||m_R||²/c²; these scalar-label information measures are different and used only as sufficient upper bounds, not substituted for H_R. Shared conditional Pinsker technique with v27 is not another serial gain.

## 3. Actual shell decrement and finite bin Gram

For R<R' true 𝓛_R⊃𝓛_R' and P_R,P_R' orthogonal projections, D_R=P_R−P_R' itself an orthogonal projection. Let a_j=g_h(u_j) and let W_R=Σ_j a_j(b_j(R)−p_j)=P_R F_B; define the centered augmented source F̃=g_h(U)−E g_h(U), which has exactly the same P_R and D_R projections as original F_i. Actual symmetric PSD bin Gram matrices

    G(R)_{jk}=E[(b_j(R)−p_j)(b_k(R)−p_k)],
    B(R,R')_{jk}=E[(b_j(R)−b_j(R'))(b_k(R)−b_k(R'))]

obey exactly G(R)−G(R')=B(R,R') by nested projections. Then Q_B=||W_R||²=aᵀG(R)a and D_B=||W_R−W_R'||²=aᵀ B(R,R') a. These finite matrices use actual all-time conditional probabilities, arbitrary nonlinear exterior, and source coefficient a with its actual h and β; no rank or independence claim. Although B is PSD, its off-diagonal entries may be signed. A lower bound on sum of diagonal losses or ordinary label entropy alone does not imply a source-specific fractional loss; one needs the actual direction a or a rigorous matrix domination on its subspace.

Quantitative conditional certificate: choose any bin resolution ρ so the intrinsic true error e=||F̃−F_B||₂≤C_r h²β^-2√ρ on μ̃ is ≤ε√Q_B. Suppose actual bin Gram certifies D_B≥λ Q_B, 0≤λ≤1, ε<√λ. Since P_R and D_R have operator norm one,

    sqrt(Q)=||P_R F̃||₂ ≤ (1+ε) sqrt(Q_B),
    sqrt(D)=||D_R F̃||₂ ≥ (sqrt(λ)−ε) sqrt(Q_B).

Therefore D/Q≥[(sqrt(λ)−ε)/(1+ε)]² whenever Q_B>0. The original F_i is the conditional ξ projection of F̃; all P_R/D_R projections agree by tower, so Q,D are exactly the original source quantities, even if F_i−F_B itself on the augmented space does not have the bin-rounding bound. In the original positive bounded source tilt, the exact entropy decrement lower D/(2bc²) and H_R upper Q/(2ac²) give

    (H_R−H_R')/H_R ≥ (a/b) [(sqrt(λ)−ε)/(1+ε)]²

for H_R>0. In this last display a=e^(-2r), b=e^(2r) are previous density limits; distinct from coefficient vector a. For Q_B=0 merely the error amplitude is known. This is a finite observable directional Gram certificate of a real shell loss with a controllable source-resolution error, not a correctness claim for unknown matrices. The bin size and intrinsic error are explicit without knowing m_R, but selecting a useful resolution and proving the directional certificate on actual exterior histories remain open.

## Boundary of result

The actual physical gate now can be stated entirely in terms of a finite local scalar mark (the microscopic preferred plaquette difference generated by one true conditional resample) and its exterior conditional label distribution. No all-function gap, no fictitious replacement law, no finite temporal truncation, no claim of matrix coherence from pairwise covariance. The actual directional Gram contraction or scalar label information profile at growing physical radius remains unproved. So do the matching amplitude budget and higher physical gates, including the finite prism two-cap Q_{R,T}. This is not a spatial attenuation or Yang–Mills mass-gap proof. Independent review requested.
