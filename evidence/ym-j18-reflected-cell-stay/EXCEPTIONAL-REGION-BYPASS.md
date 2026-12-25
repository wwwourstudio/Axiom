# Exceptional-region bypass: actual Wilson tail escape plus one good-region gap

Author: Uncle Ted.

An analytic conditional local-to-global inequality with a model-specific actual Wilson escape witness, not a full Yang–Mills proof or native Lean theorem. It avoids requiring any reflected spectral gap in rare cells. This is not the previous projected finite-chain all-cut result; it controls the full L² variance with one independently required full good-region estimate. See [actual defect concentration](ACTUAL-PARTITION-SURVIVAL.md) and [exact reflected restriction](README.md).

## 1. Exact full-space energy decomposition

Let μ be actual stationary gauge-orbit probability at matching cutoff, P=P_b the actual reversible Markov compression and τ the actual physical duration. Write dimensionless energy

    D(f)=1/2 ∫ μ(dx)P(x,dy)|f(x)−f(y)|².

Let G be a measurable good region of positive mass and B=X\G. Define D_G as half the integral over G×G with the same unnormalized stationary edge measure; D_B similarly; D_cross as the single integral over B×G (by reversibility, equals that over G×B). Thus D=D_G+D_B+D_cross. Let m_G=mean of f under μ_G and write U=∫_G |f−m_G|² dμ, V=∫_B |f−m_G|²dμ.

Assume:
- Actual row escape P(x,G)≥ε>0 for μ-almost every x∈B.
- Actual incoming leakage P(y,B)≤η for μ-almost every y∈G.
- Actual reflected full good-region gap D_G≥ℓ U, ℓ>0, uniform in a,V (µ(G) times the normalized reflected energy bound). This last hypothesis remains open.

None of the assumptions asks for a reflected gap inside B. They do not use a chain with time renormalized by stay.

On B×G, equipped with the stationary edge measure, write f(x)−m_G=(f(x)−f(y))+(f(y)−m_G). Its first term has squared norm D_cross. The second has squared norm ∫_G P(y,B)|f(y)−m_G|²dμ(y)≤η U by detailed balance. The left squared norm is ∫_B P(x,G)|f(x)−m_G|²dμ(x)≥ε V. Minkowski yields the exact weighted inequality

    sqrt(ε V) ≤ sqrt(D_cross)+sqrt(η U).

Using good coercivity U≤D_G/ℓ and the variational characterization of variance by a minimizing constant,

    Var_μ(f) ≤ U+V
      ≤ D_G/ℓ + [sqrt(D_cross)+sqrt((η/ℓ)D_G)]²/ε.

Let M be the real symmetric 2×2 matrix

    M = [[(1+η/ε)/ℓ, sqrt(η/ℓ)/ε],
         [sqrt(η/ℓ)/ε, 1/ε]].

For z=(sqrt(D_G),sqrt(D_cross)), RHS=zᵀ M z ≤ λ_max(M)(D_G+D_cross)≤λ_max(M)D. Therefore

    dimensionless full gap ≥ 1/λ_max(M)
                           ≥ 1/[ (1+η/ε)/ℓ + 1/ε ].

The matrix is positive (sum of squared forms), and λ_max is finite positive. In particular as η→0, ε→1, the sharper λ_max(M)→max(ℓ⁻¹,1), so the certified gap approaches min(ℓ,1) if ℓ is fixed. This gives a nonvanishing contribution even when the reflected gap inside B itself tends to zero. The physical form gap divides this dimensionless bound by τ, exactly as J.18 prescribes.

## 2. Actual Wilson defect escape supplies ε and η together

Use r separated straight raw matching-loop sides under the verified pure Wilson finite-link factorization and β(a)=O(log(1/a)), B_length≥ℓ₀/a. Let D_r be fraction of loop conjugacy classes in a fixed Haar-continuity Bad window of Haar mass q∈(0,1). In the prior actual stationary proof, with t∈(q,1) and u_a→1, conditioning on the fine exterior gives independent Bernoulli indicators whose parameters are ≤u_a q. Thus for t>u_a q, the actual stationarity-preserving two-time row has

    P(x,{D_r≥t}) ≤ η_a,r = exp[−2r(t−u_a q)²]

