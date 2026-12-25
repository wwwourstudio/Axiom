# Independent audit: distance-compatible far forest and inverse harmonic residual score bound

Author: Uncle Ted.

Immutable source independently reviewed:
`4268ae2b5c9f4f1b146348333913787859b9435d`,
`TEACHER-RESIDUAL-CHORD-FAR-FOREST-INVERSE-HARMONIC.md`. Verdict:
ACCEPT the exact chosen-order geometry, analytic one-link estimate,
subextensive total and conditional shell-to-score implications.
Actual uniform far-shell decay and required cutoff remain RED.

## Far-prefix geometry and true conditional law

On each nondegenerate periodic plane graph take the two spatial
tangential axes and the original-time axis. At each lateral
coordinate move toward its antipode along a path on the cycle
whose circular distance from the chosen reference never decreases.
Doing this coordinate by coordinate reaches one common farthest
corner, maintaining every superlevel of the sum of coordinate
distances. Hence each nonempty vertex superlevel V_R is connected
(including singleton); the constant normal distance plays no role.
The induced edge set is precisely t_e>=R by min endpoint distance.
The metric differs from distance to the full fixed source stencil
by at most a fixed geometric offset; this is not claimed for
arbitrary multiple-hole source supports.

Kruskal descending edge weights is a maximal forest on the
superlevel graph once all edges of weight >=R have been processed.
Connectivity implies a spanning tree on that superlevel; accepted
edges never removed, so the final spanning tree restricts to
exactly that tree. The complement of this connected subtree in
a full tree consists of singly attached trees (two attachments
would make a cycle). The empty and singleton cases are harmless.
Reveal all forest links first and then nonforest links in descending
distance order. At a full weight threshold, the pinned graph is
exactly the far induced graph plus these singly rooted tree
branches. Gauge transformations identity on the far graph can
recursively set all outside tree pin values to any other assignment,
without touching far pin values. Every unpinned raw link is changed
by a Haar-preserving gauge transformation; actual Wilson action
and the true source are invariant. Thus the normalized conditional
mean cannot depend on these extra branch pins. This is not the
false assertion that arbitrary tree links joining two disconnected
cyclic components are invisible. The descending connected
superlevel construction is doing real work. Two planes are treated
separately and may contain winding far cycles.

Tower and martingale orthogonality give the stated far score
increment sum exactly: sum of Delta_e over all chords with t_e>=R
equals Var(E[M|far raw edge values]). Forest increments vanish
as in the prior shared gauge argument. Within equal weights all
increments nonnegative, so completion of the tie suffices.
This is a special deterministic order allowed by the directive,
not an arbitrary-order equality. A source box of halfwidth
floor((R-C)/4), with fixed margin for edges/source stencil, is
disjoint from far edges in the raw exterior-coordinate sense:
sum of four circular coordinate distances >=R implies at least
one coordinate far enough. Saturate short axes as in checked
v10 finite shell. Actual finite Wilson Gibbs specification and
nested projection contraction then bound far-prefix variance by
the true finite shell predictor variance. There is no conditioning
on fictitious Haar far loops or omission of normalizer. Far-prefix
sets and order may grow with temporal period; for each finite
period the exact inequality holds, and a uniform fixed-R limsup
of shell variances suffices. At fixed finite spatial periods,
the finite shell and its observable stabilize as original time
period tends to infinity and true local stationary density
convergence permits its variance limit. Full histories use
existing variational/cylinder passage. There is no attempted
enumeration from infinitely farthest link.

## Analytic inverse estimate

F=M-1 is nonnegative by the actual conditional-copy cosh identity,
is independent of all plane pins and zero identically when h=0.
For nonzero h and finite beta its conditional integral is positive.
Complexify successive invariant flow parameters at e; each moved
plaquette contains e or its inverse once. Quaternion multiplication
in the finite complexification has bounded operator norm along
these products by exp(sum |z_j|); the normalized scalar trace
functional is analytic (not complex conjugation). Fixed real
remaining links are isometries; difference to real trace is bounded
by C (exp(sum |z_j|)-1). Hence |S(z)-S(0)|<=C beta sum|z_j|
for at most six affected plaquettes and small sum. For sum|z_j|<=c/beta
choose c small so |exp(-(S(z)-S(0)))-1|<=1/2 uniformly.
Integrating against the positive real reference measure proves
nonvanishing denominator |Z(z)|>=Z(0)/2, and F>=0 independent
of e proves |Z_F(z)|<=C Z_F(0). This justifies the multiplicative
holomorphic bound |u(g(z))|<=C u(g) for every real earlier
pin configuration. No probability measure at complex parameters
is assumed.

