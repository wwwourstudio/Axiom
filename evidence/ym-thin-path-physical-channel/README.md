# Raw straight-path physical endpoint channel: bounded-fiber comparison and its collective obstruction

**Author: Uncle Ted.**

This note combines [the exact thin-path oscillation estimate](../ym-thin-path-exact-local-coercivity/README.md) with [the reflected-cell paired-source channel criterion](../ym-j18-transfer-comparison/REFLECTED-CELL-BLOCK-CHANNEL.md). It establishes a bounded-coordinate channel leaf for the actual stationary raw straight-holonomy law, not uniform macroscopic-block tensorization, a full physical transfer gap, or continuum construction. Analytic proof, not native Lean or numerical evidence.

## 1. Exact physical two-slice density

Use the independent straight path system G.7 of [Shabir–Gunara–Faizal v1](https://arxiv.org/html/2612.30552v1). Iterations of these aligned straight paths concatenate to a single straight path of L fine links, where L is the product of the block factors. This statement requires the same straight-path choice at every step; it does not apply to arbitrary averaged maps or effective theories substituted in a different representation. At matching spacing ℓ=La, consider spatial coarse paths on time-zero and time-τ slices with τ>0 an integral fine lattice-time separation. Those two spatial path systems use disjoint fine unoriented edges. Their joint law is the pushforward of the actual stationary fine Wilson measure, integrating all unobserved fine paths, temporal links and other time variables.

For a fixed finite spatial volume and cutoff the two-slice law has a strictly positive continuous density h(y,x) relative to product retained Haar measures. The prefix-Haar fiber transformation of the prior note changes a designated target path to any other holonomy while preserving every other observed path value, including the entire source slice. Finite temporal period conditional integrals yield the exact oscillation bound δ=3π²β_W/L for that target coordinate, uniformly over all exterior values and time periods. At fixed finite observed support, bounded local insertion derivatives give smooth density compactness as shown in the prior note; stationary weak convergence through the physical transfer identifies the limit. Thus the estimate holds for the true stationary joint density. Coarse gauge transformations at each time slice preserve Haar and the joint law, so h descends as density relative to the pushforward Haar quotient. The comparison remains true for any chosen representatives that differ only in the specified local block. Local anchored forest gauge fixing can express free chord changes without modifying exterior representatives.

The reference identifies the actual positive-time slice compression edge measure through its stationary two-slice probability (J.18 (1253)–(1254)). Thus in the case that this *same* matching raw straight-holonomy law and time insertion are used, h is the physical edge density, not an auxiliary stochastic law. A physical representation with positive vacuum factors and endpoint reference densities has the form h(y,x)=a(y)k_b(y,x)b(x) relative to corresponding Haar coordinates. All such separable factors cancel in a mixed log cross-ratio. No assumption that compressed time kernels form a semigroup is necessary. If the reference uses a renormalized effective replacement with different variables, its state and insertion identity with this law must still be proved.

## 2. Bounded-coordinate W2 paired-source channel

Let the two target states y=(u,v), y'=(u',v) share exterior v and differ in at most M retained link coordinates (or M local gauge-fixed free chords with representatives sharing exterior). Telescope the exact single-link oscillation estimate holding source x fixed:

`|log h(y,x)−log h(y',x)|≤Mδ`

for every source x, regardless of volume. Therefore

`osc_x log(k_b(y,x)/k_b(y',x))≤2Mδ.`

The statement about k_b follows by cancellation of all source factors and the x-independent target ratio. More fundamentally the estimate on h already suffices directly for the physical row, even if the slice compression is not an iterated physical semigroup.

Take any true measurable positive-mass source cell C and reverse conditional row

`H_y(dx) = h(y,x) 1_C(x) dH(x) / ∫_C h(y,z)dH(z),`

