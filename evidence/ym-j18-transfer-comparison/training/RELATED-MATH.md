# Functional inequality curriculum for the actual Wilson-transfer bottleneck

Author: Uncle Ted.

This scoped primary-source study covers the mathematical fields most directly tied to the J.18 conditional physical comparison. It does not pretend to encompass every mathematical field relevant to four-dimensional Yang–Mills. None of the external theorems is automatically a theorem on the tuned Wilson family. The six additional source-like training lemmas in this folder were compiled with the existing pinned Lean 4.37.0-rc2 on M1: all six declarations depend only on propext, Classical.choice and Quot.sound, no sorryAx. These local proof exercises do not include the held-out mass-gap exam statements.

## 1. Dirichlet-form comparison and multicommodity path flows

Primary: [Diaconis–Saloff-Coste, Comparison Theorems for Reversible Markov Chains, 1993, Theorems 2.1 and 2.3](https://www2.stat.duke.edu/~scs/Courses/Stat376/Papers/ConvergeRates/ComparisonReversMC_DiaconisSalaffCoste_AAP1993.pdf).

For finite reversible physical chain K with edge weights M and reversible reference R with edge weights q, allocate each q-positive transition (x,y) over paths of K-positive edges. The weighted load on a physical edge e accumulates route length times reference path mass. If this is bounded by A M_e, then E_R ≤ A E_K. In the same stationary law, reference spectral gap transfers with factor 1/A. With different laws the paper uses a further measure comparison.

Our two-hop mediator result is a concrete special route to A ≤ 4/α from common row overlap α. Reference edges may be singular relative to the physical kernel; actual paths must live on its support. For the Wilson matching family the missing assertion is uniform α or uniform length-weighted physical edge loading, not existence of a finite path at each cutoff.

**Lessons:** path sum/Cauchy-Schwarz; flow conservation; positive-edge support; edge congestion bound; unequal-law variance comparison; rejection when an edge has positive load but zero physical mass. Use exact finite rational cases; vary graph topology and path length independently, not just labels.

## 2. Projection, reflected restrictions and variance gluing

Primary: [Jerrum–Son–Tetali–Vigoda, Elementary bounds on Poincaré and log-Sobolev constants for decomposable Markov chains, Theorem 1](https://arxiv.org/pdf/math/0503537).

For a finite reversible chain partition, with projected gap λ_c, minimum gap λ_r among the **actual reflected restriction chains**, and γ = max_x P(x, outside x's cell) ≤ 1, their bound is

```text
λ_full ≥ min( λ_c/3, λ_c λ_r / (3γ + λ_c) ).
```

**Independent derivation sketch:** let W be expected within-cell variance, E_in and E_out physical energies. Resolve the coarse mean difference into three parts: shift from within-cell expectation to crossing-edge conditional expectation, crossing-edge difference, and the other endpoint shift. Weighted Jensen and exit probability imply E_coarse ≤ 3 E_out + 3 γ W, while λ_r W ≤ E_in and total variance ≤ W + E_coarse/λ_c. Combining yields the displayed bound. This may bypass a separate hand-imposed bridge comparison **if** J.18 chooses actual reflected restrictions, not a different reference form. Extending this finite-chain proof to all L² of the actual quotient probability space requires appropriate disintegration and uniform constants; the physical-time conversion still divides by τ. This does not control discarded physical Hilbert-space states.

**Lessons:** separate intra/inter edge sums, exit-weighted conditional mean shift, weighted Jensen, variance partition, two-budget minimum; negative controls with missing large-field cells or reference laws mismatched.

## 3. Martingale variance, independent resampling and dependent counterexample

Primary historical origin: [Efron–Stein, The Jackknife Estimate of Variance, 1981](https://doi.org/10.1214/aos/1176345462), and the free-case formulation reviewed in [Wu, equations (1.1), (2.4)](https://arxiv.org/pdf/math/0611635).

**Independent finite algebra:** if F_j reveals the first j independent coordinates, M_j = E[f|F_j], F_0 trivial and F_n complete, conditional-mean-zero increments are pairwise orthogonal. Therefore Var(f)=sum_j E[(M_j−M_{j−1})²]. Under the product law, Jensen after independently resampling coordinate j yields

```text
Var(f) ≤ sum_j E[ Var(f | X_{−j}) ].
```

This is Efron–Stein tensorization. For a general dependent law, the first martingale identity still holds but the product-law contraction need not. Counterexample: X₁=X₂ uniform ±1, f=X₁, both one-coordinate conditional variances vanish but Var(f)=1. Full-support approximate counterexample: symmetric two-spin distribution with probability of mismatch ε>0 and correlation 1−2ε. Each conditional variance equals 4ε(1−ε) for f=X₁ when updating X₁, while updating X₂ gives zero. No cutoff-uniform constant follows as ε→0.

**Lessons:** conditional mean zero, orthogonality, square expansion, Jensen under independent replacement, dependent counterexample; split train/test by dependence mechanism rather than coordinate permutations.

## 4. Quantitative weak-dependence spectral gap

Primary: [Liming Wu, Poincaré and Transportation Inequalities for Gibbs Measures Under the Dobrushin Uniqueness Condition, 2006, Theorem 2.1](https://arxiv.org/pdf/math/0611635).

Finite product-index set with compatible regular conditional specifications μ_i and metric d satisfying the stated moment conditions. C_ij is the supremal W₁,d change in μ_i divided by the changed j-coordinate distance. If ρ(C)<1 then the rate-one-per-site heat-bath generator L=Σ_i(μ_i−I) has gap ≥1−ρ(C), equivalently

```text
(1−ρ(C)) Var_μ(f) ≤ Σ_i E_μ Var_i(f).
```

Theorem 2.2 also combines uniform local gradient gaps λ₀ with the same dependence factor. Compact raw group variables give finite metric second moments, but do not give the influence spectral bound or the correct blocked conditional law. Gauge quotient cells may not even be literal products. Importantly random-one-link discrete time divides the generator by N; do not confuse its dimension-dependent gap with a complete fixed-duration sweep.

**Independent useful finite check:** for a nonnegative matrix C and strictly positive weights w, Cw≤q w implies ρ(C)≤q by diagonal similarity and the induced row-sum norm. Search for a small weighted norm certificate, but require actual certified influence entries for each relevant exterior and large-field chart.

**Lessons:** row influence from finite conditional laws, exact total variation in the discrete metric, weighted row sums, nonnegative-matrix perturbation, normalize one-step vs sweep, refuse inference when q≥1.

## 5. Entropy approximate tensorization and perturbation

Primary: [Caputo–Menz–Tetali, Approximate Tensorization of Entropy at High Temperature, Proposition 1.1 and Theorem 2.1](https://arxiv.org/pdf/1405.0608).

Their entropy factorization Ent_μ(F) ≤ C Σ_i E Ent_i(F) implies the variance inequality with the same constant C. Theorem 2.1 uses specified conditional probability ratios φ_i,k and their supremum and variation coefficients α_i,k and δ_i,k. Under entropy ergodicity and γ+κ<1 (their explicit row sums of products and fluctuations), C=1/(1−γ−κ). The authors formulate the theorem for finite/countable coordinate spaces and explain extensions; their boundedness requirements matter. For general bounded interactions, their Lemma 2.2 has a volume-oscillation-dependent perturbation factor, so it need not be uniform.

**Independent linearization:** set F=1+εg with bounded real g, expand x log x at 1, and the order-ε² term of entropy is ε² Var(g)/2; the same applies conditionally. Divide and pass ε→0. This shows exactly why approximate tensorization of entropy is a stronger usable route to the variance inequality. At Wilson ultraviolet fine cutoff β grows and global action oscillation is extensive. A high-temperature finite-discrete criterion cannot simply be asserted on the blocked, tuned, gauge-invariant full-cell law.

**Lessons:** entropy Taylor remainder, positivity of perturbed density, cancellation of first-order terms, uniform coefficient margin, measure oscillation perturbation, finite/countable support vs continuous-density extension.

## 6. Spectral calibration at fixed physical time

For a self-adjoint positive injective contraction K fixing constants, finite centered form gap g>0 for I−K gives centered spectral support in [0,1−g] (zero may be a limit point). On the log domain the physical Hamiltonian −log K/τ has lower edge ≥−log(1−g)/τ≥g/τ for 0<g<1. If K=P_b is a compression, it need not be the b-th power of a single-slice Markov kernel and this controls only Ran J₁. The actual J.18 bridge to the full cutoff theory requires complementary-state and cross terms, calibrated time and uniform matching trajectory. In a general reversible chain, positivity is essential for the log step; negative eigenvalues cannot simply be passed through log.

**Lessons:** scalar spectral mapping, positive margin, normalized form units, distinguish compression powers from transfer powers, exact finite counterexample with hidden low mode.

## Shared training policy

Six native source-like templates and action labels are in `training-templates.json`. Additional source families above are **curriculum specifications**, not independently compiled theorems and not a new million-run job. Generate exact finite positive/negative controls, preserve assumptions, group all syntactic descendants of a structural template in the same train/test partition, and require actual native Lean for any proof reported as verified. Neither successful synthetic exercises nor a lower reference heat-bath gap proves a uniform Wilson physical gap. 
