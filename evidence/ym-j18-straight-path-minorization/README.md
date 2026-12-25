# Actual Wilson straight-path cutoff-uniform local-bin minorization

Author: Uncle Ted.

**Scope:** analytic derivation with independent mathematical review, not a native Lean theorem or a mass-gap proof. Conditional on the explicitly listed geometry and bare-coupling scaling. This advances the raw matching-loop projected cut estimate, not the entire physical matching-space or the continuum theory.

## Statement

Let G be a fixed compact connected Lie group of positive dimension d, with normalized Haar H, bi-invariant Riemannian distance, diameter D, and a fixed smooth finite-dimensional unitary representation ρ. Consider the pure Wilson four-dimensional nondegenerate hypercubic lattice (no periodic identifications that make a selected edge repeat within a plaquette). The spacetime Gibbs action is the sum of β(1−Re tr ρ(U_p)/dim ρ) over plaquettes. The bare coefficient satisfies β≥0. At the matching slice take r fixed simple raw spatial Wilson loops, each with a straight fine-link side containing B−O(1) selected edges; each selected edge occurs once in its own loop and no elementary spacetime plaquette contains two selected edges, including across loops. The loops use disjoint edge sets and their selected sides can be separated by fine-plaquette buffers. The past slice contains none of the selected future edges. We use exact thin straight-path blocking, not smearing or flowed fields.

Assume the finite-volume stationary path law is the ground-state limit of this same pure Wilson transfer, at fixed cutoff and volume, as in §5.1 of the pinned source below. Assume B≥ℓ₀/a, β≤C log(1/a) for small a, with constants uniform over volumes being considered and r fixed.

There are explicit constants α(a)→1 such that the conditional distribution of the r future loop conjugacy classes given the entire past matching slice dominates α(a)^r σ_r; σ_r is the product of r Haar conjugacy-class laws. The inequality holds for almost every past state, uniformly over permitted volumes. The stationary marginal p of these future observations also dominates α(a)^r σ_r. For every Borel cut A determined by these r loop observations with 0<p(A)≤1/2, the actual stationary crossing probability satisfies

    Q(A,Aᶜ)/p(A) ≥ α(a)^r−1/2.

In particular for sufficiently small a, this is ≥1/4. The J.17 Cheeger conversion on this particular projected space would give rate at least 1/(32τ), with physical matching time τ>0 as defined there. This does not deduce the full matching-space J.18 predicate.

## Proof

1. Fix all fine spacetime links except the selected edges. Conditional Gibbs density factors into independent one-link densities q_e with respect to H, because no action plaquette contains two selected edges. A four-dimensional ordinary lattice edge belongs to at most six plaquettes. Every variable local plaquette factor is a trace of the form ρ(A g^± B) with A,B fixed group elements. Compactness, smoothness and the fixed representation give a uniform finite Hessian norm for its log-weight divided by β. Thus the Hessian of log q_e in the bi-invariant metric has norm ≤C₁β. This holds for arbitrary exterior links; constants are independent of lattice size.

2. Choose any maximizer g_e of q_e. Normalization implies q_e(g_e)≥1, and the derivative is zero there. Set s=min(s₀,(1+β)^−1/2), with s₀>0 smaller than the injectivity radius. Integrating the second derivative along a minimizing geodesic yields log q_e(g)≥−C₂ for d(g,g_e)≤s, with a fixed C₂≥0. Write v(t)=H(B_t(e)), and ν_s=H restricted to B_s(e), normalized. Then q_e H ≥ pβ(δ_g_e*ν_s), pβ=e^(−C₂)v(s). No measurable maximizer selection is required for the final uniform pointwise conditional inequality. Inversion and conjugation preserve ν_s because the metric is bi-invariant. The central probability ν_s commutes under convolution with each Dirac mass and hence with every probability measure by integration.

3. **Central-ball convolution bound:** m=max(2,ceil(4D/s)), u=s/(4m). For any target g, split a shortest geodesic from e to g into m equal pieces, producing increments g_j of distances ≤s/4 from e with product g. In the integral density formula for ν_s^{*m}(g), restrict the first m−1 factors x_j to B_u(g_j). They all belong to B_s(e). The bi-invariant product-distance inequality gives d(x₁…x_{m−1},g₁…g_{m−1})≤(m−1)u and hence d((x₁…x_{m−1})⁻¹g,e)<s/2. The final density factor is therefore also v(s)^−1. The restricted integration contributes v(u)^{m−1}/v(s)^m. This proves ν_s^{*m}≥[v(u)^{m−1}/v(s)^m] H (bound is on an admissible density version, or almost everywhere). Small-ball volume on a fixed compact Lie group obeys v(u)≥c_G u^d for small u.

4. Partition the selected ordered edges along a side into k=floor((B−O(1))/m) disjoint consecutive m-edge blocks. Fixed intervening links and orientations do not impede the central convolution: in each component where all m one-link minorization factors occur, the deterministic shifts and inversions may be moved past ν_s, leaving a translate of ν_s^{*m}. Thus each block law dominates γβ H, with

    γβ = pβ^m v(u)^{m−1}/v(s)^m
       = exp(−C₂m) v(u)^{m−1}.

