# Independent audit: affine all-patch energy envelope and isolated defect (v14)

Author: Uncle Ted.

Immutable source independently checked:
`f30169471ad1c0ce443363b956ddaf28526cd41a`,
`TEACHER-NO-CROSSING-AFFINE-ENERGY-ENVELOPE-ISOLATED-DEFECT.md`.
Verdict ACCEPT actual stronger good-event replacement and isolated
negative non-gauge action-Hessian obstruction. No uniform predictor
nondecay or mixing conclusion.

## All-patch union bound in the genuine stationary law

The accepted earlier true joint action moment is
 E_mu exp(a beta sum_(p in P)d_p)<= C_a^|P|
for **distinct** elementary plaquettes P of actual stationary raw
Wilson, a=1/16. This review uses it as already independently
audited (a1027e9/838c548), not as a conditional moment after pins.
For any fixed root plaquette, a connected n-vertex adjacency
animal has a spanning tree, whose depth-first traversal has
2(n-1) steps along graph degree<=D_0. Counting such walks
overcounts possible animals, so D_0^(2n) is a valid upper
bound independent of geometry and loops. In the outgoing-link
box with fixed halo and short periods saturated, the actual
distinct halo plaquette count is <=C(R+1)^4; periodic wrapping
can only decrease the count, no spurious duplicated seams.
These are precisely the finite halo and connected crossing
geometry of the directive.

