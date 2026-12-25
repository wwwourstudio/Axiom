# JEPA v22: genuine collective mixed residual dissipation through a two-scale slab sweep

Author: Uncle Ted.

Provenance: exact saved learned [v22 problem-only directive 7689e8c4](https://github.com/wwwourstudio/Axiom/blob/7689e8c40e3d3b6fd549502f6b2042f9b7722402/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v22/teacher-mixed-residual-problem-decision.json). Independent worker chose a true conditional time-layer product contraction, an actual spatial-sheet conditional variance comparison to product Haar (only as reference for a bound, not a substituted update), and cross-term control by a genuine ordered spatial sweep. Analytic proof, no native Lean or new training.

**Result (actual finite-slab collective theorem):** for the time-directed source specialization, any centered actual residual supported in a finite space-complete time slab admits an explicit mixed sweep of all its temporal layers followed by all its spatial sheets, with a strictly positive quantitative **full true residual fractional loss**, including its collective transverse conditional mean. Every operation is a genuine raw one-link conditional projection, no approximation error or unknown global layer mean needed for the algorithm. This gives an exact recursive mixed sweep with linearly growing temporal support and explicit factors depending on spatial volume, β and number of sheets. The guaranteed factors are exponentially small and summable with depth, so no physical-scale or spatially local polynomial decay.

## 1. Actual law and canonical residual, not alternate branches

Use actual unpinned stationary SU(2) Wilson raw μ on fixed finite even dyadic spatial torus periods≥4 (V spatial sites), then stationary original Euclidean-time limit. Specialize the source raw link direction to original time, permitted in v22. Canonical r₅=E_f0 E_g E_f E_i E_e F_i with exact prescribed parallel time links, source F_i=M_i(h)−EμM_i(h), fixed 0<|h|≤r (h=0 trivial). All E_l genuine normalized one-link DLR orthogonal projections, preserving constants and μ. Canonical r₅ depends on one time-link layer and its two adjacent spatial sheets; all five previous updates in that layer. This is the specialized geometry verified in v21 exact temporal-layer invariant (ea3dde2/independent audit c3afd742). No alternate sixth/eighth branch and no assumed flat/spatial independence.

Write 𝒢=σ(all raw spatial-direction links), P_𝒢 conditional expectation. For an arbitrary centered bounded actual function r supported on all spatial sheets times a,…,b (time width w=b−a+1≥2) and temporal links in layers between them (a,…,b−1), set
```
G_r=P_𝒢 r, H_r=r−G_r.
||r||₂²=||G_r||₂²+||H_r||₂².
```
For r=r₅, G_r=G=P_𝒢 F_i (prior temporal projections preserve it). The v21 proof of nonconstant G at fixed sufficiently large β and spatial torus is inherited, but not needed as a quantitative lower assumption here. The reduction below controls both pieces even if one is zero, and can be applied to the actual changed r after mixed sweeps, with G_r updated conceptually rather than held fixed. We never need to evaluate P_𝒢 as an update or an unknown shell predictor.

## 2. True time-layer product and conditional-centered temporal loss

A fixed time-link layer between two adjacent spatial sheets has actual conditioned normalized Gibbs law π_T of the V raw time quaternions q_x, with 3V mixed plaquettes; all field matrices determined by the two true spatial sheets. Each plaquette uses temporal links only in its one time layer, so conditional on all spatial links the finite collections of different time layers factor into their actual explicit π_T's. This follows from finite DLR integration and tower, including stationary original-time limit. No independence of spatial sheets or unconditional temporal layers asserted. In particular if r uses finitely many temporal layers and spatial sheets, G_r uses **only those same sheets**, albeit possibly all spatial sites on them; exact finite conditional integrations over the relevant layers show this.

For fixed two-sheet field T, prior checked v21 Doeblin comparison for a genuine sweep over each of the V temporal sites once:
- Every true normalized one-site conditional density relative Haar is at least exp(−12β) since at most six incident Wilson defects in [0,2].
- Sequential sweep kernel relative product Haar at least exp(−12βV); this is a product of successive true conditional densities (not independent draws).
- Target π_T density ≤exp(6βV). Thus sweep kernel K_T≥α π_T, α=exp(−18βV) for every T.
- Since all one-site kernels preserve π_T, residual kernel (K_T−αΠ_T)/(1−α) stationary Markov and conditional L² contractive by Jensen. Hence K_T on π_T-centered functions has norm≤1−α.
These are uniform finite-volume actual estimates, not a claim of global auxiliary Gibbs gap.

Apply one such temporal sweep to **each active layer** a,…,b−1, with fixed site order. Conditioned on 𝒢 their laws are product and each operator acts on its own factor. The joint product operator on functions centered under that entire conditional product has norm≤1−α, *independent of number of layers*. To verify: for each layer split Hilbert factor into constants and its zero-mean subspace; their tensor product gives orthogonal ANOVA decomposition by nonempty subsets for joint-centered functions (finite subset of layers). Each K_T preserves constants and centered subspace, acting with norm≤1−α on the latter and ≤1 on every factor. Product preserves all mutually orthogonal subset components, norm≤(1−α)^{|subset|}≤1−α on each nonempty. Tensor argument or iterated conditional expectation applies first to finite products and by L² closure. Integrate over actual spatial marginal. If r'=T_sweep r then
```
r'=G_r+H', P_𝒢 H'=0,
||H'||₂≤(1−α)||H_r||₂,
||r||₂²−||r'||₂²≥a_T||H_r||₂²,
a_T=1−(1−α)²=2α−α².
```
This stage makes no claim changing collective G_r. Time sweep is actual sequence of projections within the same slab, no new spatial sheets needed because those layers' conditionals use just adjacent sheets.

## 3. Genuine transverse collective variance lower comparison

Let B consist of **all positive spatial raw links on sheets a,…,b**, count M=3V w. G_r is a function of this finite set and centered under its true marginal. For each ℓ∈B, Q_l=I−E_l actual spatial raw projection including both temporal and spatial staples; its conditional law is not the conditioned spatial marginal's single-link law. Need a lower bound on its action on G_r, not a putative private-link gain.

For any finite set J of raw links (in particular spatial links), exact conditional density given all other raw links relative product Haar is bounded
```
exp(−12β |J|) ≤ density ≤ exp(12β |J|).
```
Indeed at most 6|J| incident elementary plaquettes changing, each defect in [0,2], so conditional unnormalized factor in [exp(−12β|J|),1], normalize; overlaps only reduce count. This holds for every true fixed exterior by compact finite DLR and hence also for the actual marginal by averaging. Importantly this is only a comparison inequality; **no Haar substitution is performed as a physical update**.

For fixed outside ℓ, variance is infimum over scalar constants of mean squared deviation. The actual one-link conditional density floor yields
```
Var_ℓ^μ(G_r) ≥ e^(−12β) Var_{Haar,ℓ}(G_r).
```
The right side depends only on B\{ℓ}, since G_r uses only B; although actual law at ℓ depends on temporal links, this comparison holds for every such exterior, then average μ. Marginal density bound on those M−1 spatial links gives
```
||Q_ℓ G_r||₂²≥e^(−12β M) E_{Haar,B\{ℓ}} Var_{Haar,ℓ}(G_r).
```
Product Haar tensorization of variance says the sum over ℓ∈B on the right (without factor) ≥Var_{Haar,B}(G_r). This follows from orthogonal ANOVA over the independent reference product: each centered component involving a nonempty coordinate subset counted once per index in its subset; equivalently usual martingale decomposition. It is applied ONLY to the Haar reference bound. The actual marginal upper density bound on B gives Var_μ G_r≤e^(12β M) Var_{Haar,B} G_r by choosing Haar mean as constant in actual variance infimum. Hence
```
Σ_{ℓ∈B} ||Q_ℓ G_r||₂² ≥ δ_B ||G_r||₂²,
δ_B=exp(−24β M).                                      (G)
```
This is genuine **collective spatial energy of the exact conditional layer mean**, not a noise-only or private-link statement. In particular when prior G nonzero there is true positive spatial conditional dissipation, averaged in actual μ. It is a coarse but explicit finite-region bound; no uniform spatial-scale constants.

## 4. Control interference with conditional-centered component and exact ordered spatial sweep

At r'=G_r+H' after temporal sweep, direct sum L² triangle and ||Q_l||≤1 yield
```
(Σ_{ℓ∈B}||Q_ℓ r'||₂²)^1/2
 ≥ max(0, √δ_B ||G_r||₂−√M ||H'||₂).                  (C)
```
Thus a lower bound on G cannot be inferred as a gain for arbitrary r' without controlling H'; (C) explicitly accounts for this cross-component cancellation.

Perform a genuine spatial sweep through every ℓ∈B once in any fixed order ℓ₁,…,ℓ_M. Starting v₀=r', v_j=E_{ℓ_j}v_(j−1). Define d_j=||v_j−v_(j−1)||₂=||Q_{ℓ_j}v_(j−1)||₂. Exact total spatial sweep loss L_S=||v₀||²−||v_M||²=Σ_j d_j² by orthogonal projections. To relate it to the initial loss sum in (C), for each j use
```
||Q_{ℓ_j}v₀||₂ ≤ d_j+||v₀−v_(j−1)||₂
               ≤ Σ_{l≤j} d_l ≤ sqrt(j) sqrt(L_S).
```
Therefore
```
L_S ≥ 2/[M(M+1)] Σ_{ℓ∈B}||Q_ℓ r'||₂²
    ≥ 2/[M(M+1)] (max(0,√δ_B||G_r||−√M||H'||))².
```
No currently chosen spatial kernels assumed commute. The actual fields can change after preceding spatial updates; this telescoping inequality is valid for the true ordered projections and exact changed residuals, without treating initial loss measurements as actual later losses. The factor M² is deliberate coarse safe accounting. Sweep is finite, explicit, fixed order; it does not compute the unknown collective projection as a corrector.

## 5. Full actual mixed-cycle fractional loss

Combine time sweep then spatial sweep; both are true orthogonal-projection compositions, no approximation errors. Let G=||G_r||, H=||H_r|| and a_T,δ_B as above. If
```
H² ≥ (δ_B/(4M)) G² ,
```
the temporal stage already removes at least
```
a_T H² ≥ a_T δ_B/(4M+δ_B) ||r||²
       ≥ a_T δ_B/(5M) ||r||².
```
Otherwise ||H'||≤H<√δ_B G/(2√M), so (C) and spatial sweep loss give
```
L_S ≥ [δ_B/(2M(M+1))] G²
    ≥ [2δ_B/(5M(M+1))] ||r||² ,
```
since δ_B≤1, M≥1 and G²≥(4/5)||r||² under this case. Cases cover all r (including H=0 or G=0; zero residual trivial). Hence with S_sweep actual ordered spatial composition,
```
|| S_sweep T_sweep r ||₂² ≤ (1−η_{V,M,β}) ||r||₂²,
η_{V,M,β}= (2e^(−18βV)−e^(−36βV)) e^(−24βM)
                                      / (5M(M+1)) >0 .
```
This is an actual averaged *whole residual* norm loss, including collective transverse contribution and its cross terms with temporal-centered part. It is deliberately a finite-volume/cutoff bound, not near-optimal. It requires no examination of a private transverse link, no assumption that a private link reduces G, no equality of norm to transported quadratic energy and no neglect of winding/noise terms. All changes of actual path matrices and noise, if residual represented that way, are contained exactly in the actual projections rather than approximated. The theorem uses actual functions, not leading Φ/Z. The only reference product is a density-comparison inequality for the spatial energy and a genuinely conditional temporal product following action factorization.

## 6. Explicit growing-slab support and exact cumulative error

Starting exact canonical r₅ at a=t, b=t+1, apply the mixed cycle above. Each time sweep stays within spatial sheets [a,b] and corresponding temporal layers because every temporal-link conditional uses only that layer and its two adjacent sheets. The spatial sweep updates only sheets in [a,b]. A spatial link's incident plaquettes can involve spatial links in same or neighboring sheets and temporal links in immediately adjacent time slabs. Thus the union of its genuine halo extends spatial support to [a−1,b+1] and temporal layer starts to a−1,…,b. Because all updated sites lie in original B and no additional outside spatial sites updated in this sweep, repeated incidence expansion within one cycle does not grow beyond that one-layer halo. Actual output function is supported on the wider slab. At next step reapply the theorem to that exact new centered residual with updated G_r conceptually; the collective spatial conditional component changes, not frozen by spatial steps.

Let R_j denote exact residual after j mixed cycles (R_0=r₅), then slab width w_j=2+2j and M_j=3V(2+2j) suffice. At every cycle time-sweep layers all within current slab, spatial sweep all current sheets, literal finite fixed coordinate orders. Exact cumulative error zero (no leading approximation used); prior conditional differences use previous actual uncentered local composition of M−1 as bounded gauge-invariant U, with cancellation of mean constant, and tower kills every difference for raw shell Λ_R containing all visited sites and their full halos. For the time-directed specialization full spatial torus is included, so this is meaningful only once all three transverse spatial axes fully fit/saturate the permitted shell. It is not a spatially local interior construction on a large unsaturated torus and does not address spatial-directed source with infinite-time transverse axis.

Explicit exact norm bound
```
||R_J||₂²≤||r₅||₂² ∏_{j=0}^{J−1}(1−η_{V,M_j,β})
       ≤ C_r |h|⁴ β^-4 exp(−Σ_{j<J}η_{V,M_j,β}).
```
The guaranteed η factors are extremely small and decay exponentially in V β and slab width. Their sum over growing J is finite for fixed V,β. Therefore the above recursive exact mixed dissipation **does not force residual to zero** at arbitrarily large time-slab radius, and certainly not q>3 physical uniformity. The theorem does remove the fixed-time-only collective obstruction as an exact invariant for these mixed updates, but its guaranteed cumulative loss is insufficient to prove decay. Need substantially stronger actual spatial energy estimate for evolving G_r (e.g. avoid entire M density comparison), better localized temporal-centering and mixed commutator/coupling control in unsaturated volumes, or a distinct true corrector. No assumed unknown whole-shell expectation/inverse or uniform global auxiliary gap. The finite-volume scalar Doeblin constant is inherited openly, not a physical-scale claim.

## Scope / relation

The v21 time-only proof showed nonconstant G at fixed finite torus and large β and exact layer-centered contraction. This v22 result supplies an actual collective spatial energy lower comparison on G_r and rigorously controls interference with H_r in the **whole** mixed residual through the true ordered sweep; distinct from earlier private transverse-link full/noise-only local gains. It is exact finite slab recursive mixed norm decrease with explicit volume, cutoff, support and no cumulative approximation errors, but summable factors and fully saturated transverse geometry. No closure of general mixed transported path family, arbitrary spatial-direction source or winding perturbative estimate, admissible physical q>3 cutoff/radius bound, higher CT, physical-time gap or continuum mass gap.

Independent sibling CHIP also derived the same genuine slab Haar density comparison/conditional tensorization mechanism (with pre-temporal repetitions to control G). Count shared collective slab comparison once. The distinct contribution here is the one-temporal-sweep two-case total residual estimate with an ordered spatial sweep, no need to pre-center to prescribed tolerance. Do not count these as consecutive mixed-cycle gains or infer a stronger G-only decrease from the one-cycle bound.
