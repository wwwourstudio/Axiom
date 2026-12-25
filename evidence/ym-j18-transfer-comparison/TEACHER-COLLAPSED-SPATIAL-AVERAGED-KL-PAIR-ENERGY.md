# JEPA v23: actual averaged posterior overlap and nonlinear collapsed spatial energy comparison

Author: Uncle Ted.

Provenance: exact actual saved learned [v23 problem-only directive 40b0f7e5](https://github.com/wwwourstudio/Axiom/blob/40b0f7e5c927a8e03caac4153bd79a5d6521f764/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v23/teacher-collapsed-spatial-problem-decision.json). Independent worker chose the symmetric relative entropy of two true conditional temporal-slab laws under the actual collapsed spatial pair distribution and genuine weak-coupling defect moments. Analytic proof, no native Lean or new training.

**Result:** a volume- and cutoff-uniform positive inverse moment of the exact posterior overlap kernel K_c(s,s′), averaged under the actual spatial marginal pair law. This yields a stronger *nonlinear* actual local and aggregate raw spatial dissipation comparison to collapsed marginal energy for the true evolving conditional-centered source, using its inherited Lp moment amplitude. It avoids the uniform exp(−4β) local factor when collapsed energy is not extremely small relative to that amplitude, and does not require short-chord dominance. A collective collapsed variance estimate, growing-radius support and physical cutoff budget remain open; no marginal spectral gap or mass-gap claim.

## 1. Exact law and true pair space

Use actual unpinned stationary weak-coupling SU(2) Wilson raw μ_β at fixed finite even dyadic spatial periods≥4 followed by original Euclidean-time stationary limit. Original-time-directed source specialization allowed by the machine directive. Fixed 0<|h|≤r (h=0 trivial). Start exact canonical r₅=E_f0 E_g E_f E_i E_e F_i with e,f,g,f0 as specified; no alternate sixth/eighth serialization. For any subsequent actual finite composition of normalized raw link conditional projections starting at r₅, set r_cur its true centered residual, 𝒢=σ(all spatial raw links), g=P_𝒢 r_cur, u=r_cur−g. No assumption g is localized to a small halo, independent spatial field, or a known correction.

Fix a positive spatial raw link s on a sheet and condition on the true other-spatial-link exterior c. Its genuine spatial marginal conditional is ν_c(ds). Given all spatial links, the two adjacent temporal slabs have actual conditional density p_s(T) relative product Haar; they factor given spatial links, not in general after averaging s. Earlier audited v22 exact pair [7515ad1e/audit 1a5fc8c8] gives
```
K_c(s,s′)=∫ p_s(T)p_s′(T)/bar p(T) dT,
bar p(T)=∫ν_c(ds)p_s(T),
||Q_s g||₂²=E_c[½∫ν_c(ds)ν_c(ds′) K_c(s,s′)|g(s,c)−g(s′,c)|²],
Q_s=I−E_s (actual raw).
```
All normalized true slab laws and posterior kernel unchanged. The corresponding old uniform chord lower K≥sech⁴(β||s−s′||/2) is valid, but only order one at chords O(β^-1). Our argument uses the exact K and the actual law of pairs rather than assuming such chords carry the energy.

Denote the actual collapsed pair distribution
```
dP_s(c,s,s′) = dμ_spatial,other(c) ν_c(ds)ν_c(ds′).
```
Each marginal (c,s) or (c,s′) is exactly the true spatial marginal of μ. Product conditional pair sampling given c is the usual two-copy variance identity, not independence of actual neighboring spatial links.

## 2. Exact symmetric KL of the two normalized adjacent-slab laws

At fixed c, the conditional p_s(T) is an exact finite probability density exponential family in unit quaternion s. Each of the two adjacent slabs has exactly one mixed plaquette containing s. For fixed temporal configurations and c, the two normalized trace terms can be written s·a₁(T), s·a₂(T), with unit quaternion transformed staples (inversion of s, if convention demands, is linear orthogonal and absorbed into these directions). Other terms of the two slab energies are independent s. Spatial-only factors are already in ν_c, not p_s. Thus
```
p_s(T)= exp(β s·B(T)) p_base(T)/Z_c(s),
B(T)=a₁(T)+a₂(T),  ||B||≤2.
```
Here p_base is a positive reference density depending c, β and all unaffected temporal plaquettes, not assumed Haar; Z_c(s) true normalizer. This is exact even when the actual transverse background has holonomy or winding. Define m_s=∫ B(T)p_s(T)dT. The exact symmetric relative entropy of the normalized conditional laws is
```
J= D_KL(p_s||p_s′)+D_KL(p_s′||p_s)
 = β(s−s′)·(m_s−m_s′) ≥0 .
```
Derivation: log density ratio equals β(s−s′)·B plus log normalizer difference, which cancels in the sum. This uses the actual normalized two-slab product, not an approximation to its changing partition functions.

The old Cauchy–Schwarz posterior comparison K≥(∫sqrt(p_s p_s′))² and Jensen under p_s give
```
∫sqrt(p_s p_s′)=E_{p_s} exp[-½ log(p_s/p_s′)]
                           ≥ exp[-½ D_KL(p_s||p_s′)].
```
Therefore exact
```
K_c(s,s′) ≥ exp[-D_KL(p_s||p_s′)] ≥ exp[-J].
```
To improve the average local cost, we now bound actual moments of J rather than its worst spherical diameter.

## 3. Volume-free exponential moment of J in the actual collapsed pair law

Use the audited stationary no-log elementary deficit tail from v8 f63aa051, valid uniformly spatial volume for actual β≥2 and dyadic periods after stationary temporal limit:
P(d_p≥t)≤C_* exp(−βt/8), d_p=1−ReTr U_p/2. Consequently fix a₀=1/16 (<1/8); integrating the tail gives E exp(a₀ β d_p)≤C₀, constant uniform in β and plaquette location/orientation. Dependent sums of a fixed number of defects handled by Hölder; no independence asserted.

For s select one elementary **spatial** plaquette in a different spatial direction through it. Its other links are fixed by c, so its normalized trace equals s·a(c) for unit quaternion a(c) determined by those other links (orthogonal inversion conventions as above). This works on all nondegenerate spatial periods≥4. Then actual pair chord d=||s−s′|| obeys
```
d² ≤ 2||s−a||²+2||s′−a||²
   = 4[d_p(s,c)+d_p(s′,c)] .
```
Each deficit on the right has exactly its true raw Wilson marginal distribution under P_s, since both (c,s) and (c,s′) have correct actual spatial marginal. Hölder gives
```
E_{P_s} exp(θ β d²)≤C₀  for θ≤a₀/8.
```
This in particular bounds average pair chord at natural scale β^-1/2, but does not assert all dissipation there.

For the two **mixed** actual affected plaquettes define d_j(s,T)=1−s·a_j(T). Put e_s=m_s−2s. Conditional Jensen and elementary unit chord identity yield
```
||e_s||²=||E_{p_s} [(a₁−s)+(a₂−s)]||²
        ≤4 E_{p_s}(d₁+d₂).
```
The actual coupling of (c,s) and T∼p_s is exactly μ on these local variables. Convex Jensen for exponential, then Hölder for the two actual mixed deficits, gives
```
E_{c,s} exp(θ β ||e_s||²)
 ≤ E_{μ} exp(4θ β(d₁+d₂)) ≤ C₀
                     for θ≤a₀/8.
```
The same for e_s′ under P_s, despite dependence through c. This controls fluctuations of conditional mean *averaged over true spatial exterior and link*, not uniform fixed-pin alignment.

Since m_s−m_s′=2(s−s′)+e_s−e_s′,
```
0≤J≤β[3d²+(||e_s||²+||e_s′||²)/2].
```
Use weighted Hölder with coefficient weights 3,1/2,1/2 summing to4 and preceding θ₀=a₀/8. At a=θ₀/4=a₀/32=1/512 (or smaller), this proves
```
E_{P_s} exp(a J) ≤ C₀ .                                (J)
```
The constants are independent of spatial volume, β≥2, spatial link s, time sheet and its orientation. In particular
```
E_{P_s} K_c(s,s′)^(-a) ≤ C₀,
P_s(K_c(s,s′)<e^-L)≤C₀ e^-aL for L≥0.                (K)
```
If K infinite, take inverse zero; finite positive slab densities make K well-defined in the stated finite conditional geometry. This controls the exact posterior kernel on the **actual** pair measure even as β grows, unlike a bound using maximal possible chord and β. It is not a uniform posterior-overlap lower at every c,s,s′ and does not imply high-affinity pairs dominate an unbounded arbitrary function's variance.

## 4. Genuine comparison for the actual evolving source amplitudes

Let A_h=|h|⁴β^-4. Prior actual v9 source moment estimate (de88929 and audit) gives for each fixed p<∞, ||F_i||_{2p}≤C_{p,r}|h|²β^-2 under μ: the fixed-real h local mgf Taylor and actual conditional variance moments are uniform spatial volume. All our true raw or block conditional projections and P_𝒢 are contractions on L^{2p}, preserve centering. Hence for the actual evolving residual and g=P_𝒢 r_cur, ||g||_{2p}≤C_{p,r}|h|²β^-2 regardless number and order of actual updates. On P_s, each endpoint g has exactly this marginal, so
```
( E_{P_s} [ (|g(s,c)−g(s′,c)|²/2)^p ] )^(1/p)
           ≤ C_{p,r} A_h .
```
This is a genuine amplitude bound for the target source and its exact projected residuals, not generic uniform boundedness of arbitrary functions.

Let e_s=E_c Var_{ν_c}g =E_{P_s}|Δg|²/2 be the collapsed marginal site's energy. L_s=||Q_s g||₂² is exact raw spatial site's loss. Fix L≥0 and p>1. On J≤L, K≥e^-L. On complement use Hölder with (J):
```
E_{P_s} [½|Δg|² 1_(J>L)]
 ≤ C_{p,r} A_h exp[-a(1−1/p)L].
```
Thus the genuine exact kernel yields
```
**L_s ≥ e^-L [e_s − C_{p,r} A_h exp(-a(1−1/p)L)]_+.**    (T)
```
Where relevant e_s comparable to source amplitude, this gives a positive order-one local comparison constant (choose L fixed large enough), not exp(-4β). If e_s is polynomially small relative to A_h, choose L logarithmic in β to get a polynomial loss factor. If e_s exponentially tiny, no such improvement guaranteed. This addresses the actual low-overlap tail including its correlation with g differences; it never assumes relevant variance on short chords.

More explicitly put a′=a(1−1/p)>0, θ=1/a′. Take C≥max(C_{p,r}, actual e_s/A_h upper bound), fixed. For e_s>0 choose L=(1/a′)log(2 C A_h/e_s)≥0 so the subtractive term ≤e_s/2. Then
```
**L_s ≥ c_{p,r} A_h^{-θ} e_s^{1+θ},**
c_{p,r}=(1/2)(2C)^(-θ)>0 .                              (NL)
```
e_s=0 trivial; h=0 original zero separately. Constants are extremely conservative (e.g. p=2 gives θ=1024) but independent cutoff and volume. They arise from actual defect exponential moments, not an assumed collapsed spectral gap. This nonlinear bound may be combined with the old uniform linear e^-4β factor by taking maximum. It is not a uniform stronger linear comparison for every g.

For any finite set B of M spatial links, sum (NL) and convexity:
```
Σ_{s∈B} ||Q_s g||₂² ≥ c_{p,r} (M A_h)^(-θ)
                              (Σ_{s∈B} e_s)^(1+θ).        (AG)
```
Alternatively use common truncation directly in (T):
Σ L_s ≥ e^-L[Σ e_s−C_{p,r} M A_h e^-a′L]_+.
These are quantitative actual aggregate bridges beyond exponential local energy comparison, with explicit dependence M, source amplitude, no assumed support localization. A lower bound on collective collapsed energy Σ e_s relative to g or full residual remains needed; we do not claim this nonlinear bridge repairs whole-slab Haar's exponential-in-M estimate.

## 5. Connection to actual mixed projection loss and its limits

For any actual residual r_cur=g+u, direct-sum Hilbert triangle and norm-one projections give
```
(Σ_{s∈B}||Q_s r_cur||₂²)^(1/2)
 ≥ ( sqrt(Σ L_s)−sqrt(M)||u||₂ )_+.
```
Thus if actual marginal spatial energy E_B=Σ e_s is known, this yields explicit sufficient full-residual spatial bound
```
Σ ||Q_s r_cur||² ≥
   ( sqrt(c_{p,r}(M A_h)^(-θ) E_B^(1+θ))−sqrt(M)||u|| )_+².
```
No claim g-only gain serially adds, and no assumption u small. For a fixed deterministic sweep over B, actual ordered projection squared loss at least 2/[M(M+1)] times this initial sum, by the verified v22 telescoping/Pythagoras inequality. It applies after real changed kernels, so accounts for spatial changes to actual transverse fields/means and subsequent updates. Each corrector uses the preceding exact normalized local conditional composition of M_i−1, bounded gauge invariant. All support is fixed source plus actual incident raw halo of chosen updates; outside tower exact for containing shell.

In the time-directed fully finite-layer case where r_cur is supported on finitely many full slabs and bounding sheets, actual temporal sweep may reduce u by conditional product finite-layer contraction α=e^-18βV per multi-layer sweep, preserving g. It can be used to satisfy above cross-term criterion if a quantitative lower E_B is available or to consume H energy directly. This uses exact temporal conditional product, not independent spatial environment. No need to compute g as a corrective action. If g may be genuinely collective (initial G on full sheets) and B must include all full sheets, the old Haar tensorization factors remain exponentially weak, and applying (AG) to such a tiny lower estimate may be weaker than old direct bound. Distinct improvement is the local/aggregate exact posterior-overlap bridge when actual marginal energy is not astronomically small, with explicit source moment cost and no short-chord dominance assumption. For unsaturated finite local B, relation (AG) needs no localization of g itself, but collective variance control by B energy is an additional physical question.

## Remaining gates / scope

Actual exponential moment of symmetric-KL and inverse posterior overlap derived from true spatial+mixed local defect moments and exact normalized conditional laws, not a model of independent exterior. Finite-time conditional update stability and true source Lp amplitudes prevent an arbitrary concentration of difference energy on low-overlap pairs without paying explicit tail cost. However the actual localized/collective collapsed spatial marginal energy vs total evolving residual remains unproved; (NL) is nonlinear source-amplitude comparison, not uniform global gap. No exponentially-free physical whole-volume tensorization, no physical-radius/error accumulation or cutoff budget to achieve q>3. Spatial-directed source with infinite original-time transverse coordinate has different geometry; this two-slab exact reduction only for time-directed specialization. No physical nondecay theorem, unknown whole-shell conditional inverse, higher CT, physical-time gap or continuum mass gap. Shared v22 posterior identity and finite mixed sweep are inherited and counted once; new result is actual averaged J/K moment and weighted-energy comparison.

Independent sibling CHIP derived the same normalized-slab symmetric-KL/inverse-overlap-moment mechanism. Count that shared physical comparison once. The truncated-pair optimization and explicit aggregate (T)/(NL)/(AG) above are one formulation using the actual projected source Lp amplitude; compare constants/alternative interpolations without claiming an extra serial gain. No superiority to another independent bound asserted without exact common assumptions.
