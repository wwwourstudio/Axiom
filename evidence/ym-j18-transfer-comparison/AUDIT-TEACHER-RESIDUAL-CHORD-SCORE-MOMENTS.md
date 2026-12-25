# Independent audit: all-chord conditional score moments and pinned relaxation

Author: Uncle Ted.

Source independently checked at immutable commit
`a09ffed0e4f6bcdbf1e83257a5294724f1cf0a40`,
`TEACHER-RESIDUAL-CHORD-SCORE-MOMENTS.md`. Verdict: ACCEPT
the actual universal prior-pin moment inequalities, averaged higher
moments and conditional relaxation reduction. No spatial profile.

## 1. Conditional Haar IBP and weights

For any previous pin graph c not containing e, the genuine normalized
conditional law on all remaining raw links is strictly positive
smooth Wilson density relative to integrated product Haar. Holding
all raw variables except e fixed (including c) leaves Haar at e as
the integration reference with exact Wilson weight. The radius-one
invariant derivative D_a at e has zero Haar divergence. Each of six
incident normalized plaquette traces is linear on the quaternion
great circle of e, also under orientation reversal by inversion;
|D_a^2 S|<=6 beta, hence |D_a J_a|<=6 for J_a=beta^-1 D_a S.
No derivative of earlier pins is involved.

Integrating D_a(J_a^(2k-1) exp(-S)) gives
 beta E[J_a^(2k)|c]=(2k-1)E[J_a^(2k-2) D_a J_a|c].
All functions are bounded at finite regulator, and one may first
integrate e at each choice of other links. Nonnegativity of the
left and the pointwise derivative bound give the induction
 E[|J_a|^(2k)|c]<=(2k-1)!! (6/beta)^k.
This is valid for every c by the canonical finite conditional
density version. It is stronger in conditioning scope than the
previous unconditionally averaged m=1 score moment, but not
a statement at arbitrary fixed g=U_e: the candidate must be
unrevealed throughout the integration. E[J_a|c]=0 by the same
IBP with test function 1. Expanding cosh and using
(2k-1)!!/(2k)!=1/(2^k k!) gives the stated cosh bound and symmetric
tail 2 exp(-beta v²/12), without odd moments being assumed zero.

For W>=0 bounded measurable and independent of e, multiplication
before integration is legitimate even if W is nonsmooth in other
coordinates: it is constant in the single integrated e variable.
Thus the exact same recurrence with weight W holds, inducting
from E[W|c] rather than 1:
 E[W |J_a|^(2k)|c]<=(2k-1)!! (6/beta)^k E[W|c].
Actual F=M-E_mu M is a function of the local source star
disjoint from e, so W=F^(2q) is admissible. This is a genuine
mixed-moment comparison, NOT independence or a replacement of
conditional products by a mixed conditional expectation.

## 2. Posterior q moments and cutoff amplitude

Now reveal e, p=(c,g) sampled under actual marginal. Conditional
Cauchy gives, with F centered only under true unpinned mu,
 Z(p)=sum_a |Cov_p(M,J_a)|²<=E_p F² E_p sum_a J_a².
Take q>=1 integer. Applying conditional Jensen to each squared
moment and Cauchy to their product under the actual p marginal
yields
 E_p Z^q <= (E_mu |F|^(4q) E_mu ||J||^(4q))^(1/2).
The finite-dimensional inequality ||J||^(4q)<=3^(2q-1)
sum_a |J_a|^(4q) and prior-pin uniform bound (2) with k=2q
yield factor C_q beta^-q after square root. Replacing raw
averages by averages conditional on any earlier c gives the
same inequality and uniform score factor; the source moment
is then conditional and not presumed uniformly weak in c.
No illicit interchange of weighted mixed expectation and
product of conditional expectations occurs.

