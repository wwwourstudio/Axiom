# SU(2) finite stationary Wilson action: explicit O(1/β) bound

Author: Uncle Ted.

**Status:** exact mathematical refinement of W2-ACTUAL-STAPLE-FISHER.md Section 5. This removes its logarithmic loss for the standard finite homogeneous temporal-gauge SU(2) transfer stated below. It is a stationary average bound, not pointwise conditional misalignment, not a within-cell gap, and not the Yang--Mills continuum mass gap. No native Lean compilation is claimed.

## Hypotheses and source normalization

Finite nondegenerate periodic cubic spatial lattice in three dimensions, n=3 times number of sites oriented positive spatial links, m=n spatial plaquettes. SU(2) link variables with normalized Haar product. Coupling β≥2, isotropic Wilson normalized plaquette defect d(U)=1−Re tr U/2. Use unnormalized one-step temporal-gauge transfer
T_β = S_β C_β S_β,
S_β(U)=exp[−(β/2) Σ_{spatial p} d(U_p)],
C_β(U,V)=exp[−β Σ_{spatial links e} d(U_e V_e^{-1})].
Thus k_β=e^{-β A(U,V)} with A=sum n temporal defects plus half spatial action of each endpoint. All constants below refer to this normalization; if source divides kernel by its temporal row mass or λ, use the unnormalized representative for differentiation, which leaves eigenfunction and normalized Doob law unchanged.

T_β has positive continuous symmetric kernel on compact configuration space, a unique strictly positive top eigenfunction (positivity-improving compact transfer), with eigenvalue λ_β>0. Simultaneous local gauge transformations commute with both kernels; normalized positive eigenfunction is unique, hence gauge invariant. Thus λ_β is also top in the gauge-invariant physical subspace; non-invariant Rayleigh trial can legitimately bound the full top because this top is itself invariant. If gauge projection is included explicitly, this argument applies where actual projected transfer matches the restriction of this temporal-gauge operator. No assertion about differing blocked effective actions, noncompact gauge, external sectors, or unrelated continuum normalization.

## 1. Upper bound via actual temporal row integral

For SU(2) unit quaternion, u=d(U) has normalized Haar density (2/π) sqrt(u(2−u)) on [0,2]. Let
I_β=∫ exp(−βd(U)) dHaar(U).
Using sqrt(2−u)≤sqrt2,
I_β≤(2sqrt2/π) Γ(3/2) β^{-3/2} = C_H β^{-3/2}, C_H=sqrt(2/π).
The convolution kernel C_β has constant row and column integral I_β^n, so Schur bound ||C_β||_{2→2}≤I_β^n (constant function realizes equality). Since 0<S_β≤1, ||T_β||≤I_β^n, and
λ_β≤C_H^n β^{-3n/2}.

## 2. Lower bound by a near-identity trial

For β≥1 restrict each unit quaternion link q to Euclidean radius β^{-1/2} about identity 1. Then u=||q−1||²/2≤1/(2β). Haar measure of this cap:
∫_0^{1/(2β)} (2/π)sqrt(u(2−u)) du ≥(2/π)∫_0^{1/(2β)}sqrt u du = c β^{-3/2}
where c=4/(3π 2^{3/2}).

For all U,V in the cap product B, any spatial plaquette product of 4 links/inverses is within quaternion distance 4/√β of identity (unit-quaternion multiplication is isometric; apply triangle); hence spatial d≤8/β. Temporal U_e V_e^{-1} within 2/√β yields d≤2/β. The one-step full action A(U,V)≤(8m+2n)/β=10n/β. So k_β≥exp(−10n) on B×B. Rayleigh trial f=1_B/√μ_base(B) has norm1 and expectation ≥exp(−10n)μ_base(B), yielding
λ_β ≥ e^{-10n} c^n β^{-3n/2}.

