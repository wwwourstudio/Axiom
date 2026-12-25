# Forward finite low-mode coverage: ten atomic leaves, quantitative angular hierarchy

Author: Uncle Ted.

**Status:** actual analytic SU(2) finite Wilson transfer estimate under precise temporal-gauge normalization. Establishes arbitrarily accurate recovery of entire fixed-cutoff finite low spectral subspace by a finite-dimensional gauge-invariant polynomial **linear** hierarchy. No uniform support, volume/cutoff recovery rate, all-time decay, continuum reconstruction or mass gap claimed. No new native Lean compilation. This is a forward coverage companion to backward detection criteria and the center-sector obstruction.

## Leaf 1 — genuine transfer and physical energy

Finite periodic nondegenerate homogeneous three-dimensional spatial lattice, n spatial links and n spatial plaquettes, normalized product Haar μ_H. Standard temporal-gauge unnormalized Wilson transfer on raw SU(2)^n:
T_β=S_β C_β S_β,
S_β(U)=exp[−β/2 Σ_p d(U_p)], C_β(U,V)=exp[−β Σ_e d(U_e V_e^{-1})],
d(U)=1−Re tr U/2.
Symmetric positive compact kernel, top λ0>0, real positive Ω normalized ||Ω||_{L²(μ_H)}=1. Simultaneous gauge invariance and uniqueness imply Ω invariant and physical top same. C strictly positive Fourier eigenvalues, S invertible finite, so physical normalized T/λ0 is positive injective. Actual physical energy H=−a^{-1}log(T/λ0) on invariant Hilbert, stationary π=Ω² μ_H; observable f maps to vector Ω f. Assume actual archive transfer matches this normalization (overall positive scalar normalization leaves H unchanged after top normalization). No assertion arbitrary blocked effective transfer retains identical factorization.

## Leaf 2 — inverse restricted to low spectral subspace

Let ℒ_m=Ran 1_{[0,m]}(H) in gauge-invariant Hilbert, m finite physical energy threshold. For every ψ∈ℒ_m,
||T^{-1}ψ||₂≤e^{am}/λ0 ||ψ||₂,
and ψ=S C S T^{-1}ψ. This uses spectral calculus on low subspace, not bounded inverse on whole space and not a spectral gap assumption. Low subspace finite-dimensional at each fixed n,β (compact transfer, threshold positive). Include vacuum for approximation or then center.

## Leaf 3 — exact convolution angular diagonal and support costs

One-link Fourier representation SU(2) spin j, dimension k=2j+1∈ℕ. Weyl angle θ, Haar class measure (2/π)sin²θ dθ, χ_j(θ)=sin(kθ)/sinθ. By Peter--Weyl and class convolution, unnormalized one-link eigenvalue
(1/k)∫ e^{−β(1−cosθ)}χ_j dH
= e^{-β}[I_{k−1}(β)−I_{k+1}(β)]/k
= 2e^{-β} I_k(β)/β,
where I_k modified Bessel function; follows ∫_0^π e^{βcosθ}cos(kθ)dθ=π I_k and recurrence (integration by parts). One-link row mass I_H=2e^{-β} I_1(β)/β. Thus normalized product convolution Ĉ=C/I_H^n has eigenvalue Θ_{k-vector}=∏_e θ_{k_e}, θ_k=I_k(β)/I_1(β), θ_1=1, 0<θ_k≤1.

For ν≥1, integral representation I_ν∝(β/2)^ν/Γ(ν+1/2)∫_{−1}^1 e^{βt}(1−t²)^{ν−1/2}dt gives I_{ν+1}/I_ν=E_ν t by integration by parts; 0<E_ν t<1. Hence θ_k decreases. Series bound I_k(β)≤(β/2)^k e^{β²/4}/k! yields explicit factorial tail.

