# Distinct route: block conditional dependence rather than whole-row minorization

Author: Uncle Ted.

This is finite algebra and probability research on what might replace global row-overlap bounds in the actual Yang–Mills matching transfer. It is not a proof that the tuned Wilson law satisfies the sufficient conditions. Independent physical input remains unproved. Relevant primary source: [Liming Wu, Poincaré and transportation inequalities for Gibbs measures under the Dobrushin uniqueness condition, 2006](https://arxiv.org/pdf/math/0611635), especially definitions in (2.3), Proposition 2.5 and Theorem 2.1. See also our prior [related mathematical curriculum](training/RELATED-MATH.md).

## 1. Two exact obstructions to a global-cell recipe

**Global row overlap is not necessary for a uniform gap.** Let epsilon in (0,1/2), a one-coordinate symmetric two-state transition P1 with diagonal 1−epsilon and off-diagonal epsilon, uniform law. Synchronous product P = P1^(tensor N) has centered spectral gap 2 epsilon for all N by tensor product eigenvalues. Yet for maximally different endpoints (all zeros/all ones), their common row mass satisfies

```text
sum_z min(P(0^N,z),P(1^N,z))
 <= sum_z sqrt(P(0^N,z) P(1^N,z))
 = (2 sqrt(epsilon (1−epsilon)))^N -> 0.
```

The uniform common-mediator criterion for a reference whose positive support includes these extreme pairs may fail despite uniform physical gap. It is a sufficient condition, not a necessary characterization.

**Tiny reflected cells can destroy artificial local gaps.** For full refresh P(x,dy)=mu(dy) and any cell of probability p, its reflected restriction is (1−p)I+p Pi_i, where Pi_i is refresh from the normalized cell law. Its gap is p if the cell has nontrivial centered functions. The original full refresh has gap 1; refining into many equal cells makes the restriction gap tend to zero. More generally a reflected cell with supremal stay mass at most s has E_Ki(f) ≤ 2s Var_mu_i(f), by subtracting its mean, (u−v)^2≤2(u²+v²), reversibility and the exit-reflection convention. Arbitrary fine bins therefore do not create uniformly gapped actual restricted dynamics.

## 2. Exact two-time variance relation

For reversible stationary physical P and law mu on X, sample Z from mu and draw X,Y conditionally independently with law P(Z,·). Symmetry gives endpoint law mu(dx)P²(x,dy). Therefore

```text
E_(P²)(f) = (1/2) E|f(X)−f(Y)|²
         = E_Z Var(f(Y)|Z).
E_(P²)(f) = 2 E_P(f) − ||f−Pf||² ≤ 2 E_P(f).
```

For an actual compressed P=P_b, this auxiliary P² is just its mathematical kernel square, **not** the physical compression at two blocked times.

A two-block approximate tensorization inequality on an actual stationary slab law implies a lower bound on the conditional variance on the right. But assuming that lower bound directly simply assumes a spectral gap for P². The next section gives a different, conditional derivation from individual spatial-coordinate influence bounds.

## 3. Finite product-coordinate coupling to a whole-block comparison

Consider a finite full-support probability law nu on a product of finite coordinate spaces, partitioned into two nonempty groups A and B. Full support ensures finite conditional random-scan Gibbs chains are irreducible; all conditional probability kernels are defined. For site i and j != i, define c_ij as the supremal total variation difference of the conditional distribution of coordinate i when exactly coordinate j in its exterior changes. Set c_ii=0. Choose strictly positive weights w_i; use weighted Hamming metric on each block and the induced weighted ℓ1 operator norm for the rectangular influence matrices.

For two fixed B-boundaries b,b', let δ_j=1[b_j != b'_j]. Couple the conditional A Gibbs samplers by choosing the same uniform random coordinate i in A, updating those two values by maximal coupling. A finite coupled chain has a stationary probability with the two desired conditional marginal laws (irreducibility of the marginals). Let p_i denote stationary probability of mismatch at i. By telescoping the conditional TV difference over changed coordinates and cancelling the unupdated probability from stationarity,

