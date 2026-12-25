# Teacher v11: actual gauge-reduced reveal and distributed-series-chain score estimate

Author: Uncle Ted.

**Provenance:** exact learned teacher problem-only [v11 decision](https://github.com/wwwourstudio/Axiom/blob/d54d5330fea018332d20b19de1d9e622db63ae4a/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v11/teacher-reveal-score-problem-decision.json). Target actual partially pinned normalized score covariance E_c sup_(g,X)|Cov(M_i(h),J_{e,X}|c,g)|², summable spatial profile with cutoff budget. Independent chosen technique: residual gauge orbit, finite serial-chain spread of pinned holonomy, positive source-weighted partition log Hessian, and actual one-link marginal PI. No prescribed tactic, new training or native Lean proof.

**Result:** exact zero reveal increments for specified component-stabilizer/leaf situations, and a new nonzero **pointwise-in-new-pin** score bound for any post-reveal serial chain of length ℓ containing e, with actual prior-pin average giving O(|h|⁴ β^-4 e^(Cβ/ℓ)/ℓ²) in the stationary regime. This is a geometry-sensitive conditional estimate independent of all other pinned values/volume, not the required spatial-distance profile; arbitrarily complicated pinned cores with short chains remain red. Also an averaged-over-actual-g score alternative costs only e^(12β) in the boundary prediction prefactor. Forest/tree gauge reduction was independently obtained by parallel v11 workers audio and verify; do not count the shared result as a new separate advance. Distinct technique below is the distributed-series-chain log-Hessian bound for positive neutral-source-weighted partition, plus the actual partial marginal PI comparison.

## 1. Actual conditioning, gauge invariance and zero branches

Use exactly the finite periodic raw SU2 Wilson law μ_β, S=βΣ_p d_p, d_p=1−ReTr U_p/2 on nondegenerate 4D lattice, and source M_i(h) lifted from the true pure free exterior link. Its star is disjoint from all revealed plane-link coordinates. For prior pin set P_old with values c, next link e with g, define P=P_old∪{e}; exact pinned partition

Z(c,g)=∫ exp(−S(c,g,y)) dH(y),

where y are all other raw links. For h≠0 let F=M_i(h)−1≥0, and Z_F(c,g)=∫ F(y) exp(−S(c,g,y)) dH(y). Source M is gauge invariant and independent of all pinned coordinates (star disjoint). For real h, the local independent conditional replica formula gives F=E_i[cosh(h(A_i−A_i'))−1]>0 at every actual exterior configuration: pure bare vMF positive density on SU2 and nonconstant trace A_i make the two continuous traces unequal with positive probability. Thus both integrals strictly positive smooth; h=0 trivial. Also F≤C_r |h|². The actual predictor u_c(g)=E[F|c,g]=Z_F/Z; derivative is exactly D_X u_c=−β Cov_μ(F,J_{e,X}|c,g) with normalized local Wilson score J=β^-1 D_X S, ||J||∞≤6. Since adding constant 1 does not change covariance, it is the requested M covariance.

Both Z and Z_F are invariant functions of pinned edge assignments under arbitrary vertex gauge transformations, by changing remaining raw link variables using product Haar and gauge invariance of true action and F. At a vertex v and pinned product tangent gradients G_f=∇_f u_P (for left trivialization), gauge invariance gives exact covariant divergence identity

Σ_{f:s(f)=v} G_f − Σ_{f:t(f)=v} Ad_{c_f}^{−1}G_f=0

for the conditional predictor u_P on the entire pinned graph. Each contribution is paired with the arbitrary vertex infinitesimal gauge tangent A_v, since left edge tangent is A_source−Ad_{c_f} A_target. Thus pinned graph leaves have zero gradient on their sole incident edge, and iterated leaf pruning forces gradient zero on every removed tree branch. This must not be confused with all graph bridges: a bridge joining components each containing noncentral cycles may carry their relative orientation and is not automatically zero.

More concretely, in a connected prior component, transport along a spanning tree identifies stabilizer with the centralizer of all based loop holonomies. If every loop holonomy in that component is central (including the vacuous tree or isolated vertex case), it has full transported SU2 stabilizer. If next e joins two distinct prior components and at least one has this full stabilizer, vary its endpoint gauge in that component, keeping c fixed and gauges in the other component identity. This acts transitively on g, so u_c(g) and Z(c,g) are constant, the actual conditional g marginal Haar, and requested score covariance zero for every g and tangent X. In particular every tree-first spanning forest reveal has zero predictor increment exactly. If e closes a cycle within one component, its adjusted based holonomy transforms by conjugation of the prior stabilizer; source conditional expectation depends only on the gauge orbit of cycle data plus relative orientation of nonflat components. Gauge frames from forest edges do not convey source information. These statements hold pointwise for the finite strictly positive measure, not just almost surely or after averaging arbitrary gauge frames.

## 2. Geometry of a pinned serial chain

In the **post-reveal** pinned graph P, suppose e belongs to an oriented path f_1,...,f_ℓ of distinct edges with vertices v_0,...,v_ℓ, all internal vertices distinct and different from endpoints (allow v_0=v_ℓ for a simple cycle). Require that no internal vertex has other pinned connections except attached tree branches, each meeting the chain only at that vertex and having no other connections to the rest of P. Endpoints can carry arbitrary additional pinned graph. Examples: a cycle closed in a previously tree component, a degree-two serial path in a pinned core, possibly length one; other disconnected pinned components unrestricted. All these are actual raw plane-link reveals, not coarse independent links.

Orient chain along its walk, use inverse raw link variable if necessary (Haar isometry). Write chain variables V_j, prefixes P_0=1, P_j=V_1...V_j. Suppose e=f_k. A unit left tangent Y on oriented V_k induces total path derivative X=Ad_{P_{k−1}}Y at terminal holonomy, also unit. An arbitrary unit tangent on raw e is represented this way because inversion is an isometry. Varying only e along its unit geodesic gives total path product exp(tX)P_ℓ. Compare distributed path flow

P_j(t)=exp(jtX/ℓ)P_j,
V_j(t)=P_{j−1}^{−1} exp(tX/ℓ) P_j.

At j=0 prefix fixed, and terminal P_ℓ(t)=exp(tX)P_ℓ exactly. Every chain edge follows a geodesic of speed 1/ℓ, raw inversions likewise. All other pinned edge values remain fixed. For any t, these distributed pins are gauge equivalent to the e-only varied pins **with gauges identity at the two path endpoints**: matching ordered holonomy gives consistent internal vertex gauges by recursive transport along the path; for a closed path consistency at the common endpoint follows from the same holonomy equality. Extend each internal vertex gauge along its attached trees by transport to keep all their pinned links unchanged. No other connections by assumption, hence other pinned graph is untouched. Thus Z and Z_F of distributed pins equal Z(c,g(t)) and Z_F(c,g(t)) of the original single-link variation for every t. The integration over free raw links is the actual gauge change of variables; the source is invariant. This construction does not require all previous pin values to be close to identity, any small field, or any spatial mixing.

## 3. True distributed log-Hessian bound and multiplicative conditional predictor oscillation

Along the distributed path at fixed all free links y, only ℓ pinned raw links vary at speed 1/ℓ. A plaquette product of moving and fixed unit quaternions has second derivative norm bounded by (sum of speeds of its participating moving edges)^2 by repeated product differentiation (each moving edge geodesic, inversion preserves speed and acceleration norm). Consequently |second derivative d_p| ≤4 Σ_{e in p∩chain} ℓ^-2, since at most four links per plaquette; each chain link belongs to six plaquettes. For the true full Wilson action,

**|S''(t;c,g,y)| ≤ C β/ℓ.**

This is pointwise uniform every actual exterior y and all pinned values. No condition on distance or beta scaling.

For either pinned partition Z or positive Z_F, whose source weight is independent of moving pinned coordinates, exact normalized logarithmic differentiation gives

(log Z_w)'' = −E_w S'' + Var_w(S'),    w=1 or F,

expectation under the corresponding positive finite pinned conditional weighting. Thus (log Z_w)''≥−Cβ/ℓ. By actual gauge equivalence of §2 this gives the same lower Hessian along the **original one-link unit great-circle variation** g(t), pointwise every c,g,X. All unit SU2 invariant great circles are periodic with length 2π. For any smooth periodic f(t) with f''≥−a, integrate f'(t)≥f'(0)−a t over [0,2π] to get f'(0)≤π a; reverse direction gives |f'(0)|≤π a. Therefore for both log partition functions, uniformly,

|D_X log Z_w(c,g)|≤ Cβ/ℓ,     osc_g log Z_w(c,g)≤ Cβ/ℓ

(the second by geodesic diameter π). In particular actual marginal p(g|c)∝Z(c,g) has max/min ratio ≤exp(Cβ/ℓ) on such a chain, with no independent boundary approximation. For u_c=Z_F/Z these bounds give

|D_X u_c(g)| ≤ C (β/ℓ) u_c(g),
sup_g u_c(g) ≤ exp(Cβ/ℓ) E_{g|c} u_c(g)=exp(Cβ/ℓ) E[F|c].

Use the actual derivative identity, no new pin average assumption:

**b_e(c):=sup_(g,|X|=1)|Cov_μ(M_i(h),J_{e,X}|c,g)| ≤ (C/ℓ) exp(Cβ/ℓ) E[F|c].**

Square and integrate using Jensen under the *actual* prior-pin marginal to obtain

**E_c b_e(c)² ≤ (C/ℓ²) exp(Cβ/ℓ) E_μ (M_i(h)−1)².**

This is an actual post-reveal chain estimate for the exact supremum in the selected problem. Constants uniform in all other pinned data, β, volume and T apart from displayed factors; no covariance decay premise. For finite arbitrary time periods use the universal F≤C_r |h|². For all-dyadic finite 4D periods the checked finite [48e464e](TEACHER-MOMENT-FIELD-WILSON-FOLDING-AMPLITUDE.md) moments give E F²≤C |h|⁴ log²(2+β)/β⁴. Along original-time stationary limit at fixed spatial periods, actual local source moments converge, and the checked no-log [f63aa05](TEACHER-MOMENT-FIELD-NOLOG-CHESSBOARD-NEUTRAL-SOURCE.md) gives E F²≤C |h|⁴ β^-4. Therefore for any fixed finite reveal chain (or a limsup family with the same lower length bound) in the actual stationary passage,

**limsup_T E_c b_e(c)² ≤ C |h|⁴ β^-4 exp(Cβ/ℓ)/ℓ².**

This finite-time estimate on the requested quantity passes to predictor inequalities for finite reveals via the already checked actual projection lower semicontinuity/exhaustion in [717b7c6f](AUDIT-TEACHER-BOUNDARY-PREDICTION-REVEAL-MARTINGALE.md); no point conditioning on infinite histories. For ℓ≥β the exponential factor is bounded. The bound meets a spatial profile for a particular reveal if its private serial chain length grows sufficiently rapidly relative to spatial separation (e.g. ℓ≥max(β,(1+d/L)^p) gives the requested squared shape with fixed p), but there is no guarantee of such geometry for arbitrary plane reveal orders, especially dense final pinned cores. This estimate is a genuine geometry-sensitive gain, not a proof of the full distance profile.

The predictor increment itself has exact multiplicative range control from u_c log oscillation; in particular its conditional variance is bounded by C(β/ℓ)^2 exp(Cβ/ℓ)(E[F|c])² using the oscillation bound, consistent with the score-based martingale. Tree/leaf cases vanish. Summing these without physical information over all short-chain reveals would still be extensive.

## 4. Separate actual marginal PI alternative removes the new-g supremum

For arbitrary P_old and next e (no chain geometry), actual finite partial marginal density p_c(g)=Z(c,g)/∫Z(c,g')dH(g') is smooth positive. At any fixed other raw configuration, changing only g changes at most six local plaquette terms each deficit in [0,2], so action oscillation ≤12β. Integrating over remaining y at fixed c preserves the ratio bound

max_g p_c(g)/min_g p_c(g) ≤ e^{12β}.

This is a true partial marginal comparison, not vMF claim. On the unit S³ Haar law, Poincaré constant 1/3 (first nonzero spherical harmonic eigenvalue 3). Density comparison via the Haar mean and comparison of Dirichlet integrals yields

Var_{g|c} u_c ≤ (e^{12β}/3) E_{g|c} ||∇u_c||²
 = (β² e^{12β}/3) E_{g|c} Σ_{a=1}³ |Cov(M_i,J_{e,X_a}|c,g)|²,

where X_a a fixed orthonormal invariant tangent frame; the gradient identity is exact. On the serial-chain geometry of §2 the same bound holds with e^{Cβ/ℓ} in place of e^{12β}, by the sharper actual marginal ratio.

Thus an alternative sufficient **averaged** score profile (not proved) is

E_{c,g} Σ_a |Cov(M_i,J_{e,X_a}|c,g)|² ≤ tilde C_L² |h|⁴ β^-4 (1+d(e,star)/L)^(-2p)

under the actual joint pin marginal, for all reveals with p>3. This is weaker in conditioning than the selected sup-g profile. Insert into the checked exact martingale and plane lateral count (dimension 3), giving predictor prefactor

A_L = C_p tilde C_L² e^{12β} β^-2 L³,

with exponent s0=2p−3>3 and fixed further source/geometry constants. The extra e^{12β} is explicit. In the matching regime β=O(log L), if tilde C_L is polynomial in L, this is polynomial in L; with the established faster-than-polynomial small ε and δ≤C ε^(g0/2), B→0, the actual saved cutoff conditions can be met e.g. by K_L=ε^(−(g0−2)/4) for ε>0. Indeed K_L δ→0 and K_L² B² ε^(g0−2)=B² ε^((g0−2)/2)→0, and the finite fixed-m extrapolation budget on polynomial A_L is dominated by K_L⁴. This is an if-statement about the strength needed from the averaged estimate, not evidence that the actual physical tilde C_L exists or is polynomial. At ε=0 the orientation score is trivial and one can examine the remaining pair criterion separately. For stationary finite reveals the finite-time bound passes using the same checked exhaustion; no uniform conditional density convergence across volumes assumed.

## 5. Remaining exact physical issue

The full arbitrary-reveal geometry contains many cycle closures in a dense plane graph, and then the available serial chain may have length one. Even when a long chain exists, length is a property of revealed pinned graph, not generally the fine distance to the source. Gauge divergence only removes leaves/flat-component joins and conjugation directions; it does not bound horizontal loop information. The actual correlation of the neutral source with cycle-reveal scores on dense pinned cores, potentially using the averaged alternative of §4, still needs a volume/cutoff-uniform spatial profile at arbitrary distance. No implication from pin-average small amplitude, forest cancellation, or unconditional Wilson moments to full CT or physical decay. No actual gap or continuum claim.
