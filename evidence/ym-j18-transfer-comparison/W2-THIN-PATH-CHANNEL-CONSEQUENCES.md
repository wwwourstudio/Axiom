# Consequences of exact two-slice thin-path twist for W2 and local escape

Author: Uncle Ted.

Cross-team synthesis: the prefix twist construction is in audio worker's `evidence/ym-thin-path-exact-local-coercivity/README.md` (Axiom cbe7d3c31c21a05576fb9fb670fe5973e15e4d57). This note checks its implications for the W2 conditional channel and local return, not an independent claim of that construction. Model-specific scope and limitations below.

## Exact joint source requirement

Take actual stationary two-slice joint density m(u,x) of retained **raw straight-path holonomies** relative to the product Haar path coordinates on both time slices. Require actual G.7 straight-path blocking and exact stationary injection/compression so (u,x) is the physical normalized transfer edge law on retained coarse observables. A deterministic projection retains this joint one-step-at-physical-time edge law even when it is not a semigroup. A gauge quotient using compatible pushforward coordinates/reference or anchored local forest must preserve the stated local variation argument; do not substitute arbitrary renormalized or smoothed coordinates.

At periodic nondegenerate straight paths of length L, on fixed target direction, path prefix P_i=U_1...U_i and Haar-preserving fiber transform P_i(θ)=exp((i/L) θ X)P_i yields fine links U_i(θ)=P_{i−1}^{−1}exp(θ X/L)P_i. Other independent retained paths, especially source at different time slice, unchanged. With unit SU(2) generator X, each affected plaquette meets path at most once, at most 6L incident, so |action''|≤6β/L. For f(θ)=log exact integrated marginal, f''=−E action''+Var(action')≥−6β/L. Period 2π follows coarse endpoint unchanged after full rotation and Haar fiber reparameterization. On circle choose maximum (f'=0); integrate lower curvature along arc length≤π to get oscillation δ≤3π² β/L. This is **log semiconvexity of integrated density**, not a false claim of pointwise fine action change O(β/L). See source note for finite-time and stationary limit.

Thus for target u,u' differing only M independently retained coarse links, product-coordinate telescoping gives |log m(u,x)−log m(u',x)|≤Mδ uniformly x and other target values, under source geometry assumptions. At L large compared with β, δ small. Do not assume all M across unbounded volume bounded.

## W2 bounded local conditional physical channel

Fix true reflected cell C, target-coordinate block of M links, exterior v. Reverse source law H_u(dx)=m(u,x)1_C(x) dHx /∫_C m(u,z)dHz (where dH is source reference). For any two valid target block values u,u' with same exterior, support C unchanged and positive. Mixed log ratio over x has oscillation ≤2Mδ. From likelihood ratio bound / W2.5,
TV(H_u,H_u')≤tanh(Mδ/2), hence Aff≥2/(1+exp(Mδ)).
In fact the directly normalized ratio lies between exp(−2Mδ),exp(2Mδ), giving an alternative overlap bound; the oscillation bound above is sharper. This also holds if m includes separable endpoint/vacuum factors, since factors of u or x cancel in mixed log ratio. Inserting affinity into exact W2.3–4 pair variance identity yields conditional residual≥[2/(1+exp(Mδ))]^2 Var on the true target block fiber. For M uniformly bounded, β/L uniformly bounded, the conditional local W2 coefficient is uniform, independent of global Ω moment and all other retained target coordinates. This can bypass the fine SU2 posterior staple Fisher gate **for this particular coarse raw path coordinate**. Actual matching injection/quotient must agree.

## Local true cell stay and bad→good return

For forward physical row conditioned on source x and all target coordinates outside a chosen M-link subset, the conditional density relative to target product Haar has log oscillation ≤Mδ. This remains true after restricting that fiber to any fixed measurable positive-Haar true C_v (because normalizing constants cancel). Hence for measurable G_v⊂C_v,
Pr(G_v | x, target exterior v, target∈C) ≥ exp(−Mδ) H(G_v)/H(C_v).
Thus if G is a bounded local target geometry with uniform relative Haar fraction ζ in each true C_v, actual reflected row escape for x∉G is ≥s(x) exp(−Mδ) ζ. This requires no unknown terminal Ω or repairable-exterior η. It does require a geometry whose correct local Haar fraction is uniformly positive, not an arbitrary globally defined posterior rare set or shrinking fine plaquette region.

Special case stronger: if C itself depends only a fixed M_C anchor coordinates, H_anchor(C)≥c0>0, then unconditional physical P(x,C)≥exp(−M_Cδ)c0 by integrating target exteriors. Similarly if G⊂C depends only M_G fixed local coarse coordinates with Haar fraction g0>0, P(x,G)≥exp(−M_Gδ)g0 uniformly x. These are direct actual local W1/escape inputs under the joint twist identification, not full-cell λ or arbitrary global good set. If C anchors plus G local constraints include a bounded combined count, Haar fraction can be exact product or loop-holonomy fraction where geometrically justified. Fine shrinking good sets may have Haar mass →0, so this is not proof of uniform return to the exceptional high-mode good region from stationary fine-defect tail.

## Fixed total coarse link count vs volume-uniform gap

If all retained target coordinates number N0 uniformly (fixed bounded physical volume at fixed resolution), telescoping gives full target row log oscillation ≤N0δ, so P(x,dy)≥exp(−N0δ)dH(y), stationary π marginal density ≤exp(N0δ) relative Haar. Therefore P(x,dy)≥exp(−2N0δ)π(dy), yielding reversible Dirichlet gap≥exp(−2N0δ). This depends on N0; cannot pass unbounded physical volume by this estimate. Nor does it establish complementary high modes, reverse transfer, recovery of renormalized local observables or continuum construction. Thin unrenormalized holonomies tending Haar may indicate UV/perimeter fluctuations discarded physically relevant data. Must not infer continuum mass gap from rapid coarse raw mixing alone.

A uniform per-link conditional density comparison is weaker than volume-uniform stationary variance tensorization or macroscopic channel contraction. Explicit counterexample mechanism: equal mixture of Bernoulli(1/2−ε)^⊗N and Bernoulli(1/2+ε)^⊗N, 0<ε<1/2 fixed, has every single-site conditional Bernoulli parameter within ε of 1/2 (posterior mixture), yet two well-separated magnetization regions. Single-site local dynamics can cross between those regions only through exponentially small stationary tail (binomial concentration), so no uniform single-site-sweep spectral gap from that local comparison alone. Actual spatial dependence or a stronger block mechanism is still needed.

## Current status

Coarse local W2, local anchor W1 and local fixed-Haar-fraction return obtain explicit positive bounds **conditional on exact two-slice raw-path joint identification and geometry**, applying cross-team twist to the existing reflected channel formulas. Full-cell high-mode gap over volume-many retained links still requires W3 and bounded-number macroscopic channel/another uniform assembly. Physical complement/recovery and continuum are separate. The alternate fine-lattice endpoint-vMF repair route (W2-ENDPOINT-RETURN-AND-AXES.md) remains conditional on actual posterior η; it does not follow for all bad rows from stationary mean energy. No new numerical or native Lean claim here.
