# v77 actual global component-energy gradient consensus from weighted local propagation

Author: Uncle Ted.

Independent attack at [actual frozen v77 decision](https://github.com/wwwourstudio/Axiom/commit/3c033b383283920d1d2877ab51376daf44f21c7b), extending [v76 weighted local canonical near-kernel estimate](https://github.com/wwwourstudio/Axiom/commit/8d5ed5074df83713d68da0f69761c3d80170bc8c) and [v75 exact component-energy gradient rigidity](https://github.com/wwwourstudio/Axiom/commit/2229b7e7). New quantitative **global differential approximation on an actual finite connected retained-incidence component**, with actual source-amplitude weighting of bad paths and small gradient events. No pointwise division by arbitrarily small energy gradients, all-pin assumption, or global fiber connectedness. Not a function-level Poincare/physical source mass theorem.

## 1. Actual component and source-weighted low-gradient events

Use original stationary Wilson μ, all original Euclidean time, finite nondegenerate even spatial periods; actual finite eligible selected old union Q as v75-v76, with five wholly retained nonshared plaquettes at every selected old q_i and unique actual shared retained plaquette for adjacent selected links. Let E=B∨S_R actual reduced old field, f=P_EF_i actual bounded centered canonical source and surviving g=P_BF_i, J=||g||². Let S be the deduplicated sum of actual retained plaquette traces incident to Q; g_i=∇_i S=A_i−(q_i·A_i)q_i is actual energy gradient, |g_i|≤5. Consider one genuine connected component C of the graph on Q linking selected old raw links sharing a retained plaquette. If N=|C|≥2, choose deterministic paths P_(ij) between ordered vertex pairs in this actual finite connected component, no repeated edges, length≤D (e.g. shortest paths, D the actual graph diameter). No assumption D or N physically bounded. The singleton case needs only the local gradient bound below.

At a regular vertex set c_i=(∇_i f·g_i)/|g_i|², d_i=∇_i f−c_ig_i, and when g_i=0 set c_i=0,d_i=∇_i f. Let N_i=||f−P_(X_i,q_i·A_i) f||² denote actual single-coordinate old marginal radial residual, X_i=E minus q_i. This is not current full-hidden conditional nonradial variance. For g_i≠0 the actual v76 scalar-level generators satisfy Σ_k |V_(i,k)f|²=|g_i|²|d_i|² and their L² bounds in terms of N_i.

A genuine cutoff-explicit low-gradient probability follows from true singleton DLR. Given all raw except q_i, the q_i vMF density has strength κ≤6β. Its maximum density relative normalized Haar is ≤C(1+κ)^(3/2)≤Cβ^(3/2) for β≥2: same S³ radial normalizer lower bound on mode-defect interval of size O((1+κ)^-1) used in v72/v75, including κ≤1 separately. If |A_i|≥4, event |g_i|<δ/√β, 0<δ≤1, consists of two spherical caps around ±A_i/|A_i| with chord radius≤Cδ/√β, each Haar mass ≤C(δ/√β)^3. Since A_i independent q_i, this yields conditional probability ≤Cδ³ uniformly other raw pins. Weak |A_i|<4 forces sum of its five actual plaquette defects at least an absolute c>0 (|A_i−5q_i|≥1); hence by genuine thermal bound its unconditional probability ≤C e^-cβ. The actual shared defect event d_p>1/4 has same exponential bound. Thus for every vertex and every retained graph edge,

    Pr(|g_i|<δ/√β)≤κ_δ,  Pr(d_p>1/4)≤κ_δ,
    κ_δ=C(δ³+e^-cβ).

Constants independent of component size/volume, δ and β; the probability bound can be truncated at 1. No independence of these events assumed, and no positive lower on gradients over all vertices.

The true normalized posterior derivative estimate of v76 also holds in L4 for first derivatives: pointwise |D_i f|≤Cβ E[|F_i||E], so by conditional Jensen

    ||∇_i f||_4≤C_r β sqrt(A_h), A_h=|h|⁴β^-4.

This is the actual source-weighted derivative envelope needed on rare bad paths, not a uniform pointwise bound or assumed J/A_h floor.

## 2. Deterministic actual graph paths with stochastic weighted error

For each edge e=(u,v) let

    L_e²=E[1_(d_p≤1/4) (c_u−c_v)² |g_u|^4 |g_v|^4].

This is exactly the squared weighted contrast bounded in v76 by the actual N_u,N_v and A_h,β; no new edge charge. Explicitly

    L_e ≤ C_r [β² A_h^(3/8)(N_u^(1/8)+N_v^(1/8))
              +β A_h^(1/4)(N_u^(1/4)+N_v^(1/4))].

For an ordered pair i,j define endpoint contrast

    B_ij=|g_i||g_j|(c_i−c_j).

Set B_ij=0 if either gradient zero, consistent with this formula. Pointwise |B_ij|≤5(|∇_i f|+|∇_j f|) because |c_i||g_i|≤|∇_i f|. Thus ||B_ij||4²≤C_r β² A_h regardless of distant path and vanishing gradients.

Good path event for P_(ij) means all its vertices satisfy |g_u|≥δ/√β and all its traversed plaquettes d_p≤1/4. Its bad probability ≤ min(1,C(D+1)κ_δ) by a path-local union bound, not all-component event. On good path telescoping c_i−c_j over actual edges and |g_i||g_j|≤25 give

    |B_ij|² ≤ C β⁴ δ^-8 D
       Σ_(e=(u,v) in P_ij) 1_(d_p≤1/4)(c_u−c_v)² |g_u|^4 |g_v|^4.

Indeed on this event each |g_u|²|g_v|²≥δ⁴/β², then Cauchy for the path sum. No uncontrolled reciprocal outside event. On bad path expected B_ij²≤||B_ij||4² sqrt(Pr bad path). Therefore

    **E B_ij² ≤ C β⁴ δ^-8 D Σ_(e in P_ij) L_e²
                    + C_r β² A_h sqrt(min(1,(D+1)κ_δ)).**       (1)

This is actual source-weighted propagation across all component distances with only path length in failure probability, rather than requiring a common good pin event for the entire graph. For i=j take zero.

Let b_e=N^-2 times the number of ordered pairs whose chosen path uses edge e; deterministic path load, Σ_e b_e≤D. Define pair-average weighted spread P_C=N^-2Σ_(i,j) E B_ij². Averaging (1) gives

    **P_C ≤ C β⁴ δ^-8 D Σ_e b_e L_e²
               + C_r β² A_h sqrt(min(1,(D+1)κ_δ)).**           (2)

Path routing and actual local residuals explicit, no claim path loads uniform or cutoff-friendly. This bounds the global graph spread by the actual weighted edge quantities, not summing incompatible current/recent variances.

## 3. Actual global component-energy differential approximation

Define Γ=Σ_(i∈C)|g_i|² and the pointwise least-squares common component multiplier

    c_C=(Σ_i c_i |g_i|²)/Γ = (Σ_i g_i·∇_i f)/Γ, when Γ>0,

and c_C=0 for Γ=0. This is a measurable multiplier, not assumed to depend only on energy S_C. The component S_C sum of its actual retained plaquettes has gradient tuple (g_i) on C. Exact weighted variance identity gives when Γ>0

    Σ_i |g_i|²(c_i−c_C)²
        = (1/(2Γ)) Σ_(i,j) |g_i|²|g_j|²(c_i−c_j)².

For Γ=0 both slope contribution and pair spread zero. At every point, orthogonal tangent splitting yields

    Σ_i |∇_i f−c_C g_i|²
        = Σ_i |d_i|² + Σ_i |g_i|²(c_i−c_C)².

This is precisely least-squares distance of the full actual component gradient to the span of the single actual component-energy differential, not an arbitrary agreed radial slope.

First control total perpendicular local gradients. On event |g_i|≥δ/√β, |d_i|²≤β δ^-2 Σ_k|V_(i,k)f|². On its complement |d_i|≤|∇_i f|. Using true v76 generator estimate and the L4 source bound above,

    (1/N) EΣ_i |d_i|²
      ≤ C_r β³ δ^-2 A_h^(1/2) (1/N)Σ_i sqrt(N_i)
           + C_r β² A_h sqrt(min(1,κ_δ)).                       (3)

For common slope contribution, expected number of small-gradient vertices <Nκ_δ. If Γ<Nδ²/(2β), then fewer than N/2 vertices meet |g_i|≥δ/√β; Markov on that count yields Pr(Γ<Nδ²/(2β))≤min(1,2κ_δ). No independence and no union over N required. On Γ≥Nδ²/(2β), normalized slope residual is bounded by βδ^-2 times the pair-average squared contrast at that point. On event Γ small, least-squares slope residual ≤Σ|∇_i f|², so normalized expected contribution there ≤C_r β² A_h sqrt(min(1,2κ_δ)), by Minkowski over component and L4 per-vertex derivative. No inversion of Γ there.

Combining (2)-(3) proves genuine quantitative global differential near-kernel relation:

    **(1/N) EΣ_i |∇_i f−c_C g_i|²
       ≤ C_r β³ δ^-2 A_h^(1/2) (1/N)Σ_i sqrt(N_i)
          + C β δ^-2 P_C
          + C_r β² A_h sqrt(min(1,Cκ_δ)),**                    (4)

with explicit P_C upper (2). This gives an averaged actual gradient approximation on the whole connected component, with stochastic low-gradient and bad-plaquette errors paid by actual canonical source L4. All δ choices deterministic 0<δ≤1; no assertion one choice is physically sufficient. No summation of distinct component or color decrements, and no artificial product exterior.

## Remaining red and interpretation

Small actual N_i can force near alignment with the global component-energy differential at a quantified cost in β, D, routing loads and δ, despite vanishing local gradients and rare bad plaquettes. Formula (4) is gradient-level only; converting to function-level f≈φ(S_C) requires a true energy-fiber geometry or alternative actual source argument. No long-component fiber connectedness or conditional PI assumed. Diameter and path-error term may be too costly on physical growing caps, and the actual residual N_i/J or source-gradient-to-J mass remains unknown. No claim that canonical f lies in the common kernel, no global source attenuation, no physical q>3 rate, matching/cap/hidden/continuum unresolved. No training or Lean. Independent audit requested.
