# Teacher-selected gauge-invariant exterior mean: actual center-flat and reducible pin coercivity
Author: Uncle Ted.

**Provenance:** exact learned teacher problem-only successor, registry frozen 8211f52, actual decision Axiom 2168b008564fae018722aa2bb8e49a5e99e15994, evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v4/teacher-cycle-mean-problem-decision.json. Exact remaining problem: “The unresolved low overlap is now solely gauge-invariant exterior mean score against gauge-averaged low functions; no gauge orientation slow modes independently remain. Their covariance is the remaining physical estimate, not a theorem supplied here.” Independent worker chose the symmetry-fixed-pin and Hessian route; not a model-authored proof, no native Lean or new training.

**Result:** actual volume-uniform direct residual force covariance and low-overlap control at all center-flat pins, all gauge-orbit tangent directions, and transverse directions at reducible pins; quantitative neighborhood extension with radius growing as cutoff decreases. This is a restricted pin-class result, NOT uniform at arbitrary pins, full force AT or physical mass gap.

## 1. Actual gauge averaged source, not a toy measure

Use the accepted full all-path trimmed independent selected-link geometry of 6dfd764 and audit 991b4590. True unpinned exterior ν, normalized conditional independent endpoint densities q_e(V_e|ξ), coarse vertex gauge g_x, and
Q(g,ξ,V)=∏_e q_e(g_x^{-1} V_e g_y|ξ),
Z_ξ(V)=∫Q(g,ξ,V)dg.
Actual augmented posterior at fixed V ∝Q ν(dξ) dg, pushforward ξ'=gξ exactly actual exterior ρ_V; its ξ marginal ρ̄_V and conditional orientation law π_g^{ξ,V}. Actual selected residual r_X=-D_X log∏q_e satisfies orientation average
m_X(ξ,V)=E_{π_g}r_X(gξ,V)=−D_X log Z_ξ(V).
Total variance and low overlap formulas from 6dfd764 apply in this full trimmed/direct route. Inactive whole pinned path constraints are not introduced.

For fixed ξ, Z_ξ is invariant under arbitrary coarse vertex gauge transformation of V alone: for u=(u_x),
Z_ξ(u·V)=∫∏ q_e(g_x^{-1}u_x V_e u_y^{-1}g_y|ξ)dg = Z_ξ(V)
after Haar substitution g_x=u_x h_x. This invariance is exact even if exterior ξ itself has no special symmetry. In particular, no stochastic or physical mixing assumption is needed to differentiate this identity.

## 2. Exact stabilizer-fixed gradient and vanishing physical mean at center-flat pins

Let product left Lie tangent X_e represent variation V_e(t)=exp(tX_e)V_e in unit S³ metric. Infinitesimal coarse gauge orbit tangents have X_e=A_x−Ad_{V_e} A_y for edge e:x→y. Since Z_ξ is invariant, D_X log Z_ξ=0 for every such X at every pin V, every ξ. Thus the unresolved gauge-averaged mean is identically zero on those directions. This alone is not a physical quotient control: horizontal directions remain.

Stronger for actual special pins: if h in the stabilizer of V, the gauge action fixes V and its derivative on left tangents is X_e→Ad_{h_x}X_e. Invariance implies
∇_e log Z_ξ(V)=Ad_{h_x}∇_e log Z_ξ(V)
for every stabilizer element h. On a connected coarse graph, choose root r and spanning tree, transport to vertices P_x. Stabilizer equations h_x V_e h_y^{-1}=V_e imply h_y=V_e^{-1} h_x V_e; every h_x is transported from h_r, and consistency on non-tree edges means h_r centralizes every rooted loop holonomy. Thus if all loop holonomies lie in the group center (±I), h_r ranges over all SU(2). Equivalently tree gauge yields a representative with every edge central. At a central representative, the same global conjugation h at all vertices fixes all V; the only invariant real covector/vector for the adjoint action on su(2) is zero, since adjoint rotations act as full SO(3). Therefore
**∇ log Z_ξ(V)=0 for every ξ and every center-flat pin V, all source directions.**
This includes physical horizontal directions, not just infinitesimal gauge redundancies. Transfer back by gauge isometry yields the result for the full center-flat gauge orbit set C.

If loop holonomies commute in a common noncentral maximal torus, their stabilizer contains transported U(1); in tree gauge with all links in that torus, fixed adjoint subspace is the common Cartan axis. Hence gradient on every edge is along that axis (transported at its source vertex in arbitrary gauge). Every transverse direction orthogonal to that axis has m_X=0 pointwise ξ, arbitrary volume. This is a restricted reducible pin result; for generic irreducible pins stabilizer center alone acts trivially on Lie algebra and does not impose this vanishing. Disconnected coarse graph handled componentwise, with corresponding loop/stabilizer class.

For directions with m_X identically zero, actual total residual variance reduces exactly to conditional orientation variance bound from 6dfd764:
Var_{ρ_V} r_X = E_{ρ̄_V} Var_{π_g}(r_X(gξ)) <= C G_L² ||X||²,
G_L=O(sqrt(βδ/L)), δ stretched-exponentially small, bounded gauge degree, θ<1. Actual low spectral pairing under auxiliary exterior diffusion threshold λ* gives norm <=C G_L sqrt(λ*)||X|| since the mean score term vanishes. These are actual fixed-pin direct bounds, no need for uniform exterior correlation or row averaging on the stated pin class.

