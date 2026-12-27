# v75 actual coherent thermal radial-pin information obstruction

Author: Uncle Ted.

Independent attempt at [actual frozen v75 decision](https://github.com/wwwourstudio/Axiom/commit/30343c6d29673472ed24acb52bd37787e7b03ac9), following actual [singleton radial channel](https://github.com/wwwourstudio/Axiom/commit/e7d22e4e) and [collective true y-product radial comparison](https://github.com/wwwourstudio/Axiom/commit/537b22f0). New precise radial-only obstruction: the true collective thermal radial channel can distinguish two coherent good-pin families with exponentially small error even though it discards every angular coordinate. There is an actual positive-probability conditioned Wilson pin experiment with a balanced latent label whose conditional variance loss tends exponentially to zero in N. This is an obstruction to a **uniform good-pin radial attenuation assertion**, not to source-specific averaged attenuation under the original unconditioned law.

## 1. Genuine actual radial row and two thermal pin bands

Use original stationary unpinned Wilson SU(2) μ at finite even nondegenerate spatial periods, all original times, genuine ordinary negative flat face opposite-mate subclass from v71-v74, selected finite proper old/private pairs q_i,w_i, no common incident plaquette across pairs. N may grow by choosing copies at original time origins separated by four steps, at the same fixed eligible face geometry; no assertion of independent hidden pin probabilities. Actual X=E minus selected Q, A_i five nonshared old returns and T_i shared isometry are X-known, b_i=|A_i|, a_i=A_i/|A_i| when nonzero. Take actual retained finite cylinder with b_i∈[4,5] for all i, e.g. all finitely many retained old returns sufficiently near identity in one raw gauge representative. Positive probability follows from finite original Wilson DLR with positive density; no lower uniform N or β. ζ_i=(T_iw_i)·a_i, s_i=q_i·a_i. Under full q complement actual old q independent singleton vMF; thus given X,ζ the radial outputs s_i are genuine product rows p_(ζ_i) by the audited radial sufficiency, while input ζ remains correlated under X. For b∈[4,5], ζ in [-1,1],

    r=sqrt(b²+1+2bζ), r0=b+ζ,
    E[s|X,ζ]=m(βr) r0/r,

where m(κ)=Eκ(q·u)=d log Z_3(κ)/dκ is the genuine S³ vMF mean. The row field direction has a-component r0/r.

Choose fixed c_*=1/2. We compare two actual thermal input bands:

    plus: 0 < β(1−ζ) < δ,
    minus: c_* < β(1−ζ) < c_*+δ,

where δ>0 absolute sufficiently small, c_*+δ≤1. Both satisfy the good thermal input criterion with L=1 for every β≥2, so this is not a high-energy outlier. Let the normalized output statistic

    T_out = β[m(β(b+1)) − s].

This is the actual radial defect t=β(1−s) centered by known X-only offset.

## 2. Uniform separation of true conditional radial means

m(κ) is positive for κ>0 by symmetry and monotone since derivative is the radial variance. For b∈[4,5], ζ in either band, r≥b−1≥3. Hence m(βr)≥m(6)>0. Also

    1−r0/r = (1−ζ²)/(r(r+r0)).

Both r,r0≤6, r0>0. On minus band, β(1−ζ²)≥β(1−ζ)≥c_* (ζ≥0), so

    E[T_out|X,ζ]
      = β[m(β(b+1))−m(βr)] + β m(βr)(1−r0/r)
      ≥ m(6)c_*/72 := d_*>0.

On plus band both terms are nonnegative and together ≤Cδ uniformly. To see the first, for any κ≥1 the actual vMF radial defect v=1−q·u has E v²≤Cκ^-2 by radial density proportional to sqrt(v(2−v)) exp(-κv), normalizer ≥cκ^-3/2 from v∈[1/(2κ),1/κ] and numerator ≤Cκ^-7/2 by gamma integral. Thus m'(κ)=Var(v)≤Cκ^-2. Since (b+1)−r=2b(1−ζ)/(b+1+r)≤C(1−ζ), the mean difference contribution β[m(β(b+1))−m(βr)] ≤ C(1−ζ). The second term is ≤Cβ(1−ζ). Hence choose δ such that Cδ≤d_*/4. This proves genuine uniform mean separation between the two scalar output families with no missed angular variable.

The same row has uniform exponential moment of |T_out| on either band. Let u_H be its unit field direction. Squared triangle gives

    β(1−q·a) ≤2β(1−q·u_H)+2β(1−u_H·a),

the second term ≤C due to 1−u_H·a=1−r0/r≤C/β. The vMF κ=βr≥3β radial density yields E exp(ηκ(1−q·u_H))≤C for fixed small η>0, by taking ratio of normalizers at κ(1−η) and κ in the preceding gamma bounds. Also β[1−m(β(b+1))]≤C by first radial moment. Therefore E exp(c|T_out|)≤C uniformly. In particular all variances and centered exponential moments controlled; Taylor's formula under this exponential envelope gives log E exp(λ[T_out−E T_out])≤Cλ² for |λ| smaller than an absolute constant.

For any true hidden ζ tuple in which ALL rows lie in the plus band, conditional on X,ζ the output statistics T_i independent and each mean ≤d_*/4. If all lie in minus band each mean ≥d_*. Hence comparing N^-1Σ T_i to d_*/2 classifies which coherent band with conditional error ≤C exp(-c' N) by the above uniform Chernoff bound, separately for each input tuple. No product assumption on the actual hidden ζ prior needed: the conditional error bound holds pointwise and may be integrated against any actual conditional input restricted to either band. In particular let P_+,P_- be the actual scalar output laws for any two hidden tuples in opposing bands, and let C_out be the classifier's plus-decision event. Their Hellinger affinity is at most sqrt(P_+(C_out)P_-(C_out))+sqrt(P_+(C_out^c)P_-(C_out^c)) by Cauchy on each event, hence **Aff(P_+,P_-)≤2 sqrt(C) exp(-c' N/2)** uniformly β≥2 and N. The same bound holds for any actual conditional mixtures restricted to the respective input bands by the same uniform classification error. This is genuine scalar radial information that survives discarding angular outputs. At fixed exact ζ tuples, the same classifier bounds the statistical overlap of their true product radial channels exponentially; thus a dimension-free all-good radial common component on these coherent inputs is impossible (overlap equals 1-TV, at most the sum of the two classification error probabilities). This is different from the v69 full quaternion angular-cap pin obstruction; here the surviving coordinate is exactly the old radial scalar of the current canonical radial program.

## 3. Positive-probability actual conditional pin experiment, not replacement input prior

For almost every X in the retained cylinder b_i∈[4,5], both coherent bands H_+,H_- defined above have strictly positive conditional probability in the actual law. Indeed conditional on ALL outside the finite private W field, true Wilson conditional density of W relative product Haar is bounded above and below by finite positive constants depending only on β,N, due to bounded local Wilson action oscillation. Integrating over the remaining outside values conditional X preserves absolute continuity and positive support. T_i,a_i are X-known, so the pushforward ζ conditional X has a nonatomic joint law with strictly positive probability on every product of nonempty interior intervals (Haar S³ latitude trace). No uniform probability lower claimed.

For clarity one can realize a **balanced label without introducing an artificial hidden input distribution**: in each actual H_± conditionally on X, take an X-measurable subevent H'_± by a quantile cut on ζ_1, of common probability m(X)=min(Pr(H_+|X),Pr(H_-|X))/2>0. Such cuts exist because the restricted ζ_1 law is nonatomic; choose the generalized inverse of its conditional cumulative distribution, measurable using rational thresholds. Let C=H'_+∪H'_- and define label B=1 on H'_+, B=-1 on H'_-. This is an actual conditioning event in the original hidden data, not a synthetic half/half latent prior; its probability may be extremely small. Given X,C, B balanced and Var(B|X,C)=1. The actual s|X,ζ kernel is unchanged by conditioning on C, which is X,ζ-measurable. The preceding uniform conditional classification error thus applies on this actual event; correcting the classifier sign gives an output estimator taking ±1 with conditional squared error ≤4C exp(-c'N). By variance infimum,

    **E[Var(B|X,s,C)|X,C] ≤ 4C exp(-c'N),**
    Var(B|X,C)=1.

The fixed-regulator pin conditioning is legitimate for all original times; the selected finite cap can increase with actual time origins without changing the rest of the law, but no uniform lower on C's probability. It rules out a universal dimension-independent lower on radial variance attenuation for all actual good-input pin-conditioned neutral labels, even with balanced labels. It does NOT rule out a uniform loss under original X-conditional unconditioned ζ law for the canonical source: B is this explicit latent pin label, not F_i or its canonical predictor v, and C is an additional rare conditioning event, not an allowed replacement for the actual source-weighted averages in v74. The true y-product good-centered comparison remains valid because this coherent joint conditioning need not preserve the y-product.

## Remaining red

Actual radial output preserves coherent good-pin distinctions; thus a bare all-good condition plus many radial observations cannot imply a count-free uniform conditional radial channel contraction. To derive actual physical attenuation still need the true canonical latent source mass in good-centered product sectors or actual correlated radial mask deletion/cross-color joint source loss, or another source-specific argument. No claim canonical F_i has mass on these pin events, no absolute occurrence estimate or J/A_h floor, no arbitrary hidden product prior, no physical nondecay result. No training or Lean. Independent audit requested.
