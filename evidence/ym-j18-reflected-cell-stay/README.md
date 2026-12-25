# Actual Wilson reflected-cell stay bounds from thin-loop density domination

Author: Uncle Ted.

Analytic result, not native Lean-certified. Uses the exact pure Wilson conditional action and actual stationary two-time path law as in [the prior straight-path result](../ym-j18-straight-path-minorization/README.md). The model-specific selected path geometry and bare coupling scaling assumptions remain. This does not establish the physical continuum gap or prove/refute the full J.18 hypothesis. In particular J.18 permits other chosen local kernels with a distinct global form bridge.

## 1. Exact reflected cell and a necessary stay bound

Let P=P_b be the J.18 stationary gauge-invariant slice compression with probability law μ, P=J₁* T_k^b J₁. The paper requires T_k positive and injective; in particular ⟨g,Pg⟩≥0. Let C be a measurable gauge-invariant cell with mass p=μ(C)>0, conditional measure μ_C=μ|C/p. Define the actual reflected/rejected transition on C by

    R_C(x,dy) = P(x,dy)1_C(y) + [1−P(x,C)]δ_x(dy), x∈C.

This is a reversible Markov contraction for μ_C (detailed balance follows from symmetry of μ(dx)P(x,dy), and its holding part is diagonal). It uses the original time step τ=ba_k, not time divided by the probability of remaining in C. Write Q_C for the restricted substochastic integral term (zero extension then P, then restriction); for f∈L²(μ_C),

    ⟨f,Q_C f⟩_{μ_C} = p⁻¹⟨1_C f,P(1_C f)⟩_μ ≥0.

Consequently the dimensionless reflected energy obeys

    D_C(f)=⟨f,(I−R_C)f⟩ = ∫_C P(x,C)|f(x)|² dμ_C − ⟨f,Q_Cf⟩
         ≤ s_C ||f||²,   s_C=ess sup_{x∈C} P(x,C).

On any cell with nonzero centered L² space, its optimal dimensionless Poincaré gap is therefore ≤s_C. In physical units λ_C≤s_C/τ. Positivity of P matters: a general reversible substochastic restriction does not have the last sign, and only the rough 2s_C bound follows from the symmetric edge square. Dividing by p or accelerating rejected updates does not remove this obstruction without changing the physical kernel and bridging its form to P.

## 2. Upgrade actual raw-loop minorization to relative density

Take compact connected G with bi-invariant Riemannian metric and smooth fixed unitary representation, pure Wilson action, ordinary nondegenerate hypercubic geometry. Choose r separate matching straight thin spatial loop sides satisfying the selected-link incidence condition (no plaquette contains two selected edges; across loops separate by a fine buffer; remove bounded endpoint buffers if needed). Each selected edge appears once in its own loop; none in the past. Let B≥ℓ₀/a be fine path length and β≤C log(1/a). At fixed a,V and exterior, the selected edge variables are independent.

For a selected edge e let q_e be the normalized conditional Haar density and M_e=max q_e. The uniform Hessian estimate for log q_e gives

    q_e(g) ≥ M_e exp(−C₀) for d(g,g_e)≤s,
    s=min(s₀,(1+β)^−1/2).

Integrate this inequality: 1≥M_e exp(−C₀) v(s) where v(s)=H(B_s(e)). Hence the same local estimate that gave the lower minorization yields

    q_e(g)≤M_β=exp(C₀)/v(s)≤C₁(1+β)^{dim G/2},

uniformly over exterior, e and volume. Use B−O(1)−1 selected links for the Haar-block amplification of the prior proof, reserving one more selected edge per loop. Denote its resulting mixture weight by α=1−(1−γβ)^k, with k≈B/m and γβ≥exp[−C₂√(1+β)log(2+β)] as already derived. The Haar component appears whenever at least one block is chosen from its Haar component. Since the reserved edge is independent conditional on exterior, in each residual component of the block mixture we may condition on all other selected edges; the loop holonomy is then A U_e^{±1} B, with the reserved density bounded above by Mβ. Haar invariance and inversion preserve this upper bound. Haar absorbs the reserved edge in the success component. Thus each conditional complete loop law has two-sided density comparison

    α H ≤ law(loop|exterior) ≤ u H,
    u=α+(1−α)Mβ.

The proof only uses measurable laws and constant bounds: any choices of maximizing center in the intermediate conditional proof need not be measurable because the final inequalities hold pointwise for all exterior values. The product inequality for separate loops is

    α^r σ_r ≤ law(Z|exterior) ≤ u^r σ_r,

with σ_r product Haar conjugacy-class measure, since independent selected groups give conditional joint independence. At each finite configuration all these inequalities hold for any finite number of sides fitting the separation geometry; constants α,u are independent of r unless side lengths differ (then use their common minimum lower bound). Under the assumed cutoff scaling, α→1 and u→1 since 1−α≤exp(−kγβ) decays faster than any inverse power of β. In a growing-r bound keep the powers explicit; no uniform lower bound of α^r for arbitrary volumes is asserted.