Combining, with F(β)=−log λ_β:
(3/2)n log β−n log C_H ≤ F(β) ≤ (3/2)n log β+n(10−log c).
Coefficients c,C_H are independent of spatial period/volume. Ratio C_H/c=3 sqrt π exactly.

## 3. Concavity and actual action expectation

For positive β1,β2, θ∈(0,1), set β=θβ1+(1−θ)β2 and g=Ω_{β1}^θ Ω_{β2}^{1−θ}. Hölder gives
T_β g(U)≤[T_{β1} Ω_{β1}(U)]^θ [T_{β2} Ω_{β2}(U)]^{1−θ}
=λ_{β1}^θ λ_{β2}^{1−θ} g(U).
Pair with positive symmetric top eigenfunction Ω_β and cancel positive inner product. Thus λ_β log-convex, F concave. Kernel smooth in β and positive compact with simple top eigenvalue, so eigenvalue derivative by normalized eigenfunction:
F'(β)=−λ_β'/λ_β
=∫ Ω_β(U) k_β(U,V) Ω_β(V) A(U,V) dμ(U)dμ(V)/λ_β
=E_{stationary physical edge law} A.
Here ||Ω_β||₂=1. The edge law has stationary marginal Ω_β² dμ and actual Doob transition, not bare raw Haar.

By concavity, F'(β)≤2[F(β)−F(β/2)]/β. Since β/2≥1,
F(β)−F(β/2) ≤ n[(3/2)log 2+10+log(3 sqrt π)].
Therefore
**E A ≤ (2n/β)[10+(3/2)log2+log(3sqrtπ)] < 26n/β.**
No logarithmic loss remains. Every term is nonnegative. Spatial translation and cubic rotational symmetries, inherited by unique normalized ground state and actual stationary edge law, give each temporal plaquette and each spatial plaquette mean ≤26/β (spatial endpoint halves sum to a full n-plaquette expectation by stationarity). If symmetries reduced, only the corresponding orientation-family average bound follows; for each family of size comparable to n, obtain constant adjusted by multiplicity. The n spatial+n temporal defects share the total bound. This is an actual finite physical stationary energy estimate under the stated transfer hypotheses.

## 4. Effect on W2 local staple/Fisher route, and strict limitation

For an actual intermediate-link posterior staple misalignment D on a fixed selected local configuration, Section 4 of W2-ACTUAL-STAPLE-FISHER.md gives D as weighted sum of loop defects bounded by fixed-size local plaquette surfaces. Under homogeneous *stationary* full bridge the bound above therefore gives E_stationary D≤const/β with explicit incidence factor. E.g. each distinct-direction relative staple loop bounded by 4 Σ_four d(p) contributes at most 416/β; opposite-direction loop with eight faces contributes at most 1664/β. Multiply by weights and actual incidence; this is deliberately crude but volume independent. Gauge-conjugate transport does not affect d. Edges/pairs at adjacent slices have same stationary law under ground-state Doob process.

This does not establish actual needed posterior ED≤C/β conditioned on arbitrary initial y and terminal cell C along useful paths. Even with W1 stay≥s0, m=π|C normalized, current result only gives ∫ m(dy)E[D|Y_0=y,Y_b∈C]≤const/(s0 π(C) β), an uncontrolled small-cell factor and ordinary unweighted average. The exact local I versus −I two-step SU(2) conditional exterior counterexample still prohibits uniform arbitrary-exterior estimate. High-mode functions can concentrate on exceptional fibers. Need actual conditional/path-weighted staple alignment or quantitative bad-exterior return/decomposition, and macroblock conditional correlation extension. No global mass gap implication claimed.

Related source: [Lüscher's transfer lectures](https://luscher.web.cern.ch/luscher/lectures/LesHouches88.pdf) for temporal transfer convention. Source chain: W2-ACTUAL-STAPLE-FISHER.md, REFLECTED-CELL-BLOCK-CHANNEL.md, W2-TEN-ATOM-CURRICULUM.md. The β-normalization derivation is provided here in full so it need not rely on an empirical fit or unverified source claim.
