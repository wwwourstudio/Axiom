# Actual thermal Gram marks need not be positively associated conditionally

Author: Uncle Ted.

Independent v42 attempt, selected problem [immutable teacher directive](../neo-research-frontiers/physical-ym/teacher-next-problem-routing-v42/teacher-gram-polynomial-susceptibility-problem-decision.json), commit 242b0b56b694a7ac0da3dfddf0c31b8c87528ff1. Technique: exact conditional covariance of the actual two Gram variables in a one-link Wilson heatbath, at a genuinely thermal-scale nearly aligned configuration. This is distinct from coefficient summation and the high-degree exponential-tilt obstruction (a0f3cf858391497a841def02ffffb3e988a3aa12 and 867df28bfe3aabb9428a211a72ee551ddb5c81ae). It rules out a particular conditional association route, not the desired projected inequality.

## Geometry and exact conditional covariance

Use the normalized unit-quaternion SU(2) Wilson law, density proportional to exp(beta sum_p Re tr(U_p)/2), on the actual finite even dyadic spatial torus (periods at least 4), with temporal period sufficiently large and then its original-time stationary limit. Select source link i oriented in spatial direction 1. Its six staples are the three-link paths detouring each positive/negative transverse direction. Select the parallel opposite link t at i+e_2 in the positive spatial 2 plaquette, different from the preferred staple a0 (for example choose the positive spatial 3 staple). Let D be all raw links except t, including i. Then t belongs to exactly one of the six source staples. On the local configuration below all transverse links on the finite i/t staple stencils are identity; staple orientations are taken from the tail to the head of i or t, so each is the corresponding parallel forward link, not its inverse. Each of the five other t-neighbor parallel links is distinct from i and its other five neighbors: in transverse coordinates the two sets of neighbors of 0 and e_2 lie on opposite parity classes, and the neighbors within each set are distinct on the specified periods. Thus the following assignments are compatible.

Write e for a unit tangent to the identity quaternion, q(theta)=cos(theta)1+sin(theta)e. Set a0=1; the other four source staples except t and a0 equal q(2theta). Assign i and the five other t-neighbor parallel links q(theta). Leave t free. All specified raw links differ from identity by O(theta); these assignments can extend with identity elsewhere, so all local plaquettes are at thermal defect O(theta^2) (including when t is in a bounded thermal neighborhood of q(theta)). The actual conditional law of q=q_t given D is the von Mises–Fisher row on S^3 of strength kappa=6 beta centered at m=q(theta). The source staple total is H=H_-+q with H_-=1+4q(2theta).

The actual canonical Gram variables in the directive are

u=1-|H|^2/36 = const - H_- dot q/18,

v=1-a0 dot H/6 = const - a0 dot q/6.

The conditional centered covariance matrix of q, by axial symmetry, is exactly Sigma = sigma_parallel^2 mm^T + sigma_perp^2 (I-mm^T); here sigma_parallel^2 = Var(m dot q), sigma_perp^2=E[1-(m dot q)^2]/3. With n=d q(theta)/d theta, H_- dot m=5 cos(theta), a0 dot m=cos(theta), H_- dot n=3 sin(theta), a0 dot n=-sin(theta), and the remaining tangent components vanish. Therefore the true conditional covariance is

Cov_mu(u,v | D) = H_-^T Sigma a0/108
                = [5 cos^2(theta) sigma_parallel^2 - 3 sin^2(theta) sigma_perp^2]/108.   (1)

No arbitrary latent model or freely chosen row outside Wilson support was introduced.

## Weak-coupling sign at the actual thermal scale

Let X=m dot q, whose normalized density on [-1,1] is proportional to exp(kappa X) sqrt(1-X^2). For Y=kappa(1-X), the density after removing a common constant is

1_{0<Y<2 kappa} exp(-Y) sqrt(Y) sqrt(2-Y/kappa).

For kappa→infinity this converges with all fixed polynomial moments by dominated convergence to Gamma(3/2, rate=1), because the sqrt factor is bounded by sqrt(2) and the integrable envelope works for every fixed moment. Hence kappa E(1-X)→3/2, kappa^2 Var(X)→3/2, and kappa E(1-X^2)/3→1 (use 1-X^2=2Y/kappa-Y^2/kappa^2). In particular kappa^2 sigma_parallel^2→3/2 and kappa sigma_perp^2→1.

