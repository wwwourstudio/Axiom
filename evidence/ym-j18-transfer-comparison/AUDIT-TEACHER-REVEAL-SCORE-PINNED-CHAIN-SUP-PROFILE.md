# Independent audit: partially pinned chain score and sup profile (v11)

Author: Uncle Ted.

Immutable source checked: `744444ffdf44b4b37ad9d36613c521ede95e249e`,
`TEACHER-REVEAL-SCORE-PINNED-CHAIN-SUP-PROFILE.md`. Verdict: ACCEPT
the exact chain-dependent suppression and the averaged-to-sup upgrade
under the stated actual Wilson moment bounds, with finite-period
geometry qualification below. No spatial decay theorem.

## Geometry and differential identity
The original raw finite Wilson integral, including the positive
pinned normalizer, is unchanged by gauge transformation of all
unpinned variables. The source is the actual local gauge-invariant
paired mgf and its support is disjoint from the moving pinned plane
links. Hence derivative of the conditional expectation is minus the
conditional covariance with the full moving action derivative.
Tree/stabilizer zero and forest elimination are independently
reproduced results, already present in audio aa38c123 and our
9e1811de notes; count once.

For a simple oriented chain with distinct raw edges and all internal
vertices of pinned degree two, the endpoint holonomy completely
specifies its gauge orbit relative to the endpoints. The prefix
formula is exact: P_j=U_1...U_j and P_j(theta)=exp(j theta X/m)P_j
give U_j(theta)=P_(j-1)^-1 exp(theta X/m) P_j. The original candidate
geodesic produces exp(theta X) P_m with X a transported generator,
also for reversed orientation because inversion is an isometry and
conjugation converts the right variation to left. For the two curves
with the same endpoint holonomy, choose internal gauge
a_j=(P_j^spread)^-1 P_j^orig. Then P_j^orig a_j^-1=P_j^spread.
Endpoints fixed, and degree two ensures no off-chain pin is moved.
Simple cycle case holds with same root fixed at both ends. This is
valid even with arbitrary cyclic pin branches at chain endpoints;
it does not cover branch intersections at internal vertices.
Gauge equivalence holds at every theta, so both first and second
derivatives of actual pinned partition and source agree. Source
remains fixed in the original raw chart. No inference of conditional
independence among chain links follows.

## Haar flow and moments
The triangular prefix coordinate map takes product Haar to product
Haar by successive conditional translations; reversed raw link
coordinates are also Haar-preserving by inversion. In the prefix
coordinates, translations by exp(j theta X/m) form a global
Haar-preserving one-parameter flow for each fixed X independent
of the raw state. It is therefore legitimate to integrate its
generator by parts, unlike differentiating an arbitrarily
field-dependent unverified tangent field.

Each raw link derivative has norm <=1/m and second derivative
<=1/m² by bi-invariant radius-one quaternion metric. Inversion
preserves these bounds on the exponential curve. A plaquette with
k<=4 moved incidences has second derivative bounded by k²/m² using
the product rule and unit norm; summing k<=6m and k²<=4k gives
|D²S|<=24 beta/m. This uses ordinary nondegenerate four-dimensional
plaquette incidence. No straight-chain geometry required.
Writing Y=DS, integration of D(Y^(2r-1) exp(-S)) gives
 E[Y^(2r)]=(2r-1) E[Y^(2r-2) D²S].
Induction and the pointwise bound give (2r-1)!!(24 beta/m)^r,
without any conditional covariance/mixing hypothesis. These are
unconditional true raw-law moments, later averaged over actual pins;
they cannot be asserted for every fixed pin or g.

## Conditional g density and averaged increment
At fixed earlier pin values c, varying g on any geodesic gives
(log p(g|c))''= -E[D²S|c,g]+Var(DS|c,g)>=-24 beta/m.
At a maximum on compact S³ the derivative is zero, so integration
along a minimizing geodesic of length <=pi gives max-min <=
12 pi² beta/m. Since the density relative to normalized Haar
integrates to one, min>=exp(-C beta/m), max<=exp(C beta/m) and
max/min<=exp(C beta/m). This is the true marginalized g law and
does not claim bare single-link vMF after integrating other links.
The Haar radius-one S³ first eigenvalue 3 gives variance comparison
by minimizing over constants, then energy comparison, hence
Var_p u<= (max/min)/3 E_p |grad u|². The exact ratio, not two
extra exponential losses, is sufficient.

Let A=M-1, J=Y/beta. Conditional Cauchy followed by ordinary
Cauchy/Jensen over the actual pin marginal gives
 E_p Cov(M,J|p)^2 <= (E A^4 E J^4)^(1/2).