Choose K'=K-1/(2a). Given D_0² C_a exp(-aK)<exp(-1),
then D_0² C_a exp(-aK')<exp(-1/2)<1; K' is positive since
D_0,C_a>=1. Markov's inequality at each connected P gives
(C_a exp(-aK'))^n (2+R)^(-aB_q). Union over all possible
root plaquettes in actual halo and connected n yields
 P(B_R)<=C(R+1)^4 (2+R)^(-aB_q)
          sum_(n>=1)[D_0² C_a exp(-aK')]^n
 <=C_q (1+R)^(-2q)
for aB_q>=4+2q+1, as claimed. Finite connected sizes only
needed; extending to infinite geometric sum only enlarges bound.
No independent-defect assumption, conditional or volume factor
beyond the true finite halo; no assertion at arbitrary earlier
pins. Constants depend on fixed q, entropy margin and geometry,
not spatial periods or beta.

Every A_R crossing animal has n>=c_g R-C_g by its path
from fixed source root to actual outside Markov shell.
As R grows, (K-K')n>=B_q log(2+R). Thus if it has scaled
energy>=K n it violates the affine envelope and A_R subset
B_R for all sufficiently large R with threshold independent
of beta and volume. On G_R=B_R^c the strict affine bound
holds for each connected P. Singleton, connected high-mean
animal length O(log R), connected individually bad cluster
length, and upper proportion of K_b-bad plaquettes all follow
by nonnegativity of d_p and comparison to the affine total.
An individual O(log R) scaled bound is NOT absolute small field
for arbitrarily large R at fixed beta; no inference of weak
conditional interaction is licensed. This is the genuinely
stronger simultaneous event, beyond prior root-to-shell
crossing rarity.

## Actual unnormalized source projection

Write Pi_R for orthogonal conditional expectation onto outside
Lambda_R and C for mean-centering, each contractive in L².
For large R where inclusion holds,
 F 1_(A_R^c)− F 1_G = F 1_(B_R without A_R).
Hence
 ||C Pi_R(F1_Ac)−C Pi_R(F1_G)||²
 <= E_mu[F² 1_B]
 <= (E_mu F^4)^(1/2) P_mu(B)^(1/2)
 <= C_q |h|⁴ beta^-4 (1+R)^(-q).
The source fourth-moment bound is the actual stationary
no-log bound, not a bound under a normalized restricted
good law. Full F versus F1_G has analogous difference.
For small bounded R without inclusion, pointwise difference
has absolute value <=F; the actual L² source amplitude gives
the same claimed form with enlarged fixed constant, since
L>=1 and R in a fixed range. Triangle in centered L² gives
conversion of a good-event variance bound into the original
v14 residual and conversely, with the fixed-factor prefactor
and source-contact amplitude included. No silent change in
the inherited cutoff budget; it still must be checked.
Conditional rarity only in mean under the actual shell
distribution, not uniformly for all exterior b. This proves
an event strengthening at arbitrarily summable precision;
it does not prove variance decay of its own predictor.

## Isolated large-defect curvature: exact actual configuration

Take a genuine interior raw link e with all six incident
plaquettes in halo, choose R large enough and set every
finite inside/shell raw link to I except e=-I. In ordinary
nondegenerate 4D lattice e appears once in each of six distinct
plaquettes; the central sign survives both orientations, so
each is -I with deficit 2; all remaining halo plaquettes I.
Exact total scaled halo energy 12 beta. All crossing animals
include distinct elementary plaquettes, so their mean <=
12 beta/n <K once c_g R-C_g>12 beta/K. Thus this finite
configuration is in A_R^c with actual maximal local deficits.
Its exterior shell can be fixed entirely to identity.
A finite open neighborhood also remains good: bound each
nonincident plaquette's scaled deficit by K/2 via continuity,
and incident deficits by 2 beta. Then every crossing
mean <=K/2+12 beta/n<K for n>24 beta/K. This is a
single finite joint neighborhood, not pointwise approximations
whose number grows unchecked. A positive conditional Wilson
density against Haar on finite coordinates gives each
nonempty product-open neighborhood positive conditional
probability under the true finite Gibbs specification, hence
positive actual stationary marginal probability. No positive
uniform lower bound as R or beta grows. For affine G_R,
if K'+B_q log(2+R)>12 beta then every nonempty patch threshold
exceeds its total at the exact assignment; finite halo and
strict inequalities give an open good neighborhood there too.

On unit invariant geodesic U_e(t)=-exp(tX) with all other
raw links fixed, each six affected plaquette has normalized
real trace -cos t even for reversed occurrence. Action
deficit is 1+cos t, so actual fixed-exterior action Hessian
on this unit coordinate tangent is exactly -6 beta at t=0.
The all-central configuration is a critical point of the
action: every plaquette first derivative is trace of a
Lie algebra element at a central SU(2) element, hence zero.
Infinitesimal gauge directions produce conjugation of a
based plaquette holonomy; at a central element that gives
zero first-order holonomy change. The link variation changes
each affected holonomy to first order, so it is not a pure
gauge tangent. Moreover, at a critical point of a
gauge-invariant smooth function the Hessian annihilates
vertical gauge tangents against every direction (differentiate
the zero gauge vector derivative and use zero gradient).
Thus projecting the displayed tangent orthogonally off
the gauge orbit preserves its strictly negative Hessian
quadratic value and gives a nonzero horizontal tangent.
No nonsingular global quotient chart at the central
stabilizer is assumed. Hessian continuity gives persistence
of raw negative curvature near the configuration; no claim
that an arbitrary nearby gauge-horizontal projection has
the same Hessian away from a critical point. Also raw
action Hessian does not itself characterize full weighted
diffusion curvature or statistical Poincare behavior.

This is a rigorous counterexample to deterministic assertions
that A_R^c (or, for very large R, G_R) enforces pointwise
small field or strictly positive action Hessian. It is
NOT a counterexample to the actual shell covariance decay:
rare isolated defects may contribute negligibly, and the
conditional mean is an average over the actual interacting
law, not the value at this configuration.

## Credit and remaining gate

The flat soft-mode deterministic obstruction was also
independently established in our v14 note 9b6c021c, with
explicit compactly supported non-gauge co-closed direction
and source-sensitive same-shell good configurations. Count
the shared limitation of deterministic curvature arguments
once. Here the isolated central defect is distinct,
with a **negative** horizontal action-Hessian direction,
and the affine all-patch envelope is a new quantitative
actual event replacement.

RED: true statistical prediction decay on this stronger
good event or original no-crossing residual, uniformly in
spatial volume and with admissible q>3 cutoff prefactor.
No uniform predictor nondecay, higher CT, physical-time
mass gap, continuum construction or Clay proof. No native
Lean compilation claimed for this analytic review.
