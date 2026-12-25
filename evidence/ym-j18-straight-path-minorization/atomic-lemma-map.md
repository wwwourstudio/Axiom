# Atomic theorem dependencies and unresolved physical extension

Author: Uncle Ted.

Scope: decompose the analytic proof in [README](README.md), not assume that the full Yang–Mills problem is reducible to routine formal tasks. Labels A01–A27 below are independent review/check targets; the analytic proof uses these established geometric/measure facts, but they are not yet separately native Lean-certified. All geometry and transfer hypotheses are explicit.

| ID | Exact local claim | Dependencies | Status |
|---|---|---|---|
| A01 | A nondegenerate 4D hypercubic link lies in ≤6 elementary plaquettes. | lattice incidence | elementary count |
| A02 | Consecutive collinear edges cannot share an elementary plaquette; selected edges on separated sides also cannot share one. | incidence; actual geometry, endpoint buffers | elementary geometric condition |
| A03 | For fixed exterior, pure Wilson action on selected edges splits into sum of single-edge functions. | A01–A02 | derived |
| A04 | Conditional selected-link law is product of normalized individual weights wrt Haar. | A03; product integration | derived |
| A05 | Uniform Hessian bound Cβ on log weight: compact smooth representation of A g^± B, ≤6 terms, bi-invariant metric. | A01; fixed compact G/representation | derived |
| A06 | A continuous probability density on compact G has max ≥1; differentiable max has gradient 0. | probability, compactness | elementary |
| A07 | Geodesic Taylor bound gives log q ≥ −C' on ball radius s=min(s₀,(1+β)^−1/2) at max. | A05–A06 | derived |
| A08 | Translate ball to identity; qH ≥ e^(−C')v(s) δ_g*ν_s. | A07; normalized Haar | derived |
| A09 | Conjugation and inversion preserve metric ball around identity. | bi-invariance | elementary |
| A10 | ν_s central commutes with any probability under convolution; Haar itself absorbs all probability convolution. | A09; Haar invariance; Fubini | elementary |
| A11 | For compact connected Riemannian G, each g has shortest geodesic split into m increments, each ≤D/m. | Hopf–Rinow; metric G; compact connected | standard |
| A12 | d(product x_i, product g_i) ≤ sum_i d(x_i,g_i) by bi-invariance. | metric triangle, invariance | elementary |
| A13 | Set m=max(2,ceil(4D/s)), u=s/(4m); first m−1 factors in B_u(g_i) and target remainder lie within B_s(e). | A11–A12 | derived |
| A14 | Small metric ball Haar measure v(t) ≥ c_G t^dimG for t sufficiently small. | smooth volume in normal coordinates and compact fixed metric | standard |
| A15 | ν_s^{*m} ≥ v(u)^{m−1}/v(s)^m Haar, via convolution density integral restricted to first m−1 balls. | A13; Haar density/Fubini | derived |
| A16 | Block of m independent selected links, arbitrary fixed shifts and inversions, dominates γβ H, γβ=e^(−C'm)v(u)^{m−1}. | A04,A08–A10,A15 | derived |
| A17 | Independent k block laws each ≥γH give product ≥[1−(1−γ)^k]H. | A10,A16; positive mixture expansion | derived |
| A18 | m=O(√(1+β)), u≳(1+β)^−1, hence γβ≥exp(−C√(1+β) log(2+β)). | A14,A16; ceiling bounds | derived |
| A19 | Under specified B≥ℓ₀/a, β≤C log(1/a), kγβ→∞, giving α=1−(1−γβ)^k→1. | A18; elementary log inequalities | derived, scaling assumption explicit |
| A20 | r separate loop product conditionally dominates α^r H^⊗r, and conjugacy pushforward gives σ_r. | A02,A04,A17; disjoint loop geometry | derived |
| A21 | Integrating exterior against nonnegative g(Y₀) gives E[f(Z)g(Y₀)]≥α^r σ_r(f)E[g(Y₀)]. | A20; past excludes selected links; f,g nonnegative | derived |
| A22 | At fixed a,V positive trace-class transfer with simple top 1 has powers → vacuum projection in trace norm. | paper §5.1 hypotheses; trace eigenvalue sum and dominated convergence | source-supported |
| A23 | Continuous gauge-invariant mixed insertion expectation converges in stationary transfer path law. | A22, path transfer identification for pure Wilson; same action and observables | source-supported |
| A24 | Continuous mixed inequalities extend to arbitrary Borel rectangles by positive regular measures. | A21,A23; compact metrizable slice/class quotient | derived |
| A25 | Countable generating class then monotone class yields common a.e. conditional row inequality. | A24; disintegration on standard Borel spaces | derived |
| A26 | If K(x,.)≥qσ and p≥qσ, then K(x,E)≥p(E)−(1−q); use residual p−qσ total mass 1−q. | A25; p stationary | elementary |
| A27 | Integrating rows on any local-bin cut with 0<p(A)≤1/2 gives conductance ≥q−1/2, eventually ≥1/4. | A19,A26; fixed r | derived |

## Missing physical frontier, not completed by A01–A27

- **M01**: identify the exact physical matching variables (not a raw thin-loop class if renormalized, smeared, or flowed). Derive actual pushforward/conditional spacetime action, including any additional constraints or counterterms; A03 need not survive.
- **M02**: prove volume-uniform actual full matching-space cut or Poincaré estimate. A20's common Haar mass α^r loses power as r grows at fixed a. A separate approximate tensorization/locality or correlated-cut argument is necessary.
- **M03**: extend to the actual vacuum-weighted conditional law given arbitrary matching exterior, including rare positive-mass cells. Marginal defect-density estimates and pure exterior-selected fine-link conditioning are not equivalent to this.
- **M04**: establish genuine temporal decay/common exponential rate or direct energy estimate for dense physical observables uniformly in cutoff/volume, rather than uniform small amplitude. For a centered f of the fixed loops, A25 implies |P_t f|≤2(1−α^r)||f||∞ for any t≥1, but supplies no t-dependent factor. Even a positive spectral measure (1−δ)δ₀+δδ_(1−ε) has all positive integer moments ≤δ while its spectral decay exponent can be arbitrarily close to zero. Nor do compressed P_b necessarily form a semigroup. Thus repeated use of A25 cannot establish the physical rate without a new support/closure or decay estimate.
- **M05**: prove local-cell variance, discarded-sector comparison and remaining matching-bridge conditions of J.18/J.33; do not infer them from local-bin conductance.
- **M06**: construct nontrivial continuum theory satisfying the original Clay requirements, with convergence and physical-scale gap; do not infer from cutoff-uniform bare thin-loop randomization.

All M-labels remain unresolved in this work. A01–A27 are the dependency boundary for one genuine local estimate; M01–M06 are research fronts, not artificially asserted atomic axioms. Review: peer checked A02–A04, A08–A20, A22–A27; the explicit time-mixing obstruction prevents circular use of local amplitude. No native Lean certification of these individual labels is claimed.