Angular assignment with s nontrivial links k_e≥2 and Θ≥r has s≤log(1/r)/(−log θ2). For β≥1, θ2=E_{ν=1} t and u=1−t tilted S³ density sqrt(u(2−u))e^{-βu}. Numerator for E u on [1/(2β),1/β] ≥e^{-1}2^{-5/2}β^{-5/2}; denominator ≤sqrt2 Γ(3/2)β^{-3/2}. Thus 1−θ2≥c_a/β with c_a=1/[8e Γ(3/2)], so s≤β log(1/r)/c_a. This exact count is **not nonvacuously local at weak coupling with current r**: our recovery cutoff has log(1/r)≥C_* n+am+log(1/ε) (sufficient choice), so s bound exceeds n for large β. Need vacuum-relative angular support control or independent low-mode localization to reduce support, not raw total angular cost above zero.

## Leaf 4 — finite angular filter and exact Peter--Weyl tail

For r∈(0,1), P_r orthogonal Haar projection onto all representation assignments with Θ≥r, including matrix-element multiplicity ∏ k_e². Finite since each θ_{k_e}≥r and θ_k→0. Commutes with C and individual left/right link rotations, therefore local gauge transformations and complex conjugation. Ĉ(I−P_r) L²→L² norm ≤r. At each U, sum of squared normalized Peter--Weyl matrix coefficients in spin assignment equals ∏ k_e² (unitary matrix Frobenius norm k, normalization sqrt k). Hence exact L²→L∞ tail norm bounded by
H_r := [Σ_{Θ<r} (∏_e k_e²) Θ²]^{1/2}→0 as r↓0 at fixed n,β,
using Plancherel / positive smooth convolution kernel and finite n. One-link factorial series gives computable majorant; summation includes actual dimensions, not just spins. Filter is finite-dimensional **linear** subspace, not a new independent sigma-field.

## Leaf 5 — explicit ground-state and normalization constants

For this transfer 0≤A(U,V)≤4n (n temporal defects ≤2 each, combined endpoint spatial half weights n equivalent defects ≤2 each). Thus kernel bounded e^{-4βn}≤k_β≤1. Eigenrelation for Ω positive gives Ω_min≥e^{-4βn}Ω_max, and Ω_max≥1, Ω_min≤1 by norm-one; conclude
m0:=e^{-4βn}≤Ω≤M0:=e^{4βn}.
Also S≥e^{-βn}.

For β≥1, prior W2-STATIONARY-ACTION-BOUND.md proves λ0≥e^{-10n} c_H^n β^{-3n/2}, c_H=4/(3π 2^{3/2}), and I_H≤sqrt(2/π) β^{-3/2}. Thus I_H^n/λ0≤exp(C_* n), C_*=10+log(3sqrtπ). Uniform n-independent constants in exponent, but exponentially bad volume ratio. For β<1 use exact positive finite kernel bounds instead; target weak-coupling regime β≥1.

## Leaf 6 — approximate every low vector and vacuum in same angular space

For normalized ψ∈ℒ_m, define
p_r = I_H^n P_r Ĉ S T^{-1}ψ, q_r = I_H^n P_r Ĉ S T^{-1}Ω.
Then p_r,q_r ∈ran P_r gauge invariant; q_r real (projection commutes conjugation and Ω positive real). With B_m=exp(am+C_* n), B_0=exp(C_* n),
||p_r||₂≤B_m, ||ψ−S p_r||₂≤B_m r,
||Ω−S q_r||∞≤B_0 H_r.
The vacuum approximation uniform in source vertices and r fixed once. p_r depends linearly on ψ; q_r independent of ψ. Choose δ0 small and r to meet B_0 H_r≤δ0. No need pointwise approximation of ψ itself for next step.

## Leaf 7 — remove vacuum weight via reciprocal polynomial

