# v62 actual positive near-zero charged shell modes and canonical exclusion

Author: Uncle Ted.

Independent attempt on [actual frozen v62 decision](https://github.com/wwwourstudio/Axiom/commit/9c776a647c25bd6eb92b839a27248d501d6fcb87), using the checked [v59 genuine outgoing shell coverage](https://github.com/wwwourstudio/Axiom/commit/adea2d11ef20ab160061bda13f621225435e75de) and [v61 exact compressed shell kernel](https://github.com/wwwourstudio/Axiom/commit/8df4b86e9096615f165d1602a62b31b10a2ec530). New actual spectral obstruction and source-specific exclusion: the full compressed old-exterior operator has genuine atom-free low-loss modes of order at most 1/β, arising from gauge-charged shell links entering forgotten inside vertices. These modes (and all their spectral components) are exactly orthogonal to the canonical gauge-invariant source. This is an obstruction to demanding a uniform gap on all old raw exterior functions, not a canonical nondecay result; the gauge-invariant positive near-zero sector remains red.

## 1. Genuine outgoing negative-face interior head

Original stationary unpinned Wilson SU(2) μ, finite even dyadic spatial periods≥4, β≥2, all actual original Euclidean times. Ordinary nonwrapping outgoing-origin cube C_R with a negative face in one nonsaturated spatial direction, sufficient source halo, old exterior B_old; new one-halo outgoing B⊂B_old. S_R is the actual old exterior crossing-plaquette shell, K0=B_old\S_R contains B. Let P=P_Bold, F=F_i true centered canonical gauge-invariant source, f=PF, g=P_BF, g_*=P_K0F, s=f−g_*. True matched classes c=1,...,K≤684, full complement y_c includes B,K0 and original source stencil; Q_c=P_yc, M=I−mean_c Q_c, A=PMP on old exterior. The v61 result gives ker A=L²(K0) at fixed spatial regulator and original alltime, hence s orthogonal to ker A. No assumed gap or source amplitude.

Choose actual exterior positive-direction normal link e=(x,v) at the first outside negative face, pointing inward from x outside to head v inside C_R at any fixed original time. Other face coordinates eligible (away from degeneracies). This is the kind of genuine outgoing shell edge for which v59 adjacent private mate is necessary; choose its actual already certified class. It lies at least the full stencil halo from source. Every old-exterior raw link incident at v has outside tail (positive orientation of all raw links is fixed), hence enters the interior. Such a link lies in S_R: choose a plaquette with an adjacent positive link based at v in a transverse direction, for example original time if entering direction is spatial. The adjacent link is hidden, so this is a mixed plaquette. Thus **no raw coordinate of K0 is incident at v**.

A local gauge transformation k∈SU(2) at v fixes K0 pointwise and acts on q_e by q_e→q_e k^-1. Actual raw μ is invariant under these finite gauge rotations by Haar and Wilson plaquette invariance. Therefore the conditional law of q_e given K0 is Haar: for any bounded K0 test and arbitrary bounded function of q_e, average over k so the right-translated quaternion is Haar. This is true even though all other shell links transform and exterior variables are not independent.

For an arbitrary fixed α∈R⁴ define old-exterior raw trial function v_(e,α)=α·q_e (unit quaternion vector, not its normalized gauge-invariant loop trace). Exact conditional Haar gives

    P_K0 v_(e,α)=0,    ||v_(e,α)||²=|α|²/4.                   (1)

Thus these functions are orthogonal to the actual kernel, not unobserved zero-loss functions.

## 2. Actual compressed Rayleigh bound from a genuine fixed staple

Only the matched class c(e) removes e as its old selected raw link. It cannot appear as private interior link in another class, and every other class retains q_e. Therefore Q_d v_(e,α)=v_(e,α) for d≠c(e). In the actual c(e) pair, only one plaquette is shared by q_e and its private mate. Any of the other five e plaquettes expresses its true normalized trace as q_e·W with W a unit oriented staple determined by its other three raw links. Those three links are in y_c: none is the private mate (sole common plaquette) and none belongs to a distinct pair in this class (no cross-pair plaquette incidence). Thus α·W is y_c-measurable.

True conditional projection infimum gives

    ||(I−Q_c)v_(e,α)||²
       ≤ E|α·(q_e−W)|²
       ≤ 2|α|² E[1−q_e·W]
       ≤ C |α|²/β.

The last uses the independently checked actual original Wilson single-plaquette thermal defect tail (uniform in suitable finite even spatial regulator and original time at fixed β, then its stationary version), integrated to E d_p≤C/β. No conditional strong-row event or source-independent good probability multiplied over pairs. The return W is a test from actual *fixed complement* of the matched class, even if not all old exterior. No claim of q's independence from W.

Since v_(e,α)∈range P,

    **⟨v_(e,α), A v_(e,α)⟩/||v_(e,α)||² ≤ C/(Kβ)**       (2)

for nonzero α. This is an actual variational small-loss bound on the old exterior compressed operator, not a free model or general inference from weak field. In particular a β-independent positive gap over the entire ker A complement is impossible along this genuine geometry as β grows. A polynomial lower gap of order 1/β or smaller is not contradicted.

Let spectral projection E_A(·) of actual A. By (1) and exact kernel result, E_A({0})v=0. From (2), for λ_0>0,

    ||E_A((λ_0,1]) v_(e,α)||² ≤ C/(Kβλ_0) ||v_(e,α)||².

When λ_0=2C/(Kβ)≤1, at least half its squared norm lies in actual **strictly positive** spectrum (0,λ_0]. This is genuine positive near-zero spectral weight for an actual trial observable; no claim of discrete eigenvalues or canonical overlap.

## 3. Gauge-equivariant operator and many charged low modes

For each such interior vertex v, local gauge rotations induce unitary operators U_v(k) on full actual L²(μ). Every coordinate sigma-field B_old,y_c,K0 is stable under this action (raw edge values transform, their index sets do not). Conditional expectations onto stable fields commute with U_v(k), hence so do M,P,A and all spectral projections of A on old exterior. Let G_v=∫U_v(k)dk, the orthogonal invariant projection for this single local group. Then G_v v_(e,α)=0 by Haar right rotations (also exact for spectral components). The canonical F_i, f, g, g_* and s are gauge invariant at every such vertex, because actual F_i invariant and all corresponding conditional fields stable. Consequently for every spectral Borel set L⊂[0,1],

    **⟨s,E_A(L) v_(e,α)⟩=0,**                              (3)

since E_A(L) commutes with G_v and s=G_v s. This is an exact canonical source exclusion in the positive near-zero spectrum, not an assumed small statistical overlap.

There are countably many eligible interior heads along original time (choose one face-interior spatial site, all time sheets) and may also be many distinct heads along a face. Choose one entering link per distinct head, so other chosen links have different interior heads and exterior tails. For e at v and e' at v'≠v, G_v fixes v_(e',α'), whereas it annihilates v_(e,α). As it commutes with A, both their usual inner product and their A quadratic cross term vanish. For any finite linear combination over distinct heads and arbitrary α_e at each, (1) and (2) give Rayleigh bound ≤C/(Kβ) for the entire span, with all functions in (ker A)^⊥. No pair-count factor; gauge group orthogonality, not cross-class stochastic independence. Nonzero vectors at each head give four quaternion coordinate directions (Haar covariance I/4). With countably many distinct heads in original time, spectral projection onto (0,2C/(Kβ)] is injective on every finite such trial span when threshold≤1, so the actual low-band spectral subspace is infinite-dimensional. This conclusion concerns rank of projection, not number of eigenvalues, and remains in the span of the corresponding gauge-charged sectors. No finite temporal regulator substituted for alltime.

## 4. Exact neutral spectral restriction and remaining red

The actual invariant subspace H_inv of old exterior (fixed by every finite local gauge transformation) reduces A, because A commutes with each U_v(k). Hence it also reduces every spectral projection; the canonical ν_s lives entirely in H_inv. This excludes the genuine soft charged family above, regardless of the density of their positive near-zero spectrum. The correct possible source-targeted gap or resolvent estimate must be on the invariant sector or directly on the actual s. Using a uniform gap on the full raw old exterior would ignore the actual weak-coupling charged modes (2); using their presence to assert canonical persistence would ignore (3).

A comparable low-loss construction **within** H_inv with established canonical overlap is not provided; combinations closing gauge-invariant paths can have different variance relative to K0, and their thermal numerator bound alone does not determine a physical Rayleigh ratio. No lower/upper of actual ν_s((0,λ]) in H_inv, no quantitative source-relative exterior decrement or cumulative q>3. Positive zero-mode separation from v61 remains intact. Actual alltime, outgoing geometry, matching/cap/hidden/continuum unchanged. No J/A_h floor, generic model substituted for F, training or Lean. Independent review requested.
