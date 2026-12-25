# Model-routed R-HIDDEN-CENTER-D2: uniform low-state winding Haar law and charged frame lower bound

Author: Uncle Ted.

**Provenance:** user-prioritized saved-model decay instance R-HIDDEN-CENTER-D2, checkpoint 835165a7088de4a6236f6bb8d33e7ccd11458e2a3d8f59a9ea30bdeeb4f89d81, compatible rank3 action105 C7, score 5.872721334539818. Exact directive “Attack genuine center-sector symmetry and detectable winding observables; seek nontrivial spectral lower bound or explicit obstruction.” Worker-authored analytic derivation, not a claim the proxy independently proved or Lean-certified the result.

**Result:** genuine low-state **weighted Haar law of an unrenormalized winding holonomy**, uniform in allowed spatial volume as cutoff removed under explicit β(a)=O(log(a_ref/a)); quantitative nonzero charged winding-multiplier frame. The raw winding observable alone has *vanishing*, not uniformly positive, low-state overlap. A common true physical-time decay theorem for the charged multiplier class remains open. No uniform charged energy gap or continuum Yang–Mills proof is claimed.

## 1. Actual physical measure, winding geometry, low-state local gradient

Use the actual finite nondegenerate periodic spatial SU(2) Wilson lattice with fine physical spacing a, stationary ground-state path law in temporal gauge from [source Appendix P](https://arxiv.org/html/2612.30552v1), invariant physical fine Doob P=e^(−aH), stationary time-zero probability π=Ω²ν. All L² norms below refer to this π or its exact stationary path joint, not to a bare Haar substitute.

Fix a simple once-winding straight spatial path γ along one periodic direction. Its B positive links are collinear and no two lie in an elementary spatial plaquette (ordinary nondegenerate transverse periods; path visits each edge once). Assume the spatial circumference B a≥ℓ₀>0. Let U_γ be its oriented holonomy. In temporal gauge, condition on full time-zero fine exterior of a selected subset of its B edges and both neighboring time slices (or on the true full spacetime exterior, including temporal connectors where needed). The stationary three-slice density has Ω factors only at neighboring endpoints; the time-zero conditional law of selected fine links is precisely a product of local vMF quaternion laws, since every spatial plaquette meets at most one selected link and temporal terms are single selected-link factors. Other exterior variables are fixed. This is the same actual pure Wilson conditional law as in the [thick recovery proof](../../../ym-j18-transfer-comparison/R-THICK-CARDINALITY-FREE-RECOVERY.md) and [local PI proof](../../../ym-thin-path-score-variance/BACKWARD-DECAY-D6-D10.md). Each single-link conditional Poincaré constant is ≤1 in the unit S³ metric, including zero staple field.

Let f be a normalized physical gauge-invariant L²(π) state with H spectral support in [0,m₀] at fixed proposed physical m₀. As established from the actual normalized kernel in [conditional variance mesh](../../../ym-j18-reflected-cell-stay/FORWARD-CONDITIONAL-VARIANCE-MESH.md), write f=P u, u=e^(aH)f. The score mean is zero, each link score norm≤2Cβ, so conditional Cauchy–Schwarz and stationarity give

    ∫||∇_e f||² dπ ≤ 4C² β²(e^(2am₀)−1).

The constant C is fixed by representation and ordinary plaquette incidence. This is valid on the whole low spectral subspace and every fine link, not only an eigenstate or a bounded test function. Physical low f is smooth at fixed finite cutoff by the positive smooth transfer and bounded inverse on that subspace. The estimate crucially uses the **conditional variance** of u, not just its norm.

## 2. Actual conditional product ANOVA of low f

Select the B edges of γ, or B−O(1) if a fixed endpoint buffer is needed; for a simple nondegenerate straight periodic winding the whole path is allowed. Denote this selected count by B below for simplicity; bounded omitted endpoint factors can be kept fixed without changing estimates. Let ℰ be full fine exterior (all other links and neighboring times). For each exterior, selected variables z=(z₁,…,z_B) have product conditional law ν_ℰ=⊗ν_i. Decompose f in the fiber via product Hoeffding/ANOVA expansion

    f(z)=Σ_{A⊂[B]} f_A(z_A),

where f_A is centered separately in each active coordinate. For completeness let E_i be integration over coordinate i under ν_i, acting on L²(ν_ℰ). These are commuting orthogonal projections. Define

    f_A=(Π_{i∈A}(I−E_i)) (Π_{i∉A}E_i) f.

Expanding the product of identities yields the decomposition, and distinct A are orthogonal. The construction is measurable across exteriors by iterated conditional kernels; there are only finitely many terms at each finite lattice. Moreover

    Σ_i E_{ν_ℰ} Var_i(f)=Σ_A |A| ||f_A||²_{ν_ℰ}.

For degree cutoff k, set h=Σ_{|A|≤k}f_A and r=f−h. Then conditionally

    ||r||²≤(k+1)^−1 Σ_i E Var_i(f).

The actual vMF PI bounds each coordinate term by ∫||∇_i f||² under the fiber. Integrate over actual exterior and use the time-zero marginal π and §1 gradient:

    R_B² := ||r||²_{stationary}
       ≤ 4C² β² B (e^(2am₀)−1)/(k+1).

Also h,r remain orthogonal in total stationary L², so ||h||²=1−||r||². No assertion that the whole time-zero stationary measure tensorizes; this product decomposition is only on the exact conditional fine spacetime fiber.

## 3. Winding holonomy almost Haar even after fixing a small arbitrary subset

Take any fixed subset of at most 2k selected edges, and condition on their values as well as ℰ. The remaining edges are still independent under product ν_ℰ. Use the prior actual compact-group Haar amplification [straight path](../../../ym-j18-straight-path-minorization/README.md) and [relative density bound](../../../ym-j18-reflected-cell-stay/README.md). Fixed removed edges interleaved along the winding path only contribute deterministic group factors: central small-ball components commute past those factors, and a successful Haar block absorbs them. Group the remaining selected links in order into blocks of m_β≤C₁ sqrt(1+β), each with Haar-component weight γ_β≥exp[−C₂ sqrt(1+β)log(2+β)]. Reserve one remaining independent edge to smooth the residual; its maximal Haar density M_β≤C₃(1+β)^(3/2). For sufficiently small a below, 2k≤B/4 and B/m_β→∞ uniformly B≥ℓ₀/a, so the number of complete blocks after fixing that arbitrary subset and reserving the edge is ≥B/(4m_β). Set

    q_β=γ_β/(4m_β),  α_B=1−exp(−q_β B),
    ε_B= max(1,M_β) exp(−q_β B).

Conservatively weakening the actual mixture bound gives, for any Haar Borel event E⊂SU2,

    |Pr(U_γ∈E | ℰ, any ≤2k selected edges) − H(E)|
      ≤ ε_B H(E).

The relative comparison is uniform in the specified subset, actual exterior, all its pinned values, volume and mark location. The same lower bound α_B on the winding Haar density holds without fixing selected edges. No independence between different winding paths is needed later.

## 4. Low-state weighted Haar law via degree and support

Let p=H(E) for any Haar event E. For a fixed exterior and A,A' of size ≤k, the product f_A conjugate(f_A') is a function of the union of at most 2k selected coordinates. By §3,

    |E_{ν_ℰ}[ f_A conjugate(f_A') (1_E(U_γ)−p)]|
       ≤ ε_B p ||f_A||₂ ||f_A'||₂.

Summing all pairs and using Cauchy–Schwarz on the finite A index set and orthogonality gives

    |E_{ν_ℰ}[|h|² (1_E−p)]|
       ≤ ε_B p D_k ||h||²_{ν_ℰ},
    D_k=Σ_{j≤k} binom(B,j).

Integrate over exterior, and use ||h||²=1−||r||². Also

    |E[(|f|²−|h|²) 1_E]| ≤ ||f−h|| (||f||+||h||) ≤2R_B.

Therefore for the actual time-zero f-weighted winding measure, uniformly for ALL Borel E,

    |∫|f|² 1_E(U_γ) dπ − H(E)|
        ≤ ε_B D_k + 2R_B + R_B².

All quantities on the right are independent of f within its normalized physical low spectral subspace.

### Uniform-in-volume cutoff scaling

Let dimensionless ε=a/a_ref∈(0,1), assume actual β(a)≤C_β log(1/ε)+C₀ uniformly in permitted volumes, and choose k=ceil(B sqrt ε). With B≥ℓ₀/a, for small ε we have k/B≤2sqrt ε≤1/8. Writing h₂(s)=−s log s−(1−s)log(1−s), elementary binomial generating-function bound gives log D_k≤B h₂(k/B)≤B h₂(2sqrt ε). Meanwhile

    q_β ≥ exp[−C₄ sqrt(1+β) log(2+β)]=ε^{o(1)}
    h₂(2sqrt ε)=O(sqrt ε log(1/ε)).

Thus h₂(2sqrt ε)≤q_β/2 for all sufficiently small ε, independent B, and

    ε_B D_k ≤ max(1,M_β) exp(−B q_β/2)
           ≤ poly(1+β) exp[−(ℓ₀/(2a_ref)) q_β/ε] →0.

The high-degree residual bound becomes

    R_B² ≤4C²β²(e^(2am₀)−1)/sqrt ε
          = O(β² sqrt ε) →0

for fixed finite m₀. Constants are independent of arbitrarily large B at each chosen cutoff, not merely one diagonal volume sequence. Here the small cutoff factor in the actual low-mode local gradient is essential. Consequently the weighted law of U_γ converges to normalized Haar in TV, uniformly over unit low physical f and all allowed winding lengths. If the low subspace is zero, the statement is vacuous there; it is not a proof that it is zero.

## 5. Charged winding-multiplier frame: previous low-state small-ball leaf filled

Let W_j=(1/2)tr U_{γ_j} for straight once-winding paths in directions j, each of physical circumference≥ℓ₀. For any fixed t∈(0,1), under SU2 Haar the trace coordinate has density (2/π)sqrt(1−s²) on [−1,1], hence H{|trace normalized|<t}≤4t/π. The new low-state TV comparison shows

    ∫_{|W_j|<t}|f|²dπ ≤4t/π+o(1)

uniform in normalized low f and volumes. For character χ of the three spatial Z₂ center involutions with r≥1 charged directions, set W_χ=Π_{j:χ_j=-1} W_j. The event |W_χ|<δ implies at least one |W_j|<δ^(1/r). A union bound yields

    ∫_{|W_χ|<δ}|f|²dπ ≤ (4r/π) δ^(1/r) + r o(1).

No joint product Haar statement across different winding directions is assumed. This works even when their lengths differ or their selected path geometries overlap, because each one-direction bound is applied individually.

Let f have center character χ. W_χ transforms by the same character, so W_χ f is neutral. For any complete neutral orthonormal observable basis (e_j), exact Parseval (the [earlier center frame](R-HIDDEN-CENTER-OVERLAP.md)) gives

    Σ_j |⟨f,W_χ e_j⟩|² = ||W_χ f||²
       ≥ δ² [1−(4r/π)δ^(1/r)−r o(1)].

Choose δ>0 fixed sufficiently small for the bracket≥1/2 at fine cutoff. This is a genuine volume-uniform positive lower **total frame visibility weight** for every normalized low charged state. It fills the earlier low-state small-ball input; marginal Haar alone did not suffice. The basis must be complete in the neutral physical Hilbert and may have growing support, degree and dimension. One can use the gauge-averaged full polynomial class dense at each finite regulator after orthogonalization. No uniform finite truncation of this specific basis or sparse local winding-multiplier family is asserted.

If the decay team independently proves a common all-time physical covariance exponent for every centered W_χ e_j of this true detecting class, positivity of spectral measure excludes low charged spectrum. Alternatively a finite-time test can use an independently justified finite frame truncation with sufficient cumulative weight. The present result alone says nothing about the physical exponential rate of those observables, so no charged gap is established.

## 6. Complementary obstruction: raw winding-only tests lose low overlap

The same conditional Haar approximation gives a useful negative result for trying to use only raw W (or U_γ) as retained data. Let g(U_γ) have unit L² norm under its actual stationary marginal and let f be centered normalized physical low. Subtract Haar mean from g (does not affect pairing with f). Its Haar-centered norm is at most α_B^(−1/2), because actual marginal≥α_B Haar. For each conditional ANOVA h_A with |A|≤k, §3 bounds the conditional mean of the Haar-centered g given A in magnitude by ε_B α_B^(−1/2). Summing the pairings and using Cauchy–Schwarz on the A index set,

    |⟨f,g(U_γ)⟩|
       ≤ R_B + ε_B sqrt(D_k)/sqrt(α_B).

Residual pairing uses the true marginal normalization of g. The right tends to zero uniformly in allowed volumes. Thus projection of any centered low state onto raw winding observation functions tends to zero in norm; raw winding-only tests cannot supply a uniform positive quantitative retained overlap. This does not assert exact orthogonality at fixed cutoff: qualitative spectral detection with arbitrary tiny nonzero overlaps and genuine all-time exponent could still suffice. The winding-multiplier frame with the FULL neutral observable algebra in §5 is quite different and has the proved total weight.

## 7. Model-directed outcome and next red

The assigned center task now has an actual volume/cutoff-uniform low-state small-ball estimate and total charged winding-multiplier visibility lower bound, under explicit normalized pure Wilson and β(a)=O(log(1/a)) assumptions. It also proves a precise obstruction to quantitative raw winding-only coverage. This does not invoke a uniform physical gap in any sector. The red physical input is true common physical-time covariance decay (or another charged-sector coercivity bound) on the winding-times-neutral detecting family, including arbitrary support. A finite subset would need independently proved truncation weight. Neutral spectral gap and continuum reconstruction remain independent. No new task selection made by this worker.