Set theta=2/sqrt(beta). Substituting kappa=6 beta into (1),

beta^2 Cov_mu(u,v | D) → (5/24-2)/108 = -43/2592 < 0.

Thus for all sufficiently large beta the conditional covariance is strictly negative at an explicit near-aligned thermal configuration. The opposite test is exact: for all specified parallel links equal 1 (theta=0), Sigma has positive radial variance and Cov(u,v|D)=5 sigma_parallel^2/108>0. As beta→infinity the latter times beta^2 tends to 5/2592.

These are not claims that a fixed exterior of positive measure equals the exact assignments. They extend to positive-probability open sets. More explicitly, let the finitely many specified raw D-links vary in quaternion distance at most epsilon/sqrt(beta) from their stated values, with epsilon sufficiently small and fixed. Products of three unit links are Lipschitz in the sum of link distances; therefore H_-, a0 and each t-staple have O(epsilon/sqrt(beta)) errors with universal constants on this fixed stencil. The actual t-staple sum has strength |H_t|=6+O((1+epsilon)^2/beta) since all constituent vectors are within O(1/sqrt(beta)) of one another, and its normalized center differs from m by O(epsilon/sqrt(beta)). In the actual coordinate frame m_new, the products of radial components differ by o(1), and beta times the tangent inner product differs from its displayed limit by O(epsilon+epsilon^2). For these uniformly diverging kappa_new, the same moment limits apply, tending uniformly to the displayed constants. Thus a sufficiently small fixed epsilon preserves a strict negative multiple of beta^-2 on the whole cap for sufficiently large beta. The all-aligned cap likewise preserves a strict positive multiple (the tangential error is O(epsilon^2)). Both cap constructions keep all specified local plaquette defects O(beta^-1) when the free t is within a bounded thermal distance of the center.

The actual finite-dimensional raw stationary law assigns positive mass to these caps. One elementary uniform-in-ambient-volume lower is enough to justify this claim: fix the set of M specified raw D-links and condition on everything else (including t). At most 6M distinct plaquettes touch that set. Each plaquette exponent has oscillation ≤2 beta. Therefore the normalized restricted Gibbs density relative to product Haar is bounded below by exp(-12 beta M), independently of the conditioned exterior. Each quaternion cap radius epsilon/sqrt(beta) has Haar measure at least c_epsilon beta^-3/2, for beta large (S^3 local polar density proportional to sin^2 radial angle). The required D-event has unconditional probability at least exp(-12 beta M)(c_epsilon beta^-3/2)^M, also in the stationary time limit by the same local DLR conditional row or finite-marginal lower against an open smaller continuous bump. This is a deliberately weak lower and no assertion of a nonvanishing thermal event probability. Gauge rotations preserve the Gram observables; the calculation uses a convenient actual representative and then open raw neighborhoods, not a gauge-dependent physical observable.

## Exact scope for the v42 route

Even on actual weak-coupling near-aligned local rows, the pair of nonnegative Gram marks (u,v) is **not** conditionally positively associated uniformly over the actual complement: the increasing coordinate tests have strictly negative covariance on a positive-probability thermal cap. The sign scale is beta^-2, the scale of the product of the ordinary thermal defects, rather than an event with order-one local curvature. This obstructs any proof of polynomial susceptibility based on a claim of nonnegative conditional cross-covariances of increasing Gram monomials across all genuine local Wilson heatbaths. Opposite signs arise in the same actual law. In particular one cannot infer termwise source coefficient positivity or discard cross terms from a local thermal assumption alone. This is a statement about the natural coordinate order on scalar Gram marks, not an FKG assertion about a quaternion partial order.

There is **no** inference here that Cov_mu(u,v) is negative under the unconditional stationary law: the conditional law of total covariance has another mean term, and the two event weights may be very different. Nor does (1) bound the actual signed response of F_N or F_i under P_B P_C P_B, demonstrate a lower on surviving J, or refute the requested source-specific contraction. Conditional filtering can change signs and ordinary Gram polynomial coefficients have both signs. A proof using the actual combined weighted susceptibility, a different positive representation, or spatial cancellations remains possible. The all-original-time exterior angular response relative J, joint count/radius budget and physical mass gap remain unresolved. No training, merged Lean proof or numerical simulation claimed.
