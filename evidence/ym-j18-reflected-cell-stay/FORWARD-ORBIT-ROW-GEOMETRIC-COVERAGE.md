# Uniform geometric low-mode overlap on the actual fine orbit, and reduced-fiber obstruction

Author: Uncle Ted.

An actual finite-cutoff Wilson geometric coverage theorem with **uniform low-energy detection accuracy** for a growing fine-orbit partition. It does not establish decay on that partition, a tractable reduced thick class, continuum existence, or a mass gap. No native Lean certification claimed. It is independent of the Fourier/Casimir hierarchy; compare [ten coverage leaves](COVERAGE-TEN-DEPENDENCY-LEAVES.md) and [fine transfer regularity](FORWARD-CONSTRUCTIVE-MODE-COVERAGE.md).

## 1. Actual orbit row score and compact quotient

Use the actual fine Wilson transfer at fixed finite spatial volume with N spatial links, compact connected G, product Haar, bi-invariant per-link geodesic metric d_G, actual stationary vacuum Ω and π=Ω²ν. The physical time step is a. The source transfer and Markov normalization are as in [Appendix P.9–P.15/P.23](https://arxiv.org/html/2612.30552v1). The positive smooth kernel K(x,y) satisfies ||∇_{x_e} log K||≤Cβ by actual local plaquette incidence, C=3 C_rep for ordinary 3D spatial lattice (or actual multiplicity bound). The Perron equation gives ||∇_{x_e} log Ω||≤Cβ. Therefore normalized actual fine Markov row density p(x,y) relative to Haar has

    ||∇_{x_e} log p(x,y)|| ≤ 2Cβ.

Gauge covariance implies P(gx,gA)=P(x,A) for all gauge transformations. Average the output y over the compact gauge group to obtain p̄(x,y)=∫p(x,g y)dg, invariant in each of x,y because p is simultaneously equivariant. This represents the true induced Markov row on spatial gauge orbits relative to pushforward Haar. The derivative bound survives the positive averaging, or equivalently integrate the ratio inequalities for the original kernel. The resulting density is continuous and everywhere strictly positive. It has full-support reference measure on the compact orbit quotient.

Define d₁(x,x') on orbits by inf over gauge transformations of Σ_e d_G(x_e,(g·x')_e). Gauge transformations are product isometries for this ℓ¹ metric; compactness ensures the infimum is attained, and distinct orbits have positive separation. It is a metric on the compact quotient. Integrating the score along minimizing single-link geodesics in the product (and then minimizing over gauge orbits) gives the genuine physical row ratio

    |log p̄(x,y)−log p̄(x',y)|≤2Cβ d₁(x,x').

This is a bound on the exact one-fine-step kernel, not the compressed matching kernel of a non-Markov blocked process.

## 2. Small total orbit diameter yields an actual hidden-channel contraction

For a finite Borel partition of the fine orbit quotient into cells of d₁ diameter≤D, let W label the cell, μ_w=Law(X|W=w) for the stationary fine orbit X, and ν_w=Law(Y|W=w) for its next orbit Y at physical time a. Ignore zero-mass cells only. For any x,x' in the same cell, the exact row comparison gives P_x(dy)≥c P_{x'}(dy), c=exp(−2CβD)∈(0,1]. Integrating x' over μ_w gives

    P_x(dy) ≥ c ν_w(dy).

Therefore the actual conditional joint law J_w(dx,dy)=μ_w(dx)P_x(dy) satisfies J_w≥c μ_w⊗ν_w. If c<1, subtract this product component and divide by 1−c. The result is a probability coupling with precisely μ_w and ν_w as marginals (verify by integrating either variable). For c=1 it is exactly the product. For any g(X) centered conditionally on W and any test h(Y,W) centered conditionally on W, the product term contributes zero and Cauchy–Schwarz inside the residual coupling gives

    |E[g(X) h(Y,W)]| ≤ (1−c)||g||₂||h||₂.

