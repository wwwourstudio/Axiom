# Wilson finite-energy local-loop return bounds and global-core obstruction (J.18)

**Author: Uncle Ted.**  
Research note, analytic proof (not Lean-compiled; no claim of Yang–Mills mass-gap solution).

Source: [Spectral Convergence and Continuum Gap Persistence in Yang-Mills Theory, arXiv:2612.30552v1](https://arxiv.org/html/2612.30552v1), §2.1 Wilson action; §5.1 stationary-state trace-norm limit; G.6–G.8 straight-path exact pushforward; G.31 and J.18 (1250–1259) for two-time compression; G.36–G.37 and S7.45–S7.46 for bounded effective interactions; H.13/H.19 for all-scale model-dependent estimates. The following argument is our independent calculation using those definitions. It does not assume the time-zero vacuum is the bare Wilson Gibbs law.

## 1. Scope and geometry

Fix a nontrivial compact connected simple Lie group G, normalized Haar λ, and a faithful finite-dimensional unitary representation ρ of dimension dρ. Work with the pure Wilson action at a fixed finite bare coupling β>0 and lattice spacing a>0, finite periodic spatial torus of side sufficiently large to contain the simple loops below, and a finite temporal cylinder whose endpoints are sent away from the chosen slices. Use the full fine spacetime gauge-field measure, without gauge fixing. With periodic time use a sufficiently long even circumference compatible with the block maps. Each unoriented plaquette occurs once, and in dimension four a nondegenerate fine edge is incident to at most six plaquettes. Its plaquette energy is β(1−Re tr ρ(U_p)/dρ) ∈ [0,2β].

For this result take the exact straight-path block map of G.7/G.8, composed to the selected matching scale k. A coarse spatial link is the product along a spatial fine path on its own time slice. A simple coarse plaquette therefore pulls back to a simple fine square loop, and its holonomy is gauge-covariant by conjugation at the basepoint. This proof is **not** asserted for an averaged/overlapping coarse map that cannot supply the unique edges described below.

Let Y_0 and Y_b be gauge-orbit configurations at two coarse time slices separated by b≥1 coarse time intervals. The future slice is separated from the past fine spatial slice; all spatial links of the future simple loops lie outside the past slice. Pick r future coarse square loops with pairwise disjoint fine-link supports. For each loop pick one fine edge e_j which occurs once, with either orientation. The set S={e_1,...,e_r} then has exactly one edge in each loop and none in the other loops. Let Z=(Z_1,...,Z_r) be the conjugacy classes of these future loop holonomies; Z takes values in the compact metrizable space W=(G/conjugation)^r. Let σ be the pushforward of Haar to G/conjugation, and σ_r=σ^⊗r.

## 2. Finite-cylinder conditional comparison

Condition the full spacetime Wilson measure on every link outside S, with exterior configuration ω. All plaquette terms not touching S are constant and cancel in the conditional normalization. At most 6r plaquettes remain; each term lies in [0,2β]. Thus the conditional unnormalized weight on G^r is between exp(−12βr) and 1. Its normalizing integral has the same bounds. The conditional probability law therefore satisfies the measure inequalities

    c_r λ^⊗r ≤ Law(U_S | outside S = ω) ≤ c_r^−1 λ^⊗r,
    c_r = exp(−12βr).

This is a uniform exterior bound for the **bare spacetime** Gibbs measure; no statement about a vacuum time-slice density has been assumed.

For frozen ω, each loop product is A_j(ω) U_{e_j}^{±1} B_j(ω); the left/right factors contain no other coordinate in S. Haar is invariant under left/right multiplication and inversion. Consequently the map from λ^⊗r to the r loop holonomies pushes forward exactly to λ^⊗r, and the conjugacy-class map pushes this to σ_r. Pushing the displayed inequalities forward gives

    c_r σ_r ≤ Law(Z | outside S) ≤ c_r^−1 σ_r.

Since Y_0 depends only on links outside S, for every bounded nonnegative test g(Y_0) and h(Z),

    c_r E[g(Y_0)] ∫ h dσ_r
      ≤ E[g(Y_0)h(Z)]
      ≤ c_r^−1 E[g(Y_0)] ∫ h dσ_r.              (A)

These bounds hold uniformly in the cylinder's temporal length, its fixed boundary data outside the chosen interior slices, and spatial volume whenever the selected geometry fits. Gauge invariance is ensured after conjugacy projection; no gauge representative or hidden gauge selector was chosen. If local counterterms are added to the fine action, the estimate must include their total oscillation among the replaced edges; the stated constant is for the pure Wilson action.

## 3. Passage to the actual stationary two-slice kernel

For fixed a and finite spatial torus, §5.1 identifies continuous bounded gauge-invariant Wilson cylinder insertions with the ground-state stationary expectations by the normalized transfer trace representation. In the periodic representation the positive trace-class normalized transfer has a simple eigenvalue 1; the remaining summable eigenvalues are in [0,1). Its powers converge in trace norm to the rank-one ground-state projection. Insertion words of fixed temporal extent are bounded; normalized trace expectations converge to the corresponding vacuum pairing. Open boundaries with nonzero vacuum overlap give the same limit for fixed interior insertions. For g and h continuous nonnegative, the functions in (A) depend on finitely many fine links via continuous products, quotient and composition; they are bounded continuous gauge-invariant insertions. Hence the exact same (A) holds in the stationary state with no need for a temporal-uniform spectral gap.

Write μ_{a,V,k} for the stationary marginal on the compact metric orbit space of Y_0, and P_b for the conditional kernel of Y_b given Y_0. J.18 identifies P_b with the single-slice compression J_1^* T_k^b J_1, not with the iterated powers of a one-step compression. For a precise Borel extension, for any continuous h≥0 the two signed measures in the Y_0 coordinate given by (A) are nonnegative when tested on all continuous g≥0; regularity of finite Borel measures on a compact metric space implies the measure inequalities. Thus for any Borel A⊂X_k the corresponding inequalities against every continuous h≥0 hold. Apply the same regularity in W for this fixed A to extend to all Borel E⊂W:

    c_r μ(A) σ_r(E) ≤ P(Y_0∈A, Z∈E) ≤ c_r^−1 μ(A) σ_r(E).     (B)

For each E this proves conditional lower/upper row bounds μ-a.e. by the Radon–Nikodym characterization of conditional probability. If a common full-measure set for all E is wanted, first take a countable generating algebra for W, intersect the full-measure sets for its elements, and then use monotone class for the two finite-measure inequalities on each row. Compact metric spaces admit regular conditional laws. No indicator-continuity or zero-boundary assumption for the LF bins is necessary.

Let p(E) be the stationary law of the r matching loops on a single slice. Stationarity and (B) with A=X_k yield p ≤ c_r^−1 σ_r, hence σ_r(E)≥c_r p(E). Therefore

    P_b(x, {future Z∈E}) ≥ c_r² p(E) = exp(−24βr) p(E)           (C)

for μ-almost every x. This is a bound on the actual two-slice Wilson kernel, not a separately invented heat-bath chain. All quantifiers so far are fixed finite beta, a, V, and blocking geometry, with a constant independent of V at fixed beta and r. No infinite-volume disintegration has been used.

## 4. Actual projected conductance for a local-bin partition

Take any finite positive-mass partition of the full gauge-orbit slice determined only by the r chosen loop conjugacy classes (so its cells can classify local large-field values). Write A for a union of cells with 0<μ(A)≤1/2. By (C) on the complement event,

    M(A,A^c) = ∫_A P_b(x,A^c) μ(dx)
      ≥ exp(−24βr) μ(A) μ(A^c)
      ≥ (1/2) exp(−24βr) μ(A).

Therefore the exact projected conductance has lower bound (1/2)e^(−24βr). In J.17's physical-duration convention this gives a projected coercivity constant at least e^(−48βr)/(8τ_k), τ_k=b a_k. This addresses one **local-bin** coarse conductance gate at fixed cutoff, with no assumption that cells themselves are small measured volumes. It does **not** control arbitrary all-LF partition cuts, full-cell conditional variance including exterior fields, the J.18 local kernel-coercivity inequality (1257), the bridge (1260), or the J.33 complement/matching conditions.

When β=β(a)→∞ along the usual bare asymptotically free scaling, the lower bound tends to 0 at any fixed r≥1. This is degeneration of this certificate, not an upper bound on the true conductance. The matching physical time τ_k is bounded below and above in physical units in J.33; it does not offset exponential degeneration of our dimensionless bound.

## 5. Actual obstruction to a global all-good core at fixed cutoff

Let B⊂G/conjugation be a Borel bad-loop region with σ(B)>0; e.g. where a nonconstant continuous plaquette deficit exceeds a threshold strictly below its maximum. Its complement is good. For r=1, write c_bad=e^(−12β) σ(B)>0. Consider m edge-disjoint matching coarse loops distributed throughout the spatial torus, with m increasing as the volume increases. The simple-loop unique-edge assumption as in §1 applies. From the conditional estimate, for any 0≤h_j≤1 depending on the conjugacy class in loop j, and conditioned on all links except e_j,

    E[h_j | outside e_j] ≤ 1 − e^(−12β) ∫(1−h_j) dσ.

All other h_i and the past test g(Y_0) are functions of that exterior. Successive conditional expectation hence bounds E[g ∏ h_j] by E[g] times the product of the right hand factors; no independence assumption about the Wilson loops is used. For bounded continuous h_j pass the estimate to the stationary two-slice law by the same trace-norm argument. For the indicators of the good region, take a [0,1]-valued continuous approximation in L¹(σ). The joint stationary law of these finitely many loops is dominated by e^(12βm) σ^⊗m from §3 with r=m, so the corresponding product approximations converge in the needed expectations. This gives

    μ(G_all) ≤ (1−c_bad)^m,
    P_b(x,G_all) ≤ (1−c_bad)^m   for μ-almost every x,

where G_all means all the selected loops good on the future slice. Given arbitrary Borel past sets the second inequality follows by measure regularity and the conditional characterization above.

For a fixed finite bare β and fixed physical matching geometry on a sequence of larger finite spatial tori, arbitrarily many disjoint congruent loops can be chosen; m→∞. More generally the same conclusion holds if the bare coefficients on the tori have a common finite upper bound. Thus the stationary mass of a globally all-good core, or any subset thereof, and every row's probability of landing entirely in that core tend to zero as spatial volume increases. This conclusion is taken after the temporal limit at each finite torus; it does not require a disintegration of an infinite-volume measure.

This rules out a **uniform all-good landing strategy** if it requires such a core to have positive volume-uniform mass δ and each LF row to return there with probability ε>0. It is not a counterexample to J.18 itself: its LF union may have stationary mass tending to one and so is not necessarily an admissible small cut, and an admissible construction may allow many LF cells, local repair, inter-LF moves, or density-based cores. If a model has a coupling β(a,V) unbounded with volume even at fixed a this particular large-volume conclusion would require additional control of m e^(−12β(a,V)); do not silently interchange limits.

Density-based alternative: for a family of loops define the local defect fraction D=m^−1∑1_B. The upper comparison with r=1 gives E[D(Y_b)|Y_0=x]≤min(1,e^(12β)σ(B)) and likewise for μ[D]. For s>0, Markov yields μ(D≤s)≥1−u/s and P_b(x,D≤s)≥1−u/s when u bounds these expectations. This can be useful at fixed cutoff if u<s. It needs a physically justified LF threshold B and a matching-scale uniform bound for u to survive a→0. It does not follow from a global all-good mass bound.

## 6. Exact matching-scale oscillation gate: sufficient, still open

Suppose the **full blocked spacetime law** at the matching scale, on the actual pushed-forward Wilson family for straight-path independent coarse links, has density e^(−S_k) relative to product coarse Haar. The exact pushforward establishes the reference Haar law for independent paths; this is not asserted for an averaged or overlapping map. Suppose every exterior-conditioned action variation when changing one of r selected coarse links is bounded in absolute value by C_r, uniformly over every exterior, temporal extent, spatial volume, cutoff, and large-field history. Equivalently, the joint conditional action has essential oscillation at most C_r in those replaced variables. Then its normalized conditional density is bounded between e^(−C_r) and e^(C_r). The preceding proof applies verbatim with c_r replaced by e^(−C_r):

    projected local-loop-bin conductance ≥ (1/2)e^(−2C_r).

A concrete sufficient bound for an additive exact interaction S_k=∑_Y Ψ_Y is the G.37 sup-norm locality budget M_α= sup_c ∑_{Y∋c}e^(α|Y|) ||Ψ_Y||_∞ on **all field values** (including LF histories). If all terms affected by each chosen coarse link are indexed through at most d_0 designated coarse cells, then changing r links affects terms totaling sup norm ≤d_0 r M_α. The oscillation is ≤2d_0 r M_α, yielding the dimensionless conductance bound (1/2) exp(−4d_0 r M_α). This includes any relevant/marginal and counterterm interactions and any reference-density correction; a bound for only an analytic small-field remainder is insufficient.

Archive audit: G.36/G.37 and S7.46 provide such sup-norm interaction control for the stated **one-step strong-coupling polymer domain**. With the symbols of S7.46 the bound is M_α≤R_{d,b} θ(β)e^χ/(1−q) under its strict smallness requirements, q=D_{d,b}² θ(β)e^χ<1 and the second compatibility inequality. This indeed gives an actual one-step local estimate in that domain for the corresponding exact blocked model and bounded support count. It cannot be applied directly at the weak-coupling UV bare trajectory: θ(β)=||w_β/c_β−1||∞, where w_β(e)=1 and c_β=∫w_β dλ. Faithfulness means Re tr ρ(g)=dρ only at e; on nontrivial connected G the identity has Haar measure zero. Dominated convergence gives c_β→0 as β→∞. Thus θ(β)≥1/c_β−1→∞; q<1 eventually fails for fixed blocking geometry. This is an explicit obstruction to importing the strong-coupling estimate into the UV trajectory, not a statement that matching-scale field theory cannot have a suitable bound.

H.13 and H.19 postulate the all-scale coordinate control and summable large-field history estimates for the same exact Wilson family. Their abstract norm estimates/summation theorems are not a verified global pointwise oscillation bound for the full exact matching action (including relevant/marginal sectors, all histories, and the reference measure). In particular bounds on local history contributions to expectations do not directly give a ratio bound on the complete density at all exterior-conditioned link values. To use the displayed gate, independently verify an identification with the full additive exact action and a pointwise sup-norm budget uniform at the terminal physical scale or another actual conditional minorization. This and the full-cell/bridge/complement controls remain open.

## Status

Proved here by elementary finite-energy, exact straight-path pushforward, stationary transfer limit and measure comparison:
- local finite-cutoff matching-loop probability rows and volume-independent projected conductance for partitions determined by finitely many such loops;
- mathematical obstruction to using a globally all-good core with uniformly positive measure or one-step return probability at fixed bare cutoff across volume;
- precise sufficient local action-oscillation criterion and its one-step strong-coupling realization under the archive's stated hypotheses, plus why the bare UV strong-coupling smallness estimate fails.

Not proved: matching-scale uniform C_r/C_*, J.18's all large-field full-cell Poincaré constants, arbitrary global partition conductance and bridge, H.13/H.19, the four-dimensional continuum mass gap, or a native Lean verification of this analytical note.