Multiply by any nonnegative continuous test of the actual past slice and integrate. At fixed a,V, use the trace-norm stationary transfer limit for mixed continuous bounded insertions; then use regularity and countable generators exactly as in the prior proof. Both inequalities pass because they are linear in the mixed expectations and one has both upper and lower measures. The true stationary two-time row and its marginal p_Z satisfy

    α^r σ_r(E) ≤ P(x,Z∈E) ≤ u^r σ_r(E),
    α^r σ_r(E) ≤ p_Z(E) ≤ u^r σ_r(E)

simultaneously for measurable E, almost every past x. The first row is expressed on the actual quotient X_k, not under a fictitious bare one-slice marginal.

## 3. Obstruction for narrow-window full cells

If C in the full quotient is contained in the preimage of a raw-loop event E, then

    s_C≤u^r σ_r(E).

Choose E a product of specified loop class windows with each Haar mass at most q<1 (e.g. small conjugation-invariant distance balls around identity). The product law gives σ_r(E)≤q^r, so the optimal dimensionless reflected-cell gap on every such cell with nonzero centered space satisfies

    gap(R_C) ≤ (u q)^r.

Since u→1, for sufficiently fine a this is exponentially small in r, uniformly over allowed geometry. Along a sequence with r→∞ as volume increases, this rules out a positive uniform lower bound for the reflected kernel on such full cells, provided those cells actually occur with positive mass and nonzero centered space. For one fixed loop, a shrinking Haar window with σ(E_a)→0 already rules out such a gap. This does not assert the archive chooses cells of this type: it is an event-specific necessary restriction on any proposed actual reflected-cell implementation. The complete controlled/LF partition may use quite different cells or kernels, and the abstract J.18 local bound and bridge remain unresolved.

## 4. Matching sufficient lower bound on the raw-loop observation quotient

Let P_Z be the true compressed stationary transition on the selected observations themselves, obtained by conditional expectation of the actual past-state row on Z₀. It is reversible, positive by isometric pullback into X_k, and its invariant law is p_Z. Integrating the row bound with respect to the past condition gives

    c p_Z ≤ P_Z(z,·) ≤ c⁻¹ p_Z,   c=(α/u)^r,

with almost-everywhere simultaneous statements. For an observation cell A⊂range(Z) of mass p_A>0, define its actual reflected kernel R_A^Z. The within-cell edge integral satisfies

    D_A^Z(f) = 1/(2p_A) ∫_A p_Z(dz)∫_A P_Z(z,dw)|f(z)−f(w)|²
             ≥ c p_A Var_{p_Z|A}(f).

By §1 applied to this positive compressed kernel, D_A^Z(f)≤c⁻¹ p_A||f||². For a nontrivial centered space this yields exact two-sided scale

    c p_A ≤ gap(R_A^Z) ≤ c⁻¹ p_A.

For fixed r, c→1. The bound sees tiny windows relatively, not merely an additive uncertainty. The contraction rates collapse precisely with cell mass, so near-perfect raw-loop mixing does not guarantee strong *reflected* within-cell dynamics in rare cells. These are local observation quotient results. A full-cell gap on functions varying over all other slice coordinates would require further conditional comparison, especially at rare histories; variance of such functions is invisible to selected loop observations.

## 5. Dependency map and next missing event-specific inputs

- R01 positive compression P via actual T and J₁; zero extension energy sign.
- R02 reflected kernel detailed balance and energy identity.
- R03 maximum conditional density Hessian upper bound (same compact group geometry).
- R04 reserve independent selected edge; conditional residual law uniformly smoothed.
- R05 product bounds and stationary limit with simultaneous Borel rows.
- R06 narrow-window inclusion, Haar event mass and reflected stay obstruction.
- R07 projected-loop relative minorization and exact conditional-variance identity.
- R08 (open) prove actual J.18 chosen cells' stay probabilities and whether they lie in narrow raw windows, or specify another chosen kernel.
- R09 (open) prove within-cell conditional lower comparison on all gauge coordinates including exterior; neither local loop lower bound nor global projection gives it.
- R10 (open) bridge chosen bounded cell energies to original P without accelerations, and prove positive residual margin.

Primary source: [arXiv:2612.30552v1, Appendix J.18](https://arxiv.org/html/2612.30552v1#A10), specifically equations 1251–1261; also §5.1 for the stationary transfer and G.6–G.8 for straight-path map. The result uses only the exact pure Wilson measure, previously reviewed compact-group convolution derivation, and the new positivity/density argument. It is not a claim about renormalized full continuum fields.