By Hilbert space duality this yields actual hidden-channel contraction

    ||E[g(X)|Y,W]||₂ ≤ (1−c)||g||₂.

Let f be any physical L² function, g=f−E[f|W]. The variance identity under conditioning on (Y,W) and projection optimality against f(Y) give

    [1−(1−c)²]||g||²
       ≤ E Var(f(X)|Y,W)
       ≤ E|f(X)−f(Y)|² = 2⟨f,(I−P)f⟩.

This is a genuine geometric energy recovery bound that does not require stationary approximate tensorization, conditional receiving Poincaré, or a full-gap assumption. It works for the chosen partition including all physical gauge directions, and uses the original fine physical time.

## 3. Uniform overlap over all low-energy vectors without growing-volume constants in the error

For normalized centered f in 1_[0,m₀](H), where H=−a⁻¹ log P, the last energy is ≤1−exp(−a m₀). With Π_W the exact conditional expectation in the actual orbit L², we obtain

    ||Π_W f||² ≥ 1−2(1−exp(−a m₀))/(2c−c²).

Take a fixed positive reference length a_ref and ε_a=a/a_ref∈(0,1). For any chosen 0<κ<1 set

    D(a)≤κ log(1/ε_a)/(2Cβ(a))          (β(a)>0).

Then c≥ε_a^κ, 2c−c²≥c, and 1−exp(−a m₀)≤a m₀. Therefore

    ||Π_W f||² ≥ 1−2 a_ref m₀ ε_a^(1−κ).

This is a genuine **uniform cutoff/volume detection accuracy** for all centered low-energy vectors in the original fine stationary physical space, provided the partition has the prescribed total orbit diameter. The cell count grows drastically with the number of fine links; the error bound itself does not. In particular for sufficiently fine a, the finite physical indicator class of this partition has a nonzero overlap with every low eigenspace, without assuming the desired mass. At β=0 the rows are independent of x and one may take c=1 directly.

Existence of a finite Borel partition: cover each compact G by a finite δ-net with δ=D/(2N), use their products as a D/2-net for the ℓ¹ product metric and project to the compact orbit quotient. Choose a finite ordered nearest-net-point partition, resolving distance ties by index; Borel distance functions give Borel cells of diameter≤D. Remove only zero-measure cells. Standard fixed-compact-manifold covering estimates give count at most

    [C_G (1+N/D)^(dim G)]^N

(up to a fixed metric scale in the constant). This is exponential in N with a fine mesh per link; it is not a tractable low-dimensional anchor map. It covers every gauge-invariant physical state including center/winding charged sectors rather than projecting them out. For a finite center one may refine the partition by all center-seam transforms to make the span symmetric under those transformations, at most a finite power cost; overlap can only improve. Gauge-invariant cells need not themselves be center-invariant.

The actual observed finite indicator subspace is U_W=Ran Π_W (centered against π where required). Its two-time covariance at any physical t=n a is given by true P^n in the fine space, not by iterating the one-step indicator compression. The decay team must bound the full growing U_W test space (or an independently detecting reduced subfamily) at true physical times. Uniform approximation alone is not a gap.

## 4. Exact weaker geometry target for a reduced thick label

The argument in section 2 does not actually require small configuration metric diameter. It suffices that actual rows within each fiber of a chosen gauge-invariant thick/anchor observation have relative lower comparison to their true conditional receiving marginal ν_w, with coefficient c(a) obeying a/c(a)→0 uniformly over volume. A sufficient stronger condition is a pointwise log-row diameter O(log(1/a)) with coefficient strictly less than one in the corresponding dimensionless exponent. The appropriate row distance is

    d_row(x,x')=ess sup_y |log p̄(x,y)−log p̄(x',y)|.

Thus the exact next geometric physical task is a reduced observable whose fibers retain enough information to control true row likelihoods, or a weaker averaged conditional channel comparison. One must still independently establish decay for the chosen retained subspace.

## 5. Actual SU(2) lower bound obstructs naive extensive thick-fiber merging

