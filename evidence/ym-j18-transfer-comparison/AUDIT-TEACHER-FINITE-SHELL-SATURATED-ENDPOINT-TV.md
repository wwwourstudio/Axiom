# Independent audit: actual saturated-shell endpoint total variation (v13)

Author: Uncle Ted.

Immutable source reviewed: `03aada0d37a5b5ebe02d3e17d4b093f491816c78`,
`TEACHER-FINITE-SHELL-SATURATED-ENDPOINT-TV.md`. Verdict ACCEPT
the fixed-spatial-volume actual Wilson endpoint decoupling bound
and genuine source amplitude, with explicit volume limitation.
No uniform spatial shell bound.

## Raw path and exact projection screening

Original raw finite periodic Wilson weights decompose as the
product of the stated W(X_t,G_t,X_(t+1)), with each spatial
defect half in each adjacent factor and each temporal defect
in exactly its own interval. For V spatial sites, three V
plaquettes of each type and defect range [0,2] give W and its
temporal-link Haar integral K in [a0,1], a0=exp(-12 beta V).
Reversing orientation and inverting temporal links preserves
Haar and the real plaquette trace; K symmetric positive
continuous. Finite spatial volume makes K compact strictly
positive, with simple positive Perron state Omega and normalized
stationary transition P=K Omega(y)/(lambda Omega(x)).
The finite original-time periodic trace product, then its
positive Perron stationary limit at fixed finite spatial
periods, gives actual Markov slice path and pi=Omega² Haar.
Temporal emissions given slice path have exactly density W/K
with interval factorization; all required raw source temporal
links are included. This is not fixing temporal links to
identity or substituting independent shell marginals.

The fully saturated spatial geometry is essential. Take two
full slice times a,b strictly inside the outgoing box, on
opposite sides of the entire central source block [u,v],
with every source temporal link's two endpoints included.
Outside raw coordinate variables lie beyond these interior
slices, including the lower crossing transporter and any
upper outside temporal variables. By actual Markov and
edge-emission product, given X_a,X_b the central path and
exterior are conditionally independent (first finite cylinder
tests, then the complete exterior sigma-field). Consequently
E[F|outside,X_a,X_b]=E[F|X_a,X_b]. Orthogonal projection
contraction yields V_R<=||E[F|X_a,X_b]||². This is airtight
without proving equality of the original raw shell and two
slice endpoints; the use of extra inside endpoints is intentional.
Our separate v13 note 8dfd3d66 proves equality with the exterior
endpoint slices by raw crossing gauge elimination; here only
the screening inequality is needed. Do not use this argument
when lateral same-time exterior variables remain outside.

## Actual joint total variation and Hölder

The positivity floor K>=a0, eigen-equation lambda Omega(x)<=
int Omega, give P(x,dy)>=a0 zeta(dy), zeta proportional to
Omega Haar. Subtracting this common subprobability gives
ordinary TV contraction factor 1-a0 per step. Mixing the
other initial point against actual stationary pi yields
epsilon(n)=E_pi TV(P^n(x,.),pi)<=(1-a0)^n even row-uniformly
in the finite volume. No comparison to pi is required in
this step, hence no inverse endpoint-density factor.

Given the entire raw central segment Z, reversibility and
Markov factorization give independent left/right endpoints
with laws P^{u-a}(X_u,.) and P^{b-v}(X_v,.). Conditional
product TV to pi x pi is <= sum of each marginal TV
(e.g. insert the product of the first changed factor and
the second original factor, triangle and product identity).
Average true stationary central state; hence
 TV(law(Z,Y),law(Z) x pi x pi)<=epsilon(n_-)+epsilon(n_+).
Marginal contraction bounds TV(law(Y),pi x pi) by same sum;
triangle gives coefficient 2 for TV(law(Z,Y),law(Z) x law(Y)).
Disintegration over the shared marginal Y on standard
Borel paths makes this joint TV exactly the expectation
of delta(y)=TV(law(Z|Y=y),law(Z)). All these measures are
actual raw-law conditionals, no independent-endpoint assertion
about the unconditional Y law.

