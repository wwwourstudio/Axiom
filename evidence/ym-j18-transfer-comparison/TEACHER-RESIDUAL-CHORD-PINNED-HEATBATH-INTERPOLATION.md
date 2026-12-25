# V12: local covariance interpolation under the actual partially pinned Gibbs heat bath
Author: Uncle Ted.

Independent attack on immutable learned v12 problem-only decision
`9f30717eefb94418a088ae50ac2fb39757acbdbd`, exact decision blob
`827051939be5f729f68ace63da4cfcea2397a184`.
Technique: exact covariance interpolation for the genuinely interacting
conditional heat-bath semigroup, with clock-only finite propagation and
actual unconditional local fourth moments. Applies to dense residual
chords, not only long degree-two chains. This is an analytic conditional
reduction; no new native Lean proof or physical decay theorem.

## 1. Law and the partially pinned generator

Use actual finite periodic SU(2) Wilson law mu with nondegenerate
dyadic spatial torus, original Euclidean time period T, beta>=2,
S=beta sum_p(1-ReTr U_p/2), product normalized Haar. Use the genuine
v12 pure exterior paired source M=M_i(h), lifted unchanged from nu
to raw mu. It is a bounded gauge-invariant smooth function localized
on its actual finite staple star S_M; its support is disjoint from the
two plane histories. Fixed real |h|<=r as in the directive. Prior checked
v8/v9 stationary source moments give ||M-1||_4<=C_r |h|² beta^-2;
for the admitted even finite original-time reflection geometry the
bound has additional log(1+beta). We do not posit these moments
uniformly at each fixed pinned value.

Let P be any finite previously revealed plane subset plus the candidate
raw chord e, whose realized value p=(c,g) is sampled from the **actual**
joint marginal. The normalized conditional law mu_p of all unpinned
raw links has the positive finite Wilson density with those pins held
fixed. It may contain arbitrary interacting dense cycles and winding
pins; no gauge-tree or all-link independence assumption is needed.
Write E_k^p for exact conditional expectation given all other free
variables for any unpinned k, Q_k^p=I-E_k^p, and define
 A_p=sum_(k notin P) Q_k^p,   P_t^p=exp(-t A_p).
These are bounded positive self-adjoint generator and reversible
semigroup on true L2(mu_p), respectively. Rate one per unpinned
raw link, no volume division. A_p is an **auxiliary** Gibbs sampler
for each realized p, not the physical transfer Hamiltonian or
original Euclidean time. Its spectral gap is not assumed uniform.

Take three fixed orthonormal radius-one Lie generators X_a,
varied by left multiplication at e; these are orthonormal invariant
directions in the directive. Set J_a=beta^-1 D_(e,X_a) S, actual
normalized Wilson score. It is bounded by 6, with free-variable
support S_J contained in the other links of the six plaquettes
incident to e. |S_J|<=18; if there are no free support links the
conditional covariance is identically zero.

For every fixed p put F_p=M-E_p M and G_(a,p)=J_a-E_p J_a.
The desired conditional covariance is <F_p,G_(a,p)>_{mu_p}.
All quantities below are defined under the true conditional law
with pins frozen throughout the auxiliary dynamics.

## 2. Interpolation and exact local response

For fixed a,p,t, by differentiating the bounded self-adjoint semigroup,
 <F_p,G> = <P_t^p F_p,G>
       + int_0^t sum_(k in S_J notin P)
           <Q_k^p P_s^p F_p,Q_k^p G> ds.                    (I)
This identity is exact; only k in the free score support contribute
because Q_k^p G=0 outside it. Swapping F and G similarly restricts
k to S_M. The conditional centered constants do not affect Q.
Each inner product uses the actual conditioned Gibbs law, not an
unconditioned integration by parts or a new exterior law.

On the raw link graph adjacency means sharing a plaquette, degree
<=D=18. Conditional update kernels involve at most neighboring raw
links and the fixed pins. Let d_* be graph distance between S_M
and S_J measured in the full raw graph, so removing pinned sites
cannot shorten the causal path. For distant stars d_*>=d_f-C,
where d_f is the fine four-dimensional periodic distance from e
to the entire true star; norm choice changes a fixed factor only.
For adjacent or overlapping supports use the unconditional local
fourth-moment bound below, no exponential propagation assertion.

Fix k in S_J notin P. Take X~mu_p and X' obtained by one exact
conditional refresh of link k. The two starting states each have
law mu_p, and differ only at k. Couple their subsequent actual Gibbs
heat-bath dynamics with the same independent unpinned Poisson clocks
and common update uniforms (measurable sampling of positive compact
conditional densities). Both terminal marginals equal mu_p even
conditioned on the full deterministic clock schedule, by composition
of invariant single-link kernels. A disagreement at S_M at time s
requires a time-ordered nearest-plaquette clock path from the
initial site k to S_M. For a fixed sequence of d_* clock sites,
the Poisson ordered factorial moment is s^{d_*}/d_*! (even if a
site repeats, event times are distinct). Count at most |S_M|D^{d_*}
paths; omit outside-pinned paths if desired but including them
only enlarges the upper bound. Thus a clock-only bad event C_s
containing all possible disagreement satisfies
 Pr(C_s)<=min(1, |S_M|(D s)^{d_*}/d_*!).
