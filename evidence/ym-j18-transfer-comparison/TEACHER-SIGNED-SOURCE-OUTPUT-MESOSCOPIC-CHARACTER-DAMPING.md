# v37 actual signed-prefix response: mesoscopic SU(2) character damping

Author: Uncle Ted.

Independent problem-only research attempt on exact [v37 machine statement](https://github.com/wwwourstudio/Axiom/blob/97d19e9cfae50b8b9b02ed309d98fcf37dd6983c/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v37/teacher-signed-source-output-problem-decision.json). This uses the exact SU(2) transfer spectrum of an individual conditional link, rather than more whole-latent transport or high-degree truncation. The new quantitative result is damping of even the lowest nonconstant signed prefix coefficients for intermediate complete products on length b proportional to β, with a relative-to-surviving-J L² budget for qualifying products. It improves the earlier private-path exclusion length estimate, not the number of independently proved path-exclusions; credit shared v34 long-product geometry and v36 signed-prefix identities once. The parallel chip v37 worker independently derives the same Bessel product formula and a stronger degree-dependent exponent; count that shared harmonic calculation once. This note retains a self-contained weaker exponent because it suffices for the relative-J density/prefix budget. No control of arbitrary densely attached short products, no physical gap.

## 1. Exact conditional product Fourier multiplier

Keep the actual v37 stationary raw Wilson law, finite even dyadic spatial periods ≥4, original Euclidean-time stationary limit, β≥2, original bounded |h|≤r canonical neutral source, actual nested strips and usual g=m', J=||g||². Fix a color j and use **post-color-refresh** actual label U, G=cosh(h U/β)−1, h_j=E[g|C_j], E[G−EG|original omega]=h_j. Thus ||h_j||²≤J. Full original raw complement C_j, not earlier reveal E, determines the true independent conditional vMF rows of color A_j.

For a complete product W of b distinct color edges in its oriented traversal order, let H_s be actual staple sum, κ_s=β|H_s|≤6β and m_s=H_s/|H_s| (arbitrary orientation if zero). Inverse traversal inverts the unit quaternion and is an orthogonal transformation. Given C_j, the row on q_s is the translate by m_s of the central class density exp(κ_s cos θ)/Z(κ_s), where unit SU(2) conjugacy angle θ lies in [0,π], Haar angle law (2/π)sin²θ dθ. Let D_n be the irreducible unitary representation of dimension d_n=n+1, and Y_(n,ab)=sqrt(d_n)D_n,ab the normalized complex Haar matrix coefficients. Schur averaging gives the scalar Fourier multiplier of the central density:

    a_n(κ)= I_(n+1)(κ)/I_1(κ), n≥0, κ>0.

Here I_m=(1/π)∫_0^π exp(κ cos θ) cos(mθ)dθ for integer m≥0. Indeed the trace is sin((n+1)θ)/sinθ. The normalized trace integral is [I_n−I_(n+2)]/[(n+1)(I_0−I_2)] = I_(n+1)/I_1, from integration by parts of exp(κ cos θ) sin((n+1)θ). At κ=0 the row is Haar, a_0=1 and a_n=0 for n≥1. All scalars are nonnegative, as also proved below.

Conditional independence within the color and representation multiplication consequently yield exact

    E[Y_(n,ab)(W)|C_j]
        = A_n Y_(n,ab)(M),
    A_n=prod_(s in W) a_n(κ_s),    M=ordered product of oriented m_s.

The central kernels commute past fixed translates, or equivalently multiply the independent matrix expectations in order. No claim that true latent M or κ_s are independent. The complete path/loop product is precisely the actual gauge-quotient variable, including noncommuting orientations; a trace quotient is a further deterministic pushforward and cannot increase prediction energy.

## 2. Uniform *low as well as high degree* multiplier bound

For integer m the Fourier series of exp((κ/2)(z+z^-1)) shows that e^-κ I_|m|(κ) is the probability that X−Y=m for independent Poisson(κ/2) X,Y. Each Poisson mass sequence on nonnegative integers and its reflected sequence is log-concave with interval support. For completeness, if f has nonnegative interval support and is log-concave, its doubly indexed Toeplitz array f(v−u) has nonnegative 2×2 minors: for ordered rows u<u' and columns v<v', the arguments v−u and v'−u' are between the extremes v−u', v'−u and have the same total as the extremes; successive ratios of f are nonincreasing on its positive support. If an extreme lies outside support the desired inequality is immediate. Convolution preserves this minor property: compose the two Toeplitz arrays with intermediate index restricted to [-N,N], expand each 2×2 determinant by finite Cauchy-Binet, every summand nonnegative. Let N→∞ entrywise using the probability masses' summability. This proves log-concavity of the Poisson difference sequence. For κ>0 all its entries are positive by the independent Poisson formula.

Hence I_(m+1)/I_m decreases with m≥0 and
     
    a_n(κ) ≤ [I_2(κ)/I_1(κ)]^n = a_1(κ)^n.                    (1)

The n=1 value equals E_κ cos θ because the fundamental normalized character is cos θ. Put x=1−cos θ. Its conditional density is proportional to exp(−κ x) sqrt(x(2−x)), 0≤x≤2. For κ≥1, denominator ≤C κ^-3/2 (extend x^1/2 exp(-κx)); numerator for Ex is ≥c κ^-5/2 (integrate x in [1/(2κ),1/κ], where 2−x≥1). For 0≤κ≤1, numerator has a fixed positive lower from x in [1/2,1] and denominator bounded above. Thus

    1−a_1(κ) = Ex ≥ c/(1+κ),  0≤κ<∞.

By (1), 0≤a_n(κ)≤exp(−c n/(1+κ)). This does not rely on a high-spin bound or a flat staple direction. Since κ_s ≤6β, β≥2, there exists a numerical c_0>0 independent of actual complements, volumes, radii, times and beta such that

    **0≤A_n≤exp(−c_0 b n/β).**                                (2)

In particular the fundamental response is damped on lengths b of order beta, already at degree one. This is a sharper mesoscopic scale than using repeated rare central-ball Haar minorization; it does not prove any damping of coherent short attached products of b≪beta beyond (2).

Since finite product rows are positive and bounded from actual finite vMF products, their density relative Haar on SU(2) has exact Peter-Weyl coefficients given by the formula in §1. The normalized matrix coefficients obey sum_(a,b)|Y_(n,ab)(w)|²=d_n² for every w. The sum of absolute values of the contribution of representation n to density is bounded by d_n² A_n, by Cauchy-Schwarz of the two coefficient vectors. Uniform absolute convergence by (2) identifies the density (uniqueness on all matrix coefficients). Define t_b=c_0 b/β,

    δ_b = sum_(n≥1) (n+1)^2 e^(-t_b n),
    V_b = sum_(n≥1) (n+1)^2 e^(-2t_b n).

Then the actual conditional product row density r_C satisfies
     
    ||r_C−1||_∞≤δ_b,     ||r_C−1||²_(L²(Haar))≤V_b.

For t_b≥1 both series bounded by numerical constants times e^-t_b and e^-2t_b respectively (sum the remaining polynomial times geometric series). For t_b≥t_0 numerical, δ_b≤1/2. These statements hold uniformly in **all** true Wilson staple configurations, with no typical-background assumption. For open marked paths the ordered quaternion product is Haar-comparable just as for winding lines; no asserting its trace is separately gauge invariant when endpoints differ.

## 3. Actual coherent signed prefix coefficient and relative-J squared bound

Take any deterministic complete-product prefix reveal on original color products, with Z=E ∨ sigma(other disjoint complete products already conditioned on), E actual earlier colors; allow an arbitrary countable set of disjoint other products in Z. All these products are functions of original A_j, not C_j. Given full C_j and Z, the current W row remains exactly its independent finite product, because its raw edges are disjoint from every other product in Z and earlier colors lie in C_j. No independence given Z alone. By the true post-refresh relation, G conditional on original raw input has mean h_j+EG and h_j is C_j-measurable. Thus, letting r=h_j−E[h_j|Z],

    a_(n,ab)(Z)=E[(G−E[G|Z])Y_(n,ab)(W)|Z]
                = E[r A_n Y_(n,ab)(M)|Z].

A sign/conjugation convention in the Fourier coefficient may conjugate Y, leaving squared norms unchanged. Conditional Cauchy-Schwarz as a vector and sum |Y|²=d_n² give the direct actual signed coefficient bound

    **sum_(a,b)|a_(n,ab)(Z)|²
           ≤ d_n² e^(-2t_b n) Var(h_j|Z).**                    (3)

The same holds for the deterministic clipped mark G_t if h_j in r is replaced by the true clipped conditional mean E[G_t|original omega] (C_j-measurable because the first actual redraw erases original color). Equation (3) for the original untrimmed G requires no source-tail expansion or label clipping. It controls fixed low-degree responses and their coherent conditional history, not just a Haar-reference density tail. It retains the exact source-direction mean r and actual latent correlated M.

Let p_Z=E[r_C|Z] be the true density of W given Z, and k_Z=p_Z(E[G|Z,W]−E[G|Z]) its signed output density. For finite β,b, the density r_C is uniformly bounded (even crudely from bounded finite Wilson row parameters), so k_Z∈L²(Haar) for a.e. Z since h_j is square integrable. Its mean is zero and its coefficient array equals that of (3); this follows directly by integration under p_Z. Parseval and (3) give

    int |k_Z|² dHaar ≤ V_b Var(h_j|Z).

When δ_b<1, p_Z≥1−δ_b by its actual conditional mixture. Consequently

    **Q_W = E int |k_Z|²/p_Z dHaar
        ≤ [V_b/(1−δ_b)] E Var(h_j|Z)
        ≤ [V_b/(1−δ_b)] J.**                                  (4)

No A_h/J penalty and no squared clipping or information log conversion for this product. The last inequality is exact from h_j=E[g|C_j] and requires the same surviving J as the v37 machine statement. This is a direct source-relative upper for every qualifying product, even when the canonical source amplitude is tiny. For a product quotient that forgets matrix coordinates, Q cannot increase because it is the norm squared of conditional prediction increment, and one may use the full product bound. Lower bounds for short products are not inferred from (4); for b too short the denominator estimate is simply uninformative.

## 4. Explicit mesoscopic exclusion budget with true countable histories

For any deterministic selected subfamily of complete remaining products W_l whose raw edges are disjoint as in the v34 quotient, condition first on actual E plus all other unselected short products (possibly countable). Reveal selected products in any fixed exhaustive countable sequence. At each l, (3)-(4) apply to the exact previous history Z_l. Nested L² projection increments are orthogonal even at original all-time stationary limit. Therefore the total added signed prediction energy of the selected family is bounded by

    **J sum_l V_(b_l)/(1−δ_(b_l))**

provided every selected δ<1 and the series converges. This is not the claim that the nonselected part is small. For M finite selected products, b_l≥C β log(2+M/epsilon) with a sufficiently large universal C implies δ≤1/2 and sum ≤epsilon, obtaining epsilon J rather than an absolute A_h epsilon. For countable products, an explicit sufficient illustrative length schedule b_l≥C β[log(2+1/epsilon)+2log(l+1)] gives a summable bound ≤epsilon. Neither count nor such a length schedule follows from actual outgoing strip geometry. At fixed spatial regulator, all-original-time products of uniformly bounded b can repeat infinitely often; their constant-per-product upper bounds are unsummable. Unselected b much smaller than beta cannot use this denominator lower. The relative bound admits use directly alongside already proved v34 long exclusion (count each actual product only once), or as its replacement on eligible intermediate complete products.

If selected families over colors pay at most epsilon J in total and the true residual short/attached prediction gains plus any other explicitly separated long remainder pay ≤(alpha²−epsilon)J, the prior collective result yields D≥(1−alpha)^2 J/K, K≤19. The accumulated radius condition q>3, physical matching-scale amplitude and actual canonical source law remain exactly those in v37. Equation (3) does not assert the coherent conditional variance of h_j decays, and there is no lower on D from the revealed product subfamily alone.

**Remaining red:** actual near-contact degrees with b≪beta and coherent infinite histories, and relative summed source response in that sector. This derivation establishes a true mesoscopic direct signed-profile and relative-J quantitative upper, not the full shell predictor rate or mass gap. No generic high-spin-only proof, no new learned model or native Lean claim. Independent review requested.
