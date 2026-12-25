# Forward conditional-variance mesh: true Wilson receiving geometry and low-energy recovery

Author: Uncle Ted.

Analytic finite-cutoff result on the actual stationary fine Wilson measure. It improves the mesh size needed for quantitative physical low-mode coverage using a true conditional variance bound rather than uniform all-row likelihood over the entire cell. It does not give small-dimensional thick observables, common physical covariance decay, or a mass gap. No native Lean compilation is claimed. See [prior orbit likelihood route](FORWARD-ORBIT-ROW-GEOMETRIC-COVERAGE.md) and [fine transfer score](FORWARD-CONSTRUCTIVE-MODE-COVERAGE.md).

## 1. Improved low-energy gradient uses conditional variance

Use the exact fine transfer P=e^(−aH) on stationary π=Ω²ν, with actual fine physical time a, N positive spatial links, fixed bi-invariant group metric and pure Wilson coefficient β. The prior actual temporal kernel derivative and Perron equation give each link's score bound

    ||s_e(x,y)||=||∇_{x_e} log p(x,y)||≤2Cβ.

The score mean under p(x,dy) is zero by differentiation of ∫p(x,dy)=1. For any normalized physical f in 1_[0,m₀](H), take u=e^(aH)f, so f=Pu and ||u||²≤e^(2am₀). Differentiate the genuine stationary conditional expectation:

    ∇_e f(x)=E[(u(Y)−f(x)) s_e(x,Y)|X=x].

Conditional Cauchy–Schwarz and stationarity now give the sharper **per-link** bound

    ∫||∇_e f||² dπ
      ≤4C²β² E Var(u(Y)|X)
      =4C²β²(||u||²−||f||²)
      ≤4C²β²(e^(2am₀)−1).

The same calculation applies to complex f by the complex Hilbert Cauchy–Schwarz inequality. Summing yields

    ∫||∇f||² dπ ≤ B_var=4C²β² N(e^(2am₀)−1).

The improvement over the earlier bound with e^(2am₀) is the exact small physical factor O(a) for fixed threshold m₀. It does not presuppose that the low-energy spectrum is empty.

## 2. Actual conditional stationary density on product cells

Let w=Ω². For distinct links i,j, differentiate the positive Perron equation twice in their individual tangent directions. With conditional law on y proportional to K(x,y)Ω(y)dν(y), the exact identity is

    ∇_i∇_j log w(x)
       =2 E[∇_i∇_j log K(x,Y)|x]
        +2 Cov(∇_i log K(x,Y),∇_j log K(x,Y)|x).

This follows from differentiating normalized expectation; mixed coordinate directions on distinct product factors commute. Here the covariance is paired against the chosen two unit tangent directions. Positive smooth compact kernel and Ω justify differentiating inside the integral. The mixed Hessian of log K is solely from shared spatial plaquette terms (temporal kinetic part is a single-link function of x for fixed y). Its absolute operator norm is ≤C₂β, with fixed group and bounded incidence. Each link score of the raw kernel is ≤Cβ, so Cauchy–Schwarz gives absolute covariance ≤C²β². Hence the mixed Hessian block obeys

    ||∇_i∇_j log w||_op ≤ L = max(1,2C₂β+2C²β²)

uniformly over all i≠j, x and permitted volumes. No decay with distance is asserted by this bound.

Take a fixed shape-regular finite mesh of each compact G factor, with coordinate cells B_i of geodesic diameter≤δ and Haar conditional Poincaré constant ≤C_G δ². Such a mesh is constructed using a fixed smooth triangulation, shape-regular refinements and uniform coordinate metric/Jacobian comparison. This is a stated geometric construction requirement, not a theorem for arbitrary small-diameter sets. On a product cell C=∏ B_i, μ=π(.|C) has strictly positive smooth density relative to product cell Haar. Its single-link conditional law is proportional to w(x) in that link, all remaining links fixed. Every cell completely contained in such a product has positive mass if every factor has positive Haar measure.

For configurations differing only in coordinate j, j≠i, compare the two conditional densities in coordinate i. The oscillation across possible x_i of their unnormalized log-likelihood difference is at most L δ² by integrating the mixed Hessian over the two coordinate geodesics. The geodesics need not stay in the cells because the derivative bound is global. Normalizing conditional densities subtracts a log average lying between the infimum and supremum of that log difference, so the normalized density ratio lies in [exp(−Lδ²), exp(Lδ²)]. Therefore their total variation influence is bounded by

    c_ij ≤ exp(Lδ²)−1 ≤2 Lδ²   when Lδ²≤1.

This is an actual conditional receiving measure bound from the pure Wilson vacuum; no assumption of Dobrushin locality has been inserted.

## 3. Direct conditional approximate tensorization proof for these small cells

Choose δ≤min(δ₀,(4LN)^−1/2). Then for every j, Σ_{i≠j} c_ij≤2Lδ²(N−1)≤1/2. Consider random-scan conditional heat-bath Q on the product cell C for the actual stationary conditional μ. It is the average of the N orthogonal conditional expectation projections, hence self-adjoint positive contraction with invariant μ.

For two configurations differing in exactly one coordinate j, couple one heat-bath update using the same uniformly chosen coordinate. If j is updated the other coordinates agree and the coupled updates can be equal. If i≠j is updated, a common maximal coupling of the two conditional densities has probability of new disagreement at most c_ij; coordinate j remains different. Thus expected Hamming distance after one update is at most

    1−1/N+(Σ_{i≠j}c_ij)/N ≤ r = 1−1/(2N).