No dependence on beta, T, area of the pins or their values.

The conditional refresh identity for a function u is
 E[(u(X)-u(X'))²]=2||Q_k^p u||_2²
because the two k values are independent conditional on the other
links. Conditional Jensen over the coupled paths gives for u=P_s^p F_p,
 2||Q_k^p P_s^p F_p||² <= E|F_p(X_s)-F_p(X'_s)|²
 <=4 Var_p(M) Pr(C_s),
where the last step uses identical support values outside C_s and
the exact stationary marginals given clocks. This is the same
clock-only variance-preserving idea as audited v10 audio f4214dfa,
but now applied to an initial single unpinned refresh in the actual
pinned dynamics, to estimate **a covariance interpolation term**,
not full-versus-frozen boundary prediction. Arbitrary pinned graphs
are allowed; no new claim of global heat-bath mixing.

Let a_p=Var_p(M), b_(a,p)=Var_p(J_a). Orthogonal projection
contraction gives ||Q_k^p G||<=sqrt(b_(a,p)).
Choose t=d_*/(e²D) for d_*>=1, so s<=t and d_*! >= (d_*/e)^d_*
imply Pr(C_s)<=|S_M| exp(-d_*).
Writing I_a(p,t) for the integral in (I), Cauchy and the fixed
support cardinalities show
 |I_a(p,t)|² <= C t² exp(-d_*) a_p b_(a,p).                (L)
This bound holds for every p with its **actual** conditional
variances; the pin-dependent amplitude need not be bounded
uniformly. Symmetric interpolation with the score evolved and
source left at time zero gives the same estimate with the fixed
support counts interchanged. The choice of t is independent of p.

## 3. Actual averaged local amplitude and error

The squared conditional variances are controlled by unconditional
fourth moments:
 E_p a_p² <= E_mu (M-1)^4,
 E_p b_(a,p)² <= E_mu J_a^4,
by comparing variance to conditional second moment about the
indicated fixed constants and Jensen. For fixed invariant X_a
on raw e, use the global product Haar-preserving flow U_e -> exp(theta
X_a) U_e in the actual unpinned finite density, independent of any
subsequent p. The path meets at most six plaquettes; |D_e² S|<=6 beta.
For Y=D_e S, integration of D_e(Y exp(-S)) and D_e(Y³ exp(-S))
gives E Y²=E D_e² S<=6 beta and
 E Y⁴=3 E Y² D_e² S<=108 beta².
Thus E J_a^4<=108 beta^-2, volume/time independent. This is a raw
unconditional expectation subsequently integrated over actual p;
no estimate for an arbitrary fixed value of p has been inferred.
This m=1 high moment is the special case of checked v11 compute
chain Haar IBP, not an additional independent physical discovery.

Consequently
 E_p[a_p b_(a,p)] <= C_r |h|⁴ beta^-5                 (stationary)
and the admitted even finite-period version carries log²(1+beta).
In particular direct conditional Cauchy gives the actual global
near-field averaged covariance bound of that same scale, already
implicit in v11 m=1. New use in (L):
 E_p |I_a(p,t)|² <= C_r |h|⁴ beta^-5 t² exp(-d_*)
in true stationary limsup, or with the finite-period log² factor.
This exponentially fine-distance-small part applies even to dense
residual chords with m=1. It carries no L³/#plane-volume factor
itself; such a factor still enters later when summing the required
profile.

## 4. Remaining sufficient conditional relaxation test

The remainder in (I) is not controlled by (L). Define the genuine
nonnegative, conditional-source relaxation statistic
 U_F(t) = [E_p ( ||P_t^p F_p||²_{mu_p} )²]^(1/2)
and, alternatively, U_(J_a)(t) with G_(a,p) in place of F_p.
These are fourth-moment-over-pins versions of source-specific
conditional L2 relaxations; the conditional semigroup is defined
and run under each p, not with pins resampled independently.
They do not assume a uniform conditional spectral gap or a bound
at every p. Contraction ensures U_F(t)<=||M-1||_4²,
U_J(t)<=||J_a||_4², but yields no distance rate.

Conditional Cauchy on the remainder and actual Cauchy over p give
 E_p |<P_t^p F_p,G>|² <= C beta^-1 U_F(t).
The swapped interpolation gives the alternative
 E_p |<F_p,P_t^p G>|² <= C_r |h|⁴ beta^-4 U_(J_a)(t)
in the stationary amplitude (multiply the latter by log²(1+beta)
for the finite source moment version). Combining either route with
(I),(L), summing all three fixed invariant directions gives
 E_p sum_a |Cov_p(M,J_a)|²
 <= C min{ beta^-1 U_F(t), |h|⁴ beta^-4 sum_a U_(J_a)(t)}
       + C_r |h|⁴ beta^-5 t² exp(-d_*).                      (R)
Here the constant includes fixed support/cardinality/direction
factors. Finite-period versions have the source log² contribution
as displayed above. One can also apply a separate min for each
a; no independence of directions or p is claimed.

A sufficient **unproved** bound for the v12 normalized profile is,
for every residual chord and admissible finite-P reveal history,
 U_F(t) <= D_L² |h|⁴ beta^-3 (1+t/L)^(-2p0)
(or stronger beta^-4), or sum_a U_J(t) <= D_L² (1+t/L)^(-2p0),
for fixed p0>3 and t a fixed positive multiple of the available
fine distance. D_L must be independent of spatial periods and T.
With t=d_* /(e²D), the explicit exponential in (R) is bounded
by C_p (1+d_f/L)^(-2p0) since L>=1 and d_*>=c d_f-C.
Close field uses direct fourth-moment bound, so this yields
the desired shape with C_L² a fixed multiple of D_L²+1 (and
source moment finite-period log losses if used). Any proof must
respect the actual subsequent PI exponential e^(12 beta) and
 L³ plane-history factor:
 A_L=C_(p0,r) C_L² beta^-2 e^(12 beta) L³,  s0=2p0-3>3;
 C_m beta^(-8/(m+2)) (C A_L)^(m/(m+2)) <= 4K_L^4,
m>6/(s0-3), with inherited C_0 K_L delta<=1/2 and
K_L² B² epsilon^(g0-2)=o(1).
No claim that the available D_L or C_L meets this tolerance.
If the whole finite-period row estimate is used, include the
actual log² bound in this budget, not silently omit it.

For the actual finite conditional generator, alternatively
 U_F(t) = [E_p (int exp(-2t lambda) d eta_(F,p)(lambda))²]^(1/2),
eta_(F,p)=spectral measure of A_p at F_p. This is an exact
positive-measure characterization, not physical transfer spectrum.
Minkowski gives a sufficient bound on the L2-over-pins cumulative
low-band mass, with integration of the exponential. Explicitly
E_p[eta_(F,p)([0,u])²]^(1/2) <= B_L (L u+L/n)^(2p0) on [0,1],
where n must satisfy n>=c d_* for the reveals to which this bound
is applied (or remove the finite-size floor entirely), and B_L
includes the required |h|/beta amplitude, implies the preceding
relaxation at t=O(d_*) up to its finite-size floor and exponential
tail. A floor using only a fixed spatial circumference is NOT
sufficient for points separated by an arbitrarily long original-time
history; no such replacement is made here. This follows by the positive Laplace identity
int e^-2tλ d eta=2t int_0^infty e^-2tu eta([0,u]) du
and the triangle inequality in L2(pin marginal).
A corresponding conditional score spectral estimate would
suffice. Finite strictly positive conditional density removes
the exact centered zero eigenfunction but provides no uniform
low-band estimate. (R) is also only sufficient, not necessary:
a distant correlation can vanish without either observable relaxing
quickly under this auxiliary sampler.

## 5. Actual temporal limits and overlap

All interpolation identities and finite-period bounds are directly
on the genuine conditional finite law, including complete finite
plane histories. A uniform finite even original-time profile
suffices for v12 by the existing finite-plane martingale and
variational liminf passage to the stationary full history. When
instead proving the conditional relaxation premise for each fixed
finite reveal set in stationary limsup, hold its geometry fixed
at fixed spatial volumes, pass bounded local conditional covariance
ratios using the positive compact original-time transfer kernel
as checked in v10/v11, and use actual stationary source moments;
the uniform assumed bounds must then hold over stationary finite
windows and exhausting deterministic reveal orders. No unjustified
limit of *infinite-dimensional* heat-bath inverse is required.
The full-history projection limit is ordinary L2 martingale
exhaustion. Original-time and auxiliary sampler time remain
separate, as do continuum and fixed-volume stationary limits.

Prior overlap: v10 audio f4214dfa clock-only propagation and actual
stationary L2 amplitude; v11 compute 744444ff raw Haar score moment
and forest/chain reduction. Count those inherited ingredients
once. Distinct here is interpolation of the **actual partially
pinned chord covariance**, with only local score/source support
update terms, single-refresh coupling, and residual conditional
source/score relaxation statistics averaged in the required actual
pin marginal. It handles dense cycles where degree-two chain
spread fails; it does not prove those unknown relaxation statistics
decay. This is an alternate precise gate, not a stronger unconditional
result than the teacher target.

RED: actual uniform conditional source- or score-specific relaxation
low frequencies, with the required cutoff budget, remain unresolved.
No physical-time transfer gap, spatial clustering, higher CT,
continuum construction, or Clay mass gap claim. Teacher supplied
only problem; independent worker selected and proved this method.
