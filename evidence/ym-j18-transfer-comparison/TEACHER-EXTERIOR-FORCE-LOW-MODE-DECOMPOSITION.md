# Teacher successor exterior force problem: actual residual gradient and extremely-low-mode decomposition

Author: Uncle Ted.

**Provenance:** exact learned-teacher problem-only successor, pre-frozen registry 1920e09c41f9a0425ae562609f8c500d43b65fb1, FORCE proxy score 0.2811744920025052, no new native learner state. Exact successor decision trace Axiom 5fbfc7a06a47b11df7c9790ce5f1e983c3bac9aa, `evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v2/teacher-successor-problem-decision.json`. Problem: "Need independent actual exterior force mean covariance / full denominator comparison (or other full physical retained gap criterion)." Context accepted independent-audited path-conditional force-class gate bef6238 (audit 1ce77077) and gauge-cycle covariance note 3c50637. This is independently chosen worker-authored differentiated-convolution/spectral localization argument, not model-prescribed method or automated proof; proxy not physical success probability.

**Status:** genuine volume-uniform high-exterior-mode residual estimate, relative to actual force denominator for any bounded-color active path group and direct full original spread covariance decomposition. Residual overlap with extremely low actual exterior diffusion modes remains OPEN; no full force AT, physical transfer gap, continuum mass gap or native new Lean proof.

## 1. Actual geometry and original spread without trimmed endpoint remainder

Standard finite nondegenerate periodic SU(2) Wilson lattice, source retained independent G.7 straight spatial paths of length L on one time slice, β=O(log L) in amplification regime. Build conflict graph on retained path family: join paths if a fine plaquette contains one edge of each. Within one straight path no elementary plaquette contains two collinear consecutive edges. Distinct straight paths can share plaquette only when incident near their coarse vertices (parallel paths separated ≥L transversely, perpendicular paths meet near coarse endpoints; source time slice only). Thus maximal conflict degree bounded by fixed lattice coordination independent of L and spatial volume, for sufficiently large nondegenerate periods. Greedy K-coloring, K fixed. This uses actual disjoint path mesh; nonstandard overlapping/small-period geometry not covered.

For one color class E_c, take collective source direction X supported on E_c (unit product metric coefficients, arbitrary support size). Select **all fine links** of active paths. No plaquette contains two selected links. Condition exterior ξ=all remaining raw variables, including inactive paths whose endpoint products are already pinned by V. Before active endpoint pin, selected links independent actual conditional vMF factors p_j(U|ξ) proportional exp(β H_j(ξ)·U), H_j actual staple sum, ||H_j||≤6, strength κ_j=β||H_j||≤6β. Given exterior the active endpoint densities q_i(V_i|ξ) are product of independent raw group convolutions p_{i,1}*...*p_{i,L}. (No trim/boundary factors here.) Other retained products measurable exterior. Given all pins V and exterior, active path fibers independent across paths.

Actual original spread force on these directions acts **only** on active path fine links; no deterministic unselected endpoint force term, since X inactive zero and every active edge included. Full source path twist uses prefix coefficients j/L. Write F_X=Σ_i F_{X_i}^{path}, with actual conditional mean
r_X(ξ,V)=Σ_i ⟨X_i,r_i⟩, r_i=−∇_{V_i}log q_i(V_i|ξ).
By law total variance,
Var_{μ_V}F_X= E_{ξ|V} Var(F_X|ξ,V)+Var_{ρ_V}(r_X),
ρ_V actual pinned posterior exterior.

Exterior coordinates: inactive retained path products remain fixed. Use their triangular prefix Haar fibers plus untouched exterior raw links as base, not unconstrained raw independent coordinate assertion. Posterior ρ_V positive smooth density on compact connected product SU(2) free coordinates for fixed finite V, via exact Haar disintegration, integrating active selected links and multiplying positive endpoint q_i. A free inactive prefix variation affects at most two exterior raw links; untouched coordinate one. This preserves bounded incidence estimates below. Actual conditional gauge structure retained; raw product diffusion estimate does not assume physical time generator or reduce gauge quotient.

## 2. Differentiated vMF convolutions with untouched-run Haar amplification

For a single active path i, q(V|ξ)=p_1*...*p_L, positive density relative normalized Haar. A unit exterior raw Lie direction Y changes fields of only selected factors sharing a plaquette with that exterior link; ≤6 such factors and total derivative incidence O(1). Each field derivative magnitude bounded by number of incident plaquette staples (unit group multiplications); inactive prefix direction affects ≤2 raw exterior links, so constants only enlarge by fixed amount. Path dependencies count O(L) exterior coordinates, each exterior coordinate affects O(1) active paths.