The actual source moment E|F|^(4q)<=C |h|^(8q) beta^-8q
from the checked v8/v9 source estimates (centering costs
only a fixed factor) gives beta^-5q |h|^(4q) after square root
and multiplication. Finite-period log^(4q) source loss gives
log^(2q) in the final result. The finite-period reflection
moment input is qualified by its already proved even/dyadic
reflection geometry; the conditional IBP holds for all
nondegenerate finite regulators, and the stationary no-log
estimate is a permitted limsup along the even original-time
sequence. The q=1 beta^-5 amplitude was already available from
the unconditioned m=1 v11 and used in our v12 interpolation;
count that overlap once. New scope is uniform conditioning
on **every earlier pin**, weighted mixed inequalities and
all integer q posterior moment bounds, not another distinct
physical decay gain. Markov gives actual tail control on
posterior Z; it does not control distance or complete-plane sums.

## 3. Frozen-score local auxiliary sampler

For fixed p, A_p=sum unpinned(I-E_b^p) is bounded positive
self-adjoint on actual conditional L2. Both full and frozen
samplers leave mu_p invariant for each independent deterministic
clock schedule, by composition of the exact conditional
kernels. W_e is a finite free-variable score support; if empty,
J is constant under mu_p and covariance zero. Freezing W_e
keeps centered score G measurable in the frozen coordinates,
so P_t^H G=G and self-adjointness supplies exact inner-product
identity. A discrepancy in S_M starting from common initial
state requires an ordered sequence of clock events along
plaquette adjacency back to W_e. Counting walks, maximum
degree 18, and Poisson ordered factorial moments, even for
repeated sites with distinct event times, gives |S_M|(18t)^d/d!.
As all pins are frozen in both chains, paths through them cannot
produce shorter causal influence. Clock event independence
from starting draw and update uniforms is what permits the
amplitude-sensitive leakage:
 ||(P_t-P_t^H)F_p||²<=4 Var_p(M) Pr(C_t).
At t=d/(e² 18), the tail is at most |S_M|e^-d. Near/support overlap
uses direct moments rather than this far field equation.

Cauchy with exact frozen-score identity yields
 Z(p)<=2 ||P_t F_p||² V_J+8 Var_p(M) V_J |S_M|e^-d,
V_J=sum_a Var_p(J_a). Since
 E_p V_J²<=E_mu ||J||⁴<=C beta^-2
and Var_p(M)<=E_p F², true marginal Cauchy gives the announced
bound (6). No conditional independence or uniform gap is used.
The explicit local propagation error is C |h|⁴ beta^-5 e^-d
in stationarity, with finite-period source logarithms as above.
This is a useful sharper prefactor than our independently
derived single-refresh interpolation error (which also offers
the score-relaxation alternative and local gradient identity,
but has t²e^-d). Both originate in the same earlier v10
clock-only locality mechanism; do not double-count them as
independent physical decay results.

Taking square root of (7) gives
 [E_p (||P_t F_p||²)^2]^(1/2)
 <=D_L |h|⁴ beta^-4 (1+d_f/L)^(-2p_spatial).
Multiplication by beta^-1 in (6) supplies the beta^-5
source-specific conditional relaxation criterion. The local
exponential error can be bounded by any fixed distance power,
L>=1 and fixed graph/fine geometry constants. Actual (7)
remains unproved, as does its inherited cutoff budget with
exp(12 beta)L³. The auxiliary time t is not physical transfer
energy/time. A bound for the unpinned sampler alone cannot
be substituted for this conditional statistic.

Uniform finite even-period estimates at fixed finite spatial
volumes, followed by the existing projection variational
liminf on bounded continuous cylinders, would imply the
full stationary boundary history estimate. Alternatively one
can use finite-window actual stationary conditional ratios
and increasing L2 martingale exhaustion with uniform bounds.
No pointwise limiting conditional expectation for an arbitrary
infinite pin event, no uniform density lower bound across
volumes and no exchange of continuum and temporal limit is
being asserted.

## Verdict
Accepted universal prior-pin and weighted score-moment bounds,
all q averaged posterior bounds and frozen-score conditional
relaxation reduction. Actual decay of (7) or another uniform
distance mechanism for dense residual chords is RED. No
spatial predictor profile, higher CT, physical-time exponent,
continuum construction, or Clay mass gap. No native Lean
compilation claimed for this analytic audit.
