# Independent audit: explicit finite-time neutral-source corrector and causal localization (v15)

Author: Uncle Ted.

Immutable source independently checked:
`b754c57a64779bc85b85704b5b47cd3a811b2a03`,
`TEACHER-LOCAL-CORRECTOR-POISSON-LOCALIZATION.md`. Verdict ACCEPT
actual local finite-time corrector, explicit support and exponential
localization error, and source-specific auxiliary spectral criterion.
The needed spectral estimate is still RED.

## Actual local operator and noncircular construction

The true stationary finite-coordinate Wilson DLR kernel gives
E_e=E_mu[.|all raw links except e] as a conditional orthogonal
projection on L²(mu), unital and positive. For a local function
it is given by the genuine finite six-staple compact conditional
integral, not independent Haar. Gauge transforms preserve the
actual conditional density and its Haar integration, so every
E_e preserves gauge invariance of a gauge-invariant function.
The actual centered source F is a bounded continuous local
gauge-invariant function with fixed support S and accepted
stationary ||F||²<=C_r |h|⁴ beta^-4.

Take interior finite I with its one-plaquette link-dependency
halo I union N(I) contained in the outgoing raw box Lambda_R,
and S included for large R. Every conditional update in I
preserves support inside that union: if the input depends on
updated e, integration uses only the e-staples (neighbors in
N(I)); if no dependence on e it leaves input unchanged.
The finite bounded operator H_I=sum_(e in I)(I-E_e) is
positive self-adjoint and P_t^I=exp(-t H_I) is Markov by the
explicit Poisson expansion in averaged E_e operators.
Its terms are finite exact conditional quadratures on this
local support, with nonnegative Poisson weights summing to one.
It is L² contractive and gauge invariant. The given
Poisson-series tail bound for truncation in sup norm is exact:
the omitted coefficients sum to Pr(Poisson(|I|s)>K), monotone
in s<=t, each operator contraction. The integrated U error
<=t||F||_infty Pr(Poisson(|I|t)>K), and applying sum(I-E_e)
costs at most |I| in L² operator norm (the article's
2|I| allowance is also valid). No efficient computational
complexity is thereby asserted.

U_{e,R}=int_0^t P_s^I F ds for each e in I, fixed prescribed
finite t, is a genuine bounded local gauge-invariant function
with norm <=t||F||_2 and support inside Lambda_R. If desired
use M-1 instead of centered F for U, since constants are
annihilated by all (I-E_e). Bounded generator differentiation
gives sum(I-E_e)U=F-P_t^I F, exactly. Residual r_R=P_t^I F is
defined from explicit local operators, not from the unknown
outside-shell prediction. Every e is interior, so the tower
annihilates its conditional difference against outside Lambda_R.
This is an exact finite-site corrector identity for all t;
the t->infinity limit at fixed I would lose the intended
constructive scope and is not used as a proof.

## Geometric support and causal clock path

Raw link adjacency by sharing a plaquette has max degree
D<=18 from six plaquettes times three other incidences;
periodic coincidences only lower it. With I selected by
removing a fixed boundary layer, dist(S,I^c)=m>=cR-C for
allowed large boxes. Each dependency edge traverses only a
fixed fine coordinate step. Saturated periodic axes have
no artificial boundary; cyclic intervals in unsaturated
axes and original-time finite interval give the asserted
distance lower bound. The proof can use exact m throughout
and zero corrector/contact amplitude for small R.

Compare finite active sets J superseding I by same initial
configuration and shared independent Poisson clocks/uniform
update marks. Measurable sampling from the actual positive
conditional vMF law can be coupled to coincide whenever
neighbor values coincide. No continuity/Lipschitz coupling
constant or actual mixing is assumed. A difference reaching
S must have an ordered dependency path from outside I to S
with first m interior sites each updated in reversed time
trace; may ignore outside update requirement to upper bound.
Number of candidate m-site walks <=|S|D^m. Repeated sites
still have Poisson factorial moment t^m/m! for strictly
ordered tuples (all event times distinct). Thus a clock-only
event B containing every possible difference has probability
p<=min(1,|S|(Dt)^m/m!), independent of raw state/marks.
t=m/(4 e D) and m!>=(m/e)^m give p<=|S|4^-m.