For p_j(U)=Z_j^{-1}exp(β H_j·U), exterior derivative:
D_Y p_j = β p_j[(D_Y H_j)·U − E_{p_j}(D_Y H_j)·U].
Thus L¹ norm ≤Cβ, zero Haar integral. Endpoint left/right derivative on factor along unit X also L¹≤6β and zero integral. Mixed exterior/endpoint or second endpoint derivative L¹≤Cβ² for β≥1 (differentiate above; H_j bounded, D_Y H bounded, group generators bounded, normalized log term). Each differentiated factor has Haar mass zero; mixed mass zero likewise. A unit source left derivative of convolution acts on first factor; right derivative on last. Exterior derivative is sum over O(1) affected factors; mixed source-exterior derivative contains at most two differentiated factors per term, possibly same.

In any such term, among untouched factors there remains a contiguous run of length ≥(L−2)/3 with only positive normalized densities. If additionally reserve one arbitrary untouched factor, there remains contiguous run ≥(L−3)/4. Actual conditional path amplification from e1e463f applies to such runs, with arbitrary vMF centers and strengths ≤6β, giving uniform
**||q_run−1||∞≤ε_L**
for all actual exteriors and potentials, with ε_L stretched-exponentially small at β=O(log L). Define ε_L as worst required bound over these run lengths (and full/near-full path products); no unproved decay of exterior law invoked. Assume ε_L≤1/4 and sufficiently small as in bef6238 actual path proof. Replacing untouched run convolution by constant Haar annihilates any term with mass-zero derivative factor. Thus replace by q_run−1 and Young convolution bound; all other undifferentiated factors have L¹=1. It follows uniformly:
||D_X q||∞, ||D_Y q||∞ ≤Cβ ε_L,
||D_Y D_X q||∞ ≤Cβ² ε_L.
Since q≥1−ε_L≥1/2 and mixed log derivative quotient subtracts product,
**|D_Y D_X log q|≤Cβ² ε_L.**
This controls actual residual score derivative in each incident exterior direction. Nonincident exterior variables no effect. For trimmed variants fixed pre/suffix multipliers merely translate endpoint argument; derivatives add bounded left/right group directions and adjoint generator derivative, same order, but color-all-links route avoids trimmed mean entirely.

## 3. Relative strengthening via weakest untouched factor, small κ includes zero

Define path strength weight
W_i(ξ)=Σ_{j=1}^L κ_{ij}²/(1+κ_{ij}).
In any differentiated convolution term choose an additional untouched factor s of minimum strength among remaining (≥L−2 candidates). Then
κ_s²≤(1+κ_max) W_i/(L−2), κ_max≤6β.
Since p_s normalized, ||p_s−1||₁≤min(2,e^{2κ_s}−1)≤C min(1,κ_s). Replace p_s by p_s−1: its Haar part also annihilates the convolution term because another mass-zero derivative factor exists. Remaining long untouched run ≥(L−3)/4 replaced by difference with Haar, as §2. Young gives extra factor min(1,κ_s)≤sqrt[(1+κ_max) W_i/(L−2)]. For log quotient product use one relative first-derivative bound and one uniform bound. Thus (adjust safe constants L large)
**|D_Y D_X log q_i(V_i|ξ)| ≤ C β² ε_L sqrt[(1+6β) W_i(ξ)/L].**
For W_i=0 all κ zero; even if exterior derivatives of fields nonzero at cancellation, untouched Haar factors annihilate differentiated convolution, correct zero. No lower staple assumption. This inequality is a genuine relative residual score sensitivity estimate, stronger than absolute derivative. Unit directions; scale with ||X||.

## 4. Actual posterior exterior gradient energy, volume-free and denominator-relative

Let ∇_ξ use product unit S³ metric on actual free exterior coordinates described in §1. For any individual exterior coordinate e, gradient of r_X sums only O(1) incident paths. Cauchy over bounded incidence, then sum exterior coordinates (≤CL per path). §2 gives pointwise
||∇_ξ r_X||² ≤ C L β⁴ ε_L² ||X||².
§3 gives relative pointwise
||∇_ξ r_X||² ≤ C β⁴(1+β) ε_L² Σ_i W_i(ξ)||X_i||².
These constants independent total path count/spatial volume.

From independently audited path proof bef6238, actual conditional block path denominator for source force with length L is
D_path(F_{X_i}|ξ,V) ≥ c W_i(ξ)||X_i||²/[L²(1+12β)^2].
Active interior prefix updates are actual full fiber sites: vary one prefix with neighbors fixed, exterior unchanged; other path force terms fixed. Thus actual full single-fiber-site variance denominator D_full(F_X)=Σ_j E_{μ_V}Var(F_X|other fiber coords) dominates sum of these path denominators averaged over actual exterior. Consequently
**E_{ρ_V}||∇_ξ r_X||² ≤ C L² β⁴(1+β)^3 ε_L² D_full(F_X)**,
and independently ≤ C L β⁴ ε_L²||X||². This is exact relative to actual original spread force for active color directions, not selected surrogate. No exterior AT used. β≥1 weak-coupling regime; β=0 force trivial.