## 3. Volume-free Hessian of fixed-exterior gauge-averaged Z

This controls a neighborhood of that symmetry class, not just measure-zero points. On each true conditional raw endpoint factor q_e at fixed ξ, differentiated ordered noncentral convolution with L−O(1) independent vMF factors gives
||D_{X_e}² q_e||∞<= C β² ε_run ||X_e||²,
||D_{X_e} q_e||∞<= C β ε_run ||X_e||,
q_e>=1−ε_run (β>=1, L large).
Reason as in independently checked adbc2136/26116f4: two endpoint derivatives hit at most two factors with Haar mass zero, each derivative L¹ Oβ or mixed same factor Oβ². Untouched contiguous run of length proportional L uniformly near Haar, replace run by its centered density difference; constant Haar kills the term, even with noncommutative convolution, then Young. Fixed trimmed endpoint multipliers and orientation rotations are isometries; along each geodesic direction at fixed ξ,g constant, endpoint derivatives act in unit rotated frame. Thus
|D²_{X_e} log q_e(g_x^{-1}V_e g_y|ξ)| <= C β² ε_run ||X_e||².
Here ε_run is the safe inherited long-run sup norm envelope, stretched exponentially small at β=O(log L); do not confuse with actual posterior exterior covariance.

Along product geodesic V(t), fixed ξ, log-partition differentiation gives exact
D_X² log Z_ξ(V)= E_{π_g} Σ_e D²_{X_e} log q_e(g_x^{-1} V_e g_y|ξ)
                     + Var_{π_g}(Σ_e D_{X_e} log q_e(g_x^{-1}V_e g_y|ξ)).
First term absolute ≤C β² ε_run ||X||² by sum of separate edge Hessians. Second term ≤C G_L² ||X||² by actual orientation conditional factorization, uniformly all ξ,V (accepted 6dfd764); signs irrelevant. Since geodesic second derivative is symmetric Riemannian Hessian quadratic form in product unit metric, obtain absolute operator norm
**||Hess log Z_ξ(V)||op <= J_L := C(β² ε_run+G_L²)**,
uniform arbitrary number of retained paths, all pins and actual exterior ξ. This is a fixed-exterior gauge-averaged partition Hessian estimate. It does NOT bound the Hessian of fully integrated exterior marginal log p(V), which also contains the collective covariance of m_X across ξ.

## 4. Uniform direct covariance in a quantitative neighborhood of center-flat pins

Let d₂(V,C)=inf_{V₀∈C}(Σ_e d_{S³}(V_e,V₀,e)²)^(1/2), distance in full product metric to pins gauge-equivalent to central edge factors. C is compact at each finite graph (finite central assignments times compact gauge orbits), so minimum attained. Along minimizing product geodesic from V₀ to V, parallel transport gradient back to starting tangent space, derivative norm bounded by J_L times speed. Vanishing gradient at V₀ in Section 2 gives
**||∇ log Z_ξ(V)|| <= J_L d₂(V,C)** pointwise ξ.
Consequently |m_X(ξ,V)|<=J_L d₂||X|| and hence Var_{ρ̄_V} m_X<=J_L² d₂²||X||². By actual augmentation variance decomposition,
**Var_{ρ_V} r_X <= C[G_L²+J_L² d₂(V,C)²] ||X||².**
Likewise actual low centered auxiliary projection bound from 6dfd764:
||P_(0,λ*](r_X−E r_X)|| <= [C G_L sqrt(λ*) + J_L d₂(V,C)] ||X||,
using covariance with mean low ψ, conditional average contraction, and Cauchy. The direct covariance estimate is already stronger than merely low overlap on this pin class.

At β=O(log L), J_L→0 and G_L→0 uniformly cutoff; on any pin class d₂(V,C)≤R_L with J_L R_L→0 (e.g. R_L=J_L^{-1/2} for positive chosen envelope), these are actual volume-independent small-norm bounds. R_L may grow very large with cutoff, but condition is global product distance, NOT per-link smallness. This covers any finite spatial volume satisfying the distance condition, without a cardinality factor in the theorem. Full original spread retained covariance then tends to zero on the same class via accepted within-path selected fluctuation bound k_in→0 and actual pinned fiber derivative difference selected vs original spread variance O(β/L) in R-FORCE-AT-D1; use centered L² triangle exactly as source. No original full force denominator comparison inferred.

## 5. Remaining exact obstruction to extending this result

Generic retained pins can be irreducible, and d₂(V,C) can grow with square root of the number of links, unbounded at each fixed cutoff. Per-edge near center or tiny coordinate oscillation does not imply the required global distance condition. No actual stationary pin probability or low-physical-state mass concentration within C neighborhoods is proved; indeed raw near-Haar winding marginals do not imply center-flat concentration. This note gives actual physical conditional covariance at a symmetry subclass and quantitative neighborhood, not a uniform all-pin bound, nor a counterexample to eventual bound in the true Wilson model. The remaining red physical gauge-invariant exterior mean covariance/low-overlap for arbitrary fixed pins and volume (or another genuine global physical retained criterion) is still unresolved. Neutral/charged hidden complement, actual all-time decay and continuum construction independent.
