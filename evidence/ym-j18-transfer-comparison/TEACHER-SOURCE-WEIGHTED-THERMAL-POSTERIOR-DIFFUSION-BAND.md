# JEPA v50 — genuine source-relative thermal regularity and conditional diffusion band

Author: Uncle Ted.

Exact [machine-selected v50 problem 37b2fa05](https://github.com/wwwourstudio/Axiom/commit/37b2fa05d307c2c41dff2443e738202ff0d48a0a). Independent technique: analytic extension of the actual canonical boundary posterior in a local complex geodesic **with scale determined by its actual conditional thermal moment**, then spectral truncation in the genuine weighted exterior one-link diffusion, not ordinary Haar. Center the posterior by the actual old predictor and charge the derivatives to the true decrement D, not an absolute source-amplitude error. This is a new cutoff-sensitive, source-weighted band estimate and direct conditional gain criterion. No actual needed spectral lower, physically compatible bound on the source-weighted logarithm, or weighted inverse of the outward-anchor convolution is claimed. The other v50 normalized radial convolution kernel route is separate; no serial stacking with previous cap/entropy comparisons.

## 1. Exact original stationary geometry and the right source variance

Use original stationary unpinned SU(2) Wilson μ with actual even dyadic finite spatial periods ≥4, all original times, β≥2; actual separated nested spatial bases/exteriors B_old⊃B from reviewed v49. Exact F_i=M_i(h)−E M_i(h), fixed |h|≤r; old f=P_Bold F_i, new g=P_B F_i=P_B f, J=||g||², D=||f−g||². In the genuine separated geometry, f is functionally independent of new crossing shell e, i.e. measurable in Y=all raw except e. This is not stochastic independence; for geometries with old and new predictor supports overlapping, this argument does not apply. Put X=B\e, q=q_e. Then I_del=||g−P_Xg||², I_e=||g−P_Yg||²≤D. We only need these old/new fields, not arbitrary pinning or a finite time cap.

Actual full complement DLR for q on round unit S³:

    ρ_Y(dq)=exp(β H(Y)·q)dq/Z(β|H|), H=Σ_(s=1)^6 w_s(Y),

w_s actual oriented unit three-link staple returns, |H|≤6. All six touching raw plaquettes distinct in the specified nondegenerate geometry. If some geometry has repeated plaquettes, use a justified joint moment for them instead. Let d_s=1−q·w_s∈[0,2], T=βΣ_s d_s. Inherited [stationary distinct-plaquette moment a1027e9](https://github.com/wwwourstudio/Axiom/commit/a1027e913ddee50123dc675d2e63d7fbbe91de9e) gives E exp(aT)≤C for a fixed sufficiently small a>0, uniform β, volume, original time. Define actual B-measurable quantities

    V=Var_μ(f|B)=E[(f−g)²|B],  E V=D,
    M=E_μ[e^{aT}|B]≥1, L=1+log M≥1, E M≤C.

No conditional uniform T bound under arbitrary X or Y. Actual posterior conditional Y|(q,X), obtained by the positive DLR finite-row Bayes quotient, is meaningful with countable actual history. Since f is Y-measurable and bounded (source |h|≤r), g has a smooth q version for each X. Crucially it is the posterior of *f*, not an unrelated source approximation: replacing F_i by f preserves g exactly by the nested tower. Its posterior variation is charged exactly to V/D. For D=0, f=g is Y-measurable, actual positive row makes g_X constant in q for a.e. X, hence I_del=0. We take D>0 below.

## 2. Exact conditional analytic control at a history-dependent thermal scale

At a real actual B=(q,X), let v⊥q be a unit real tangent and complex geodesic q(z)=cos(z)q+sin(z)v. Use complexification of the real scalar product (bilinear) only inside the finite-row exponential; no complex probability or analytic continuation of the entire exterior. Set

    δ(z,Y)=β H(Y)·(q(z)−q).

At fixed real B let E_B denote the genuine conditional Y law. The exact local posterior continuation as a quotient is

    g_X(q(z))−g_X(q)
      = E_B[(f−g)e^{δ(z,Y)}] / E_B[e^{δ(z,Y)}].

This follows by differentiating/reweighting the same actual conditional row at fixed X; the reference conditional Y prior at X and its Z(β|H|) weights cancel. It holds where the denominator is nonzero. Its derivatives are legitimate at fixed β by bounded H,f; no dependence on newly simulated hidden fields.

Use |H·q|≤6 and |H·v|≤Σ√(1−(q·w_s)²)≤√(12Σ d_s). For |z|≤1,

    |δ(z,Y)| ≤ C β|z|²+C√(βT)|z|.

Conditional Markov inequality gives P(T/L>s|B)≤min(1,exp(L−1−aLs)). For s≥2/a the tail is at most exp(−as/2), using L≥1. Thus T/L has a uniform conditional exponential tail. In particular the conditional expectations of any fixed polynomial in √(T/L) times exp(c√(T/L)) are bounded uniformly for c in fixed compact range. On |z|≤η/(√(βL)), with fixed η sufficiently small,

    |δ|≤Cη²+Cη√(T/L),
    E_B|e^δ−1|≤E_B[|δ|e^{|δ|}]≤Cη≤1/2,
    E_B|e^δ|²≤C.

The constants follow by the preceding conditional tail integration and η≤1. Thus the denominator is separated from zero on that complex disk, and conditional Cauchy on the centered numerator gives sup |g_X(q(z))−g_X(q)|≤C√V. Cauchy estimates now give, for each integer k≥1,

    **|∂_z^k g_X(q(z)) at z=0| ≤ k! C₀ C₁^k (βL)^(k/2) √V.**     (1)

No uniform radius on arbitrary conditional histories asserted; the explicit factor L tracks the actual history. For k=1 this is gradient directional, for k=2 actual geodesic Hess(v,v), hence by the fixed tangent dimension 3,

    |∇g|≤C√(β L V),       |Δ_S³ g|≤C β L √V.

The prior absolute β^k h² posterior derivative bound from outward-anchor completeness is not used. Equation (1) is charged to actual decrement rather than an absolute source approximation, and scales by √β times a conditional logarithm instead of β. This changes a genuine weighted band tail, but not automatically the inverse of the ordinary Haar convolution.

## 3. Actual source-weighted logarithmic-budget bound, no lower J/A_h

The inherited canonical thermal source moments give ||F_i||_(2p)≤C_r p²√A_h (p≥2), A_h=h⁴β⁻⁴, and Jensen gives ||f||_(2p)≤same. Since 0≤V≤E[f²|B], ||V||_p≤C_r p⁴ A_h. For h=0 the source is trivial. Also P(L>s)≤C exp(1−s) from E M≤C. Hölder with p=max(2,s) for s≥2 thus yields

    E[V 1_(L>s)] ≤ C_r A_h (1+s)^4 exp(−s).

Let ν_D denote the probability with density V/D relative μ (a source-weighted diagnostic, not a new Wilson law or transition). Write ℓ=1+log_+(A_h/D). Its actual tail obeys

    ν_D(L>s) ≤ min(1,C_r (A_h/D)(1+s)^4 exp(−s)).

For sufficiently large fixed C_r' and s≥C_r'ℓ, absorb the polynomial and ratio to get ≤C_r''exp(−s/4); integrate the tail. For any fixed k≥1,

    **E[V L^k] ≤ C_(r,k) D ℓ^k.**                              (2)

This is multiplicative in actual D, not additive A_h trimming; no lower on D/J or J/A_h assumed. It can still be very weak if D/A_h is arbitrarily tiny. In particular the genuine source-weighted logarithmic moment is not known uniformly bounded. The exact stronger quantity E[V L²] can be kept instead of (2) if subsequently controlled by the actual source mechanism.

## 4. True weighted exterior diffusion spectrum

For each actual X=B\e the conditional q|X density ρ_X is positive smooth at fixed regulator (bounded mixture of finite-row exponentials). Its intrinsic logarithmic gradient is exactly β P_q E[H|B], P_q=I−qqᵀ. By |P_qH|≤√(12T/β) and conditional tail from §2, |∇logρ_X|≤C√(β L). Define the genuine one-link weighted generator

    L_X=Δ_S³+∇logρ_X·∇.

This is an auxiliary diffusion on the actual conditional exterior marginal, not the true physical original-time transfer and not the Haar Laplacian used in the private-anchor convolution. From (1):

    |L_Xg|≤C β L√V,      E[(L_Xg)²]≤C β² E[V L²].

At fixed X this compact elliptic reversible diffusion has nonnegative self-adjoint −L_X in L²(ρ_X); use its spectral projection on eigenvalues >Λ (Λ>0). This may equivalently be defined by measurable conditional resolvent functional calculus; the smooth density is a measurable function of X, strictly bounded above/below at fixed β so measurable finite-element/Galerkin resolvents converge. Constants eigenfunctions are eigenvalue zero; connected sphere with positive density gives precisely constants as kernel (Dirichlet form). Write g_0=g−E[g|X], and λ_X its spectral-energy variable. The exact weighted high-band bound by spectral theorem, then integrated in X, is

    **E_X ||1_(−L_X>Λ) g_0||²_(ρ_X)
         ≤ Λ⁻² E[(L_Xg)²]
         ≤ C_r (β/Λ)² D ℓ².**                             (3)

The total spectral mass is actual I_del. Thus, *if* I_del≥κ J for a genuine eligible e, this theorem gives a lower on the mass in accessible band [0,Λ] of at least κJ−C_r(β/Λ)²Dℓ²; e.g. Λ≥βℓ√(2C_r D/(κ J)) makes tail≤κJ/2. This is real source-relative thermal **weighted diffusion** spectrum control with explicit loss. It does not require bounding J/A_h or an absolute cutoff error h² e^−cβ. But Λ need not be a fixed multiple of β; ℓ can grow, and it is not the Haar angular n(n+2) spectrum. No implication that the ordinary outward-anchor signed convolution multiplier k_n acts diagonally on these source-weighted modes. A comparison of the two is a separate, still red, genuine weighted inverse problem. No uniform conditional PI of ρ_X was used.

## 5. Alternative direct actual gain from weighted energy, not radial inversion

For the same source choose ψ_X=g_X (mathematical test of the unknown true predictor, not a proposed computed corrector or circular declaration of its energy). Full Y row generator L_Y=Δ+βP_qH·∇. By (1), pointwise in original μ,

    |L_Yg|²≤C β² V (L²+L T).

Actual conditional E[T|B]≤C L, so E[(L_Yg)²]≤C β² E[V L²]. Integration by parts holding Y is legal at each fixed regulator because g_X smooth and fixed outside q; E[L_Yg|Y]=0. Put ℰ=E|∇g|², equivalently ∫λ_X d||spectral g_0||² under true conditional X. Then

    ℰ=−E[(g−P_Yg)L_Yg] ≤ √I_e √(C β² E[V L²]).

Consequently, with trivial zero convention,

    **I_e ≥ ℰ²/(C β² E[V L²]) ≥ ℰ²/(C_r β² D ℓ²).**        (4)

This is a true gain criterion in the exact source, no arbitrary-function replacement or cap/entropy comparison. In the separated geometry I_e≤D, so any independently established ℰ≥c β J would force Dℓ≥c'J. More concretely any actual conditional spectrum mass ≥κ J at eigenvalues ≥cβ gives that ℰ lower with cκ in place of c. The step uses the actual source-dependent witness g_X, not an odd/even radial observation already eligible in restricted BCB. It directly witnesses the original D in the permitted alternate deletion route; absence of the ℰ lower is essential. For arbitrary overlapping e or f depending on q, the centered analytic argument and D charge are not asserted. No independent accumulation over proper colors follows.

## 6. Precise remaining obstruction

The actual conditional weighted estimates (1)–(4) avoid exponential per-pin Haar-density costs by keeping exact source-weighted logarithmic budget. They do not establish that the canonical source places any fixed J fraction in this particular deletion or above a thermal eigenvalue, that ℓ is uniformly controlled, or that weighted spectral concentration produces a lower for the outward-anchor radial convolution. In particular an upper on high band alone does not give a nonzero lower, nor does actual E M≤C imply a uniform ν_D log moment without source information. Even a fixed lower ℰ/βJ would currently give a logarithm-weakened relative decrement; physical q>3 at genuine matched scales requires separately adequate accumulated rate. No claim on actual low/high spectrum of the physical transfer, no restricted ν projection, countable coherent erasure or all-time physical cap by this one-link diffusion. No mass-gap or new Lean/training claim. Independent analytic audit requested.
