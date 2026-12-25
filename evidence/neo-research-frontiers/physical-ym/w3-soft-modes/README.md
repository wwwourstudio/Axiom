# W3: remove hidden thin-path soft directions, rather than count exercises
Author: Uncle Ted.

## Actual dependency and exact status

The physical target remains the stationary-cell variance factorization for the original projected Wilson transfer: for m=C.law i and actual block-exterior sigma algebras V_j, Var_m(f) <= C_AT sum_j E_m Var_m(f|V_j), with bounded macroblock count and cutoff/volume independent C_AT. This combines with W1 (actual reflected stay s0>0) and W2 (actual conditional physical-channel correlation <1) in the separate REFLECTED-CELL-BLOCK-CHANNEL.md. None of those uniform physical premises is asserted here.

Archive SHA256 9823b58b2e788c9ce8f56d095c032837ce427bb02f69a735c6ca8348b0b6850e, CoarseProjection.lean / TotalVariance.lean. Exact archived native C.law is positive-cell conditional restriction. The attached Lean file verifies ten conditional/structural claims with native Lean 4.37.0-rc2; it is not the proof of W3.

1. Actual positive-cell conditional normalization (native).
2. Actual cell support (native); bounded physically useful macroblocks open.
3. Actual cell total variance (native); conditional variance is L² projection residual square.
4. Two-sample conditional variance identity (native binary representative).
5. Positive conditioning Bayes ratio cancellation (native scalar); actual nonlinear conditional fiber support open.
6. Nonnegative residual integration under actual measure domination (native); uniform domination open.
7. Two-sided density comparison transports reference AT (native arithmetic with actual residual/variance comparison premises). If a ν <= m <= b ν, all variance and block residual infima compare with factors a,b by taking the infimum over the same exterior-measurable function class; exact independent product gives reference C_AT=1 by Efron–Stein. Genuine physical conditional product not established.
8. Centered projection sweep contraction rho gives scalar telescoping closure (native). For each L² conditional expectation E_j, E_j is an orthogonal contraction. I-E_L...E_1 = sum_j E_L...E_{j+1}(I-E_j) by telescoping. Hence (1-rho)||f|| <= sum_j ||(I-E_j)f|| for centered f, and Cauchy gives C_AT <= L/(1-rho)^2. Actual sweep rho<1 uniformly open.
9. Uniformity in bounded L and rho (native constant comparison); physical family bound open.
10. Full-support correlated binary measure gives C_AT >= 1/(2δ) (native ratio for disagreement δ), so neither finite positivity nor individual support proves uniform AT.

## Exact checkerboard Gaussian obstruction

Source-linked starting point: straight-path block map in archived RG G.5/G.7/S7.45. Its differential at the identity is a sum along each selected coarse path, not a volume average. Consider the commuting scalar transverse direction X_1(x)=T u(x_2,...,x_D), other components zero and independent of x_1. Set u=0 on transverse pins all coordinates congruent to zero modulo L; selected straight path sums vanish exactly. On this direction exp(tX) keeps selected coarse links equal to identity; divergence is zero. The Wilson quadratic action on this restricted sector is the transverse nearest-neighbor Dirichlet form, up to positive normalization. This is a restricted quadratic surrogate, not an assertion that the full conditional nonlinear Wilson field has this exact marginal.

Take a transverse torus with each side a positive multiple of even L>=4 and no degenerate parallel adjacency. Write d=D-1, N total transverse vertices, p=N/L^d pins. Pin multiplicity is exact; pins are nonadjacent. Full graph regular degree D0=2d. Remove pinned vertices (Dirichlet zero), keep full diagonal D0; restricted precision Q=D0 I-A, where A is free adjacency. Q is positive definite because a zero Dirichlet-energy vector must be constant on the connected complete torus and vanish on at least one pin. The all-free ones vector has squared norm N-p. There are D0*N ordered edges initially. Exactly 2D0*p ordered edges touch pins (no pin-pin neighbors). Thus Rayleigh quotient for A is D0*(N-2p)/(N-p). Bipartite checkerboard parity is well-defined because every torus side is even. With parity blocks E,O, A has off-diagonal rectangular matrix B and B^T, and ||B||=largest absolute eigenvalue of A. Consequently

rho = ||B|| / D0 >= (N-2p)/(N-p) = 1 - 1/(L^d-1), rho<1.

Under the positive centered Gaussian with precision chi*Q for any chi>0, whiten coordinates by sqrt(chi D0), then do an orthogonal SVD within E,O. The pair along leading left/right singular vectors has precision [[1,-rho],[-rho,1]], covariance (1-rho^2)^(-1) [[1,rho],[rho,1]]. Remaining SVD pairs and unmatched modes are independent. Standardize this pair to unit variance U,V. They have corr rho, Var(U+V)=2(1+rho), and the conditional variance given either entire opposite parity block is 1-rho². Therefore for f=U+V, the sum of exactly two block residuals is 2(1-rho²). The actual Gaussian checkerboard AT constant must satisfy

C_AT >= 1/(1-rho) >= L^d-1.

