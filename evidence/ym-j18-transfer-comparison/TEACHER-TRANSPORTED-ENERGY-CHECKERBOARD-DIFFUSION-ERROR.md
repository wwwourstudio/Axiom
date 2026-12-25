# V20: true checkerboard block energy and diffusive covariance-error summation

Author: Uncle Ted.

**Provenance.** Exact saved teacher v20 [c59a113ae52d8d0977f2ed22d73d500f759d48fa](https://github.com/wwwourstudio/Axiom/blob/c59a113ae52d8d0977f2ed22d73d500f759d48fa/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v20/teacher-transported-energy-problem-decision.json). Work on the canonical r₅=E_f₀ E_g E_f E_i E_e F (only), then different genuine checkerboard blocks, not mixing the clean r₈ or alternative g₂ sixth. Independent technique: exploit exact conditional independence of nonadjacent sites of the parallel-link layer, group the true covariance terms before bounding them, spread positive coefficient-majorant mass by a scalar random walk, distinguish relative contractible and arbitrary winding covariance errors, and derive an exact block variance (ANOVA) dissipation criterion. This is actual analytic partial progress; no training or native Lean, no physical spatial rate.

**Result:** for M alternating finite parity layers, the true residual has the genuine transported quadratic approximation with cumulative mean error O(β^-2(1+M)^3), plus a separate covariance error bounded by the diffusing endpoint squared masses. In a three-dimensional transverse layer prior to finite-period saturation and with shortest finite period at least Cβ^1/4, the latter is O(β^-9/8) uniformly over all allowed M≤N_min², even when later relative paths wind. This improves error accounting substantially but does NOT control the mean error at physical scales, or yield actual uniform energy fractions. An exact actual conditional block energy identity and tangential matrix-overlap lower criterion identify what must be estimated to establish actual norm contraction. No generic path ℓ¹ claim.

## 1. Exact actual setting and initial canonical residual

Use actual unpinned stationary weak-coupling SU(2) raw Wilson μ_β, nondegenerate dyadic spatial periods≥4, original Euclidean-time stationary limit at fixed finite spatial torus, β sufficiently large and fixed real |h|≤r. Fix original pure free exterior neutral source F=M_i(h)−Eμ M_i(h). Let γ=25h²/(108β). The actual r₅ and transported quadratic class were independently verified in b7586c2/audit c56efe00. Thus for h≠0 at exactly r₅ (not the alternate sixth or the clean r₈),
```
γ^-1 r₅ = tilde Φ₀ + ε₀,   ||ε₀||₂≤C_r β^-2,
Φ₀= 1/2 ||Y₀||²,   Y₀=Σ_π c_π R_π q_end(π),
Σ c_π=0,   C₀=Σ |c_π|≤2,   path lengths≤D₀ (fixed).
```
Tilde denotes subtracting actual μ mean. This initial finite path list is obtained from the actual canonical five updates in the checked relative-fill regime (b7586c2 §§1–3). It originates from preferred opposite staple minus average of five others and uses exact path products/reverse cancellation, not flat replacement. When h=0 F and all residuals vanish, no scaling division.

Fix the transverse layer of positive parallel μ_direction raw links at the given longitudinal coordinate x_μ. Its vertex graph is product of three coordinate chains/periodic axes with six transverse neighbors (four-dimensional original lattice). A plaquette containing a pair of parallel μ_direction links joins just nearest transverse neighbors in this layer. Transverse bond maps T_{y,z} are exact orthogonal quaternion transports through the two transverse connector links, T_{z,y}=T_{y,z}^{-1}; they do not depend on any parallel-layer raw coordinate. Keep these maps and holonomies exactly, including winding paths. All finite transverse periods even; if one axis is original Euclidean time it is an infinite chain. The graph is bipartite by sum-coordinate parity. For any finite set S of vertices of a single parity, no two share any Wilson plaquette. Conditional on all remaining raw links, the Haar density and the Wilson action factor on S, giving the **actual normalized product** of the one-link vMF conditionals, including at the stationary finite DLR limit. Their block conditional projection E_S equals the product of actual E_y, y∈S, in any order. This is conditional factorization for this set only, not independence of the ambient fields or of different layers.

Define block algorithm on the leading path list: first take all finite nonzero endpoint-support vertices of one parity (if empty skip). Split each selected path coefficient c/6 to six neighboring endpoints by actual bond append (arithmetic conditional mean approximation). All leading endpoint mass now lies on the opposite parity; take that full finite endpoint set as next block, alternating. Each block is finite and its actual update on the true residual is E_S, not arithmetic. Literal reduced-path cancellations can optionally be performed; no merging different relative holonomies. New path support is in a layer graph distance ≤D₀+M+1 from root after M alternating layers, with fixed one-plaquette halos for actual local conditionals. Actual residual may have terms outside leading path list, but each actual conditional still acts on it; all errors contract and remain tracked. The initial one-parity cleanup has fixed size and fixed actual relative-fill qualification for the initial checked r₅ list; if its paths have winding use the general covariance bound below. We can include this finite exceptional step in constants or explicitly use the actual initial finite path update. For the refined small-error claim below assume periods≥Cβ^1/4 and sufficiently large β, so all initial paths and first block are relative contractible. All claims in general periods use generic bound.

## 2. Exact block quadratic identity and true variance consumed

For current leading Y, group A_y=Σ_{π→y} c_π R_π, C_y=Σ_{π→y}|c_π|. All A_y are measurable in the block exterior (transverse links fixed). Write Y=Y_out+Σ_{y∈S} A_y q_y, where Y_out ignores selected coordinates. Given block exterior, put m_y=E_y q_y, Σ_y=Cov_y(q_y), X_y=A_y(q_y−m_y), V_y=A_y Σ_y A_yᵀ, Z=Y_out+Σ A_y m_y. True conditional product implies:
```
E_S Φ = (1/2)||Z||² + (1/2) Σ_y Tr(V_y).
```
This identity is exact for arbitrary actual transports, variable mean/covariance, including winding. For the same conditional law,
```
Φ−E_S Φ = Σ_y [ Z·X_y + (||X_y||²−Tr V_y)/2 ]
             + Σ_{y<z} X_y·X_z.
```
All single-index centered terms mutually orthogonal; each cross term is centered and orthogonal to every single-index term by conditional mean zero of a different X; distinct unordered pair terms orthogonal even sharing one index (condition on shared variable and use independent centered missing variable). Thus exact ANOVA variance identity
```
Var_S Φ =
 Σ_y Var_y( Z·X_y + ||X_y||²/2 )
 + Σ_{y<z} Tr(V_y V_z).
```
The second term follows by conditional independence and E X_y X_yᵀ=V_y. Average under actual μ to get
```
||(I−E_S) tilde Φ||₂² = Eμ[ Σ_y Var_y( Z·X_y + ||X_y||²/2 )
                                   + Σ_{y<z} Tr(V_y V_z) ] =: D_S .
```
This is genuine local/block energy of removed part, not mass or a guessed norm. It uses only explicit block means/covariances, including all matrix noise. If r/γ=tilde Φ+ε for actual changed residual before the block, orthogonal complement contraction gives
```
||r||₂²−||E_S r||₂² = ||(I−E_S)r||₂²
 ≥ |γ|² (max(0, sqrt(D_S)−||ε||₂))².
```
No unknown shell conditional predictor and no asserted positive lower bound from ℓ¹.

A more explicit sufficient lower criterion on the cross term: for vMF with conditional concentration κ_y=β|H_y|≤6β and mean axis n_y (arbitrary when zero), put P_y=I−n_y n_yᵀ. The known true tangential coordinate variance E(1−x²)/3≥c/(1+κ_y) follows from actual radial deficit intervals of size 1/κ and compact bounded κ density comparison (used in first-refresh audit). Hence Σ_y≽c'β^-1 P_y for β≥2, all actual exterior, no alignment event. PSD trace monotonicity yields
```
Tr(V_y V_z) ≥ c² β^-2 ||P_y A_yᵀ A_z P_z||_HS² .
D_S ≥ c² β^-2 Eμ Σ_{y<z} ||P_y A_yᵀ A_z P_z||_HS².
```
The equality for the Hilbert–Schmidt norm follows from orthogonal P_y,P_z and cyclic trace. Thus an actual matrix-overlap lower bound beating the accumulated approximation error implies a true block norm drop by the preceding squared identity. This is noncircular because all P_y,A_y are explicitly current local raw exterior and exact transports. A uniform positive fraction would still require the conditional single and/or pair right-hand side to dominate the true current energy (and error); this has NOT been shown at expanding depths. There is no valid inference from scalar coefficient mass, number of sites or even scalar cancellation to that matrix-overlap lower bound.

## 3. Actual block arithmetic error: separate mean and covariance

Let Y' be the deterministic path split of all selected endpoint paths, replacing q_y by H_y/6 in Y, with H_y=Σ_{z~y} T_{y,z}q_z the true six-staple field. This ignores only the radial scalar correction in actual mean, not transport. Total scalar path sum remains zero, absolute path mass nonincreasing. The actual mean correction δ_y=m_y−H_y/6 is radial in H_yhat and has fixed L^p O(β^-1). Indeed 6−|H_y|≤sum six true raw plaquette deficits has O_Lp(β^-1), H_yhat close to q_y by unit chord and dot-sum inequalities, small |H_y| genuinely exp-rare, m(κ)=1−3/(2κ)+O(κ^-2). On cancellation use bounded direction and rare exceptional event bounds. Also actual covariance trace Tr Σ_y=1−m(κ)^2=1/(2β)+O_Lp(β^-2), and in particular ||Tr Σ_y||_p≤C_p/β. All moment bounds are actual μ, not uniform arbitrary-pin asymptotic.

Let Δ=Σ_{y∈S} A_y δ_y. Exact E_S Φ gives Φ' plus mean correction Y'·Δ+||Δ||²/2 and covariance sum (1/2)Σ Tr(A_y Σ_y A_yᵀ). Every transported path of length≤D+1 has chord distance from actual root link in L^p≤C_p(D+1)β^-1/2 by telescoping orthogonal transport along actual elementary plaquette defects (triangle, no independence, valid along winding word). Thus for any reference mode R_π H_yhat, its relative dot defects with all updated transported links have L^p≤C_p(D+1)^2/β. Since coefficient sum of Y' is zero, Y'·R_π H_yhat equals minus corresponding signed sum of defects, so the cross mean correction has bound
```
||Y'·Δ||₂ ≤ C (D+1)^2 β^-2 C_total Σ_{y∈S} C_y
           ≤ C (D+1)^2 β^-2 C_total².
|| ||Δ||² ||₂ ≤ (Σ_y C_y ||δ_y||₄)^2 ≤ C β^-2 C_total².
```
The sharper β^-2 cross term uses actual radial cancellation, rather than naive Cauchy β^-3/2. No relative holonomy hypothesis for mean term (only along-site chord). Centering costs at most factor two. This block means error bound depends on layer depth, not number of endpoints updated or total number of individual projections.

Covariance error (centered) per block has the unconditional **arbitrary-winding** bound
```
|| (1/2)Σ Tr(A_y Σ_y A_yᵀ) − Eμ thereof ||₂ ≤ C β^-1 Σ C_y²,
```
since ||A_y||op≤C_y and true covariance trace moment Oβ^-1; triangle/centering. It preserves actual matrix noise instead of substituting scalar constant. In the relative-contractible regime at a selected y, independently checked same-lift path filling gives
||A_yᵀ A_y−a_y² I||_p≤ C_p C_y²(D+1)^4 β^-1, a_y=Σ_{π→y}c_π. This uses relative transverse plaquette fillings and Sym(O−I)=−(O−I)ᵀ(O−I)/2, distinct from along-site chord. Combined with true Tr Σ_y asymptotic, the leading constant a_y²/(4β) disappears on centering; per-block bound
```
C β^-2 (D+1)^4 Σ C_y².
```
Use the smaller of these two valid estimates when relative-fill conditions hold at all selected endpoints; otherwise generic for winding endpoints, or generic for whole block. No arbitrary winding path is identified or assumed near flat. This proves actual one-block approximation error as sum of indicated mean and covariance bounds. Previous actual scaled residual error contracts by E_S; telescoping actual M blocks sums these estimates. Every true block correction is previous actual residual (uncentered M_i−1 after previous integrals); express E_S as genuine finite product and telescope individual differences, with exact tower for interior updates. No algorithm truncation or unknown global inverse.

## 4. Diffusive endpoint square weights independently of transports

After initial parity cleanup, all leading endpoints belong to one parity. Write u_k(y)≥0 for positive endpoint-majorant weight C_y at step k (literal path cancellations can decrease it); initial total ||u₀||₁≤2. Every block processes all nonzero C_y on active parity. Arithmetic split sends exactly 1/6 absolute weight in each transverse neighbor direction before possible cancellations, so u_{k+1}(z)≤(Pu_k)(z) pointwise, P scalar simple random walk transition on actual transverse product graph. This is coefficient bookkeeping, not an assertion that physical q or μ follows an independent walk. For all k, nonnegative u_k≤P^k u₀. Translation invariance, Minkowski ℓ² and scalar semigroup yield
```
Σ_y C_y² ≤ ||P^k u₀||²₂
           ≤ ||u₀||₁² ||P^k δ₀||²₂
           = ||u₀||₁² p_{2k}(0,0).
```
No relative-path condition required for this inequality; even winding paths at same endpoint count in u.

For transverse periods N_j finite even or N_j=∞, let θ_j run over discrete 2πl/N_j or uniform continuous torus angles. P Fourier multiplier λ(θ)=(cosθ₁+cosθ₂+cosθ₃)/3. Thus p_{2k}(0,0)=∫|λ|^{2k} normalized Fourier measure. If λ≥0, 1−λ≥cΣ dist(θ_j,0)^2 on circle; use 1−cosθ≥2 dist(θ,0)^2/π². Then |λ|^{2k}≤exp(−c kΣdist(θ_j,0)^2) for k≥1 by 1−x≤e^-x. If λ<0 use 1+λ≥cΣdist(θ_j,π)^2. Bound integral by sum of both Gaussian products. Each continuous factor ≤C(k+1)^−1/2 by interval Gaussian integral. Each discrete equally spaced circle factor ≤C[(k+1)^−1/2+N_j^-1] by summing ordered positive integer distances and comparing decreasing Gaussian tail with an integral. At π translate grid (period even). k=0 adjust constant. Hence uniform graph estimate
```
p_{2k}(0,0) ≤ C ∏_{j=1}^3 ((k+1)^−1/2 + N_j^-1),
```
N_j^-1=0 for ∞. This explicitly includes saturation of short axes (no hidden three-dimensional decay at all times in finite torus). If k≤N_min², where N_min is smallest finite period (∞ if none), then p≤C(k+1)^−3/2. Checkerboard alternation preserves parity and exact normalization even at length four. This is a direct deterministic elementary Fourier bound, no literature claim or physical diffusion assumption.

## 5. Sharper cumulative true L² error and its strict physical limitation

Let M number of layers after initial cleanup. D≤D₀+M+1, C_total≤2; actual error in scaled changed residual is bounded by prior C_r β^-2 plus
```
C β^-2 Σ_{k=0}^{M-1}(D₀+k+2)^2
 + C Σ_{k=0}^{M-1} p_{2k}(0,0) min( β^-1, β^-2(D₀+k+2)^4 )
```
where minimum second entry valid only relative-contractible at that layer; otherwise use β^-1. Constants uniform allowable spatial periods with explicit saturation factors. Initial fixed cleanup included in D₀ and error; generic covariance Oβ^-1 if its relative loops wind. In a common-lift range prior to wrapping, same-endpoint path length≤D means difference vector ≤2D, so if 2D<N_min all relative paths same lifted endpoint and elementary commutation filling from already checked proof applies. Later winding allowed through generic bound retaining matrix term in exact identity, not assuming it small.

In particular, suppose all finite transverse periods ≥c_* β^1/4 with fixed c_* sufficiently large (and β large relative D₀), so relative-fill bound valid through k₀=floor(β^1/4) including initial cleanup. For M≤N_min² use p≤C(k+1)^−3/2. Sum early covariance error up to min(M,k₀):
```
C β^-2 Σ_{k≤k₀}(k+1)^{5/2} ≤ C β^-2 (1+k₀)^{7/2}.
```
Sum later arbitrary-winding covariance bound for k>k₀ through M:
```
C β^-1 Σ_{k>k₀}(k+1)^−3/2 ≤ C β^-1 (1+k₀)^−1/2 .
```
With k₀~β^1/4 each ≤C β^-9/8: genuine improved covariance budget independent of M in this presaturation range, irrespective of later relative winding. Mean errors ≤C β^-2(1+M)^3. Thus actual scaled error
```
||ε_M||₂ ≤ C_r β^-2(1+M)^3 + C β^-9/8 .
```
Compared with β^-2(1+K)^5 for K single-site updates of unit path length, this is explicit block-layer-depth and diffusive-covariance summation, not comparing two unequal work counts as runtime. For finite M prior canonical initial exact r₅, all actual projections and leading paths are specified; no numerical approximation result is passed as actual norm. In the above geometry the total error is o(β^-1), the known true scaled contact amplitude, if M≤β^{1/3−δ} for any fixed δ>0 (and M≤N_min²); this is a rigorous larger perturbative depth regime and separates covariance from actual mean term. It is NOT an actual relative residual contraction statement: the changed residual might be far smaller than contact amplitude and no uniform lower D_S is established. If one or more transverse periods are short, use the explicit product estimate, which can lose k^-3/2 summability after saturation; no blanket β^-9/8 assertion there. For M beyond N_min² even when early range holds, add the exact generic covariance sum with product return bound, possibly linear-in-M plateau for all finite axes. The mean O(M³ β^-2) still becomes uncontrolled at physical length scaling, and matrix-overlap energy may decline. No fixed physical-scale q>3 residual follows.

## Remaining actual RED

A genuine quantitative block exact energy decomposition and tangential matrix-overlap dissipation criterion, plus actual error improvement for branching parity layers and arbitrary winding covariance tail in the stated presaturation range. This is not a claimed indefinitely shrinking multi-front residual family: need lower bound of true conditional block dissipation relative to the changed residual with cumulative mean/matrix errors at physical scaling, or a distinct genuinely uniform local corrector construction. Short-axis saturation and winding explicitly retained. No serial mixing of alternate sixth/clean branch, no global auxiliary gap or unknown shell inverse assumed. No admissible all-R q>3 cutoff profile, CT, physical-time gap, continuum construction or Yang–Mills mass gap.

Sources: v20 exact directive and independently reviewed b7586c2/c56efe00 transported quadratic single-site class; prior actual no-log moment and radial estimates de88929/f63aa05; actual first/second step directional variance audits 5745a0b1/94218a58. New conditional block ANOVA, heat kernel majorant, winding-covariance summation and sharpened block-depth errors derived herein.