Take desired recovery error ε∈(0,1). Choose
r≤ ε/(3B_m), δ0≤min(m0/2, ε m0/(6 B_m)), and r small enough B_0 H_r≤δ0.
Then q_r=(Ω−(Ω−S q_r))/S is positive real and lies in [m0/2,2 M0 e^{βn}]. Let B_q=2e^{5βn}, t_q=1−m0/(2B_q)=1−e^{-9βn}/4∈(0,1). Reciprocal polynomial
R_D(u)=B_q^{-1} Σ_{j=0}^D(1−u/B_q)^j,
uniformly |1/u−R_D(u)|≤(2/m0)t_q^{D+1} on that interval. Choose integer D large enough
(2 M0 B_m/m0) t_q^{D+1}≤ε/3.
Explicit D+1≥log(6 M0 B_m/(m0 ε))/(−log t_q). This can be astronomically large; no efficient algorithm claim.

Since ψ−Ω p_r/q_r=(ψ−Sp_r)−(Ω−Sq_r)p_r/q_r,
||ψ−Ω p_r/q_r||₂≤B_m r+(2δ0/m0)B_m≤2ε/3.
Define actual observable g_ψ=p_r R_D(q_r). Gauge invariant (both spin polynomials invariant; reciprocal polynomial preserves invariance). Then
||ψ−Ω g_ψ||₂≤2ε/3+M0 B_m sup|1/q_r−R_D(q_r)|≤ε.
This uses physical vacuum correctly: vector Ω g, not mere raw L² polynomial. No division by unknown pointwise ψ, and reciprocal approximates a strictly positive finite polynomial q_r.

## Leaf 8 — one fixed finite-dimensional hierarchy detects the entire low subspace

Each SU2 spin matrix element is polynomial of degree k−1 in fundamental quaternion coordinates/entries (symmetric tensor representation). If k_max(r) maximum retained one-link dimension, p_r,q_r have per-link degree ≤k_max−1, and g_ψ=p_r R_D(q_r) per-link degree ≤(D+1)(k_max−1). Let ᶜ_{r,D} be finite-dimensional gauge-invariant Haar polynomial space with this degree cap. It contains g_ψ for every ψ low, with r,D chosen once per (n,β,a,m,ε). In physical observable Hilbert, projection onto Ω ᶜ gives
sup_{ψ∈ℒ_m,||ψ||=1} dist(ψ,Ω ᶜ)≤ε;
equivalently ||Π_{Ω ᶜ} ψ||≥sqrt(1−ε²).
This is near-full recovery of whole finite low spectral subspace, not just one chosen eigenmode. For ψ⊥Ω, replace g by g−∫g dπ. Orthogonal projection removing Ω from residual decreases norm, so same approximation error and centered observable. The polynomial space contains constants and is closed under centering. This gives actual nonzero overlap needed by backward detection criterion at every finite cutoff, but degree/support may grow extremely with n,β, and all-time common decay for this enlarged class is not proved.

## Leaf 9 — exact thick path support and actual sector obstruction

Define W_L(x,e)=product of L consecutive oriented fine link holonomies along direction e from x, L fixed physical thick length in fine units. Include W_{L+1}(x,e) and W_L(x+e,e) for selected x,e. Exact noncommuting identity
U_e(x)=W_{L+1}(x,e) W_L(x+e,e)^{-1}.
Gauge transforms telescope endpoint factors; RHS transforms g_x U_e g_{x+e}^{−1}. Thus any polynomial invariant of a finite set of fine links can be expressed by products/contractions of these thick path labels with support enlarged at most (L+1)a along path directions. If include both pairs at all starts/directions, whole fine sigma-field recovered exactly; no hidden complement of gauge-invariant algebra at fixed slice. This is constructive **full coverage, not dimension reduction**. Path families overlap; joint law algebraically constrained/singular relative to independent coarse product Haar. Existing independent-prefix twist proof cannot be transferred to this overlapping joint algebra. Using selected starts only recovers corresponding selected fine links via identity, not arbitrary low-mode data. Union of individually controlled charts does not imply jointly generated observable product decay.