Use a k-variable polydisc radii c/(k beta), one derivative per
parameter applied to ordered flow product. The ordered product
can be chosen to realize any fixed invariant differential word;
no field-dependent coefficients are differentiated. Cauchy gives
C(C k beta)^k u(g). Radius-one S³ Laplacian is sum of squares
of an invariant orthonormal frame; Delta^m is a sum of 3^m
words of length 2m, absorb 3^m into C^(2m). Therefore
|Delta^m u|<=C(C m beta)^(2m)u. Fixed finite dimension and real
conditional numerator/denominator justify smoothness throughout.

For harmonics lambda_l=l(l+2), Parseval gives low gradient
energy <=lambda_n Var_Haar u and high energy <=
lambda_(n+1)^(-(2m-1)) ||Delta^m u||².
Substitute the derivative bound and use lambda_(n+1) comparable
(n+1)^2, obtaining C(n+2)^2(C m beta/(n+1))^(4m)||u||².
Choose small constant c2 and m~c2 n/beta for n>=C beta,
giving exp(-c n/beta). This is the one-link sphere spectrum,
not a Wilson transfer spectral gap.

The exact true marginal Haar density bound ratio <=exp(12 beta)
follows from six plaquette action changes at most 2 beta each,
and normalization implies min>=exp(-12 beta), max<=exp(12 beta).
Variance about the actual conditional mean and energy comparison
give the stated conservative factor exp(24 beta) (using actual
max/min jointly could improve that conservative factor, but
is not needed for acceptance). Conditional Jensen under the
actual pin marginal gives E u²<=E F². With C_e=beta^-2 times
actual marginal gradient energy, exact bound
 C_e<=C exp(24 beta)(n/beta)^2[Delta_e+exp(-c n/beta) E F²].
Taking n proportional to beta log(e+E F²/Delta_e) for Delta_e>0
and sufficiently large constant makes remainder <=Delta_e;
Delta_e=0 separately makes u constant since smooth and positive
density. Hence the logarithmic inverse comparison follows.
For N finite reveals choose one n~C beta log(e+N); sum Delta_e
<=Var M<=E F² and N exp(-c n/beta)<=1 establish
 sum C_e<=C exp(24 beta) E F² log²(e+N).
Actual stationary finite windows have E F²=O(|h|⁴ beta^-4);
even finite-period source moment version includes log²(1+beta).
Order arbitrary for this total. This is subextensive but not
uniform in N; no spatial localization follows merely from it.

## Conditional shell implication and constants

Take chosen far order and n_e~C_a beta log(e+d/L), making
high remainder <=(1+d/L)^(-a) E F². If actual shell variance
<=B_L(1+r/L)^(-q), dyadic shells starting at R (or first
L-scale shell for small R) have increment tail <= the shell
bound at their lower radius, including fixed source offset.
Log²(e+d/L) grows by O(j+log(e+R/L))² over the jth bin; geometric
decay 2^(-qj) sums to stated C_q B_L(1+R/L)^(-q)log²(e+R/L).
Two planes have only three lateral dimensions, so number of
edges within full distance r bounded by C(1+r)^3 by periodic
minimal representatives; additive fixed support/normal offsets
harmless. With a>3 and log² absorbed by fixed eta>0, high band
tail <=C L³ (1+R/L)^(3-a+eta). Thus the exact conditional
summed score tail in source follows with exp(24 beta), and
choose s<q and a>s+3+eta for any s>3 when q>3. Subsequent
conditional PI has beta² exp(12 beta)/3, yielding conservative
beta² exp(36 beta)[B_L+E F² L³] cutoff prefactor as stated.
If actual shell q>3 were available it would already directly
control predictor variance; inverse estimate is a separate
score-transfer statement. For individual chord Delta_e<=far
shell at its distance minus fixed offset, so q>6 and fixed
2p between 6 and q absorb log² and give target pointwise
spatial power. It still requires B_L proportional to the
source amplitude with admissible cutoff constants. The
cutoff requirements are not established and no e^(24 beta),
e^(12 beta), L³ or log loss can be ignored.

## Credit and status

Prior forest-zero, conditional Haar PI and finite-shell predictor
were established in earlier checked v10/v11 results; count
once. The descending-distance spanning forest ensures exact
no-near-tree leakage of the far-prefix predictor, and the
positive analytic harmonic inverse estimate gives a genuinely
new subextensive total plus precise conditional shell-to-score
transfer. These are valid reductions, not a uniform weak-coupling
far-shell estimate. No actual spatial decay, all-order CT,
physical-time spectral gap, continuum construction or Clay mass
gap. No native Lean proof claimed in this independent analytic
review.
