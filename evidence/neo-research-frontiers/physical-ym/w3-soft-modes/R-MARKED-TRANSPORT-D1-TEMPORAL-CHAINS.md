# R-MARKED-TRANSPORT-D1: actual physical-time localization of an independent spatial-trajectory elimination

Author: Uncle Ted.

**Provenance:** user-authorized doubled instance of saved checkpoint 835165a7088de4a6236f6bb8d33e7ccd11458e2a3d8f59a9ea30bdeeb4f89d81, compatible rank 2 action 115 D7 physical-time weighted tail conversion, score 7.339782585012643 (action 113 excluded). Exact directive “Attack physical-time geometry after true support propagation; distinguish unresolved weight estimate.” Worker-authored mathematics, not a model-generated proof or native Lean certificate.

**Status:** proves actual one-elimination temporal localization/conditional covariance and induced time-tail in the pure Wilson law, including a common conditional physical rate under a specified bare-coupling scaling. Does not prove unconditional Wilson covariance, all-scale marked weights, true physical gap or continuum existence.

## 1. Actual conditional trajectory law

Use finite nondegenerate periodic spatial SU2 Wilson lattice, positive stationary ground-state path law in temporal gauge, fine step a. The one-slab kernel has spatial factors and kinetic exp[β Σ_e q_{e,n}·q_{e,n+1}], where q unit quaternions and β multiplies normalized real plaquette trace. The exact temporal-gauge reduction and stationary transfer follow from [source Appendix P.9–P.15](https://arxiv.org/html/2612.30552v1). On finite time intervals the stationary path density has endpoint Ω factors; conditional bridge laws fixing endpoints eliminate these factors.

Choose any spatial set S of fine links with no two contained in one spatial plaquette, repeated at every time. Condition on the trajectories of all other spatial links, denoted exterior E, and on the selected-link states at both ends of a finite time interval. Every spatial plaquette contains at most one selected link, so its contribution to the exponent is linear in that quaternion with an exterior-dependent staple. Temporal kinetic factors connect only consecutive times of the same spatial link in temporal gauge. Thus conditional selected trajectories factor over e∈S, with each exact one-dimensional path law

    weight ∝ exp[β Σ_t q_t·q_{t+1} + β Σ_t H_t·q_t] product Haar,

where H_t are arbitrary actual exterior staple fields; endpoints fixed. No small β, convexity, good-background restriction, or independence of the exterior is used. Gauge-equivariant physical observables can be read in this temporal gauge: invariant local source supports use the same time interval, temporal connectors become identity, and residual simultaneous gauge transformations preserve the conditional identities. This does not apply automatically to eliminating an S whose members interact on spatial plaquettes, or to a later retained action with generated interactions.

## 2. Uniform conditional chain contraction for any fields and endpoint

For each selected trajectory, condition on the right endpoint. Forward Markov bridge transitions have

    K_t(q,dz)= exp(β q·z) b_t(z) dHaar(z) / Z_t(q),

where b_t(z)>0 is the right message times the appropriate local field (terminal deterministic endpoint can be treated as the fixed final step). The function b_t is independent of q. Given q,q′, the log unnormalized ratio as a function of z is β(q−q′)·z; its oscillation is ≤2β||q−q′||≤4β. This remains true for the normalized log ratio.

For probability densities with log ratio oscillation D, TV≤tanh(D/4). One elementary proof: if likelihood ratio lies between p≤1≤q with mean one, the convex secant bound for |r−1| gives TV≤(q−1)(1−p)/(q−p); maximizing under q/p≤exp D gives tanh(D/4). Hence

    TV(K_t(q,.),K_t(q′,.)) ≤ θ=tanh β <1.

This is uniform in right endpoint, arbitrary actual exterior fields, time, volume and selected path. The backward conditional bridge with fixed left endpoint satisfies exactly the same bound by symmetry of kinetic term. Couple maximally after each step; paths that coalesce remain coupled since their subsequent transition laws agree. Changing the left endpoint while fixing right gives mismatch probability at r steps at most θ^r; analogous for changing right. This extends to bounded measurable marks by coupling or equivalently by repeated Markov variation contraction.

## 3. Exact temporal localization of transported marks

Let f be any bounded mark supported in time interval [s,t], depending on k selected trajectories (possibly also retained/exterior variables in its support). Surround [s,t] by a collar of r intervening time steps on each side. Compare full exterior values agreeing inside that collar. Conditional on selected endpoints immediately outside collar, the actual conditional law of interior selected paths depends only on the exterior inside collar, by §1. For fixed right endpoints, change left endpoints: union bound over the k marked paths gives that the expected f differs by at most 2k||f||∞ θ^r. After first marked time coupled paths remain equal until end of mark support. Change right endpoints fixing left, applying reverse-time coupling: same bound. Therefore for all endpoint pairs with same collar exterior the range of possible conditional f means has diameter at most

    4 k ||f||∞ θ^r.

This extends to the true stationary full-exterior conditional mean with no infinite-volume conditional message assumed: condition additionally on those finite selected endpoints; its conditional bridge expectation is precisely the local finite law above. The full-exterior mean and the collar-only mean are both averages of those possible endpoint-conditioned means. Their difference is therefore bounded by the same range diameter. Let

    f_∞ = E[f | all retained exterior trajectories],
    f_R = E[f | retained exterior within time collar R],
    r=floor(R/a) with a fixed possible one-step boundary convention absorbed.

Then

    ||f_∞−f_R||∞ ≤ 4k||f||∞ θ^r.

All these are conditional expectations in actual stationary law. If f invariant, and exterior collar sigma field stable under residual gauge transformations, f_R and f_∞ can be chosen invariant. This is true temporal support localization modulo an explicit exponentially decaying tail, even if exterior spatial support includes an entire layer. It is not spatial locality of retained law.

## 4. Actual conditional separated marks and marked-log coefficients

Fix full retained exterior. Let f,g be bounded marks with time gap d (d integer fine steps between latest f and earliest g), depending on k_g selected trajectories for g. Condition also on selected histories up to the end of f support. The range of the conditional expectation of g as those histories vary is bounded by 2k_g||g||∞ θ^d: use a finite right endpoint after g, compare left states with fixed right, and then allow right-endpoint variation with error ≤2k_g||g||∞ θ^r′ as its distance r′ from g goes to infinity. The estimates are uniform, so arbitrary posterior right endpoints do not affect the limiting comparison. This is a conditional DLR consequence of the true finite-interval bridge; no uniqueness of the entire Wilson law is assumed. The same bound in expectation applies even if f or g also depends on exterior, since it is held fixed.

Subtracting conditional means gives, for real or complex bounded marks (absolute-value norm),

    |Cov(f,g | retained exterior)| ≤ 2 k_g ||f||∞ ||g||∞ θ^d.

One can use the time-reversed version with k_f when helpful. This covariance is the bilinear mixed source covariance (not conjugating the second mark); for complex observables take the corresponding absolute estimate.

For the actual conditional source factor define

    Z_fg(u,v)=E[exp(u f+v g)|exterior],
    Z_f(u)=E exp(u f), Z_g(v)=E exp(v g)
    L(u,v)=log Z_fg−log Z_f−log Z_g.

Expectations in these definitions are conditional on the same exterior. On a fixed small complex source ball |u| ||f||∞, |v| ||g||∞≤η (e.g. η<1/10), each factor is within e^(2η)−1<1/2 of 1; use the analytic log branch through zero. The difference Z_fg−Z_f Z_g is conditional covariance of exp marks. Subtract 1 from each mark before applying the covariance bound, so

    |Z_fg−Z_f Z_g|
      ≤ 2 k_g e^(2η) |u| ||f||∞ |v| ||g||∞ θ^d.

Also the trivial covariance bound with no k factor ensures ratio |(Z_fg−Z_f Z_g)/(Z_f Z_g)|<1/2 by choosing η sufficiently small (absolute universal choice, independent k). This implies

    |L(u,v)|≤C_η k_g θ^d |u| ||f||∞ |v| ||g||∞.

The mixed derivative at zero is actual conditional covariance; Cauchy gives explicit decay of the other fixed-order mixed coefficients as well. This is a genuine **marked** localization result for one elimination in the true conditional source law, not just an unmarked integral identity. When temporal local score derivatives of the eliminated action are used as f,g in disjoint time slices, mixed effective log-density derivatives equal their conditional covariance (the original direct mixed derivative is zero at disjoint times). Their norms are O(β) per local score, yielding an actual conditional induced interaction time-tail O(β² k θ^d) on this elimination. Spatially disjoint neighboring trajectory sets have exact zero mixed term by conditional independence.

## 5. Conversion to common physical-time weighted tail

Set λ(a)=−log(tanh β(a))/a for β>0; at β=0 chains have exact one-step independence. Since tanh β=(1−e^−2β)/(1+e^−2β), we have −log tanh β=2 artanh(e^−2β)≥2e^−2β. Thus

    λ(a) ≥ 2 e^−2β(a)/a.

With fixed reference length a_ref and explicit bare scaling hypothesis β(a)≤b log(a_ref/a)+C, b≤1/2, for a≤a_ref this gives λ(a)≥2e^−2C/a_ref, a common positive **physical** conditional exponent uniform in all permitted volumes. If b<1/2, the lower bound grows as (a/a_ref)^(2b−1). In conventional SU2 normalized-trace Wilson normalization β=4/g₀², perturbative one-loop b0=11/(24π²) and g₀⁻²≈2b0 log(1/a) yield leading b=8b0=11/(3π²)<1/2 (see [standard lattice scaling conventions](https://var.scholarpedia.org/article/Lattice_gauge_theories) and [primary ratio-method lattice β-function](https://cds.cern.ch/record/158446/files/PhysRevLett.54.1765.pdf)). If the actual tuned trajectory is proved to obey this leading coefficient with lower-order remainder, then the inequality with some b∈(11/(3π²),1/2) follows for sufficiently fine a. This is a separate calibration input, not established by the local contraction.

For an actual physical matching collar increment τ≥τ_min>0, take n_j=ceil(j τ/a) and transported approximants f_j based on the collar n_j a. The preceding tail bounds give

    ||f_∞−f_j||∞ ≤C k||f||∞ exp(−λ(a) jτ)

up to a uniform boundary convention absorbed into C. Define shell contributions Δ_j=f_{j+1}−f_j. If λ(a)≥λ_* >m>0, then

    Σ_{j≥0} exp(m jτ)||Δ_j||∞
       ≤2C k||f||∞ / [1−exp(−(λ_*−m)τ_min)].

This weighted sum is uniformly bounded in cutoff and volume for a fixed mark complexity k. It directly handles true propagated physical-time support after this elimination, rather than treating a growing fine interaction range as one time unit. For fine-time sums use a weighted a factor, obtaining a comparable uniform bound; unweighted fine-slice sum may grow as 1/a. For the source coefficients in §4, a fixed physical separation gives the same exponent and local mark prefactors.

A complementary exact temporal geometry observation: retaining **complete spatial slices** at physical matching time barriers disconnects eliminated time slabs by the actual Markov transfer. Thick marks on disjoint eliminated slabs conditionally factor exactly given their boundary slices, and each transported mark is supported on its enclosing retained slab boundaries. This avoids a giant temporal eliminated component, but retains full spatial layers and gives no gap estimate for their retained chain P^B. It is a permissible support strategy, not dimensional reduction or independent proof of decay.

## 6. Exact first remaining red for uniform actual physical decay

The new result provides true conditional temporal localization and a common physical exponent for **one exact independent-trajectory elimination**, in the stated bare scaling. The full covariance decomposes

    Cov(f,g)=E Cov(f,g|retained exterior)
             +Cov(E[f|retained exterior],E[g|retained exterior]).

The first term is controlled above. The second is covariance of transported quasilocal marks under the true **retained marginal**. Integrating the selected chains generates interactions between neighboring retained spatial links at many temporal indices. Their long temporal tails now have a local conditional estimate, but short-distance amplitudes may be O(β²), as in the inherited large-field cancellation obstruction. The next selected spatial trajectories no longer have the simple independent 1D conditional law unless new controlled interaction bounds or independence are proved. Thus no iteration to all retained directions is authorized by this result.

The exact missing physical input is a uniform connected marked weight/conditional mixing estimate for the actual retained marginal (or a rigorous all-scale elimination scheme preserving appropriate time-local conditional contraction with accumulated weights). It must cover enlarged thick/winding marks and true physical time. It is not enough to know support geometry, single-chain conditional mixing, or unmarked RG density preservation. No unconditional cutoff/volume-uniform rate or continuum mass gap is claimed.
