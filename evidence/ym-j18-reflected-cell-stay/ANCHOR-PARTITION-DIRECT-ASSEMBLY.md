# Direct anchor-partition assembly without J.10 coordinate classification

Author: Uncle Ted.

A conditional analytic theorem with actual supplied W1 and projected components. The full-cell reflected gap premise is still open. No native Lean verification claimed for this document.

## Source scope audit

[J.10](https://arxiv.org/html/2612.30552v1#A10), equations 1217–1219, requires a gauge-invariant controlled patch construction with exact gauge/stabilizer removal; exterior-conditioned, bounded local dimension and support; convex coordinate blocks with uniformly bounded diameter; actual conditional density relative to Lebesgue with uniformly bounded action oscillation including Jacobians, orbit-volume factors, and counterterms; and conservative reference Markov forms. J.11 certifies the coordinate reference transition. J.18 then requires these coordinates represent the complete cell variance or separate full-cell inequalities and bounded-form comparisons. Its LF-cell estimate is independently model-dependent. The fixed raw-loop anchor cells in our [actual stay theorem](ACTUAL-PARTITION-SURVIVAL.md) are measurable partition cells in full orbit space, not known controlled coordinate blocks; their unrestricted dimensions can grow with volume. They do not certify J.10, nor a partition of controlled/LF regions as intended in J.18. J.33 explicitly invokes both J.10 and J.18 for its literal conductance branch.

A single full-space cell satisfies stay=1, but its reflected kernel equals the original P and asking for its cell gap merely restates the original slice gap. A positive finite anchor partition has a nontrivial projected-gap proof, which removes that separate problem, though it still requires a full within-cell bound.

## Direct mathematical join

On the full stationary gauge orbit probability space (X,μ), let P be the actual positive self-adjoint Markov contraction P_b=J₁* T^b J₁. Use dimensionless forms D(f)=⟨f,(I−P)f⟩ and the same time τ=ba_k for every physical form. Let C_i be finite disjoint cells with masses p_i>0, and let R_i be the unmodified rejected/reflecting restriction of P to C_i:

    R_i(x,dy)=P(x,dy)1_C_i(y)+(1−P(x,C_i))δ_x(dy).

Its stationary conditional μ_i=μ|C_i/p_i is exact. Define D_i(f)=⟨f,(I−R_i)f⟩_{μ_i}. Assume **one model-specific remaining local premise**:

    D_i(f) ≥ ℓ Var_{μ_i}(f),    ℓ>0 uniform over i,a,V,

for all cell L² functions. This is neither a coordinate-reference bound nor an average over frozen-exterior variance. It must be proved by actual full-cell dynamics and/or a valid comparison.

Let Π be conditional expectation onto the finite cell label, h=Π f. The projected reversible kernel ̄P(i,j)=μ(dx)P(x,dy)(C_i×C_j)/p_i has exact coarse form D_c(Πf)=D(h). Assume its dimensionless gap γ>0 uniform: D(h)≥γ Var(h). For the anchor partition this assumption follows from the actual raw-loop relative comparison below.

Because reflected diagonal holding has zero energy, its cell edge energy gives exactly

    Σ_i p_i D_i(f|C_i)
      = 1/2 Σ_i ∫_{C_i×C_i} |f(x)−f(y)|² μ(dx)P(x,dy)
      ≤ D(f).

Thus U=Σ_i p_i Var_i(f)=||f−h||²≤D(f)/ℓ. Since 0≤P≤I, positive bounded (I−P) has norm ≤1, so D(f−h)≤U. Cauchy–Schwarz or the triangle inequality for the seminorm ||(I−P)^(1/2)f|| yields

    √D(h) ≤ √D(f)+√D(f−h)
           ≤ (1+ℓ^(-1/2))√D(f).

The law of total variance gives

    Var_μ(f)=U+Var_μ(h)
        ≤ [ℓ^(-1)+γ^(-1)(1+ℓ^(-1/2))²] D(f).

Consequently an explicit dimensionless slice gap is

    g_anchor = 1/[ℓ^(-1)+γ^(-1)(1+ℓ^(-1/2))²] >0.

Physical gap for the step form is g_anchor/τ. No theorem about unbounded gradients or exponential operator monotonicity is used. No defect term needs to be separately constrained smaller than ℓ: the actual reflected edge energies are already dominated exactly by the physical form, and the known within-cell estimate absorbs the coarse comparison term.

## Actual anchor projected gap (not merely conductance)

For r fixed separated raw loops, choose observation partition A_i of positive Haar class mass; define C_i=Z^(-1)(A_i) as before. The actual row P(x,C_j)≥α_a^r σ_r(A_j), and its stationary mass p_j≤u_a^r σ_r(A_j). Therefore

    ̄P(i,j)≥(α_a/u_a)^r p_j

by integrating the actual lower bound over C_i. Put γ=(α_a/u_a)^r; it tends to 1 at small a and is bounded away from 0 uniformly in permitted volumes. Its projected edge energy immediately dominates γ Var_p, not just the Cheeger lower bound. W1 stay meanwhile is ≥α_a^r min_j σ_r(A_j). The anchor assembly therefore supplies the projected gap and all-cell survival in the actual stationary model for the chosen coarse labels. The only new slice-gap premise is ℓ on the reflected dynamics of the full cells, which include all remaining gauge coordinates; W2/W3 must meet it. It cannot be inferred from the projected/raw loop result.

## Physical terminal interface

Replace the terminal slice-form scalar A in J.33's matching matrix argument by the directly established A=g_anchor/τ **if** ℓ has actually been supplied uniformly. The same matching complement bound on Dτ and cross defect, physical scale window, reverse-chain and auxiliary loss conditions are still necessary. This is a mathematical alternative to the literal J.10+J.18 branch using a directly derived compression estimate; it is not a verification of those named archive hypotheses. The continuum construction also remains independent.

This route is noncircular only if the full-cell ℓ arises from genuine local conditional channel estimates and uniform stationary approximate tensorization (or another independently verified mechanism), not from assuming a full-space gap. A partition choice can simplify survival and the projected kernel, but cannot itself create the required full variance control.
