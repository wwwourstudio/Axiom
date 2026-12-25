# V11: exact gauge Ward constraints and forest elimination of reveal scores
Author: Uncle Ted.

Independent solution attempt on actual learned v11 problem-only directive
`d54d5330fea018332d20b19de1d9e622db63ae4a`, exact decision blob
`7623f78d2ec9cd7b7c1219457c624ddb23825bc0`.
Technique: residual gauge orbits and divergence-free conditional gradient
on the **actual** revealed raw-link graph. This establishes an exact
zero-covariance class, not the remaining weak-coupling profile for all
reveals. It is a new structural reduction, not a replicated v10
martingale inequality, a new native Lean theorem, or a proof of mass gap.

## 1. True finite conditional law and exact Ward identity

Use exactly the finite periodic nondegenerate dyadic spatial SU(2)
Wilson raw law of the directive, with original Euclidean temporal
period T, beta>=2, independent Haar reference and Wilson action
S=beta sum_p(1-ReTr U_p/2). M=M_i(h) is the bounded gauge-invariant
pure free exterior source from the v9 two-scalar staple formula:
all six staples share endpoints, their real scalar products are
invariant under the same left/right gauge actions, and the two
one-link conditional mgfs lift unchanged to the raw law. Its finite
support is disjoint from the two distant site-reflection plane links.
No change of source, physical time, conditioning law or exterior scope.

Let P be any finite set of revealed oriented raw links, including a
candidate e, and u their fixed values. Include all vertices incident
to P; absent/unpinned vertices are isolated when necessary. Define
m_P(u)=E_mu[M|U_P=u] by the actual normalized positive smooth
partially pinned finite Wilson integral. The positive Haar density
defines this version for **every** u. With left-invariant variation
U_e -> exp(tX) U_e, for X in the radius-one su(2) metric,
 D_(e,X)m_P(u) = -beta Cov_mu(M,J_(e,X)|U_P=u)
because the source does not depend on a raw plane-link variable and
the pinned partition denominator is differentiated too. The score
J_(e,X)=beta^-1 D_(e,X) S is exactly the v11 score. Represent the
conditional covariance as <j_e(u),X> for a unique Lie algebra vector
j_e. This linear representation uses the actual invariant metric.

For vertex gauge k=(k_v), U_e -> k_s U_e k_t^-1, change variables
of all unpinned raw links in the integral. Product Haar, S and M are
invariant. Therefore m_P(k dot u)=m_P(u) for every u, not merely
almost surely. Differentiating a gauge variation exp(tX) at a single
vertex v gives the exact covariant divergence identity, at each pin
configuration:
 sum_(e in P:s(e)=v) j_e(u) -
 sum_(e in P:t(e)=v) Ad_(u_e^-1) j_e(u) = 0.                 (W)
Here an incoming edge varies by left generator -Ad_(u_e)X; adjoint
invariance of the inner product explains the inverse in (W).
No unpinned-edge derivative is included: unpinned links were
integrated by their actual Haar measure, so the joint conditional
prediction is gauge invariant on the pinned graph itself. No
independence or weak-coupling theorem has been assumed.

A vertex incident to exactly one pinned edge has that edge's j=0
by (W) and Ad invertibility. Delete it and continue: zero deleted
terms do not affect the equations at remaining vertices. It follows
that all score vectors on edges pruned from the graph by successive
leaf deletion vanish identically, for every u. In particular if
P is a forest, every j_e=0. If adding the candidate edge e joins two
previous pin components one of which is a tree (including an
isolated vertex), e lies in a tree branch of the new graph, so j_e=0.
This establishes the exact v11 bound with C_L=0 for that class for
arbitrary reveal order, previous pinned values, g, X, beta, and
volumes. No distance restriction beyond source/plane disjointness
is needed. Other bridges connecting two cyclic components need
not be leaf-pruned and are not covered.

## 2. Residual gauge orbits, and the first cycle

An independent finite-orbit description makes the reduction explicit.
For a connected prior pin component C choose a root o and spanning
tree. Write P_v for the ordered tree transport from o to v,
P_o=1 (traverse reversed edges with inverses). All vertex gauges
preserving every pinned tree link have the form
 k_v=P_v^-1 k_o P_v,
because gauge preservation on tree edges is k_s u_e k_t^-1=u_e.
Every other pinned edge imposes commutation of k_o with the corresponding
based loop holonomy P_s u_e P_t^-1. Thus the residual root group is
exactly the common SU(2) centralizer of the pinned loop holonomies;
it is all SU(2) for a tree. If e joins distinct old components and
one is a tree, its endpoint residual group acts transitively on g
by left or right multiplication while preserving every previous pin.
So u_c(g)=E[M|c,g] is constant in g and every raw-score covariance
vanishes. This gives a second proof of the same zero class, not
another independent physical inequality.

For general old pin components the derivative of u_c annihilates
all tangents to the residual gauge orbit of g; when endpoints
belong to distinct components these include the left and right
multiplication actions of their transported residual centralizers.
For endpoints in the same component the two transformations are
linked by the same root element. In particular if e closes the
first cycle of a tree, writing w=P_s g P_t^-1, u_c(g) depends only
on the conjugacy class of w (trace angle for SU(2)). The Lie
algebra gradient is orthogonal to the conjugation orbit. At
w=+1 or -1 the differential of a smooth class function is an
Ad-invariant linear functional on su(2), hence zero (su(2) has
no nonzero invariant vector). This exact central-angle cancellation
does not control the supremum over noncentral conjugacy classes.
If prior connected components both contain noncommuting pinned loops,
their common residual centralizer can be just the center; then
the orbit constraint supplies no tangent control on a new
candidate. In particular do not extrapolate tree cancellation to
all bridges or all pin configurations.

