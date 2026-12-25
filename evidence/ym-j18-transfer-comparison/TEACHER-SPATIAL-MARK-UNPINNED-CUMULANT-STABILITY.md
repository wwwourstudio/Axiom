# Teacher v6 spatial mark problem: exact unpinned cumulant → all-pin marked covariance stability

Author: Uncle Ted.

**Machine problem:** exact learned problem-only [v6 decision](../neo-research-frontiers/physical-ym/teacher-next-problem-routing-v6/teacher-spatial-mark-problem-decision.json) at 0761c90e33424c1ab11d2f0fdc983b4e55bdbc1a. It asks for summable covariance of actual arbitrary fixed-pin gauge-averaged Wilson exterior tube marks, or an equivalent direct collective gauge-mean bound. The teacher did not select this method. This independent worker chose a tree-summation stability theorem for the actual orientation-polymer tilt. **Conditional new reduction only:** neither the required unpinned cumulant hypothesis nor actual fixed-pin mixing is established. No native Lean compilation or physical mass-gap claim.

## 1. Exact actual measure and inherited ingredients

Use precisely the regular nondegenerate retained raw coarse path geometry and conditional independent-link elimination of [orientation-network note](TEACHER-GAUGE-MEAN-CYCLE-NETWORK-LOW-ENERGY.md), not a fresh model. Let ν be the actual unpinned marginal of the full fine exterior after selected independent path interiors have been integrated under the true finite stationary/spacetime Wilson law. The gauge-averaged fixed-pin law is exactly

    dρ̄_V = e^{H_V} dν / E_ν e^{H_V},       H_V(ξ) = log Z_ξ(V),

where Z_ξ is the endpoint gauge orientation integral of the actual conditional path densities q_e. All local marks below are functions of the real exterior links; a finite connected network of coarse path-star indices is only their support label, not an independent random-variable approximation.

The prior exact orientation-only Mayer series writes H_V = Σ_α h_α(V,ξ) with gauge-invariant h_α localized in the fine exterior tube stars indexed by connected edge set S_α of the coarse graph. Count repeated clusters separately. The series is absolutely convergent in every finite volume. The coefficient bound is |u(Γ)| ε^K/n!, K=sum polymer edge occurrences, |S_α|≤K. The minimum nonempty leafless polymer length is g₀; use actual nondegenerate graph girth (usually ≥4). Enlarge the activities by e^{τK}, τ=(1/2)log(1/ε), exactly as in the inherited rooted orientation bound. For any **fixed** a>0 and sufficiently small ε (2a≤τ), reroot each cluster at any polymer occurrence containing an edge x and bound its multiplicity by the rooted Mayer estimate. This gives the undifferentiated incidence bound

    δ := sup_x Σ_{α:x∈S_α} ||h_α||∞ e^{2a|S_α|}
       ≤ C_a ε^{g₀/2}.                                           (1)

Constants are independent of V and volume. The root estimate is bounded by Σ_{γ∋x} ε^{|γ|/2}e^{|γ|}; connected edge counting C_Δ^{|γ|} makes it O(ε^{g₀/2}). The factor n choices of occurrence cancels the n! denominator. No exterior cluster integration is asserted by (1).

For the actual unit-direction differentiated terms T with marked edge e(T), bound b_T=||T||∞ as in the same inherited source. Uniform estimates there imply

    sup_e Σ_{T:e(T)=e} b_T |S_T| e^{a|S_T|} ≤ C A,
    sup_x Σ_{T:x∈S_T} b_T e^{a|S_T|} ≤ C A,
    A = B ε^{g₀/2−1}.                                            (2)

Indeed |S_T|e^{a|S_T|}≤e^{τK} for sufficiently large τ, and the weighted unrooted incidence controls the second sum. Here B is the actual conditional path endpoint derivative amplitude. In particular (2) includes every cluster size and not only a bounded truncation.

## 2. The new *unpinned* hypothesis and explicit theorem

Use the coarse edge graph metric d (bounded-degree graph of path indices on the three-dimensional matching slice; ordinary periodic geometry). Write

    w(x,y)=(1+d(x,y))^{−s},  s>3,
    ω(U,W)=Σ_{x∈U,y∈W} w(x,y).

