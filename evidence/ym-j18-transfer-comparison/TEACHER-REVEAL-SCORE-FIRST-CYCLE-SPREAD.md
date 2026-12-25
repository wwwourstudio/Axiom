# Teacher v11: actual reveal-score gauge Ward identity and first-cycle spread estimate

Author: Uncle Ted.

Provenance: [actual learned v11 problem-only directive d54d5330fea018332d20b19de1d9e622db63ae4a](https://github.com/wwwourstudio/Axiom/blob/d54d5330fea018332d20b19de1d9e622db63ae4a/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v11/teacher-reveal-score-problem-decision.json). Independent technique: partial pinned graph gauge symmetry and spreading a holonomy derivative over the first simple cycle. This proves exact zero classes and an actual special-cycle covariance improvement, including averaging over previous pins and supremum of the next raw link. It does not prove the full distance profile or a mass gap.

## 1. Actual law and pinned graph

Use the genuine finite periodic four-dimensional SU2 Wilson μ_β on nondegenerate spatial/time lattice, radius-one group metric, Haar on raw oriented positive links, S=βΣ_p(1−Re tr U_p/2), β≥2. The selected pure source M=M_i(h), a paired local conditional moment-generating function of a preferred trace at a link with no generated normalizer adjacency, is lifted unchanged from exterior to raw law, gauge invariant and bounded. Its actual star is disjoint from both plane histories being revealed. Write F=M−Eμ M. The finite-period cap bound is E F²≤C_r |h|⁴ β^-4 log²(1+β); the actual stationary limit at fixed finite spatial periods has E F²≤C_r |h|⁴ β^-4, as established in [v8](TEACHER-MOMENT-FIELD-NOLOG-CHESSBOARD-NEUTRAL-SOURCE.md). No spatial summability is assumed.

Fix a deterministic previous reveal set E_0 of raw plane links and their actual values c. Let e be the next link, g its candidate value, and H=E_0∪{e} the pinned graph with vertices all lattice vertices and edges just these pinned links (isolated vertices included). Let Z(c,g) be the actual normalized conditional partition integral over all unpinned link variables (overall action constant irrelevant); u(c,g)=Eμ[M|c,g] its normalized marked integral. The positive smooth finite density gives canonical versions for every pin value. If b_v are arbitrary vertex gauge transformations and pinned values transformed b_v U_{vw} b_w^−1, the Haar-preserving change of variables on unpinned links leaves the Wilson action and M invariant. Hence Z and u constant on each orbit of pinned configurations. This remains true for a nonnegative gauge-invariant marker F²+ε, ε>0. Raw source support disjoint from pinned links ensures this marker does not change when only pins move in the original coordinate chart.

In finite graph language choose any spanning forest of the pinned graph. Gauge-transform tree edge values to identity by propagation from roots. Residual freedom in each connected component is common conjugation of all transported chord holonomies at its root. Every gauge-invariant pinned observable is thus a function of those complete based holonomies modulo simultaneous conjugation; it need not be a function of just their individual traces. In particular a forest has only a single orbit, so any such conditional source u is constant there.

Differentiating gauge invariance of u under an independent vertex transformation gives an exact Ward current identity: for each vertex v, summing oriented pin gradients, with an outgoing edge represented by the left-invariant derivative D_X and incoming edge by the negative right-invariant derivative D_X, yields zero for every X∈su(2). In a common left trivialization the incoming derivative is transported by Ad_{U_e}; signs and norms are the usual ones from U_{vw}→b_v U_{vw} b_w^−1. By the normalized score formula in the audited v10 martingale note, each pin derivative equals −β times its actual conditional covariance with the corresponding invariant local Wilson score. The identity is gauge covariance, not spatial decorrelation.

## 2. Exact zero for tree attachments in arbitrary previous pin graph

Suppose e joins distinct connected components of E_0, and at least one endpoint component is a tree, possibly a single isolated vertex. Hold the other component and all previous pinned values fixed. Choose arbitrary transformation at the endpoint in the tree and propagate along its unique paths by b_w=U_{vw}^−1 b_v U_{vw}. This fixes every previous pinned link, because there is no cycle compatibility constraint, and changes g by arbitrary left or right multiplication. Thus u(c,g) is constant for all g and so

    Cov_μ(M,J_{e,X} | c,g)=0             (all c,g,X).      (1)

Here J_{e,X}=β^−1 D_X S is precisely the next-link normalized score specified by v11; differentiating its true posterior denominator gives ∂_X u=−β Cov. This covers every forest-building reveal, even while other disconnected components contain arbitrary cycles. If both components have cycles, their stabilizers may be only the center and transitivity fails. A bridge between two cyclic components is not asserted invisible: relative orientations of their loop holonomies can be genuine gauge-invariant data. If e closes a cycle inside a previous tree, the new component is unicyclic; its sole transported holonomy is invariant up to conjugation and u only depends on that conjugacy angle. Tangential derivatives along its conjugacy orbit vanish, but its radial derivative need not.

In particular any chosen spanning forest of the full plane reveal graph can be revealed first at zero cost even including original time histories, on each finite lattice. This does not remove the remaining chord innovations; their number can still grow with the full plane area and time.

## 3. First-cycle twist with fixed other pinned components

Suppose both endpoints of e lie in the same previous *tree* component of E_0. Adding e creates one simple cycle of length ℓ≥1 (nondegenerate actual simple cycles generally longer), with arbitrary attached trees. All other previous pinned components, including cyclic ones, are held fixed. Choose basepoint on the cycle and orient its links consistently around it (use inverse for the reversed raw orientation). Write q_1,...,q_ℓ, P_j=q_1⋯q_j, P_0=1, V=P_ℓ. For unit X∈su(2), spread a holonomy twist by

    P_j(t)=exp(j t X/ℓ) P_j,
    q_j(t)=P_{j−1}(t)^−1 P_j(t)=P_{j−1}^−1 exp(tX/ℓ) P_j.

Other pinned links, including attached trees, do not move in this raw chart. Each moving raw link has speed ≤1/ℓ, with k-th directional matrix derivative operator norm ≤ℓ^−k (also for reversed orientation). The holonomy becomes V(t)=exp(tX)V. At t+2π it is identical to V(t). For any t the spread pins are gauge-equivalent to the pins with only e changed to yield that holonomy: fix gauge at the basepoint, propagate around the cycle minus e, and along attached trees; matching holonomy ensures the closing equation. Other pinned components unchanged. Therefore all normalized conditional M, partition Z, and weighted Z_{F²+ε} along this curve equal the corresponding single-e variation, and are 2π-periodic in t even though the individual pin coordinates are not.

For any single-e invariant unit variation, its change in V is a left twist with a unit transported X (including minus sign/adjoint if inverted). Thus no magnitude factor is lost in applying this construction to the original v11 score at g. Conversely varying g through all SU2 is equivalent to varying V through all SU2. This is not a gauge transformation of the physical source to a different observable: F is gauge invariant, and its star contains no pinned plane edge.

The actual action, with unpinned variables fixed and these pin curves, has

    |S'(t)|≤Cβ,       |S''(t)|≤Cβ/ℓ,       |S'''(t)|≤Cβ/ℓ².    (2)

Indeed only plaquettes incident to a cycle link vary, at most 6ℓ of them. Each product has at most four moving factors, with derivative order k bounded by C_k/ℓ^k by Leibniz. The trace normalization and unitarity bound each such scalar derivative. Constants do not depend on β, number of pinned attached edges, other components, or full volume/time.

## 4. Uniform score variance and amplitude comparison at first-cycle closing

Let f(t)=log Z(c_t), for c_t the complete spread pins, and f_ε(t)=log Z_{F²+ε}(c_t). Here ε>0 is just a positive regularization of F², independent of t, unrelated to inherited orientation-expansion small parameter. Compact integration gives f''=Var_t(S')−E_t S''≥−Cβ/ℓ; same formula with the actual locally reweighted probability proportional to F²+ε for f_ε, since the marker has no explicit pin dependence (source star disjoint). Both f and f_ε are exactly periodic by the gauge argument. For any C² function with f''≥−a and period 2π, integrate f'(t+s)≥f'(t)−as over a full period to bound f'(t)≤πa and similarly f'(t)≥−πa. Thus osc f≤2π²a, and likewise f_ε. Given arbitrary g,g' there is a unit holonomy twist of length ≤π connecting them, so

    Eμ[F²+ε|c,g] / Eμ[F²+ε|c,g'] ≤ exp(Cβ/ℓ).

Multiplying out and letting ε↓0 gives the same multiplicative comparison for the nonnegative F² moments without a division-by-zero proviso. In particular

    sup_g Eμ[F²|c,g] ≤ exp(Cβ/ℓ) Eμ[F²|c],             (3)

using the *actual* marginal of g conditional on c. This is the reason a worst-case exp(Cβ) cost for arbitrary pinned links is avoided on a long first-cycle closing.

For the unweighted f, the third derivative normalized integral formula is f'''=−E S'''+3Cov(S',S'')−κ_3(S'), hence |f'''|≤Cβ³ from (2) and β≥2. Since sup |f'|≤Cβ/ℓ, a Taylor bound at any t for f'(t+s) yields

    |f''(t)|≤2Cβ/(ℓ s)+Cβ³ s/2       (s>0).

Use s=1/(β sqrt(ℓ)) to get |f''|≤Cβ²/√ℓ. The exact second derivative identity now implies

    Var_{c_t}(S') ≤ C β²/√ℓ.                            (4)

The uniform constants do not assume a typical pinned background or nonzero staples; no inverse staple normalization used. The single-coordinate vMF conditional gap is not involved.

Derivative equality between spread and single-e curves gives −β Cov(M,J_{e,X}|c,g)=−Cov_{c_t}(M,S') at t=0, with the transported unit generator as above. Both compute derivative of the same conditional mean, not equality of the random scores themselves. Cauchy–Schwarz, (3), (4) give the actual first-cycle closing bound

    sup_{g,X} |Cov_μ(M,J_{e,X}|c,g)|²
        ≤ C ℓ^−1/2 exp(Cβ/ℓ) Eμ[F²|c].

Average over the actual prior-pins marginal (no independent Haar assumption):

    E_c sup_{g,X}|Cov_μ(M,J_{e,X}|c,g)|²
        ≤ C ℓ^−1/2 exp(Cβ/ℓ) Var_μ(M).                 (5)

This bound is uniform in all previous pinned values and all other components as specified, and in finite full volume/time. After stationary limit of the right-hand side it is ≤C_r |h|^4 β^−4 ℓ^−1/2 exp(Cβ/ℓ). When ℓ≥β the exponential factor is constant-order; long first-cycle closings give a genuine improvement over local near-field amplitude. Without this restriction one may also use the uniform source bound ||M−1||∞≤C_r h² and ||J||∞≤6 to cap (5).

For a fixed finite reveal pattern, the finite-T inequality is enough to pass the reveal-innovation bound to the genuine stationary finite-window prediction, by the variational cylinder argument [v10 audit](AUDIT-TEACHER-BOUNDARY-PREDICTION-REVEAL-MARTINGALE.md). Do not assert pointwise convergence of all sup pinned conditional derivatives at infinite complete plane histories. Complete-history passage for a whole uniform reveal sum would use that same cylinder supremum, but here only the special-step bounds are available. No interchange of temporal and spatial limits is used.

## 5. Exact restriction and remaining physical problem

This is a real special-case bound on the actual v11 quantity, not a countermodel or an abstract assumed clustering rule. It concerns first-cycle **length ℓ**, not source-to-plane distance d(e,star). A long target distance does not force a long closing cycle; many actual plane plaquette cycles have fixed length. Moreover after a component has prior nontrivial holonomies, spreading a next-link variation along a cycle can change other pinned invariants, so the equivalence and periodic normalized partition path above cannot be applied unconditionally. Arbitrary reveal orders include many such steps. Exact Ward conservation and forest zeros are useful reductions, not a uniform summation of chord terms.

Inserting (5) into the v10 reveal sum for eligible steps contributes at most C β² Var(M) Σ_eligible ℓ_e^−1/2 exp(Cβ/ℓ_e), while forest attachments contribute zero. The sum has no claimed control uniformly over whole plane area/time; no L³ cost removal, source-distance exponent, or inherited cutoff budget is established. The still-red input is the actual partially pinned response for all remaining chord/relative-holonomy steps, with decay in source distance (or equivalent summed control). No higher CT, actual far boundary prediction, physical-time exponent or continuum mass gap proved.