```text
p_A <= C_AA p_A + C_AB δ_B   (componentwise).
```

If a_A=||C_AA||_(w,1)<1, b_AB=||C_AB||_(w,1), iterate this inequality or sum in the weighted norm. We obtain

```text
W1,w( nu(A|b), nu(A|b') ) <= κ_AB d_B(b,b'),
κ_AB = b_AB/(1−a_A).
```

Likewise κ_BA=b_BA/(1−a_B) bounds the reverse conditional. The derivation works for finite coordinate alphabets and explicit conditional influence upper bounds, not arbitrary continuous charts without additional justification.

The **quantitative sufficient criterion** is η=κ_AB κ_BA<1. A simpler stronger condition is a uniform common weighted column norm q<1/2 for the full influence matrix; then a_i,b_ij≤q, so η≤(q/(1−q))². The refined block criterion may be better when cross influences are small but intra-block mixing remains strong.

## 4. From block influence to maximal correlation and factorization

For any real function f(A), the function b→E[f(A)|B=b] has Lipschitz seminorm bounded by κ_AB Lip(f) using the block coupling above. Applying the reverse conditional gives a bound η Lip(f) for the A→B→A Gibbs composition R_A. This operator is positive self-adjoint for the marginal of A; in a finite metric space every nonconstant eigenfunction has nonzero finite Lipschitz seminorm. Hence each nonconstant eigenvalue is at most η, and the squared maximal correlation between the blocks, the norm of R_A on centered functions, is at most η. Write ρ≤sqrt(η) for the resulting upper bound on maximal correlation.

For a centered joint function F, put u=E[F|A], v=E[F|B], S=||u||²+||v||². By maximal correlation and Cauchy–Schwarz,

```text
||u+v||² <= (1+ρ)S,
S = <F,u+v> <= ||F|| ||u+v||,
S <= (1+ρ)||F||²  (trivial if S=0, otherwise divide).
E Var(F|A) + E Var(F|B) = 2||F||²−S >= (1−ρ)Var(F).
```

This provides approximate two-block variance tensorization from the actual spatial conditional influence hypotheses, rather than postulating the desired physical gap. In the finite argument all constants are independent of the number of coordinates when the matrix norms are uniformly controlled.

## 5. Use in a physical slab

Let A be the target slice and B include every remaining coordinate of a finite matching-scale physical slab, in particular the source slice Z. For F=f(A), nested conditional variance gives E Var(f(A)|Z) ≥ E Var(f(A)|B). If the actual endpoint law is the stationary compressed physical edge law, the preceding identities yield E_P ≥ (1−sqrt(η))/2 Var.

A sharper direct argument uses that f(Z) is measurable in B and f(A) is measurable in A. On the actual stationary edge law, Cov(f(A),f(Z)) ≤ ρ Var(f), so E_P ≥ (1−sqrt(η)) Var. This does not require a whole-row overlap. The factorization and direct covariance routes are consistent; the projection characterization is not an independent proof of the needed influence hypothesis.

In the independent symmetric product example of section 1, intra-block influences are zero and cross-block weighted norm is exactly 1−2 epsilon for the identity-matched sites. The sharper estimate recovers gap 2 epsilon independently of N, even though the all-volume row overlap tends to zero.

## 6. What actual Wilson proof must establish

A uniformly calibrated, compatible finite-slab or exact blocked joint law, including the ground-state-weighted boundary factors; conditional product-coordinate representation or a legitimate generalization to charts and gauge-orbit measures; actual individual influences bounded in weighted norms a_A,a_B,b_AB,b_BA with strict uniform η<1; and passing to continuous compact group variables with measurable coupling, dense Lipschitz tests and spectral recovery. Positivity and local conditional Haar density alone do not imply these conditions. Frozen exterior charts and large-field regions must not be discarded. Local Wilson plaquette action at bare fine cutoff need not be weakly dependent at increasing beta. The original discarded-sector and continuum gates remain independent.

No model-specific constant has been certified by this finite argument. 