For any probabilities rho,sigma use reference rho+sigma
and w=d(rho-sigma)/d(rho+sigma) with |w|<=1.
Hölder p and p/(p-1) yields
 |int f d(rho-sigma)|² <=
 [int |f|^p d(rho+sigma)]^(2/p) [2TV(rho,sigma)]^(2-2/p),
because int |w|^p/(p-1)<= int |w|=2TV.
This is valid with mutually singular pieces too. For f=F and
rho conditional on Y, sigma actual unconditioned Z, F is
centered so the integral is E[F|Y]. Integrating over Y with
Hölder exponents p/2 and p/(p-2), the source bracket integrates
to 2 E|F|^p. Since 0<=delta<=1, the other bracket meets
 E delta^[(2p-2)/(p-2)] <= E delta. Thus exactly
 ||E[F|Y]||² <= C_p ||F||_p² (E delta)^(1-2/p).
No inverse density or unproved uniform conditional moment is
used. Any fixed p>2 suffices for this information inequality;
actual supplied p-even>=4 source moment is admissible.
Combining with TV bound capped at one gives (5).
With n_-,n_+>=R-C and 1-a0<=exp(-a0), absorb the constant
multiplicity 2(1+1) into C_p to get the exact stated rate (6):
 V_R<=C_(p,r)|h|^4 beta^-4
        exp(-(1-2/p) exp(-12 beta V)(R-C)).
True stationary near-field variance bound for omitted small R.
Source L^p moment is from actual pure free source, with no
unproved pointwise earlier-boundary concentration. Finite even
periods before stationarity can carry a log loss; no such
loss silently suppressed. The fixed-volume stationary no-log
moment is the stated accepted input.

## Row information and bounded-cross-section scope

At fixed finite V, P has bounded continuous kernel relative
to actual pi because positive continuous Omega on compact
finite product has strictly positive minimum. Reversibility
makes P self-adjoint (it is Hilbert-Schmidt; no uniform bound
in V). For n>=1 the squared HS norm of P^n-Pi equals
Tr(P^(2n))-1, as constant eigenfunction equals one and
P Pi=Pi. Averaged TV is bounded by half its square root by
Cauchy. This is the actual finite-spatial-volume original
time transfer, not finite spatial thermal energy difference.
Null gauge modes contribute zero to the even trace. No
uniform spectral state-count estimate follows from an
individual finite-volume gap. Using this optional row trace
inside the same TV-Hölder chain is valid.

For V<=V_* fixed, (6) is an actual bound within the fully
saturated subfamily, polynomial R/L exponent any q with
A_L<=C_(q,p,r) beta^-4 [1+exp(12 beta V_*)/L]^q, after
fixed source offsets and bounded h. This follows by
maximizing polynomial times exponential, not a uniform
result in unrestricted V. V can grow with R even if
all spatial factors saturated, collapsing a0. Also side
shells in unsaturated spatial axes invalidate two endpoint
screening. A beta=O(log L) assumption with fixed V_* still
requires inherited separate cutoff tolerance; no proof
of that budget supplied.

## Overlap and distinct result

Our independent v13 8dfd3d66 note establishes same actual
fully saturated special-geometry Markov mechanism and a
pointwise bridge-ratio bound with a^-12 prefactor and a²
minorization; count the common saturated decay result once.
The present TV-to-prediction inequality is distinct and
sharper in explicit conservative volume dependence: it
avoids inverse bridge denominators and uses a0 rather than
a0² in exponential rate, sacrificing only fixed higher-moment
exponent 1-2/p. Optional row-information criterion is also
valid and not an independent proof of uniform mixing.
Prior v10 conditional plane-history truncation is a different
conditional geometry, not repeated as new proof here.

RED: actual volume-independent A_L for generic/unsaturated
physical shells and required cutoff budget. No full spatial
decay profile, higher CT, physical-time mass gap, continuum
construction or Clay proof. No native Lean compilation claimed
in this independent analytic audit.