For fixed initial x, output difference vanishes off B.
Conditional Cauchy uses Pr(B|x)=p to give
 |P_t^I F(x)-P_t^J F(x)|²
 <=p E_x[(F(X_t^I)-F(X_t^J))² 1_B]
 <=p E_x[(F(X_t^I)-F(X_t^J))²].
Integrating x~actual stationary mu, each finite schedule
kernel composition preserves exactly the same mu (also
conditional on the clock schedule), so the last expectation
is <=4||F||². Hence
 ||P_t^I F-P_t^J F||²<=4p||F||²
 <=C |S| |h|⁴ beta^-4 4^-m.
This is a genuine amplitude-preserving localization error.
In fact keeping the indicator and using preservation at
fixed clocks could give an additional p factor, but the
stated weaker bound is fully justified. It uses no smallness
of beta or assumption on Wilson link dependence. It is a
random-clock sampler causal path, not the physical crossing
animal event.

## Full auxiliary semigroup and spectral reduction

At each fixed finite spatial torus and countably infinite
original-time cylinder, exhaust finite J. For every bounded
local continuous F and fixed t the same uniform coupling
gives |P_t^I F-P_t^J F| <=2||F||_infty p for large I with
m->infinity, hence consistent uniform limit on cylinders.
Each finite update preserves continuity for continuous local
inputs via compact normalized smooth conditional kernel.
Extend by uniform approximation and contractions; semigroup
law follows by approximating intermediate P_s F by finite
support functions and taking the same exhaustion. Strong
continuity follows from probability that a support link
updates by time t tending to zero as t->0, uniformly for
fixed bounded cylinder, and density in L². Symmetry and
stationarity pass by L² convergence on cylinders and
bounded extension. Thus the strongly continuous symmetric
Markov contraction semigroup yields nonnegative
self-adjoint auxiliary H. No Gibbs uniqueness or global
gap is required. Finite-period versions on fixed cylinders
also pass to stationary temporal limit; no spatial-volume
limit interchange is necessary.

With the prescribed t=m/(4eD), residual identity and
triangle-squared give exactly
 ||r_R||² <=2||P_t F||²+8p||F||²
 =2<F,P_(2t)F>+C |S| |h|⁴ beta^-4 4^-m.
The exponential term is controlled independently of all
volume/coupling. The first term is unproved at target scale.
It is not the unknown outside-shell predictor itself.

Positive spectral measure sigma_F of H at F satisfies
||P_tF||²=int exp(-2tu) d sigma_F(u). If genuine
sigma_F([0,u])<=B_L min(1,(L u)^q), then no atom at zero;
the exact positive Laplace identity from Fubini gives
 2t int_0^infty exp(-2tu) sigma_F([0,u])du
 <= B_L Gamma(q+1)(L/(2t))^q.
Combining with mass bound B_L and m>=cR-C gives desired
polynomial residual with A_L<=C_q B_L, small R handled
by contact bound. Conversely if true uniform source relaxation
||P_t F||²<=B(1+t/L)^(-q), at t=1/u the spectral mass
on [0,u] contributes >=exp(-2) times its weight; hence
sigma_F([0,u])<=e²B(1+1/(Lu))^-q
<=e²B min(1,(Lu)^q). At u=0 use continuity of finite
measure from above. This is the correct equivalence of
a **source-specific auxiliary spectral profile** and its
all-time relaxation. It does not assert equivalence with
the v15 local corrector target for arbitrary U, nor with
physical transfer spectrum, nor a gap of auxiliary H.
The spectral profile is a new quantitative required premise,
not proved by finite propagation or local variance alone.
Its B_L must still meet inherited cutoff/extrapolation
tolerance; no such proof supplied.

## Overlap and status

The v10 audio f4214dfa locality estimate and v12 pinned
heatbath work already use the clock-only causality and
stationary amplitude mechanism; count shared facts once.
The current local finite-time Poisson integral corrector,
explicit support/truncation and source-only full auxiliary
spectral criterion are valid application to v15. Our
independent v15 neighboring single-link fractional
innovation result 98472120 controls a definite initial
local variance drop, but it does not establish the
low-spectral-mass condition or its continuation. Neither
proof yields q>3. RED: true source-specific auxiliary
low spectral weight with volume and cutoff constants, or
another noncircular iterated local corrector family.
No actual spatial prediction decay, higher CT, Euclidean
physical-time gap, continuum construction or Clay proof.
No native Lean compilation claimed in this analytic audit.
