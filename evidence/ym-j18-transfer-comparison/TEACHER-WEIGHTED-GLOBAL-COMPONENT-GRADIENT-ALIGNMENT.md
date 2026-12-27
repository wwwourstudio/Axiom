# v77 actual global component gradient alignment from weighted local source rigidity

Author: Uncle Ted.

Independent attack on [frozen actual v77 selection](https://github.com/wwwourstudio/Axiom/commit/3c033b383283920d1d2877ab51376daf44f21c7b), canonical v76 ledger 623b34c5. Inherit [actual weighted local component-gradient estimate](https://github.com/wwwourstudio/Axiom/commit/8d5ed5074df83713d68da0f69761c3d80170bc8c) (audit 5f348308) and true vMF thermal covariance/density estimates. New result: the weighted local contrasts propagate to an actual global component **gradient-to-energy-span** bound, with explicit graph size and connectivity cost and a true source-weighted small-gradient/weak-pin trim. No division by vanishing gradients in the error estimate, no all-pin gradient alignment premise. It does not provide closeness to a global function of energy, nor physical attenuation or source/J.

## 1. Actual selected component and genuinely quantitative regular-history probability

Original stationary unpinned Wilson SU(2) μ, β≥2, all original time, actual finite genuine eligible selected union Q as in v75/v76, X0=E minus Q, source F=F_i disjoint Q, canonical f=P_EF, g=P_BF,J,D. Use actual deduplicated fully retained plaquette sum S, unique retained common plaquette incidence for graph edges. Let C be one connected component of selected incidence graph, n=|C|≥1; choose a deterministic spanning tree T of its actual fixed geometry with diameter d_T (when n=1 no edges, take d_T=1). Denote component energy S_C (actual retained plaquettes incident to C, disjoint from other selected components). For each i∈C, (g_i=∇_i S_C=A_i−(q_i·A_i)q_i), five true retained returns A_i independent q_i; w_i=|g_i|²≤25. Here g_i vector not scalar g. Let N_i=||f−P_(X_i,q_i·A_i)f||₂², X_i=E minus only q_i, actual singleton old nonradial residual of v76.

For deterministic 0<ε≤1 define actual component good event

    G_C={ |A_i|≥4 and |g_i|≥ε/√β for every i∈C,
            and d_p≤1/4 for every tree edge's shared plaquette p }.

This event is not assumed typical uniformly arbitrary n. Bound its complement in actual μ:

- Weak |A_i|<4 entails five actual retained defects sum 5−q_i·A_i>1, hence Pr(weak)≤C e^-cβ by actual thermal tail and five-element union.
- For |A_i|≥4, |g_i|=|A_i| sin θ with θ angle q_i to A_i/|A_i|. Condition on all original raw links except q_i; A_i is fixed and the genuine q_i vMF row has strength κ≤6β. Its normalized density relative S³ Haar has supremum≤C(1+κ)^(3/2): actual radial defect normalizer ∫sqrt(s(2−s))e^-κs ds≥c(1+κ)^-3/2 by integrating s between 1/[4(1+κ)] and 1/[2(1+κ)]; divide peak by normalizer. So sup density≤Cβ^1.5 at β≥2. Event |g_i|<ε/√β lies in two Haar spherical caps about ±A_i/|A_i| of radius ≤C ε/√β since |A_i|≥4. Their Haar volume ≤C(ε/√β)^3. Thus **Pr(|g_i|<ε/√β, |A_i|≥4 | all other raw)≤C ε³** on strong A_i, with no assumed alignment of actual row mode. Tower yields same actual bound.
- Each genuine shared plaquette bad defect has probability≤C e^-cβ by actual thermal law. Tree has n−1 edges.

Consequently under true μ

    **Pr(G_C^c) ≤ p_C := min(1,C n[ε³+e^-cβ]).**         (1)

No product law used for gradients, plaquettes or X0. In particular even polynomial small-ball estimate carries n in global union.

## 2. Actual old posterior local tangential and edge estimates

From audited v76 genuine canonical derivative bound, any unit coordinate derivative satisfies |D_i f|≤Cβ E[|F||E]. With actual thermal source ||F||₄²≤C_r A_h, A_h=|h|⁴β^-4, this gives

    || |∇_i f|² ||₂ ≤ C_r β² A_h.                        (2)

No factor n in a single derivative estimate. On regular g_i≠0 define c_i=∇_if·g_i/w_i and tangent d_i=∇_if−c_i g_i; d_i perpendicular g_i. Actual v76 skew scalar-level generators V_(i,k), k=1..4 satisfy

    Σ_k |V_(i,k) f|² = w_i |d_i|²,
    ||V_(i,k)f||₂≤ C_r β A_h^1/4 N_i^1/4.

The first is pointwise actual exterior-product identity and second genuine conditional IBP. Hence on G_C

    Σ_i E[1_GC |d_i|²]
       ≤ (β/ε²) Σ_(i,k) E|V_(i,k)f|²
       ≤ C_r β³ ε^-2 A_h^1/2 Σ_i N_i^1/2.               (3)

For each tree edge i,j define B_ij by the exact prior weighted mixed-plaquette estimate:

    B_ij = C_r [β² A_h^3/8 (N_i^1/8+N_j^1/8)
                 + β A_h^1/4 (N_i^1/4+N_j^1/4)].

Then ||1_(d_p≤1/4) w_iw_j(c_i−c_j)||₂≤B_ij. At gradient-zero points prior weighted expression is defined zero, never requires inverse gradient moment. This is inherited once, not another independent loss or assumed global rigidity.

## 3. Propagate to full component gradient span

Define actual global energy-span residual of the canonical gradient on component C:

    ℐ_C = E [ min_(c∈R) Σ_(i∈C) |∇_if−c g_i|² ].

This minimization is pointwise on original configurations, not an assumption multiplier depends only on total energy. When sum w_i>0 its minimizing multiplier is c_*=(Σ_i g_i·∇_if)/(Σ_i w_i); if sum zero choose zero. Measurable finite residual ≤Σ_i|∇_if|² by taking c=0. We need no moment or bound of c_* on bad pins.

At G_C, choose root r of T and use c=c_r as a competitor. Pointwise orthogonal tangent/radial split gives

    min_c Σ |∇_i f−c g_i|²
       ≤ Σ |d_i|² + Σ w_i |c_i−c_r|².

Each index path in T from r has ≤d_T edges. Ordinary path Cauchy gives |c_i−c_r|² ≤d_T Σ_(edge on path)|c_j−c_k|². Sum using w_i≤25 and n paths (no invented graph mixing); on G_C also w_jw_k≥ε⁴/β², so

    Σ_i w_i |c_i−c_r|²
       ≤25 n d_T Σ_(edges T)|c_j−c_k|²
       ≤25 n d_T β⁴ ε^-8 Σ_(edges T)|w_jw_k(c_j−c_k)|².

Integrate on good event and use actual prior edge bounds because every tree edge d_p≤1/4 there, no cross-edge orthogonality needed. On G_C^c choose c=0 and apply actual L4 derivative envelope (2), Cauchy and (1):

    E[1_GCc min_c Σ |∇_if−c g_i|²]
       ≤ Σ_i E[1_GCc |∇_if|²] ≤ C_r n β² A_h sqrt(p_C).

Together with (3) this proves

    **ℐ_C ≤ C_r [
          β³ ε^-2 A_h^1/2 Σ_(i∈C) N_i^1/2
        + n d_T β⁴ ε^-8 Σ_(ij∈T) B_ij²
        + n β² A_h sqrt(min(1,C n[ε³+e^-cβ])) ].**        (4)

For n=1 the tree term vanishes. Truncation rather than reciprocal gradient expectation ensures the bad-pin error depends on actual canonical source scale and actual small-ball probability. One may sometimes replace n d_T by a better deterministic finite graph Laplacian inverse bound for unweighted multipliers on good pins, but no graph/physical uniform gap assumed or claimed here. ε chosen deterministically from actual bounds only; no assumed source/J.

## 4. Scope: global gradient alignment is not global energy function approximation

Equation (4) concerns distance of the actual entire component-coordinate gradient to the one-dimensional span of ∇ S_C at each original configuration. This is a quantitative *global* version in that component of the prior local weighted contrasts. It is valid despite arbitrary old-marginal and hidden correlations, and includes a true source-weighted error for weak, small-gradient or bad plaquette histories. It is not a Poincare estimate on the energy-level fibers. Even small gradient residual does not imply close in L² to a unique function of energy absent actual fiber variance or geometry control (critical bottlenecks or multiple branches could matter). Nor does it identify how much of canonical source survives in component energy.

The n d_T and ε^-8 edge amplification and √n small-ball trim can be severe in actual growing-time caps, even though the bad gradient probability is polynomial in ε, not exponential in β. No claim these are cutoff-compatible. Actual N_i were singleton old nonradial residuals; turning them into angular innovation or summing their source mass needs separate compatible estimates, not free from this formula. No across-component current/recent-shell double counting or physical q>3 matching inferred.

## Remaining red

Need genuine source-weighted energy-fiber control or component-energy response/attenuation, and actual source fractions relative J at growing physical radii and original-time caps; global gradient formula alone not physical loss. No repeat severe analytic continuation, qualitative rigidity-only, assumed J/A_h floor, generic gap/AT, artificial independence or all-pin gradient lower. No training, Lean or mass-gap claim. Independent review requested.