Also the norm of the centered two-projection sweep is at least rho: apply the right projection to a unit Gaussian canonical variable in its own range, then the left projection maps it to rho times the other canonical variable. This directly falsifies cutoff-uniform checkerboard AT in the specified pinned scalar Gaussian with L=b/a→∞. Degree, pin count and covariance ratio are exact, not simulations. It does NOT falsify all choices of macroblocks, the actual Wilson stationary cell law, or Yang–Mills mass gap. Restricting a quadratic form to an invariant scalar test sector does not automatically identify a marginal of a larger Gaussian.

## Constructive alternative: augment by collective soft modes

Let H_a=a^-2 Q on the pinned scalar subspace (physical scalar normalization chosen explicitly). Use its orthonormal eigenbasis e_j, eigenvalues λ_j>0. Fix matching b and κ>0. In addition to old straight-path pin constraints, observe exact amplitudes h_j=<u,e_j> for λ_j<κ/b². Differences within the augmented affine fiber lie in span of remaining e_j and satisfy

<u,H_a u> >= (κ/b²)||u||².

The conditional Gaussian on remaining eigencoordinates for precision β H_a is independent with covariance eigenvalues (βλ_j)^-1 <= b²/(βκ). Gaussian AT is exactly 1 for the eigencoordinate blocks (any grouping of independent modes). This is a useful baseline, but the eigenvectors need not be local; W2 for the same blocks is not supplied. Neither concentration of arbitrary full field tails nor physical nonlinear stationarity follows from this.

Alternatively, before imposing pins, Fourier diagonalization on the periodic transverse torus gives λ(k)=4 a^-2 sum_j sin²(π k_j/N_j). Record all real Fourier coordinates from eigenspaces λ(k)<κ/b² (for real u record conjugate modes consistently); adding old pin constraints does not weaken the Rayleigh inequality on the remaining orthogonal complement. Number of retained coordinates grows with physical volume, not necessarily bounded. Exact spectral pin eigenmodes yield Gaussian independence; unrestricted Fourier modes with pins need not, though coercivity still follows. Thick averaging or suitable coarse collective observables may lift the same low directions without recording all modes; a uniform comparison of their nullspace to the high spectral space is required.

## Exact disintegration and gauge obstacle

For original field law μ (standard Borel), original coarse measurement Q, measurable augmentation H and R=(Q,H), define exact new coarse law R_*μ and condition by R. The projection pr_Q pushes R_*μ to Q_*μ; for any integrable f, Eμ[Eμ[f|R]|Q]=Eμ[f|Q]. The corresponding physical edge law is pushed forward by R×R without changing the original edge measure. Any actual refined cells must use that exact new law; their W1/W2 and projected lower bounds must be re-proved. Infinitely precise nonatomic fibers use regular conditional distributions; they are not automatically positive mass cells in the archived finite C partition. Finite quantization keeps positive-mass structure but no longer removes exact all low-mode differences, requiring quantitative tolerance estimates or separate within-bin analysis.

Gauge invariance blocks a naive smooth augmentation at the flat connection. For compact semisimple G, constant gauge transformations act at identity on every tangent link by Ad_g. If H is any smooth gauge-invariant real scalar, DH_1 is invariant under simultaneous Ad. Restricting DH_1 to a single edge gives a linear functional ell with ell(Ad_g X)=ell(X). Differentiating g=exp(tZ) shows ell([Z,X])=0. Semisimplicity [g,g]=g forces ell=0 on each edge; hence DH_1=0. Therefore no collection of such smooth scalar Wilson traces or smooth spin-network invariants has first derivative spanning nonzero soft modes there. This is stronger than observing trace derivative zero for individual loops. Gauge orbit space is singular at flat connection.

Untraced based loop holonomies are gauge-covariant (root conjugation). Maximal-tree gauge framing may eliminate local gauge but leaves residual global conjugation. Adding an independent transforming frame R0 and using R0^-1 H_e R0 makes gauge-invariant coordinates on an extended field, not automatically on the original quotient; matching stationary and physical edge laws needs explicit construction. Alternatively nonsmooth orbit-distance or stratified nonlinear constraints might capture modes modulo simultaneous conjugation but require a new metric/fiber inequality. Neither approach is claimed complete.

## Next red leaves, not solved

A. Construct actual gauge-respecting augmented observation on original stationary Wilson state, or prove a genuinely equivalent extended-state formulation; ensure exact physical edge pushforward and measurable disintegration.
B. Show relative nonlinear action Hessian coercivity or uniform comparison to a Gaussian reference on genuine conditional stationary C.law, including fiber Jacobian and ground-state density. Quadratic high-mode coercivity alone is insufficient.
C. Establish collective macroblock conditional correlation W2 and reflected stay W1 on the same partition; fine bins may make stay vanish.
D. Establish projected cut uniformity on the refined observable and the separate continuum transfer program.

Related team source: evidence/ym-j18-reflected-cell-stay/ and evidence/ym-j18-transfer-comparison/. Local coarse near-Haar domination for bounded sets is useful but does not imply W3 across arbitrarily many variables; shared latent dependence is a counterexample. Prior conditional scalar and measure bridges remain valid with their stated premises.