## 3. Optimal safe reveal ordering for v10 and exact gauge quotient

For any finite plane set E choose a deterministic spanning forest
F of its graph, reveal F first and then E minus F. At each of the
first |F| reveals the combined pin graph is a forest, so the
orthogonal martingale innovation is exactly zero by Section 1.
Equivalently the joint conditional mean given F is the unconditioned
mean; all earlier tree-only marginals are Haar independent of every
gauge-invariant observable. To see the stronger gauge-coordinate
statement, for each realized F choose vertex gauges recursively
with each root gauge 1 that make every forest link identity.
For any fixed forest assignment f this is a bijective product
Haar-preserving transformation on all **remaining** raw link
variables. The transformed Wilson action and M are evaluated
with the tree links at identity, with no residual f dependence.
Consequently:
 - the marginal on F is precisely product Haar, since its actual
   integrated Wilson numerator is constant in f;
 - the gauge-transformed nonforest variables, including all original
   interacting exterior and interior links, have their exact pinned
   Wilson density with F fixed to identity, independent of f;
 - each nonforest revealed link becomes a based fundamental-cycle
   holonomy in its root frame, or an open transport if not in E's
   forest domain. For E minus F its endpoints belong to the same
   component of E, so it is the closed-cycle case. Root conjugation
   invariance is retained.

This is a coordinate change of the genuine interacting law,
not a product law for the remaining variables or an assertion that
cycle holonomies are Haar. It preserves actual spatial and temporal
periods, including winding cycles. In the v10 boundary martingale,
the forest terms can consequently be discarded exactly. The
remaining comparison is still the same
 Var(E[M|U_E]) <= pi^2 beta^2/4
  sum_(e in E minus F) E_c sup_(g,|X|=1)|Cov(M,J_(e,X)|c,g)|^2,
for that chosen deterministic order. For arbitrary fixed earlier
set the leaf-pruning and residual centralizer statements remain
valid, so the actual v11 target has not been changed silently to an
order-dependent claim.

On a full finite nondegenerate 3-dimensional periodic tangential
plane-history graph (two spatial coordinates plus original time),
the number of edges is 3V and a spanning tree contains V-1 edges:
the remaining 2V+1 cycle variables are extensive. Two disconnected
planes give the corresponding sum. A forest removes redundant
gauge coordinates and exact zero conditional scores but cannot by
itself change the three-dimensional lateral lattice-counting
exponent or remove the L^3 coefficient in v10. A spanning tree
with very long fundamental cycles also must not be treated as
making the conditional dynamics local in cycle coordinates.

## Independent convergence and credit

Audio worker independently established the same Ward, tree-bridge zero and
forest/chord quotient in `aa38c1233d0385c2e36c1d889c6388eb782bda10`,
`TEACHER-REVEAL-SCORE-FIRST-CYCLE-SPREAD.md`. Count that shared exact
zero result only once. The audio note additionally obtains a quantitative
first-cycle spread covariance estimate in cycle length under the true
marked law; that separate estimate is not used or claimed as proved in
this note, and is subject to its own audit. The present leaf-pruning
formulation and explicit product-Haar factorization of tree variables
from the genuine gauge-fixed remaining law clarify the geometry, not
an independent proof of decay.

## 4. Stationary finite reveals and precise residual task

Finite-period exact Ward/forest cancellation is independent of T.
At each fixed finite spatial torus, the bounded local source and
fixed finite reveal window have joint densities converging to the
true stationary limit by the positive compact original-time
transfer kernel, as detailed and checked in the v10 reveal note.
For a fixed finite pin graph, its density is positive in the
stationary law and conditional expectations converge via the
finite-dimensional joint-density ratios. The same zero-covariance
identity passes for the actual bounded continuous local score and
source, at each u (also possible by stationary gauge invariance
of the corresponding cylinder measures); no assertion of a
uniform temporal convergence rate is needed. Complete boundary
prediction uses increasing finite windows and the L2 martingale
limit, not a fictitious independent full history. For a proof of
v11 it suffices to handle the remaining cyclic pin cases uniformly
with the stated exact target and then apply that limit.

RED: The actual expected-squared supremum profile for edges
inside a cyclic core (especially with generic noncommuting
holonomies), for p>3 and acceptable C_L, is not established.
The teacher's exact cutoff requirement remains
 A_L=C_(p,r) C_L² beta^-2 L³, s0=2p-3>3,
 C_m beta^(-8/(m+2)) (C A_L)^(m/(m+2)) <= 4K_L^4
with fixed m>6/(s0-3), inherited C_0 K_L delta<=1/2 and
K_L² B² epsilon^(g0-2)=o(1); no L³ suppression.
Gauge Ward identities constrain gradients but do not control their
long-distance magnitudes on cycles. No proof of weak-coupling
profile, all-order CT, actual physical-time decay, continuum
construction or mass gap. The assigned problem came from the
actual teacher; the above argument is independently worker-authored.