For the actual periodic cubic coarse mesh and its edge graph, uniformly in allowed finite volumes, the number of indices at radius r is ≤C(1+r)^2 (can also embed edges into a product of the vertex torus and finitely many directions). Hence J=sup_x Σ_y w(x,y)<∞. Triangle inequality implies

    Σ_z w(x,z)w(z,y) ≤ 2^{s+1} J w(x,y),                         (3)

by partitioning z according to which distance is at least d(x,y)/2. The same constants apply to bounded-aspect or anisotropic ordinary periodic boxes, since periodic minimal displacement gives at most the infinite Z³ counting up to a fixed orientation factor. No physical-time exponent is asserted.

**Hypothesis CT(K_L):** for the actual **unpinned** ν, for every n≥2, bounded real gauge-invariant marks F_j supported on finite coarse path-star networks U_j, including overlaps and repeated marks, require

    |κ_ν(F_1,...,F_n)|
      ≤ K_L^n ∏_j ||F_j||∞ × Σ_{T on [n] spanning tree}
                         ∏_{ij∈T} ω(U_i,U_j).                    (4)

K_L≥1 independent of spatial volume, and all allowed exterior geometry is as above. This is a genuine unproved weak-coupling, all-order connected cumulant requirement on actual ν. It is not inferred from one-site PI, conditional path amplification, local Gibbs form, orientation-only KP, simulation, or mass gap. Compared with directly assuming all-pin mixing, (4) removes arbitrary fixed pins but asks for stronger unpinned multi-mark information; no claim it is automatically easier.

**Stability theorem.** There is C=C(s,a,geometry) so that if C K_L δ≤1/2, then for every V and bounded gauge-invariant F,G supported on U,W,

    |Cov_{ρ̄_V}(F,G)|
       ≤ C K_L² ||F||∞ ||G||∞ e^{a(|U|+|W|)} ω(U,W).             (5)

This exponential-in-support bound is deliberately weaker than the requested polynomial-in-support pointwise form. The actual collective orientation force has exponentially summable mark incidence, so the support factor is harmless there (Section 4). In particular the theorem supplies the requested alternative direct bound if its explicit unread physical hypothesis is met.

## 3. Proof of the stability theorem (finite volume, uniform constants)

Fix F,G as two marked roots, insert m terms h_α in the joint cumulant. Let a_α=||h_α||∞. For a labeled tree T on n=m+2 vertices take the unique path connecting the two roots. Orient each off-path subtree toward the path. Let k_v denote number of side children, i.e. d_T(v)−1 off path and at endpoints, d_T(v)−2 at internal path vertices. They sum to number of off-path edges ≤m.

**Off-path pruning.** For a parent support S and inserting vertex R=S_α with k already-pruned children,

    Σ_α a_α |R|^k ω(S,R)
      = Σ_{x∈S,y} w(x,y) Σ_{α:y∈R} a_α |R|^k
      ≤ |S| J δ k! a^{−k},

using |R|^k≤k! a^{−k}e^{a|R|} and (1). Recursively remove leaves toward root path. Each inserted side vertex contributes ≤J δ k! a^{−k}; its parent acquires one factor |S|. No volume factor is introduced.

**Internal path insertions.** After side pruning, a path vertex with support R and k side children carries |R|^k. Expanding its two incident ω factors creates two coordinates x,y∈R. Since R connected, |R|≥d(x,y) (for one index x=y trivial). Thus

    Σ_{α:x,y∈R} a_α |R|^k
       ≤ δ k! a^{−k} exp(−a d(x,y)),                             (6)

using the two exponential factors of (1), one for the moment and the other for distance. The exponential kernel is bounded by C_{a,s} w(x,y). Along the backbone, summing all path coordinates gives alternating convolutions of w and (6). Iterated (3) bounds them by C^{r} w for r internal vertices; endpoint sum is exactly ω(U,W). At root endpoints, factors |U|^{k_1}, |W|^{k_2} are bounded by k_1!k_2! a^{−k_1−k_2}e^{a(|U|+|W|)}. All children moments together have k_v≤d_T(v)−1. Consequently for this fixed tree, after summing insertion labels,

    Σ_{α_1,...,α_m} (∏ a_α) ∏_{ij∈T} ω(U_i,U_j)
       ≤ (Cδ)^m e^{a(|U|+|W|)} ω(U,W)
                      ∏_{v=1}^{n}(d_T(v)−1)!.                   (7)

Here a^{−Σ k} absorbed in C^m (max(1,a^{-1})), and every inserted vertex contributes δ either via pruning or (6). For m=0 the estimate is immediate.