Independent actual periodic center symmetry obstruction (also workbench coverage): SU2 Z₂ one-form transformation multiply links crossing nontrivial dual sheet by −I; complete plaquette action unchanged, simultaneous temporal transfer commutes, Ω even by uniqueness. Every contractible local Wilson loop and product thereof center-even, whereas winding Wilson loop gives nonzero gauge-invariant center-odd sector, orthogonal to all Ω times such contractible loop algebra. Hence no proof every potentially low finite-volume eigenmode is detected by contractible thick local observables alone; odd energy not asserted gapless, requires independent flux-sector coercivity or winding observables. Related nonlocal sectors may exist; continuum local vacuum reconstruction selection distinct from full finite-volume J.33 target.

## Leaf 10 — actual local spectral regularity and first still-open reduced coverage leaf

For actual full fine-slice Doob P=T/(λ0) under Ω transform, source derivative along one fine link unit Lie generator: source spatial half factor and Ω(source) derivative constants cancel in conditional score. Temporal Wilson score magnitude ≤β per unit direction (normalized trace derivative bounded by generator norm), so conditional score covariance op ≤β² on each individual link. For low physical invariant observable f=ψ/Ω, let h=P^{-1} f on same E≤m subspace. Then f=Ph and by conditional covariance Cauchy
∫||∇_e f||² dπ ≤ β² E Var(h(Y)|X)=β²(||h||²−||f||²) ≤ β²(e^{2am}−1)||f||².
This is actual volume-independent single-link angular regularity for whole low subspace, without assuming gap. Differentiability follows from smooth positive finite transfer kernels and finite low subspace; gradient metric unit SU2.

Changing one source fine link in 3D spatial slice changes at most 4 spatial plaquettes half-weighted and one temporal factor, each defect difference ≤2, so raw kernel ratio ∈[e^{-6β},e^{6β}]. Eigenrelation gives same Ω ratio bound for two source values differing that link. Conditional π density on that one link relative Haar has sup/inf ratio ≤e^{12β}. Unit S³ Haar PI constant 1/3 (first Laplace nonzero eigenvalue 3); density comparison yields conditional constant ≤e^{12β}/3. Thus for any low mode
E_π Var(f|all links except e)≤(e^{12β}/3) β²(e^{2am}−1)||f||².
This gives a *conditional* deletion/recovery estimate for selected single links when its constant happens small. At typical weak-coupling β→∞ and many eliminated links, crude estimate does not suffice: exp(12β) and sum over volume/cutoff-many variables can destroy smallness. Need actual improved conditional angular PI or multi-coordinate approximation with uniform overlap of physically relevant low modes. The raw Fourier support count in Leaf 3 is volume-degenerate, and finite degree hierarchy in Leaf 8 may involve all links. No proof of minimally supported renormalized local/thick observation exists here.

Backward interface: a common physical-time exponential decay rate on a detecting gauge-invariant algebra (incl appropriate winding or independent odd-sector coercivity) excludes low eigenvalues if each low eigenmode has nonzero overlap with at least one tested observable; uniform overlap coefficient is not logically necessary for exact all-time rate. Our finite hierarchy yields explicit positive overlap at each cutoff, even near-full for chosen huge degree, but common decay for this enlarged/overlapping algebra and actual continuum observable recovery remain open. Full finite-volume J.33 complement, reverse budgets and continuum construction remain distinct.

References to collaboration: W2-STATIONARY-ACTION-BOUND.md (9375a0646aeecb6cf2cc1ecb9cc4aabde87ff3e6), FORWARD-BACKWARD-PINNED-SCORE-MEETING.md, workbench coverage 412dc82 (fine Doob gradient/Casimir and center-sector obstruction). Original conditional preprint [Spectral Convergence and Continuum Gap Persistence in Yang-Mills Theory](https://arxiv.org/abs/2612.30552). Exact mathematical finite derivations only.
