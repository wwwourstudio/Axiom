# v67 actual whole-color heterogeneous matched-class neutral variance

Author: Uncle Ted.

Independent mathematical attempt on [actual frozen v67 JEPA selection](https://github.com/wwwourstudio/Axiom/commit/89110dbde9848fc4c7d53ca5d38b7b9d563439ef), using the accepted v66 [pivot comparison](https://github.com/wwwourstudio/Axiom/commit/c957a2b1b7330e9c3fda0f76f6c3d12b6e90458a) and its independent audit [a2564b40](https://github.com/wwwourstudio/Axiom/commit/a2564b40f432b11aa813ff66a35c598980913877). New result: a single actual compatible color of full degree-three stars can be treated collectively despite heterogeneous original matched-class IDs. Remove the K² subdivision and its corresponding current/recent shell costs. This is a genuinely larger collective conditional variance, not a sum of independent per-star source variances.

## 1. Exact inherited physical setting

Original stationary unpinned SU(2) Wilson law μ, β≥2, actual nonwrapping outgoing-origin cube C_R, spatial periods ≥4, all original integer times, actual old exterior, reduced E=B∨S_R, canonical centered bounded neutral source F, f=P_EF=P_oldF, g=P_BF, J=||g||², D=||f−g||². The source halo and earlier separated outgoing shell at R−2 are as in audited v66 §4. Genuine matched-class complements y_c, c≤K, K≤684, retain B, and T_R=Σ_c E Var(f|y_c). Inherited D≥ε_match T_R/K, ε_match≥cβ^-3. Degree-one leaf deletions, if already made, leave these degree-three stars and retain original class IDs (including empty classes).

At a genuine degree-three negative corner head, the three old incoming links q1,q2,q3 have pairwise one common actual plaquette. Use fixed q3 as pivot. Partition all such heads into ≤57 actual conflict colors G by the inherited closed raw neighborhood count, with no plaquette incident to two distinct stars in a color. **Do not subdivide a color by the original ordered matched-class IDs of q1,q2.** Denote full raw complement of all three edges of all stars of G by Y, and its entire pivot array by p. Define

    A_G = E Var(f|Y),
    P_G = ||P_(Y,p) f − P_Y f||²,
    V_G = E Var(f|Y,p) = A_G−P_G.

These are whole compatible-color quantities on actual μ, not sums of v66 subdivisions. Distinct colors need not be independent.

## 2. Heterogeneous class IDs under one genuine pair product

For a.e. actual values Y,p, remaining pairs (x_i,w_i)=(q1_i,q2_i) at selected heads form independent row blocks. Each has genuine conditional density of the form exp β(A_i·x_i+L_i·w_i+x_i·w_i) against product Haar after fixed Haar isometries; fields have norm ≤5. The common plaquette and pinned pivot are included exactly as in v66. By audited v58 all-strength channel the norm of each centered conditional expectation channel between x_i and w_i is at most ρβ=√(1−εβ), εβ≥cβ^-3. No independence of source, of pins, or of rows across colors is used.

For each original matched class c, let Q̃_c be the conditional projection at these fixed Y,p onto all pair variables except precisely those selected old q1/q2 links whose original class is c. Such a class never contains both links in a row, since they share a plaquette. The actual conditioning field for this projection before fixing Y,p is a superset of y_c: it deletes only the chosen sublist of raw links of class c, and retains all other raw data including all pivots/private links. Thus by true conditional projection monotonicity,

    E ⟨f,(I−Q̃_c)f⟩_(Y,p) ≤ E Var(f|y_c).              (1)

Here the outer expectation integrates actual pins; it is not an imposed product reference.

The following product argument avoids splitting G by original class IDs. For any finite set of pair rows write the conditional product Hilbert space as the orthogonal decomposition into centered row-support sectors H_S, S⊂rows; H_S is the tensor of centered joint row L² for i∈S, and constants otherwise. The projections Q̃_c are tensor products: on each row they are identity, projection onto x_i alone, or projection onto w_i alone according to the actual original class assignments. They preserve constants and centered row subspaces. Consequently each loss I−Q̃_c is positive and preserves H_S, and all class energies add over the same orthogonal decomposition. We never claim class energies orthogonal to one another.

Fix any nonempty S, a row i∈S, and actual distinct original classes c_x,c_w containing its x_i,w_i. The tensor-product projection Q̃_(c_x) has range within functions of w_i on row i tensored with all other row functions. In projection order its loss dominates I−P_(w_i) acting on row i alone. Likewise Q̃_(c_w) loss dominates I−P_(x_i). On the centered joint row L², the conditional pair maximal correlation gives

    (I−P_(x_i))+(I−P_(w_i)) ≥ (1−ρβ) I.

Indeed for centered v the sum of squared projections ≤(1+ρβ)||v||² by the same two-subspace angle/Cauchy–Schwarz argument audited in v66. Tensor with identity on the remaining rows. All other class losses are positive, so on H_S,

    Σ_(c≤K) (I−Q̃_c) ≥ (1−ρβ) I.

The picked row can vary by S, with no extra multiplicity: this is an operator bound on each orthogonal support, not summation of lower bounds for every row in a support. The constant sector has zero loss. Summing over supports gives the exact joint inequality

    Σ_c E⟨f,(I−Q̃_c)f⟩_(Y,p) ≥ (1−ρβ) E Var(f|Y,p).

For countably many rows, cylinder functions are dense in their actual conditional product L². The tensor projections are exactly the specified conditional projections on cylinders and preserve support sectors; finite K and contraction permit L² limits. Equivalently, apply density to a.e. fixed Y,p and then integrate the nonnegative losses. This retains all original times, not a finite temporal truncation.

Combining with (1) proves for each entire conflict color

    **T_R ≥ (1−ρβ)(A_G−P_G).**                        (2)

No extra K factor, no ordered (c1,c2) subdivision.

## 3. Whole-color recent payment and physical limitations

The actual prior separated canonical predictor f_-=P_(B_(R−2))F has sufficient source shell disjoint from *all* selected old links of every color G, not just one subdivided group: old incoming origins have coordinate −R−1, earlier sufficient shell lies within R−1. Thus f_- is Y-measurable, and P_Ef_-=f. With the same true projection argument,

    P_G = ||(P_(Y,p)−P_Y)(f−f_-)||²
        ≤ H_recent := ||f_-−f||²=J_(R−2)−J_R.

The difference of nested orthogonal projections is contractive. If the separated-shell geometry is unavailable, replace H_recent by actual H=||F−f||² since F is Y-measurable. P_G is not zero by gauge pivot independence under the true old marginal, because hidden pins Y are richer.

Sum (2) over ≤57 colors; no cross-color independence is needed:

    **Σ_G A_G ≤ 57 T_R/(1−ρβ) +57 H_recent
              ≤ 114 T_R/εβ +57 H_recent.**

Using the inherited matched loss comparison,

    **Σ_G A_G ≤ (114 K/(εβ ε_match)) D +57 H_recent.**

The v66 subdivided-group bound had coefficient 228K/εβ on T_R and 57K² on H_recent. This is not a serial improvement of the same term: the left side is now full-color collective raw-complement variance. It controls each group's joint source including high-order interactions of heterogeneous class IDs, with reduced dependence on K. It does not assert any inequality comparing sum of old subdivided variances to the new left side in either direction.

## Remaining red

This is an actual source-specific collective current-or-recent budget (f is the canonical predictor; all conditioning and pair laws are original Wilson). No actual source lower Σ_G A_G/J follows. Source may sit outside corner groups, or full raw conditioning may nearly determine it. Flat/tangential and remaining neutral cycles are not included. The β-power of the inherited pair costs remains severe. No assumed J/A_h floor, generic PI/AT/gap, independent exterior, physical q>3 decrement, cap matching, continuum, or mass gap. No new training or Lean claim. Independent audit requested.