For SU(2) represent group elements by unit quaternions so Re tr(x y⁻¹)/2=⟨x,y⟩. In temporal gauge after averaging receiving gauge transformations, the kinetic factor (omitting constants) is

    Jβ(x,y)=∫ exp[β Σ_e ⟨x_e,(g·y)_e⟩] dg.

Let d₂²(x,x')=min_g Σ_e ||x_e−(g·x')_e||² in Euclidean quaternion chord distance. Then Jβ(x,x')≤exp(βN−β d₂²/2) because unit quaternion inner product is 1−half squared chord distance. For Jβ(x,x), restrict every vertex gauge element to a metric ball of radius c₀/√β at the identity for β≥1. Link transforms then have chord differences ≤C/√β by bi-invariance and comparison of fixed group/chord distances; each link loses at most a fixed constant in its exponent. The product vertex Haar probability is at least (c₁ β^(−3/2))^{N_v} for constants depending on fixed group. Hence

    Jβ(x,x)≥exp(βN−C₂ N)(c₁ β^(−3/2))^{N_v},

uniformly in x (same for x'). On ordinary periodic connected graph N_v≤N.

In the actual gauge-projected normalized Doob log-row double difference

    log p̄(x,x)+log p̄(x',x')−log p̄(x,x')−log p̄(x',x),

spatial weights, Perron Ω and normalization cancel exactly; only the symmetric Jβ kinetic factors remain. The previous estimates give lower bound β d₂²−C₃ N log(2β). The quotient receiving reference has full support and the row is continuous, so the essential sup in the row distance sees these values. Taking half of the positive part of the double difference implies

    d_row(x,x') ≥ max(0, β d₂²/2−C₄ N log(2β)).

In particular if a proposed reduced thick label merges two orbits whose squared chord distance after optimal gauge alignment is ≥δ₀N with a fixed δ₀>0, then for sufficiently large β this lower bound grows proportionally to βN. Such fibers cannot satisfy the strong uniform pointwise row comparison of section 4 at large volume. This is an actual fine Wilson obstruction to that **sufficient row metric** criterion; a weaker probabilistic overlap may still hold, and no claim is made that low modes occupy such fibers or that a particular thick label necessarily merges them.

## 6. Five backwards work packets, current status

- **C1 actual transfer:** target physical gap after exact normalization; minimal predecessor is true P with Ω=1 and a physical time. Source P.13–15 supplies fixed-cutoff version. No substitution by unnormalized K or an empirical row. Red: full continuum/matching physical identification.
- **C2 actual low spectral window:** target exclusion of 1_[0,m₀] on centered physical space. Minimal predecessor is observable spectral visibility plus true covariance at a common physical rate. Section 3 now supplies uniform quantitative visibility on an actual (large) finite partition. Red: common decay on that very class or independent smaller detecting class.
- **C3 score gradients:** target hidden recovery inequality; minimal predecessor is true same-cell row comparison. Actual local K derivative and Perron derivative supplied. New section 2 removes global receiving PI. Red: reduced thick-fiber relative or averaged channel comparison; section 5 gives a real failure-mode test.
- **C4 gauge projection and center:** target detection of every physical symmetry sector. Actual orbit metric, positive gauge average and compact partition are checked. No center sector removed. Contractible-support-only tests leave charged winding sectors invisible, as in the prior note. Red: smaller covering family including charged sectors or independent charged gap.
- **C5 finite approximation:** target explicit observer family with verified projection overlap. Compact net partition and true conditional expectation produce uniform accuracy independent of N in the error, while count grows exponentially. Prior Haar/Casimir approach and source finite row truncation are complementary. Red: physical-time uniform covariance on this growing class; no termwise core limit or finite model benchmark can replace it.

Five packets have independently specified acceptance and current outcomes. They are not five claimed autonomous long-running LLMs. The precise current physical problem for the decay team is actual ⟨h,P^n h⟩ common positive physical exponent or weighted susceptibility on this gauge-orbit partition space (or a smaller independently detecting class), with all permitted cutoffs and volumes. No result in this document solves that decay.