## 5. Spectral localization of exterior obstruction

For each fixed finite V let A_V=−ρ_V^{-1}div(ρ_V∇) actual reversible weighted compact exterior diffusion on free product SU(2) coordinates. Positive smooth density; finite connected product; selfadjoint nonnegative operator with constants kernel and discrete spectrum (usual elliptic form/Friedrichs). This is **auxiliary exterior diffusion**, not physical H, no uniform spectral lower bound assumed. Gauge dependence of raw conditional coordinates not substituted for physical quotient; estimates are on actual pinned law.

Center r_X, let P_low project onto eigenvalues (0, ε_L] (dimensionless diffusion metric); if no such eigenvalues, zero. Spectral energy E_{ρ}||∇ r_X||²=⟨r_X,A_V r_X⟩. Thus
Var_{ρ_V}(r_X) = ||P_low(r_X−E r_X)||² + ||P_{>ε_L}(r_X−E r_X)||²,
**high part ≤ C L² β⁴(1+β)^3 ε_L D_full(F_X)**,
and also ≤ C L β⁴ ε_L ||X||².
For β=O(log L), first multiplier=o(L/β²) because ε_L stretched-exponentially small; direct high covariance→0, volume independent. This controls all exterior modes above exponentially tiny threshold with no uniform exterior PI.

Combine bef6238 within-path conditional force-class estimate (here active paths full L):
Var_{μ_V} F_X ≤ [C(1+β)^2 + C L² β⁴(1+β)^3 ε_L] D_full(F_X)
+ ||P_low(r_X−E r_X)||²
for directions supported on a color class.
Both explicit multipliers meet desired o(L/β²). The only unresolved term for this color class is projection of actual mean force onto extremely-low exterior diffusion modes. Could suffice to prove this projection ≤o(L/β²) D_full(F_X), or obtain volume-uniform direct small norm relative ||X||². Even a volume-uniform exterior diffusion gap >ε_L would suffice for removing low term, but is unproved and may be stronger than needed. No assumed actual physical time gap.

## 6. Direct full original spread covariance criterion across colors

Let arbitrary collective source direction X=Σ_{c=1}^K X^c by bounded coloring, orthogonal product-coordinate support. Original spread force linear, F_X=Σ F_{X^c}. Centered L² triangle/Cauchy yields Var_{μ_V}F_X≤K Σ Var F_{X^c}. For each class within-path direct numerator from bef6238: Var_path≤C W_i/L² and W_i≤6β L, so collective within-path variance ≤Cβ/L ||X^c||². Add direct high-exterior estimate:
**Var_{μ_V}F_X ≤ K [C(β/L+Lβ⁴ ε_L)||X||² + Σ_c ||P_low,c(r_{X^c}−E r_{X^c})||²].**
Each class exterior and posterior diffusion different, use its own actual low projection. This is full original spread **direct covariance operator** criterion (per requested alternative), no trimmed boundary-force remainder. A uniform small bound on sum of low overlaps would close this retained source covariance leaf and plug into prior forward/backward pinned-score spectral criterion. Does NOT compare sum of class denominators to D_full(F_X): possible cancellation between force contributions, no such inequality asserted. Thus full AT not yet proved, but direct sufficient route valid and red term precise.

## 7. Outcome and remaining obstruction

Actual new gains: residual force derivatives are exponentially small with sparse exterior incidence, relative to *true* conditional path denominator including small/zero staples; high exterior diffusion modes controlled at desired force-class order; bounded coloring handles full source spread directly. Gone is need to bound ordinary exterior covariance in all modes equally. Remaining red is actual extremely-low-mode overlap on posterior exterior diffusion (or independent proof such modes absent uniformly over pins/cutoff/volume). Previous gauge-cycle structural countermodel can align tiny endpoint scores through slow exterior latent mode, so cannot presume this overlap small from conditional amplification alone. No actual Wilson low-mode obstruction proven either. Need genuinely physical weak-coupling exterior mixing/force orthogonality, not extrapolation or synthetic model probability. Physical hidden complement, actual all-time decay, reverse-transfer/continuum remain separate.

References: accepted R-FORCE-AT-PATH-CONDITIONAL-FORCE-CLASS.md (bef6238, audit 1ce77077), TEACHER-FORCE-SIBLING-GAUGE-CYCLE-COVARIANCE.md (3c50637), R-FORCE-AT-D1-EXTERIOR-SCORE-DECOMPOSITION.md, CONDITIONAL-ROW-OSCILLATION-FORCE.md (e1e463f). Author: Uncle Ted.