**Tree factorial cancellation.** A labeled tree whose degree sequence is d_v≥1, Σ(d_v−1)=n−2=m, occurs m!/∏(d_v−1)! times, by Prüfer sequence counting. Thus Σ_T∏(d_v−1)! = m! × #{weak compositions of m into n parts} = m! binom(2m+1,m) ≤ m!·2·4^m. This exactly cancels the Taylor 1/m!, not a factorial-growth claim. Combining (4) and (7),

    (1/m!) |κ_ν(F,G,H_V,...,H_V)|
       ≤ 2 K_L² ||F||||G|| e^{a(|U|+|W|)} ω(U,W)
                               (4 C K_L δ)^m.                  (8)

Absolute label sums justify termwise multilinearity; each finite-volume H_V is bounded by its absolutely convergent orientation series. The m=0 term may also be handled directly.

For real t, tilt ν_t by e^{t H_V}/E_ν e^{t H_V}. Since finite-volume H_V,F,G are bounded, the covariance is real analytic on t∈R (denominator strictly positive); its derivatives at 0 are joint cumulants with repeated H_V by differentiating the log generating function. Taylor equality initially near 0 and the absolute bound (8) imply a convergent analytic series on disk radius (>1) when 4 C K_L δ≤1/2. Uniqueness of real analytic continuation along [0,1] identifies it with the actual covariance there. Summing the geometric majorant gives (5), with C adjusted to absorb 4. No infinite-volume analyticity or uncontrolled logarithmic zero claim is needed. The constants and final bound are uniform in finite volume.

## 4. Exact alternative direct collective gauge-mean force bound

Let S_X = −D_X log Z_ξ(V) be the actual gauge-averaged selected score, written Σ_T |X_{e(T)}| T with directional unit T and (2). For the covariance matrix of marks, apply (5); its right side is a weighted site-pair sum, not a volume multiple. Define

    M_{x,e}=Σ_{T:x∈S_T,e(T)=e} b_T e^{a|S_T|},
    F_X(x)=Σ_e M_{x,e}|X_e|.

By (2), both row and column sums of M are ≤C A: column is rooted incidence with |S_T| factor; row is weighted unrooted incidence. Schur (or weighted Cauchy and summing) yields ||F_X||₂≤C A||X||₂. Since w is symmetric with row sum ≤J, (5) gives the actual scalar covariance

    Var_{ρ̄_V}(S_X) ≤ C K_L² Σ_{x,y}F_X(x)w(x,y)F_X(y)
                   ≤ C K_L² J A² ||X||₂²
                   ≤ C' K_L² B² ε^{g₀−2} ||X||₂².              (9)

Absolute sums justify limit over cluster truncations at each finite volume. This controls **full uncentered-by-local-tubes gauge-averaged selected score covariance**; one need not separately bound all conditional outside-network means against very-low exterior diffusion test vectors. Cauchy immediately bounds the original collective score pairing with any centered L² unit test by square root of (9), and the previously verified orientation fluctuation/interior controls can then be applied on their own stated scopes. It does not identify the entire original force automatically with S_X; the separate actual unselected-coordinate contributions and existing force/physical transfer interfaces remain to be matched as in earlier proofs.

Required quantitative conditions are now explicit on actual **unpinned** law: K_L δ sufficiently small and K_L² B² ε^{g₀−2}=o(1). By (1), e.g. any polynomial K_L in L would meet the perturbation condition under the established rapidly small conditional ε (B has the established bounded derivative envelope). This is only an if-statement, not evidence of a polynomial K_L for the real weak-coupling exterior.

## 5. Exact red gate and limitations

This advances the selected question by eliminating *pin-uniformity* from one sufficient physical criterion via an explicit all-order unpinned stability theorem with volume-free constants and direct collective score conclusion. The real missing ingredient is CT(K_L) for actual unpinned Wilson exterior under logarithmic bare coupling, or a genuinely weaker comparable covariance estimate. Existing finite-range latent/ferromagnetic structural countermodels demonstrate that locality, single-site PI, gauge orientation and tiny path densities alone cannot prove (4). They are not counterexamples to actual Wilson. The theorem assumes no full Yang–Mills physical-time gap, yet (4) must itself be proved by model-specific analysis; it is not a proof of (4), the fixed-pin target unconditionally, continuum OS matching, hidden-sector gap, or Clay theorem. No additional task assigned and no new model training.

Author: Uncle Ted.
