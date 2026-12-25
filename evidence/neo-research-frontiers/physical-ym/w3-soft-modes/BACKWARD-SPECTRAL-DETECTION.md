# Backward spectral detection: finite-horizon frame coverage and all-time observable algebra
Author: Uncle Ted.

This is a backward criterion for the original centered physical transfer Hilbert space, not a proof of its low-energy gap or of actual Wilson observable decay. It complements BACKWARD-LOW-ENERGY-OBSERVABILITY.md and forward pinned-law work.

## 1. Exact finite-horizon thresholds, including spectral subspace without eigenvectors

Let H>=0 be the self-adjoint physical energy operator on the centered real/complex Hilbert space (vacuum removed), P_t=exp(−tH). Let E=1_[0,m0](H) be its spectral projection for energies below fixed m0>0. No discrete spectrum or isolated eigenvectors is assumed. For any unit f∈Ran(E), any g,
<g,P_t g> >= e^{-tm0} ||Eg||² >= e^{-tm0}|<f,g>|².

Let Π be an orthogonal projection onto actual centered retained-observable subspace (conditional expectation in the stationary L² representation, or its correctly identified physical Hilbert analogue). Set g=Πf. Then <f,g>=||Πf||². If observed compression on Ran(Π) obeys
<h,P_t h> <= q_t ||h||²
for all h there, with q_t=1−A_t dimensionless actual bound, then
||Πf||² <= q_t exp(tm0)
(for Πf=0 trivial, otherwise divide by ||Πf||²). Thus a single finite-horizon sufficient coverage condition is
E Π E >= ρ E with ρ>q_t exp(tm0).
The inequality is in quadratic-form/operator order on the true low spectral space; it excludes E≠0. It is not enough that Π retains some local information or is nonzero. If q_t exp(tm0)>=1 this particular finite horizon cannot certify exclusion even with full Π. For fixed step b take t=nb; physical energy scale m0 appears only through time t.

More generally take finite or countable actual centered observables g_j in the physical Hilbert, positive weights w_j. For finite sum or convergent nonnegative sums, suppose
E (∑_j w_j |g_j><g_j|) E >= κ E, κ>0.
This means every unit f in real low-energy space has ∑w_j|<f,g_j>|²>=κ. This is a **low-spectral frame**, not merely pairwise similarity or completeness of generating names. At one tested time t, if
∑_j w_j <g_j,P_t g_j> <= B_t,
then existence of nonzero E gives B_t >= κ e^{-tm0}. Consequently B_t e^{tm0}<κ excludes the low spectrum. If individual correlation bounds C_j exp(−μt) hold with shared μ>m0 and ∑w_j C_j=Cfinite, sufficient time t obeys t>log(Cfinite/κ)/(μ−m0) when the logarithm is nonnegative. For finite frame size M the rank on Ran(E) is <=M, so the lower frame inequality cannot hold if dim Ran(E)>M. Frame overlap and decay bounds must refer to the same physical state, centered inner product and observable realizations. No claim that current numerical coarse tests supply κ.

## 2. All-time qualitative detection removes the uniform overlap requirement

For fixed actual centered observable g, if <g,P_t g> <= C_g exp(−μt) for all increasing tested times t→∞ with common μ>m0, then
||E g||² <= C_g exp(−(μ−m0)t)→0.
Therefore Eg=0. If a dense linear subspace of the centered physical Hilbert has such bounds with **the same exponent μ** (prefactors C_g may depend on g, support, polynomial degree, and finite volume provided the desired exponent is uniform), then the bounded projection E vanishes on a dense set, hence E=0. No quantitative uniform lower overlap is required. Even one nonzero fixed overlap is enough to detect each actual low spectral component if all times really available. Conversely proving a finite set of short-time correlations or each observable having some positive exponent μ_g with inf μ_g=0 does not prove a common gap. This is spectral positivity, not an analytic continuation of noisy finite data.

For stationary finite-cutoff Hilbert L²(μ) gauge-invariant functions, normalized Wilson transfer representation may give this analytic framework; continuum reconstructed OS Hilbert density and observable convergence remain distinct tasks. Do not replace physical observable inner product by Haar or by a model feature metric.

## 3. Explicit complete gauge observable algebra (SU(2), finite graph)

For a finite connected oriented graph choose spanning tree and root. Gauge transform along the tree; remaining independent rooted holonomies q_j, j=1...M (M=E_graph−V_graph+1) correspond to based loops, possibly long or winding. Gauge equivalence on these variables is simultaneous SU(2) conjugation. Write each q_j as unit quaternion (a_j,v_j) with real scalar a_j and v_j∈R³. SU(2) conjugation fixes a and rotates v by SO(3). Fundamental Wilson traces of loop words of length 1,2,3 determine:
- Tr q_i=2a_i.
- Tr(q_i q_j)=2(a_i a_j−v_i·v_j).
- Tr(q_i q_j q_k)=2(a_i a_j a_k−a_k v_i·v_j−a_i v_j·v_k−a_j v_i·v_k−(v_i×v_j)·v_k) for the stated quaternion orientation convention.