This number lies in (0,1]. The block variables are independent conditional on the exterior. Expand their mixture decompositions; Haar absorbs left/right convolution by arbitrary probabilities, so every term with at least one Haar block has Haar loop product. The remaining selected and fixed factors are harmless. Each full ordered loop product therefore dominates α H, α=1−(1−γβ)^k. For r separated loops, exact conditional independence of their selected variables gives joint minorization by α^r H^{⊗r}; project to the conjugacy classes to obtain σ_r. Geometry must actually be checked before applying this: adjacent perpendicular sides may share a plaquette near corners. One can omit bounded endpoint buffers where needed, or restrict to separated loops as stated. No conditioning on extra coarse observations sharing selected edges has been used.

5. Since s is of order (1+β)^−1/2, m=O(√(1+β)), u is of order (1+β)^−1, and γβ≥exp[−C₃√(1+β) log(2+β)]. Thus kγβ→∞ under B≥ℓ₀/a and β=O(log(1/a)): log(kγβ)≥log(1/a)−O(√log(1/a) log log(1/a))→∞. As 1−α≤exp(−kγβ), α→1. All constants are independent of exterior links and permitted finite volumes. The bare coefficient upper bound is an explicit assumption; identifying it from the paper's renormalized coupling calibration is separate.

6. For bounded nonnegative continuous gauge-invariant f of the selected future conjugacy classes and g of the past matching slice, integrate the conditional minorization over the exterior:

    E[f(Z)g(Y₀)] ≥ α^r σ_r(f) E[g(Y₀)].

At each fixed a and finite spatial volume, the normalized positive trace-class transfer with simple top eigenvalue has powers converging in trace norm to its vacuum projection (source §5.1). Hence the continuous mixed insertion inequality passes to the actual stationary path law with the same bounded local insertions. The finite selected set is kept fixed at this step; only afterward do we vary a. The compact slice and compact conjugacy quotient are metrizable, and their finite Borel measures are regular. First extend in g and then in f by measure dominance against continuous tests; use a countable generating algebra of future events and monotone-class argument to obtain the simultaneous almost-everywhere row inequality. Integrating over the past gives p≥qσ_r, q=α^r. Therefore p(E)≤qσ_r(E)+1−q, while each row K(x,E)≥qσ_r(E). Consequently K(x,E)≥p(E)−(1−q). Set E=Aᶜ, integrate on the past cut Z₀∈A, and use p(Aᶜ)≥1/2. This yields the stated crossing estimate. The same mixed insertion identifies the J.18 projected law K through the actual Doob/transfer path law, not a bare one-slice Gibbs surrogate.

## What this does not prove

* No uniform conductance of full matching cells, no uniform in-volume growing-dimensional product minorization: α^r can collapse when r grows without bound at fixed a. Nor does conditioning on arbitrary coarse exterior preserve the independent fine-link factorization.
* This is the **raw thin unrenormalized straight path**. Strong local Haar randomization may be evidence of ultraviolet perimeter fluctuations and loss of physical information, not of massive renormalized long-distance excitations. No inference to smeared/flowed, normalized or continuum operators, J.18 local-cell variance, J.33 discarded-sector bridge, or existence of continuum Yang–Mills.
* The stationary limit is at fixed a,V before cutoff scaling; no simultaneous growing-observable limit was assumed.
* Full J.18 remains unproved, as do the other physical hypotheses in the conditional manuscript. No claim of originality relative to earlier perimeter-law work.

## Source checks and related primary literature

- [Pinned conditional manuscript, arXiv:2612.30552v1](https://arxiv.org/html/2612.30552v1): §2.1 actual Wilson action, §5.1 stationary transfer, G.6–G.8 straight-path map, J.17–18 projected conductance and full matching-space conditions. The manuscript itself leaves its physical hypotheses conditional.
- [Simon and Yaffe, Rigorous perimeter law upper bound on Wilson loops (1982)](https://doi.org/10.1016/0370-2693(82)90815-2): relevant prior rigorous perimeter suppression, consulted publisher abstract only; do not infer novelty.
- [Borda, Equidistribution of random walks on compact groups](https://arxiv.org/abs/1906.09432): fixed-law exponential total variation under adaptation/aperiodicity and absolutely continuous convolution component. Above gives an elementary explicit cutoff-dependent lower bound for our varying central ball laws.
- [Brambilla et al., Phys. Rev. D 105, 054514 (2022)](https://doi.org/10.1103/PhysRevD.105.054514): static-energy additive self-energy divergence in lattice Wilson observables and cancellation in appropriate differences; not used in the proof.
- [Lüscher, Properties and uses of the Wilson flow (2010)](https://arxiv.org/abs/1006.4518): flowed-field observables differ from bare thin paths.
- Balaban's rigorous UV stability/large-field work: [1987](https://doi.org/10.1007/BF01215223), [1989 I](https://doi.org/10.1007/BF01257412), [1989 II](https://doi.org/10.1007/BF01238433). Integrated modified densities do not directly yield true conditional row transport.

Independent agents checked conditional factorization, central-ball product geometry, cutoff scaling, stationary-limit extension, and the distinction from renormalized physical gap. This is an analytic scoped result; it has not been fully formalized or compiled in Lean.
