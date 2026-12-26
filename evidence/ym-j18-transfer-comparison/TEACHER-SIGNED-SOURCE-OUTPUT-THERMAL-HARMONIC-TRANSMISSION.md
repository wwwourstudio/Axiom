# Exact thermal product harmonics and surviving-source-relative tails
Author: Uncle Ted.

Independent v37 proof attempt on [actual immutable machine-selected problem](https://github.com/wwwourstudio/Axiom/blob/97d19e9cfae50b8b9b02ed309d98fcf37dd6983c/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v37/teacher-signed-source-output-problem-decision.json). Inherit the true coherent complete-product prefix derivation d7771adb / audit 48a5602d. New: exact thermal harmonic transmission of arbitrary actual conditional staple directions on genuine complete products, and a **J-relative** (not just original source-scale A_h) high-degree error through the actual post-refresh tower. No low-degree capture/smallness, no physical rate or training claimed.

## 1. Exact single-link multiplier, no high-temperature assumption

SU(2) with normalized Haar is the unit quaternion S³. Write actual conditional vMF density p_(κ,m)(q)=exp(κ m·q)/Z(κ), κ=β|H|≤6β, m=H/|H| for κ>0; choose arbitrary m at κ=0. On real degree n Haar spherical harmonics, normalized spherical convolution by this central radial density multiplies by

    λ_n(κ)=I_(n+1)(κ)/I_1(κ)  (κ>0),
    λ_n(0)=0 for n≥1, λ_0=1.                                (1)

For completeness the spherical average on degree n is scalar by rotational invariance of the kernel and the irreducibility of degree n harmonic space; evaluate its normalized zonal harmonic at the pole. On S³ the zonal polynomial is U_n(t)/(n+1), U_n(cos θ)=sin((n+1)θ)/sin θ, normalized at t=1. This follows also by the zonal spherical harmonic ODE (1−t²)y″−3t y′+n(n+2)y=0 and normalization. Haar radial density in θ∈[0,π] is (2/π)sin²θ. Thus the numerator before normalizer equals (I_n−I_(n+2))/(n+1), where I_k(κ)=(1/π)∫ exp(κ cos θ)cos(kθ)dθ for integer k. Integrate derivative of exp(κ cos θ)sin((n+1)θ) over 0,π to get I_n−I_(n+2)=2(n+1)I_(n+1)/κ. The denominator I_0−I_2=2I_1/κ. This proves (1), including the limit at zero by Haar orthogonality. Equivalently evaluate zonal convolution on any Y_n: E[Y_n(q)]=λ_n(κ)Y_n(m).

Useful elementary quantitative multiplier bound: the integral representation for integer ν≥1 is

    I_ν(κ)=(κ/2)^ν/[√π Γ(ν+1/2)]
             ∫_(-1)^1 exp(κt)(1−t²)^(ν−1/2) dt.

It follows by termwise exponential series, odd terms vanish, integrate even powers with the beta integral and obtain the standard positive series I_ν=Σ_(k≥0)(κ/2)^(ν+2k)/(k!(ν+k)!). Under the probability with this tilted weight let R_ν=I_(ν+1)/I_ν. The ratio of integrals is κ E_ν(1−t²)/(2ν+1), which equals E_ν t by integration by parts of exp(κt)(1−t²)^(ν+1/2) (zero boundary). R_ν≥0 by symmetric weight and κ>0, and 1−t²≤2(1−t). Hence

    R_ν ≤ 2κ/(2κ+2ν+1).
    λ_n=∏_(ν=1)^n R_ν ≤ exp[−n(n+2)/(2κ+2n+1)].            (2)

Indeed log(1+x)≥x/(1+x) and Σ_(ν=1)^n(2ν+1)=n(n+2). No asymptotic Bessel estimate, no flat field assumed.

## 2. Exact true complete-product transmission on arbitrary staple fields

Use original actual color j, full raw complement C_j, earlier original reveal E. Given C_j the genuine selected color links are independent true vMF, and the post-color source label U_j is independent of original color. Consider a remaining complete product W_l with b_l≥1 distinct raw selected edges, any deterministic orientation/inversion and C_j-measurable unit connectors as in inherited true geometric quotient. Products are disjoint in selected raw inputs. Let M_l(C_j) be the ordered product replacing each selected raw q_s by its oriented staple mode m_s, retaining the actual connectors and inversion. This is the complete product of actual mode directions, not the mean of the random product. Conditional on C_j, integration of one selected link in degree n harmonic of W_l is spherical convolution after left/right multiplications or inversion (orthogonal isometries preserving degree). It replaces that link by its mode and multiplies by (1); repeat for every distinct link. Thus exactly, for any fixed orthonormal real Haar degree n harmonic Y_(n,k),

    E[Y_(n,k)(W_l)|C_j] = a_(l,n)(C_j) Y_(n,k)(M_l(C_j)),
    a_(l,n)=∏_(s in path l) λ_n(β|H_s|).
    0≤a_(l,n)≤exp[−b_l n(n+2)/(12β+2n+1)].                 (3)

Actual inverse orientation changes m similarly, and multiplication by fixed noncommuting unit quaternions does not change the multiplier. At zero staple field, degree n≥1 vanishes by (1), so arbitrary choice of m harmless. A complete product followed by a quotient can be evaluated by lifting its actual function to raw product; (3) here is for true raw product harmonics used in the coherent-prefix representation, not simultaneous harmonics of overlapping products. No claim of independence of different actual M_l conditioned only on E.

The bound is already meaningful for short attached products: degree n∼√β is thermally attenuated, and longer b reduces cutoff, without invoking eligible private-long-chain Haarization or generic high-spin examples. It does not assert any degree fixed as β→∞ becomes small.

## 3. Coherent signed prefix response: surviving J replaces A_h in its tail

Write g=m_R′, J=||g||², h_j=E[g|C_j], G=cosh(h U_j/β)−1 on the actual post-refresh experiment. Exact inherited E[G−EG|original Ω]=h_j. Enumerate genuine disjoint complete products W_l of the remaining short/attached sector retaining all original times. Z_l=E∨σ(W_1,...,W_(l−1)), true prior-prefix information (not full complement). Since U_j independent original color given C_j, and W_l uses raw links disjoint from all previous products, given C_j and Z_l the conditional row for W_l remains the true K_l(H) and is independent of G. Therefore for n≥1 the actual signed source coefficient of v36 is exactly

    c_(l,n,k)(Z_l)
      = E[(G−E[G|Z_l])Y_(n,k)(W_l)|Z_l]
      = E[(h_j−E[h_j|Z_l]) a_(l,n)(C_j)Y_(n,k)(M_l)|Z_l]. (4)

Check the second equality carefully: first use conditional independence to replace Y by its C_j conditional mean (3) while retaining G and Z_l; then the multiplier/test and Z_l are original data, so the original-input conditional source identity replaces G by h_j+EG, and E[G|Z_l]=E[h_j|Z_l]+EG. Direct tower replacing G before conditional averaging Y alone would not justify replacing Y subsequently if h_j were not C_j-measurable; here it is. No fresh no-color direct replica or source field substituted.

Addition theorem in Haar normalization: Σ_(k=1)^((n+1)²) Y_(n,k)(m)²=(n+1)² for any m (constant by orthogonal invariance, integral equals dimension). By conditional Jensen on the vector of coefficients in (4),

    E Σ_k |c_(l,n,k)|²
      ≤ (n+1)² E[ (h_j−E[h_j|Z_l])² a_(l,n)² ]
      ≤ J (n+1)² exp[−2 b_l n(n+2)/(12β+2n+1)].          (5)

The final bound uses orthogonal projection ||h_j−E[h_j|Z_l]||²≤||h_j||²≤J. In contrast to the v36 generic thermal tail C_r A_h t_n², this is explicitly **relative to the surviving predictor J**, independent of how tiny J/A_h is. The prior factorial Taylor estimate can also be retained; the stronger of the two scalar tails used per degree, and the same tower allows a J-relative generic Taylor estimate as well. Do not count these alternatives as serial gains. n=0 absent by actual centering.

## 4. All-original-time explicit degree exhaustion

For actual q_l conditional prior density of W_l given Z_l, signed density k_l=q_l(E[G|Z_l,W_l]−E[G|Z_l]) has exactly the coefficients (4). Define L_l=Σ_(1≤n≤N_l,k) E|c_(l,n,k)|², and

    T_N(β,b)=Σ_(n>N)(n+1)² exp[−2b n(n+2)/(12β+2n+1)].
    E||k_l||²_Haar ≤ L_l + J T_(N_l)(β,b_l).               (6)

This is actual Parseval with zero mean, not changing the conditional source law. An explicit summable thermal cutoff follows: with B=1+β≥1, n(n+2)/(12β+2n+1)≥c min(n²/B,n). For example use denominator ≤15 B for 1≤n≤B and ≤15 n above B. Splitting exponent in halves and using b≥1, sum of polynomial times exp(−c min(n²/B,n))≤C B^(3/2) by Gaussian sum on n≤B and geometric sum n>B. Monotonic min gives

    T_N(β,b) ≤ C B^(3/2) exp[−c b min(N²/B,N)].

For target 0<δ_l≤1, choose M_l=log(C′ B^(3/2)/δ_l)≥1 and

    N_l ≥ C″[√(B M_l/b_l) + M_l/b_l], N_l integer≥1,

then T_(N_l)≤δ_l. b_l is actual deterministic complete product length. This can require far fewer degrees than the earlier O(β+log(1/δ)) Taylor cutoff at moderate error. It still grows with cutoff or prefix length, and no computational work bound is asserted.

Use the independently verified actual density trim (not reproving a separate physical gain): Q_l=E∫k_l²/q_l and true low-density event q_l<ε_l has probability ≤ε_l; actual thermal source L^(2p) moment bound gives

    Q_l ≤ L_l/ε_l + J T_(N_l)(β,b_l)/ε_l
                   + C_r A_h ε_l(1+log(1/ε_l))⁴.

Choose ε_l=ε/(l+1)² and T_(N_l)≤ε_l² using the explicit cutoff above. Sum all true coherent prefixes, whose conditional expectation increments are orthogonal, and apply L² martingale convergence to the countable genuine original-time sequence. Then

    **||E[h_j|E,W_S]−E[h_j|E]||²
       ≤ Σ_l L_l/ε_l + C J ε
                         + C_r A_h ε(1+log(1/ε))⁴.**       (7)

This isolates a J-relative spectral truncation error distinct from the remaining A_h absolute density trim. Alternatively avoid the latter by using the genuine per-product q_l≥e^(−12β) and choose T_N≤η e^(−12β)/(l+1)²; then the true total gain ≤e^(12β)ΣL_l+CηJ, a possible cutoff-expensive alternative. Neither establishes the needed actual low-degree weighted sum smallness. For q>3 physical matching one must still prove actual Σ L_l/ε_l ≤ compatible fraction of J after actual long/coherent remainder and density trim, and true cumulative D≥κJ budget. The main new exact control concerns the true source-signed thermal high-degree component, **not** the entire surviving low-order component. No truncating all original times, no coefficient independence or transport cost smallness assumption. Actual matching renormalized trajectory, cap, hidden and continuum remain red.