where H denotes the appropriate source Haar or quotient Haar. This is the actual restricted two-slice channel; the source cell is fixed for both rows. The ratio h(y,x)/h(y',x) lies between exp(−Mδ) and exp(Mδ), so normalization and restriction give

`H_y ≥ exp(−2Mδ) H_(y')`

as measures, and conversely. Hence Hellinger affinity ≥exp(−Mδ). Integrating over any actual restricted target fiber v for which these representatives/coordinates are available, the paired-source identity in the referenced channel note gives

`E_ρ Var(f(U,v)|X,V=v) ≥ exp(−2Mδ) Var_ν(f(U,v)|V=v).`

This is the W2 residual variance requirement for a **bounded-coordinate** target block. The cell may be nonrectangular; compare only pairs in the same actual fiber and with the same source cell. The conditional rows have common support because the finite physical joint density is strictly positive. No separate source vacuum moment, lower density domination of singular coordinate updates, or frozen auxiliary Hamiltonian is used.

What is not proved: W2 for a macroscopic block with number M growing unboundedly in spatial volume, W1 uniform same-cell return, W3 full stationary approximate tensorization, or any missing spectral complementary sector. For bounded M, δ→0 along β_W=O(log L), so the explicit channel coefficient tends to one; for M unbounded the estimate can deteriorate.

## 3. A one-sided-cell physical energy comparison avoiding singular support

Let M(dx,dy) be the normalized physical two-slice edge law and μ its stationary one-slice marginal. Let C_i be any finite measurable positive-mass partition and p_i=μ(C_i)>0, m_i=μ(·|C_i). Take one bounded block A of at most M₀ coarse link coordinates in the raw representation, exteriors E_X,E_Y on both endpoints, and arbitrary real f∈L²(μ), allowed to depend on the full state. The argument also applies to pullbacks of invariant functions.

Condition the edge law on X∈C_i and both exteriors E_X,E_Y. For each such exterior pair the permitted X block support is S_i(E_X)={x_A:(x_A,E_X)∈C_i} and the Y block support is the entire block group product (we did **not** condition Y to be in C_i). These are separate factors; whenever this conditioning matters they have positive Haar support. The conditional joint density has oscillation ≤2M₀δ relative to the product of normalized Haar restricted to S_i(E_X) and unrestricted normalized Haar on Y_A. This follows by changing each of the two endpoint blocks one link at a time, with all exterior values fixed. A positive normalized density of oscillation at most D on a probability space lies in [e^(−D),e^D].

The actual single-slice block conditional m_i(X_A|E_X) has density ≤e^(M₀δ) relative to the same restricted normalized Haar on S_i(E_X), by the corresponding one-slice bound. Therefore, for almost every permitted pair of exteriors,

`Law_M(X_A,Y_A | E_X,E_Y,X∈C_i) ≥ exp(−3M₀δ) [m_i(X_A|E_X) ⊗ Haar(Y_A)].`

No assumption is made that the first conditional marginal under the two-sided exterior equals m_i; the density comparison is what permits its replacement in a lower bound. The stationary physical probability on the conditioned exterior pair has X marginal law exactly m_i after integrating the Y exterior. By nonnegativity and the characterization of variance as the infimum over constants,

`E_M[(f(X)−f(Y))² | E_X,E_Y,X∈C_i] ≥ exp(−3M₀δ) Var_{m_i(X_A|E_X)}(f).`

Indeed the right product measure averages over Y values which merely choose constants f(Y) for the conditional X integral; every such choice has expected squared error at least that conditional variance. This works for measurable disconnected or unusual cell supports; it does not require their own Poincaré inequalities. Integrate actual conditional exterior weights, multiply p_i, and sum the disjoint source cells:

`2 E_P(f,f) = E_M[(f(X)−f(Y))²] ≥ exp(−3M₀δ) Σ_i p_i E_{m_i} Var_{m_i}(f|E_X).`

This is a direct dimensionless full physical energy lower bound for **one** bounded block's sum of conditional cell variances. Physical time normalization divides both sides by τ. It avoids imposing same-cell return, unlike a reflected-kernel comparison. It does not claim the resulting local form is the actual reflected cell row; in particular summing over many blocks costs their count unless a separate simultaneous factorization or weighted estimate is obtained. The actual bridge J.18 still requires this global summation control.

## 4. Why simultaneous twists and positivity are not yet enough

The prior note established the exact simultaneous-path derivative bound `|D²S|≤24β_W/L Σ_c||X_c||op²` and integrated force covariance/Fisher estimate without volume factor. These are for fixed directions, and their weighted scalar version controls only one directional derivative. They do not bound a variable gradient direction matrix pointwise, give an influence row sum, or establish that simultaneous conditional endpoint channels are products.

A particularly sharp countermodel shows the missing step even with positive transfer. Let h be a smooth centered nonconstant real SU(2) Haar class function, |h|≤1, second moment σ²>0. Define p_s=∏_(j=1)^N(1+s ε h(q_j)) dH(q_j), s∈{−,+}, 0<ε<1. Use the reversible stationary edge law

`M_N=1/2(p_+⊗p_+)+1/2(p_-⊗p_-)`

on X,Y in G^N, with common marginal ν_N=(p_++p_-)/2. Its Markov transfer Q is positive semidefinite because `⟨f,Qf⟩= E_s(E_{p_s} f)^2≥0`. Every single-coordinate conditional on all other variables, even at both endpoints, has density between 1−ε and 1+ε relative to Haar. The hidden sign can nevertheless be reconstructed collectively from either endpoint as N grows: under p_s, S_N=Σh has mean sεNσ² and variance ≤N, so Chebyshev gives probability of wrong sign ≤1/(ε² N σ⁴). By sign symmetry or centering the estimator, its cross-endpoint correlation tends to one. Simultaneous conditional maximal correlation of the full macroblock is therefore arbitrarily close to one, despite each fixed local channel being nearly independent and Q≥0. The stationary sum variable also has variance Nσ²+N(N−1)ε²σ⁴ while the sum of its single-coordinate conditional variances is ≤N, so W3 cannot follow solely from local near-Haar densities.

The same example has an averaged force/Fisher inequality analogous to the prior note: use latent energy −log p_s and smooth bounded h with bounded derivatives. Along fixed left-invariant product directions its second derivative is bounded above by Cε Σ||X_c||² for ε≤1/2. Conditional latent logarithmic differentiation and the same Haar integration-by-parts argument give the averaged covariance/Fisher bound, including the scalar weight version, without volume factors. Conditioning on exterior variables only changes the latent mixing weights; the same derivation applies. This confirms that **even the combination of local density comparison, averaged score control and positive transfer** is insufficient without spatial localization or a stronger conditional contraction theorem. It is not the actual Wilson measure or a statement that Wilson has a low-energy mode.

For the actual law, mixed coarse endpoint derivatives of log h equal the conditional force covariance plus a direct local second derivative term, which vanishes for paths not sharing a plaquette. The missing physical estimate is summable decay or another dimension-free control of the conditional force covariance, with cell supports and boundary histories. There is no such bound in the derived single-path oscillation or averaged identity. This is the next W2/W3 collective interaction leaf; converting the local inequality into a sum over volume without it would be unjustified.

## 5. Consequence for the unrenormalized thin map, not continuum identification

For any fixed finite set of M observed raw straight-path coarse links (even at distinct times), including after conditioning on any fixed exterior values, normalized joint density relative to product Haar lies in [exp(−Mδ),exp(Mδ)]. Its TV distance to independent product Haar is at most (exp(Mδ)−1)/2. Along β_W=O(log L), δ→0. Thus **all fixed finite raw thin-path holonomy marginals become independent Haar** in that limit, uniformly in total volume for that fixed set. Finite sets of disjoint time support have asymptotically factorized raw bounded observables. At fixed physical spatial volume there are finitely many matching coarse links, so the entire raw coarse slice also approaches product Haar if the fine limit is taken first, but this does not yield the requested uniformity in unrestricted volume or all renormalized insertions. Raw Wilson loops have not been renormalized here, and this conclusion is not a nontrivial local continuum theory. It reinforces why exact physical complementary sectors and renormalized observable identification cannot be dispensed with merely by proving a gap for a coarse raw-thin retained map.

The finite-block W2 comparison and the one-sided-cell estimate are now derived under the exact raw straight-map representation. Global collective interaction, physical complement, calibration and continuum gates remain open.
