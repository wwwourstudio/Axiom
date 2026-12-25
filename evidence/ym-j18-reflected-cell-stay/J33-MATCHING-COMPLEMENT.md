# J.33 actual matching complement after an anchor partition

Author: Uncle Ted.

Exact conditional operator reduction; the uniform hidden-sector physical estimate remains open. No native Lean verification claimed. Source [G.31 and J.33](https://arxiv.org/html/2612.30552v1), especially (783)–(784) and (1324); [anchor direct assembly](ANCHOR-PARTITION-DIRECT-ASSEMBLY.md) proves an alternate conditional compression bound while the full reflected-cell gap remains missing.

## 1. Exact cross defect is a two-time operator discrepancy

Write S=T_K^b, τ=ba_K, and J the single-slice isometry. Let Π=JJ*, Q=I−Π, P_n=J*T_K^n J. Since S is a positive contraction,

    B=QSJ,
    B*B=J*S²J−J*SJJ*SJ=P_{2b}−P_b²≥0.

Thus the actual cross constant of J.33 is

    c² = ||P_{2b}−P_b²|| / τ².

The operator difference is computed from the genuine two-time conditional kernels, including the full slice gauge quotient. It is not the squared error of a surrogate against selected raw-loop labels. Also S²≤S implies

    0≤P_{2b}−P_b²≤P_b−P_b²≤I/4.

The rightmost bound is only an order-theoretic upper cap and not in itself a positive physical matching margin. On the centered slice space, if an independently proven full compression bound gives ||P_b||≤ε, then c²≤ε/τ² (or ≤max_{0≤s≤ε}s(1−s)/τ²). The vacuum contributes zero to the discrepancy. Positive actual compression gap less than 1 is not the same as small defect. In particular P_b need not be a Markov semigroup over b.

## 2. Exact hidden-sector realization from the fine Markov path law

At fixed fine cutoff and finite spatial volume, let X_0 be the fine physical slice and let the pure Wilson ground-state path transfer act as a positive self-adjoint Markov operator K on L²(π_fine), with the stationary actual path process. The coarse path is the exact gauge-compatible blocking pushforward. Assume this blocking maps the coarse positive-time observable algebra to fine positive-time observables (including the stated support conventions) and the stationary pushed-forward law agrees with the same exact blocked law used for T_K and J. The fine Markov path OS map is

    [F] ↦ E[F | X_0].

Indeed the past and future are conditionally independent given X_0 in the stationary two-sided fine Markov process, and reflection interchanges them. Hence the OS pairing equals the inner product of these conditional expectations. Gauge-invariant coarse cylinders pull back to the required physical fine space. The image of the complete coarse OS space is the closure M of these conditional expectations of its whole positive-time cylinder algebra, a closed subspace of the fine Hilbert space. It is not just the functions of the coarse initial slice.

Let J̃ be the image of the matching single-slice isometry inside M. Its range is all L² functions of the coarse orbit at time zero Z_0 (the slice map must actually depend only on X_0). On M, Q projects off that range, so vectors w in Q M obey E[w(X_0)|Z_0]=0 under the actual stationary fine law. Physical-time pairing at the matching duration τ agrees with pairing with the actual fine K^{τ/a_fine} when integer time step compatibility and support are satisfied. This follows on cylinder pairs from exact reflection/translation pushforward and then extends to the completion. No invariance of M under all fine time translations or equality of all compressed powers is assumed.

The complement requirement is therefore the actual estimate

    sup_{w∈M, E[w|Z_0]=0, ||w||₂=1}
        ⟨w,K^{τ/a_fine}w⟩ ≤ 1−τγ,   γ>0,

uniform in all selected cutoffs, volumes, gauge strata/history. It is a conditional-centered hidden-vector contraction on a genuine physical subspace. One valid strategy is to prove such an estimate on the dense explicitly represented cylinder differences
w_F=E[F|X_0]−E[E[F|X_0]|Z_0],
with a common coefficient and then use continuity. That strategy requires estimates for arbitrary polynomial/cylinder words, not only fixed local raw-loop tests. It does not assume the target full Hamiltonian gap. Bounding the Hamiltonian form alone on this nonreducing subspace, or measuring a finite set of centered correlations, does not establish this bounded physical-time contraction.

The complement vanishes if and only if for every coarse positive-time cylinder F, E[F|X_0] lies in the coarse-slice function subspace. This is a precise sufficient-statistic/Markov-information property of the actual pushed-forward path process. If the coarse path is itself Markov on the correctly specified physical orbit with correct reflection, its OS realization is indeed its slice L² and the complement is zero. Exact spatial/temporal blocking does not prove that Markov property: integrating hidden fine variables can generate interactions nonlocal in coarse time. G.31 itself allows the proper-range case. No evidence here establishes vanishing complement.

## 3. Substitute a proven compression estimate, not an assumed gap

On the vacuum complement decompose u=v+w, v∈Π Ran, w∈Q Ran. Suppose an actual full-slice bound A has been independently proved by anchor reflected-cell assembly (or the sharper measured-edge decomposition) and γ above plus exact cross c have been established. Let Dτ=(I−S)/τ. Then

    ⟨u,Dτu⟩ ≥ A||v||²+γ||w||²−2c||v||||w||.

For proposed physical threshold hτ(m)=(1−e^(−τm))/τ, the coefficient matrix is positive semidefinite after subtracting that threshold precisely if

    A≥hτ(m), γ≥hτ(m), c²≤(A−hτ(m))(γ−hτ(m)).

This is the (1324) certificate derived from its true operator quantities and works for any independently established A, including an alternate decomposition without reference charts. It is a mathematical replacement of the terminal compression proof, not a verification of the source's literal J.10/J.18 prerequisite. Physical scale normalization, earlier blocking complements/reverse-loss budgets, and local continuum reconstruction remain unchanged and open.

An optional alternate sufficient certificate follows from positivity of S: if its restriction quadratic forms on centered Π and Q have respective upper bounds a₀,d₀ (dimensionless), then ||S^(1/2)(v+w)||²≤(sqrt(a₀)||v||+sqrt(d₀)||w||)²≤(a₀+d₀)||u||². Therefore a₀+d₀<1 proves a full step gap at least (1−a₀−d₀)/τ without explicitly evaluating cross. This still requires an actual hidden-vector contraction; it is useful only if the compression is sufficiently strongly contracting.

## 4. What our anchor estimate cannot fill

The relative raw thin-loop row comparison controls a fixed set of coordinates. A centered hidden wavefunction can depend on the remaining fine links or on the information retained by the entire coarse history. It may even be conditionally orthogonal to all chosen raw anchor observations. The finite-label projected gap is not a bound on its physical step energy. Even a full slice compression gap, plus positivity, would only bound the off-diagonal defect as above, not the complementary block. Thus the next actual physics task is the conditional-centered hidden contraction (or a proven exact sufficiency/Markov closure) rather than recycling projected local-bin estimates.

A successful result must use the same stationary pure Wilson family and physical times, and supply the full-volume uniform coefficient needed at the matching scale. No synthetic matrix or hidden random variable example is being presented as a model-specific solution.