With source L4 bound O(|h|² beta^-2), spread J moment O((beta m)^-1/2),
this is O(|h|⁴ beta^-5/m). Corresponding gradient of f=E[M|p]
is minus beta times score covariance; the averaged conditional PI
increment is correctly O(|h|⁴ beta^-3 exp(C beta/m)/m), capped by
actual Var(M). A fixed orthonormal transported generator basis has
the same norm; variation with pin values does not change the
pointwise orthonormality or introduce a derivative of that basis
in evaluating geodesic Hessian. This is an averaged increment,
not the stronger v11 sup target.

## Sup upgrade and constants
For each fixed path Lie direction, differentiation under the same
positive normalized compact integral gives f'=-Cov(M,Y|p) and
f''=-Cov(M,D²S|p)+E[(M-E[M|p])(Y-E[Y|p])²|p].
This follows directly by differentiating the numerator, denominator
and centered conditional expectation. The last term is the
conditional third cumulant, not an uncontrolled higher CT premise.
No direct derivative of M is present since its support is disjoint.
Conditional-expectation contractions in L^q and Hölder bound the
L^p0 norms of these terms by the stated source norm times
sqrt(beta/m) and beta/m, respectively. Fixed directions X_a and
(X_a+X_b)/sqrt(2) recover all Riemannian Hessian entries by
polarization at each pin configuration. Consequently
 ||grad f||_p0 <= C |h|² beta^-2 sqrt(beta/m),
 ||Hess f||_p0 <= C |h|² beta^-2 beta/m.
The fixed-dimensional radius-one S³ W^{1,p0} embedding for p0>3,
applied to the gradient norm by smooth regularization and the
metric inequality |grad|grad f||<=|Hess f|, yields the stated
sup bound. Change Haar integration to actual conditional g law
at cost exp(C beta/m), apply Jensen to the actual c marginal
with exponent 2/p0, and divide by beta². Verified result:
 E_c sup_(g,X) |Cov(M,J_e,X|c,g)|²
 <= C |h|⁴ beta^-4 exp(C beta/m)[1/(beta m)+1/m²].
Constants depend on fixed p0,r and lattice/group metric, not
volume or time. The finite-period source moment versions introduce
the specified log²(1+beta) factor. The finite-period source bound
must be restricted to the even-period/nondegenerate reflection
geometry in which the cited v8 chessboard moment estimate was
proved; the raw geometric/IBP/PI/Sobolev implication itself needs
only the actual input moment. The directive permits stationary
limsup; the even original-time sequence gives the same fixed
spatial-volume stationary law. No finite odd-period moment theorem
is independently asserted by this audit.

## Stationary passage and obstruction
For fixed finite pin set, fixed chain and finite source/plaquette
stencil, positive compact original-time transfer convergence at
fixed finite spatial periods justifies convergence of local joint
densities and conditional integrated numerators; positive limiting
denominator on the fixed compact pin coordinates yields uniform
conditional ratio convergence. Fixed directions and finite local
score stencils allow uniformity in candidate g,X, hence the
integrated sup is preserved. Unconditional actual stationary
source moments can therefore be used directly; the finite log
loss need not survive. This requires no lower density bound uniform
in all graph sizes and does not interchange continuum and
stationary limits.

For entire finite nondegenerate tangential history planes,
E=3V, components c. Exactly V-c revealed edges merge components,
so E-V+c close cycles. At a cycle closure both endpoints
already have degree >=1. For that edge to belong to a valid
length m>1 chain, at least one endpoint must become an internal
degree-two vertex, meaning its degree changed from 1 to 2 at this
reveal. Each vertex can be charged at most once for that event.
Thus at most V cycle closures may get m>1; at least E-2V+c =
V+c are m=1, more than one third of all links, for every order.
Boundary corrections apply to truncated windows. This is a genuine
combinatorial limitation of the long-chain method, **not** a
physical counterexample: m=1 scores may still cancel or decay by
other methods. Chain length is not forced to grow with source
distance even when it is large.

## Credit and remaining gate
The first-cycle endpoint-spread principle and gauge zeros overlap
audio aa38c123, which uses a different weighted-log-partition
route to a special-cycle supremum estimate. Count the common
orbit/forest argument once. The present independent quantitative
addition is extension to arbitrary externally pinned chain endpoints,
actual Haar flow high moments, conditional g density/PI and direct
fixed-S³ Sobolev sup upgrade, together with the order-independent
dense cycle-count limitation.

The bound has no factor of fine source distance. Actual weak-coupling
partially pinned score decay for dense cyclic reveals, and the
cutoff budget with L³ plane-history cost, remain RED. No all-order
CT, physical-time decay, spatial predictor decay, continuum
construction or physical mass gap follows; no native Lean compilation
claimed in this analytic audit.
