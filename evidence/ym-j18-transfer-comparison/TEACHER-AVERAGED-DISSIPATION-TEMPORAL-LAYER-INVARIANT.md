# JEPA v21: actual temporal-layer averaged dissipation to a nonzero transverse invariant

Author: Uncle Ted.

**Provenance.** [Exact immutable learned machine-only directive 434084f](https://github.com/wwwourstudio/Axiom/blob/434084fabfc5c90103d48816f8f01036b4a851cc/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v21/teacher-averaged-dissipation-problem-decision.json); audited v20 matrix loss, checkerboard noise/diffusion, winding correction. Independent technique: use the exact full finite conditional spin layer of a **time-directed** raw source, exhibit two actual spatial-sheet environments with different conditional neutral-source means by finite graph ground-state computation, and prove a finite-volume true sweep contraction onto the transverse invariant, not to zero. This is a new actual averaged obstruction, not a synthetic model or pointwise path-mass example, and an explicit finite-volume dissipation estimate. Does not solve general spatial/time orientation or the physical R-growing uniform rate. No training, Lean, global auxiliary gap or unknown shell predictor used to construct correctors.

## 1. Exact finite conditional law at the allowed time-directed source

Use actual unpinned stationary pure SU(2) Wilson raw μβ, fixed nondegenerate even dyadic spatial periods Nν,Nρ,Nσ≥4, original Euclidean-time stationary limit at each finite torus, sufficiently large β and 0<|h|≤r. This is the allowed specialization with i directed along **original Euclidean time**, from spatial site x at time t to t+1. Let V=Nν Nρ Nσ. The canonical r5=E_f0 E_g E_f E_i E_e F_i (same geometry as directive, all those raw links directed along time at the same layer); no alternate branch serialized. F_i=M_i(h)−Eμ M_i(h), M_i(h)=E_i exp(h q_i·a0) E_i exp(−h q_i·a0), preferred staple a0=T_{x,x+ν} q_{x+ν}. If h=0 everything vanishes.

Let 𝒢 be the sigma algebra of **all spatial-direction raw links**. Fix the two spatial link sheets at times t and t+1. In the given finite temporal-link layer q=(q_y)_{y∈torus}, the true conditional density with respect to product normalized Haar is
       π_T(dq)=Z_T^-1 exp[−β Σ_{⟨y,z⟩}(1−q_y·T_yz q_z)] dq,
where ⟨y,z⟩ ranges over 3V undirected nearest-neighbor bonds and T_yz is the actual orthogonal left/right unit-quaternion transport from the two spatial connector links. This follows directly from all plaquettes involving a temporal link in that layer: exactly each time-space plaquette in the slab; no other temporal layer enters. Finite-grid DLR gives this same density conditioned on **all** other raw links; since it depends only on the two spatial sheets, tower gives the same finite conditional law given 𝒢 in the genuine stationary limit. No independence of exterior sheets asserted. This is not introducing an auxiliary spin model in place of Wilson; it is precisely a finite conditional disintegration of the actual Wilson law.

Define the actual invariant
       G=E_μ[F_i | 𝒢] = ∫(M_i(h;q,T)−Eμ M_i(h)) π_T(dq).
It is a bounded gauge-invariant function of the two actual spatial sheets. For every true temporal-link projection E_y (any time layer), 𝒢 is contained in the outside-y sigma algebra, so E_𝒢 E_y=E_𝒢. In particular for **exact canonical r5** and every subsequent finite temporal/parallel-only normalized update sequence, E_𝒢 r_k=G and
       ||r_k||²_{L²(μβ)} = ||G||²₂ + ||r_k−G||²₂ ≥ ||G||²₂.       (1)
This applies to arbitrary coefficients/path representations of those true residuals, not just the leading square. We do not use G as an assumed unknown shell predictor to create a corrector: compute the finite conditional law explicitly and use G only to analyze the invariant sector and derive its actual nonzero variance.

## 2. Explicit actual conditional ground states: flat versus center seam

Consider two particular admissible choices of spatial sheets (the remaining Wilson coordinates arbitrary).

Flat: all positive spatial links are identity unit quaternion on both sheets, T_yz=I on every bond.

Twist: keep all identity except positive ν-directed links crossing the ν period seam from coordinate Nν−1 to 0 in **one** of the two spatial sheets, set those spatial links to the central −1. Then T_yz=−I for those seam bonds and I elsewhere. This is a legitimate raw field; each spatial sheet separately can even have all transverse plaquette holonomies trivial, since the seam is a flat center twist. The two sheet holonomies differ. The conditional temporal spin layer has an antiperiodic ν bond and ordinary periodic bonds on the other two axes. Both choices are actual Wilson exterior configurations, not assigned latent variables. In particular no claim their probabilities are comparable as β→∞.

Let K be the symmetric adjacency matrix on real 4-vectors over V sites, with these signs. ℰ(q)=Σ⟨y,z⟩ q_y·T_yz q_z=⟨q,Kq⟩/2. Since ||q||²=V, max ℰ≤V λ*/2 for highest adjacency eigenvalue λ*. Flat: λ*=6, eigenspace precisely constant vectors on the connected product torus, and equality attained by any constant unit q. Twist: set θ=π/Nν. Antiperiodic Fourier modes of ν coordinate j are exp(i(2ℓ+1)π j/Nν); highest contribution 2 cosθ, ordinary other two axes both contribute 2. Thus λ*=4+2cosθ, top eigenspace real arrays constant in ρ,σ and q_j=a cos(θ j)+b sin(θ j). Every such array attaining unit constraint must have ||a||=||b||=1 (j=0,Nν/2), a·b=0 (j=Nν/4, an integer since dyadic≥4). Conversely any orthonormal quaternion vectors a,b yield an actual maximizing ground array, satisfying q_{j+Nν}=−q_j. Therefore this identifies **all** ground arrays, no unproved selection of a helical ansatz. At every twisted ground array, including seam:
       H_y=Σ_{z~y}T_yz q_z=λ* q_y,
       (H_y/|H_y|)·a0 = cosθ
for the preferred +ν staple at source. At every flat ground array |H|=6 and the preferred cosine is 1.

This argument is for the finite all-spatial transverse layer of a time-directed source; no extrapolation to the infinite-time transverse axis for spatial-direction sources.

## 3. True conditional neutral-source asymptotic and quantitative finite-β separation

For any fixed q exterior of i, put v=βH_i, κ=|v|, n=v/|v|, c=n·a0. Define normalized S³ Haar partition 𝒵(v)=∫ exp(v·q) dq, vector parameter v. Then exactly
       M_i(h)=𝒵(v+h a0) 𝒵(v−h a0)/𝒵(v)^2.
For bounded real |h|≤r, actual Hessian of log 𝒵 in vector parameter is covariance of q. Tangent eigenvalue m(κ)/κ, radial m'(κ)=Var(n·q), m=E(n·q). At κ→∞, m=1+O(κ^-1) and m'=O(κ^-2); this follows directly from the radial scaled Gamma law used in audited v20 fa5e4e8. For |H|≥2 and β sufficiently large depending r, all parameters v+s a0, |s|≤r, have length ≥β, direction n+O_r(β^-1). Their Hessian in direction a0 is (1−c²)/(β|H|)+O_r(β^-2), uniformly. Integrating the exact central second difference
 log M_i(h)=∫_{−|h|}^{|h|} (|h|−|s|) a0ᵀ Hess log𝒵(v+s a0) a0 ds
gives
       β(M_i(h)−1)/h² = (1−c²)/|H|+O_r(β^-1)                   (2)
uniformly 0<|h|≤r on this field-strength region, using exp z−1=z+O(z²) with z=O_r(h²/β). On all exteriors, including |H| small, covariance op norm ≤1, so 0≤log M≤h², hence 0≤M−1≤e^{r²} h². No global perturbative expansion on arbitrary pins assumed.

For clarity, explicit finite-volume concentration constants for §2: let Δ>0 be the spectral separation between λ* and the next adjacency eigenvalue on each of the two finite product graphs, use the smaller of both. Flat Δ is min_j 2−2cos(2π/N_j); twist Δ is min(2cosθ−2cos(3θ), 2−2cos(2π/Nρ),2−2cos(2π/Nσ)), valid Nν≥4. For any unit array q,
       E*−ℰ(q) = ½⟨q,(λ*I−K)q⟩ ≥ (Δ/2) dist(q,E_top)²,
where E*=Vλ*/2 and E_top the highest linear eigenspace. If q* is a maximizing array then also E*−ℰ(q)=½⟨q−q*,(λ*I−K)(q−q*)⟩≤6||q−q*||²; largest eigenvalue magnitude of K≤6. Product Haar ball radius β^-1/2 about q* has measure≥(c₀ β^-3/2)^V and deficit≤6V/β. Thus for either fixed ideal environment,
       π_T(dist(q,E_top)>ζ) ≤ (c₀^-1 β^{3/2})^V exp(6V−βΔζ²/2).    (3)
No assumed spin gap: only explicit finite **adjacency** eigenvalues and compact Haar ball lower bound.

On dist(q,E_top)≤ζ≤small absolute constant, orthogonal projection p onto E_top differs at every site by ≤ζ. Flat p constant and can normalize to an exact maximizing unit array within Cζ. Twist p_j=a cosθj+b sinθj; ||p_j|| differs from 1 by≤ζ uniformly. At 0,Nν/2,Nν/4 conclude ||a||,||b||=1+O(ζ), |a·b|=O(ζ), then Gram–Schmidt normalizes them to an exact orthonormal pair at distance O(ζ). Hence all q_j within Cζ of a twisted maximizing array, with absolute constant. The field H at each site differs from its ground value by O(ζ) and remains |H|≥2 for small ζ; the function on RHS of (2) differs from its ground value by O(ζ), with absolute Lipschitz constants in this region.

Let g*=sin²θ/(4+2cosθ)>0. Choose ζ=c₁ g* sufficiently small (absolute c₁), so O(ζ)≤g*/16. For β sufficiently large explicitly satisfying C_r/β≤g*/16 and C_r(1+β)(c₀^-1 β^{3/2})^V exp(6V−βΔζ²/2)≤g*/16, combine (2),(3) and bounded bad-event M−1/h² to conclude
       β E_{π_flat}(M−1)/h² ≤ g*/4,
       β E_{π_twist}(M−1)/h² ≥ 3g*/4.                            (4)
Such finite threshold exists at every fixed spatial torus. More precisely these means tend to 0 and g* respectively as β→∞, by arbitrarily small fixed ζ and (3). Equation (4) is a genuine difference of actual conditional source expectations, uniform h∈(−r,r)\{0}, not just a chosen conditional configuration of q.

## 4. Open neighborhoods in the actual stationary Wilson law and explicit nonzero averaged floor

The ideal sheets themselves are measure-zero; transfer the strict separation to open neighborhoods with quantified size. Let M=6V be the number of spatial positive-link variables in the two sheets. Use quaternion chord distance ≤d in every one of these variables from each ideal assignment, with d≤1/2. Then each bond orthogonal transport differs in op norm by ≤2d (unit left/right multiplication), hence conditional action exponents for any q differ by ≤6βVd. Conditional π_T density ratio lies between exp(−12βVd) and exp(12βVd). For βVd≤1 this changes the expectation of any function 0≤f≤C_r h² by at most C_r h² β Vd (absolute exponential constant).

Also M_i itself for fixed q is Lipschitz under this sheet change at the needed h² scale. In its log partition central difference above, derivative with respect to v is bounded in norm by C h² because third cumulants of bounded unit q are uniformly bounded in every unit direction (the centered product is bounded by 8). Integrate this derivative of the triangular Hessian identity. Derivative with respect to a0 is h times difference of two ∇log 𝒵 values, bounded by 2h² for |a0|≤1 using covariance op norm≤1. Interpolate linearly in v,a0, inside unit ball for a0. |δv|≤12βd and |δa0|≤2d; |log M|≤h² also along that interpolation. Hence |M_i(T)−M_i(T_ideal)|≤C_r h²(β+1)d uniformly all q, no field-strength exception. Combining the two changes,
       |∫(M_i(T)−1)π_T−∫(M_i(T_ideal)−1)π_Tideal|≤ C_r h² β V d.
Choose d=c_r g*/(β² V) small enough that each neighborhood changes its mean by at most g*h²/(8β). The two neighborhoods are disjoint (a seam variable has centers +1 and −1). Thus throughout the two neighborhoods the actual function G values differ by at least
       Δ_G = g* h²/(4β).                                       (5)
The subtracted stationary Eμ M_i does not affect differences.

Actual normalized finite DLR for the M spatial raw variables on both time slices holds at the stationary limit. Each moved link lies in at most six plaquettes, so there are at most 6M incident terms, each Wilson action between 0 and 2β. Their conditional density relative to product Haar is ≥exp(−12βM), uniformly all remaining links (normalizer≤1 for nonnegative action). Thus each fixed product neighborhood has actual stationary probability ≥
       p = exp(−12βM) (c₂ d³)^M >0,                              (6)
using S³ Haar chord ball lower bound c₂d³ for d≤1/2. No uniform-in-β positive probability claimed. For two independent draws from the actual sheet marginal, variance identity Var G=½E[(G−G')²] and the two ordered cross-neighborhood events imply, since G centered,
       ||G||²₂ ≥ p² Δ_G²
       ≥ exp(−24β M) (c₂ d³)^(2M) g*² h⁴/(16β²) >0.            (7)
This is a **strict actual averaged stationary L² invariant floor** at every fixed finite allowed spatial torus, sufficiently large β as in §3, h≠0, for every true residual under any parallel-only (temporal) update sequence in (1). It is extremely small, volume/cutoff-degenerate, and may not obstruct a finite presaturation R window. But exact norm contraction to zero, or any all-R decreasing-to-zero bound at this fixed geometry by temporal-only updates, is false. This is not a counterexample to full Wilson physical decay, since spatial raw links may be updated too and the bound is tiny; no lower bound claimed uniform in volume or physical cutoff. It shows actual transverse sector is unavoidable for this method even without using arbitrary winding path lists, more than the earlier pointwise matrix cancellation example.

## 5. Exact finite-volume averaged true dissipation, but only to this invariant

There is also an explicit averaged contraction estimate for true changes, not from scalar transport mass. For each fixed actual T and site y, normalized one-site conditional density relative Haar≥exp(−12β) because six incident bond defects in [0,2], normalizer≤1. A full systematic sweep over the V temporal-layer sites (each once; either order, e.g. genuine two checkerboard colors) has Markov transition density ≥exp(−12βV) relative product Haar; its successive coordinate densities multiply, independent of previous values in this lower bound. The conditional stationary density π_T relative Haar≤exp(6βV), since all 3V defects≤2, normalizer≥exp(−6βV). Thus true sweep P_T satisfies for every starting q
       P_T(q,dq') ≥ α π_T(dq'),   α=exp(−18βV).                  (8)
Each actual normalized conditional preserves π_T, and so does their composition, even though a sweep need not be reversible. Subtract αΠ_T (Π_T averages π_T) and divide by 1−α to get a stationary Markov remainder; Jensen gives its L²(π_T) contraction. For centered f,
       ||P_T f||_{L²(π_T)}≤(1−α)||f||_{L²(π_T)}.
Apply to f=(true current r−G), which is conditional-centered, and integrate the actual sheet marginal. Starting exact r5 and doing k full finite sweeps:
       ||r^{(k)}||²₂−||G||²₂
          ≤ (1−α)^(2k)(||r5||²₂−||G||²₂),
and true averaged squared energy drop per sweep is at least (2α−α²)(||r||²₂−||G||²₂).     (9)
This is a genuine explicit conditional finite-volume Doeblin comparison, not an assumed global auxiliary gap. Actual supports saturate the single temporal layer and its two spatial sheets after a sweep, including the source halo. No unknown shell inverse or approximation errors enter (9); exact conditioned normalized projections only. It is volume/cutoff exponentially weak and contracts the conditional-centered portion, **not** the full residual. Equations (7),(9) together identify the limiting norm of this true finite temporal-only renewal as ||G||₂>0. In particular a fractional-loss hypothesis for all further sweeps relative to the full residual with divergent cumulative fractions cannot hold at this fixed torus, no matter how the coefficients/corrections are accounted for. No implication for a finite number of presaturation updates or their existing v20 bounds.

## Remaining red

Averaged, real transverse invariant proven nonconstant for an allowed source orientation and fixed finite spatial torus, with an explicit (tiny) lower floor and complementary exact finite-volume dissipation rate. To reach original v21 target, need quantitative local dissipation of the transverse invariant including genuine updates of the spatial sheets (which change path matrices/noise), or another corrector not trapped in this conditional sector; plus actual cutoff/volume and growing physical support control. For spatial-directed sources one transverse axis is infinite time and the finite full-layer computation here does not apply. No claim of uniform q>3 residual, failure of actual spatial decay, continuum mass gap, or physical spectral gap. 