The product cell is a Cartesian product, so any pair can be connected by a path changing one coordinate at a time; the Hamming Wasserstein triangle inequality extends the contraction to arbitrary pairs. One can equivalently apply the bound on differences of expectations of bounded Hamming-Lipschitz functions and telescope along this coordinate path, avoiding global coupling-selection issues. Every bounded function is Hamming-Lipschitz with constant at most 2||f||∞, since distinct configurations have distance≥1. Iteration and integration against invariant μ yield

    |Q^n f(x)−μ(f)|≤2N||f||∞ r^n.

Bounded functions are dense in L²(μ). Positivity of Q and the positive scalar spectral measure exclude spectrum above r on the centered space (if spectral mass existed above r, its quadratic moment lower bound would contradict the all-n estimate). Thus Q has gap at least 1/(2N). Its exact Dirichlet form is

    ⟨f,(I−Q)f⟩ = N⁻¹ Σ_i E_μ Var(f | all coordinates except i).

Therefore the actual conditional measure satisfies approximate tensorization

    Var_μ(f) ≤ 2 Σ_i E_μ Var(f | all coordinates except i).

This argument uses an auxiliary heat-bath only to prove a static conditional-measure variance inequality. It does not replace the physical Wilson transfer, and its heat-bath rate is not claimed as a physical gap.

On each single conditional link cell, ||∇_i log w||≤2Cβ gives log-density oscillation≤2Cβδ. Haar cell PI plus bounded-density perturbation yields

    Var_i(f)≤C_G δ² exp(2Cβδ) E_i ||∇_i f||².

Combine with tensorization to conclude the **actual full product-cell stationary Poincaré inequality**

    Var_μ(f) ≤ 2 C_G δ² exp(2Cβδ) ∫||∇ f||² dμ.

The constant is uniform over all product cells of this mesh. This is not a statement that a heat-bath update is the actual reflected transfer, nor the whole unpartitioned stationary measure satisfies a uniform Poincaré inequality.

## 4. Uniform low-mode recovery with coarser geometric mesh

Let A_δ be conditional mean given the product cell index under actual π. Integrating the static conditional estimates over all cells gives for normalized physical low f

    ||f−A_δ f||²_π ≤ 2 C_G δ² exp(2Cβδ) B_var
     =8 C_G C² β² N δ² exp(2Cβδ)(e^(2am₀)−1).

Because L≥2C²β², choosing δ≤(4LN)^−1/2 makes β²Nδ² uniformly bounded (trivial if C=0), and the exponent 2Cβδ uniformly bounded. Consequently the error is at most C_* (e^(2am₀)−1)=O(a m₀) with C_* depending only on group, geometry and fixed representation, not a,V. For β≥1 we may choose δ of order 1/(β sqrt(N)) (subject to small fixed mesh limit), rather than order 1/(βN) needed by crude global density-ratio or ℓ¹ likelihood cell comparisons. At fixed physical m₀, accuracy tends to one uniformly across permitted volumes.

The product-cell index itself is not gauge invariant. Apply the compact gauge average to A_δ f; gauge invariance of actual π makes it an orthogonal contraction fixing physical f. Hence the approximation error does not increase. Let U_δ be the finite span of the gauge-averaged product cell indicator functions. It is a genuine invariant physical observable space. For centered f, subtract the constant expectation if needed and take the exact π orthogonal projection Π_δ; its squared overlap obeys

    ||Π_δ f||² ≥ 1−C_*(e^(2am₀)−1).

No symmetry restriction to center-even observables is made; the bound covers all centered physical low modes. The compact gauge averaging of finitely many cell indicators does not claim the range is itself a partition algebra, although the observation algebra generated by these averaged indicators contains their span.

The test count remains exponential in N, roughly [C_G(1+β sqrt(N))^(dim G)]^N before gauge averaging. Thus the calculation gives a meaningfully coarser guaranteed mesh, not a bounded-dimensional thick anchor class. The actual covariance team must work on this same finite generated observable span and physical P^n, not the auxiliary heat-bath Q.

## 5. Exact first leaf for a still smaller geometric or thick-fiber route

The mixed-Hessian bound used a worst-case covariance for every pair. The exact derivative identity shows what better physics would modify the mesh:

    Σ_{i≠j} sup_{x∈cell} ||Cov(∇_i log K,∇_j log K | x)||

or a suitable weighted/average influence matrix norm of the **actual vacuum-weighted receiving law**. If the true row/column sums were controlled independently of volume by a summable spatial score covariance estimate, then the tensorization argument would permit larger per-link cells without the N^(-1/2) loss. But even then the aggregate low gradient grows with N; recovery on a genuinely reduced observation class would need a stronger weighted gradient estimate on its omitted/tangent directions, or proof that low-mode variance is concentrated in fewer retained modes. The coarse-fiber PI is an exact sufficient requirement, not currently derived for arbitrary thick constraints sharing fine links; conditional coarea disintegration and geometry remain nontrivial.

For a general orbit label W, the clean variance-metric target is a true integrated inequality

    E Var_π(f|W) ≤ Σ_e b_e ∫||∇_e f||²dπ

(or equivalent conditional-path congestion bound with the weighted fiber tangent gradients). If such a bound holds for all f in the desired physical class, the exact low-mode estimate in section 1 gives loss at most 4C²β²(e^(2am₀)−1) Σ b_e. To obtain uniform strong overlap at fixed m₀ it suffices that a β² Σ b_e→0. This is weaker than a pointwise all-row likelihood comparison and could in principle allow coarse fibers with large configuration diameter. However no true bound with a substantially smaller number of thick observables is established here. The periodic center/winding obstruction still applies to any family restricted to contractible support.

Backward spectral target remains [the low-energy overlap criterion](BACKWARD-LOW-ENERGY-OBSERVABILITY.md): combine actual detecting overlap with genuine all-time covariance decay or retained one-step estimate in same physical units. The present work supplies an improved coverage estimate on a still-growing class, not the physical decay, matching elimination, or continuum existence.