simultaneously almost everywhere in the true past state. This uses the full pure Wilson path measure and stationary transfer limit at fixed a,V; it is not a claim for a hypothetical bare slice measure.

Choose **G={D_r<t}, B={D_r≥t}**. Directly for every row P(x,B)≤η_a,r, hence P(x,G)≥ε_a,r=1−η_a,r. Integrating gives μ(B)≤η_a,r. These are real model-specific escape and leakage estimates for this raw defect definition. For sufficiently small cutoff t−u_a q≥(t−q)/2, hence η_a,r≤exp[−r(t−q)²/2]. One can choose fixed r sufficiently large for the required constant, uniformly over volumes fitting the separated geometry. For growing r, η→0, exactly where the within-B reflected gap may tend to zero. The bypass is designed for that case. If a volume cannot fit this chosen geometry, no claim is made for it without a separate verified estimate.

The good-region ℓ is **not** supplied by concentration. Nor is this raw defect G known to coincide with the actual RG-controlled patch region of J.10. It remains a candidate alternative partition design which provides an exact true physical escape test plus a well-posed reduced target.

## 3. Actual anchor refinement inside G

If the full-G gap is hard, use r₀ fixed separated raw anchor loops Z and finite observation bins (A_j), with p₀=min σ_{r₀}(A_j)>0. Let C_j=Z^{-1}(A_j) and G_j=G∩C_j. The earlier actual relative row lower bound gives, for every stationary past row,

    P(x,G_j) ≥ P(x,C_j)−P(x,B)
                ≥ α_a^{r₀} σ_{r₀}(A_j)−η_a,r.

No independence between anchors and the density statistic is needed for this union-bound inequality; the required geometric hypotheses for each separate estimate must hold. If η≤α_a^{r₀}p₀/2, then

    P(x,G_j) ≥ (α_a^{r₀}/2) σ_{r₀}(A_j)>0.

Therefore every G_j has positive mass and actual reflected stay uniformly bounded below. The reflected kernel R_G on G can only add holding on G_j, so its transition into G_j obeys the same bound. The stationary law μ_G satisfies

    μ_G(G_j) = μ(G_j)/μ(G) ≤ u_a^{r₀} σ_{r₀}(A_j)/μ(G).

Consequently the finite projected matrix of R_G over these anchor cells dominates c_G times its stationary mass row,

    c_G = μ(G)(α_a/u_a)^{r₀}/2 ≥ (1−η)(α_a/u_a)^{r₀}/2.

It has a genuine projected Poincaré coefficient at least c_G by the symmetric-edge integral. W1 survival and projected mixing on the refined good region have thus been reduced to proved actual thin-path estimates. The independent remaining good-cell condition is uniform reflected gap on all L²(μ_{G_j}), not merely functions of Z or D_r. An anchor reflected-cell decomposition (or the sharper three-edge bridge from the parallel research team) would then supply ℓ for G. Holding/rejecting a transition into B and then into another good cell does not change the actual inner-edge measure on each G_j, so the full-cell restricted energy is the original one.

## 4. Explicit scope and next physical target

This route avoids the false need to prove uniform reflected coercivity in every rare cell: their actual true escape, and controlled return capacity, suffice. The remaining physical tasks cannot be bypassed:
1. Establish the within-G_j gap on the full unrestricted configuration coordinates via actual conditional-channel comparison and stationary block variance/approximate tensorization. Small within-G defect fraction is not local control of all other coordinates.
2. For the intended renormalized physical coarse variables, derive their analogous true conditional mean/tail law, or establish that the raw-anchor construction and gap actually cover the intended physical slice. The raw thin-path Haar randomization is not a local composite renormalization theorem.
3. Even after the full slice bound, verify matching complement, cross defect, reverse transport and continuum interfaces. The direct full-slice bound can replace a terminal numerical constant but does not prove the literal J.10/J.18 source package.

Primary source: [pinned J.18, eqs. 1251–1261](https://arxiv.org/html/2612.30552v1#A10). Model-specific input here derives from the prior pure Wilson tail analysis; the escape/weighted full-variance argument is given in full above. No actual full-field good-region gap is claimed.