Thus the traces determine real parts, full Gram matrix, and orientation triple products. Equal Gram matrices imply the correspondence between these families of vectors extends from their spans to an orthogonal transformation: any linear relation has squared norm determined by Gram, so map is well-defined and isometric. If span rank<3, choose complement orientation so the extension has determinant +1. If rank=3, a nonzero triple product fixes determinant +1. Thus equal trace data gives simultaneous SO(3) rotation, lifted to SU(2) conjugation. The trace set separates gauge orbits, including singular lower-rank strata. This exact finite algebra has at most M+binom(M,2)+binom(M,3) basic trace generators. It is not necessarily spatially local: the spanning tree may be long and wrap around a torus.

Because the compact group orbit quotient is compact Hausdorff, real polynomial algebra in these continuous separating functions and constants is dense in continuous gauge-invariant functions by Stone–Weierstrass. Such functions are dense in gauge-invariant L² of any invariant regular probability measure on the finite graph (or use continuous approximation and compact group averaging, an L² contraction). Centering subtracts means. More generally for compact G, the gauge-averaged algebra of all finite products of representation matrix coefficients separates or spans invariants by Peter–Weyl and vertex gauge averaging; no assertion that one fundamental trace family suffices for arbitrary group. For infinite lattice with compact product regular law, continuous cylinder functions are dense; gauge averaging of a finite cylinder involves only its finitely many incident vertices and yields invariant cylinders dense in invariant L². Passing to reconstructed continuum physical space still requires faithful observable maps and known density.

The **entire polynomial algebra**, not just the basic generators, is a genuine dense spectral detector. For the finite graph, common all-time decay on each centered polynomial would suffice by section 2. For a restricted smeared/local/winding subset, density or a low-mode detection frame must be proved; smearing may erase modes, and a finite list of windings does not automatically restore all omitted directions.

## 4. Generator covariance decay does not lift to products

Let X={±1}^N with uniform μ, N>=2, χ(x)=∏_i x_i. Define
P(x,y)=2^{-N}(1+r χ(x)χ(y)), 0<r<1.
This is a strictly positive stochastic kernel, symmetric under μ; its operator is projection onto constants plus r times rank-one projection onto χ. Spectrum consists of 1,r,0 (PSD), so in the centered space slow eigenvector is χ with eigenvalue r→1. Every centered proper-subset coordinate observable g is orthogonal to χ by independence of the missing coordinate, and Pg=0. Hence every pair of centered coordinate generators, every linear combination of them, and indeed every proper-subset local observable has zero correlation for all n>=1. Yet product of all generators is χ with correlation r^n, and no uniform decay as r→1. The coordinate functions generate the full algebra under multiplication, but covariance bounds on generators fail to control products. The example is reversible PSD and gives time-reflection-positive stationary Markov correlation forms: site reflection gives squared conditional-expectation norm; midpoint reflection gives <h,Ph> ≥ 0. Thus merely invoking time reflection positivity in addition to generator covariance is not enough. No claim about arbitrary spatial chessboard inequalities or that this kernel is Wilson.

Gauge-compatible analogue: independent compact-group loop variables modulo conjugation, choose Haar-centered ±1 class functions with equal sign probability (non-atomic nonconstant class distribution), take their product χ and kernel density 1+rχ(x)χ(y) relative to product law. This still hides an invariant global mode from every proper-subset local class observable. It is only an obstruction to inference from bounded local tests, not a physical Wilson counterexample.

An actual sufficient product-scope result would be an all-time common-exponent bound for two-time moments of products of observable generators:
| E[∏ u_i(X_0) ∏ v_j(X_t)]−E[∏ u_i]E[∏ v_j] |
<=C_{u,v} exp(−μt),
for arbitrary finite products in the separating algebra. Then finite linear combinations follow by summing constants. Another sufficient route in stationary probability language is exponentially decaying alpha-mixing for **joint sigma algebras** of each finite generator vector across time, with common μ and support-dependent prefactors. For bounded functions covariance is bounded by 4 sup|g| sup|h| α(t) (layer-cake level-set representation). Pairwise generator covariance alone is much weaker; any chessboard or multiscale theorem used for the product lift must actually control these connected multi-observable time correlations. The existing forward score covariance route could yield contraction of the exact retained channel, but a backward low-energy coverage link or independent all-time algebra decay is still needed for full spectrum.

## Red leaves
- Show actual all-time common physical decay for a complete centered gauge observable algebra, without presupposing the desired gap; or
- Prove actual finite-horizon lower frame/Π overlap on the entire low spectral space, uniform relevant cutoff/volume, from a spectral/energy regularity estimate and genuine measurements.
- In continuum, show observable density in the *physical reconstructed* Hilbert, limiting decay and nontrivial existence.
These are not supplied by the gauge algebra completeness or finite pilots above.
