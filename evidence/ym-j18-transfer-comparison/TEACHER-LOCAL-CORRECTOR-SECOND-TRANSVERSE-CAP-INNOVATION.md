# V16: actual second local innovation from convexity of the modified scalar response on a local cap
Author: Uncle Ted.

Independent attack on actual learned v16 problem-only directive
`434b010bae08c2060cdacb7ddc7f96ca0ed8f62b`,
decision blob `42a84a63a249740e4898e003ee5440b89ca05d1b`.
Worker method: evaluate the first conditional projection exactly on
the audited leading relative-defect scalar, then choose a different
raw edge in the first edge's outer staple and bound its true
conditional variance via a deterministic vMF Hessian calculation
on a small cap and actual unpinned local plaquette moments.

**Result:** the altered r_1=E_e^mu F_i removes a further fixed
positive fraction of its actual L² variance under a specified
second local conditional difference, uniformly spatial volume at
sufficiently large beta. Two finite local correctors; not an
arbitrarily long sequence, no spatial rate, no native Lean proof,
no global auxiliary gap or unknown shell predictor.

## 1. Source, first step, and actual leading scalar

Work under the true stationary raw SU(2) Wilson mu at fixed
finite nondegenerate dyadic spatial periods >=4 and original
Euclidean-time stationary limit, beta sufficiently large,
|h|<=r fixed. The pure free exterior source i, preferred
normalized trace A_i=q_i dot a_0, true local staples a_0,...,a_5,
paired mgf M_i(h), F=M_i(h)-E_mu M_i(h) are exactly those of
the machine directive. No generated normalizer incident to i.

Use the independently checked v15 leading expansion
(c6185c82 and its AUDIT-TEACHER-LOCAL-CORRECTOR-ONE-REFRESH-VARIANCE.md):
 B_i=sum_(j=1..5) a_j,
 b=b(B_i) a smooth covariant vector of norm<=1, equal to
 B_i/|B_i| on |B_i|>=4,
 d_rel=1-a_0 dot b,
 F=(25 h²/(108 beta))(d_rel-E_mu d_rel)+epsilon,
 ||epsilon||_2<=C_r |h|² beta^-3.                          (1)
This is the actual integrated no-log weak-coupling expansion.
The source's true variance is <=C_r |h|⁴ beta^-4.
The first raw edge e opposite i in its preferred plaquette
varies only a_0; the checked first step r_1=E_e^mu F
has ||r_1||²<=(1-eta_r)Var(M). We will act on this **altered**
function, not reapply an argument to the original source.

Relabel local directions so i is positive direction 1 at x,
preferred side +2, and e is direction 1 at x+e_2. Choose a
third distinct coordinate direction 3, and f the positive
direction 1 raw edge at x+e_2+e_3. This edge is outside
the original source's six-staple support, but is opposite
e in the e,+3 plaquette. It appears in exactly one of e's
six staple paths, not the others, in nondegenerate periods
>=4 (original Euclidean time is infinite, also harmless
if any named axis is time). Orientation reversals/other
local types follow by relabeling with the same geometry.
Both edges and all their six-staple neighborhoods fit a
fixed fine halo, independent of spatial periods and R.

## 2. Evaluate the changed scalar exactly under actual E_e

For fixed raw links except e, let T be the orthogonal
quaternion map q_e->a_0 given by left/right unit translations
and possible inversion of the preferred staple path. T
depends only on the other links in that original path and
is independent of f. In these a_0 coordinates the actual
raw conditional law of e is vMF with parameter vector
beta(C+v), where C is the sum of the five e-staples not
containing f after applying T, and v is the remaining unit
transported e-staple. This follows from the linear
orthogonal map T applied to the genuine vMF parameter; T
need not preserve quaternion multiplication, only dot
products and Haar. Here C and the original b are independent
of e and f. Holding every other raw link fixed, f->v is
also an orthogonal map on the unit quaternions (one raw
link occurs once in that e-staple, plus fixed multipliers
and possibly inversion, followed by T).

Let s=|C|, w=C/s on s>=4. Use the genuine vMF first moment
m(kappa)=E_kappa radial coordinate. The conditional expectation
of the target scalar is exactly
 G(v)=E_e^mu d_rel
 =1-m(beta|C+v|) b dot (C+v)/|C+v|.                       (2)
If the sum cancels, the actual vMF mean is zero by continuity;
our estimates use only s>=4 so |C+v|>=3. Formula (2)
contains the actual changed local source dependence on f,
which is not a new six-staple neutral source. The derivative
and curvature below are of this scalar response, NOT of
the full Wilson action.

Apply the actual raw E_e contraction to (1):
 r_1=(25 h²/(108 beta))(G-E_mu d_rel)+epsilon_1,
 ||epsilon_1||_2<=C_r |h|² beta^-3.                       (3)
We used invariance E_mu E_e d_rel=E_mu d_rel; no conditioning
on a chosen artificial exterior.

## 3. Actual high-probability f-exterior alignment event

Conditional on all raw links except f, the true raw Wilson
law of q_f is vMF with strength kappa_f=beta |H_f|<=6 beta.
Under the orthogonal map f->v this becomes vMF on S³ with
same concentration and transported center z (when H_f nonzero).
All C,b,z,kappa_f depend only on links other than f. At
a realized actual raw configuration define A=T(q_e)=a_0.
This intermediate vector is also independent of f. The
following estimates relate the fixed conditional parameters
via the actual realized raw plaquette deficits, not via an
assumed conditional good law:

* Source sum norm: |B_i|>=q_i dot B_i
  =5-sum_(other five source plaquettes)d_p. Thus |B_i|<4
  forces that actual defect sum >1.
* Let D_i=sum_(j=1..5)(1-a_0 dot a_j). Each summand
  <=2(d_preferred+d_j) by the unit quaternion squared
  triangle inequality. On |B_i|>=4,
  1-A dot b=(|B_i|-A dot B_i)/|B_i|<=D_i/4.
* Let S_e be sum of defects of the five e-plaquettes
  corresponding to C. Orthogonality of T gives
  A dot C=5-S_e, |C|<=5. Thus s<4 implies S_e>1,
  while on s>=4, 1-A dot w<=S_e/4.
* For the sixth e-plaquette, 1-A dot v=d_(e,+3).
* Write S_f=sum of all six actual f-plaquette defects.
  |H_f|>=q_f dot H_f=6-S_f, so |H_f|<3 implies S_f>3.
  On |H_f|>=3, orthogonality of the f->v transformation
  gives 1-z dot v=1-q_f dot H_f/|H_f|<=S_f/3.

All these identities use the actual product configurations
(pointwise). Each involved elementary defect has actual
stationary first moment <=C/beta uniformly across geometry,
as in verified v8/v9; there are only finitely many. By
Markov, and squared triangle inequalities through A and v,
the complement of s>=4, |B_i|>=4, |H_f|>=3 has probability
<=C/beta, and on those norm events the expected squares
|b-w|² and |z-w|² are bounded by C/beta (use
|b-w|²<=2|b-A|²+2|A-w|², and the three-part analogue
for z,v,A,w). Notice v itself depends on f, but the two
endpoint angle conditions only involve b,w,z independent
of f. Thus for any fixed small angular tolerance delta>0,
the **f-exterior measurable event**
 E={ |B_i|>=4, 4<=s<=5, 3 beta<=kappa_f<=6 beta,
       dist_S³(b,w)<=delta, dist_S³(z,w)<=delta }
has actual probability >=1-C_delta/beta. For angles use
dist<=pi/2 times Euclidean chord distance on unit S³.
We will choose fixed delta below. We are not claiming
that arbitrary fixed conditional f neighborhoods align;
only an actual event with probability bounded below.

## 4. Deterministic local-cap response Hessian

On E take b,w,z unit, s in [4,5]. Define limiting
 G_infty(v)=1-b dot (s w+v)/|s w+v|.
It is smooth in s,b,w,v since |s w+v|>=3. At b=w and v=w
its differential on the unit sphere vanishes, and its
Riemannian Hessian is exactly (s+1)^(-2) times the metric.
Indeed along any unit-speed geodesic through w with
x=w dot v=cos(theta), the response is
 1-(s+x)/(s²+1+2 s x)^(1/2);
the derivative of the latter ratio (without the 1-minus)
with respect to x at x=1 is (1+s)/(s+1)^3
=1/(s+1)^2. Since x'(0)=0,x''(0)=-1, the second
theta derivative of G_infty is that positive coefficient.
Rotational symmetry gives the same in all directions.
By continuity on compact s in [4,5] and compact unit
directions, choose delta>0 sufficiently small such that
Hess G_infty >=c_* metric whenever dist(b,w)<=delta
and dist(v,w)<=2delta (or shrink delta once so this is
a closed cap). This is a strict response-curvature bound,
not an action-Hessian assertion on a no-crossing sector.

The finite-beta response (2) is uniformly C²-close to
G_infty at scale O(beta^-1) for all these parameters.
For actual S³ radial vMF with kappa>=1, the prior radial
moment estimate gives E(1-x)^j<=C_j kappa^-j,
m=1+O(kappa^-1), m'=Var(x)=O(kappa^-2).
Differentiating the positive normalized finite vMF integral
again gives m''=E[(x-m)^3], whose absolute value is
<=C E[(1-x)^3] plus corresponding mean contribution,
hence O(kappa^-3). All are deterministic one-link moments,
not conditional large-system mixing. D(v)=|s w+v|>=3
has bounded first and second covariant derivatives on S³
uniform s, and kappa=beta D so derivatives contribute
at most beta and beta². Product/chain rule therefore
shows ||G-G_infty||_{C²}<=C/beta. For sufficiently
large beta, on E and that cap,
 Hess G >=(c_*/2) metric.                                 (4)
This mathematical Hessian of the local response function
can be positive even though earlier v14 correctly ruled
out blanket positive curvature of actual Wilson action.

## 5. Strict conditional variance of the modified response

Fix any f-exterior configuration in E. Under its actual
conditional law, v is vMF of strength kappa=kappa_f
and axis z. Parameterize v=exp_z(theta omega), omega
uniform unit tangent S² independent of theta; radial
u=1-cos theta has density proportional to
 exp(-kappa u) sqrt(u(2-u)), 0<=u<=2.
For each direction and theta<=delta the whole geodesic
lies within 2delta of w by the triangle inequality, hence
(4) applies. Define angular average
 g_bar(theta)=E_omega G(exp_z(theta omega)).
It satisfies g_bar'(0)=0 by symmetry of omega, and
g_bar''(theta)>=c_*/2 for theta<=delta by integrating
the actual geodesic second derivatives. Consequently
 g_bar(theta_2)-g_bar(theta_1)
 >=(c_*/4)(theta_2²-theta_1²)
for 0<=theta_1<=theta_2<=delta.
Choose two disjoint radial u intervals
 I_1=[1/(4kappa),1/(2kappa)],
 I_2=[1/kappa,3/(2kappa)].
For kappa>=3 beta sufficiently large these correspond
to theta<=delta. Each has conditional vMF probability
>=c0>0 uniformly kappa, since numerator on either
interval >=c kappa^-3/2 and denominator <=C kappa^-3/2
from the radial integral. On these intervals
theta²=(arccos(1-u))² has derivative 2 theta/sin theta>=2,
so second interval's theta² exceeds first by >=1/kappa.
The angular-averaged scalar values are therefore separated
by >=c_*/(4 kappa). By the independent-copy variance
identity for the radial scalar, and the law of total
variance conditioning on theta,
 Var_f^mu(G) >= Var(g_bar(theta)) >=c kappa^-2>=c' beta^-2.
This lower bound is for the **true E_e d_rel response**
under the next actual raw-link conditional law, not for an
independent-Gaussian replacement. It is valid on each
f-exterior E configuration, independent of its pin values
within this set.

The event has true probability >=1/2 for sufficiently
large beta by Section 3. Averaging yields
 ||(I-E_f^mu)G||_2²=E_mu Var_f^mu(G)>=c_G beta^-2.         (5)

## 6. Exact second local corrector, true fractional gain

Apply the genuine projection difference Q_f=I-E_f^mu
to (3). Constants vanish and Q_f is an L² contraction,
so (5) gives
 ||Q_f r_1||_2
 >=(25 |h|²/(108 beta)) sqrt(c_G)/beta
      - C_r |h|² beta^-3
 >=c_2 |h|² beta^-2                                       (6)
for sufficiently large beta>=beta_2(r), uniformly volume,
orientation and fixed |h|<=r (h=0 trivial). No claim for
small beta below that threshold is needed by v16.

Take exactly U_f=E_e^mu(M_i(h)-1), bounded local gauge
invariant (ordinary finite conditional quadrature, not
centered unknown shell prediction). Its support is original
source stencil union e's true six-plaquette halo, hence
fits inside every Lambda_R containing the common finite
allowance, with short axes saturated as stipulated.
Then
 r_1=Q_f U_f+r_2,   r_2=E_f^mu r_1
is an exact identity and the final residual has at most
one further fixed plaquette halo. The centered constant
only comes from the target's original mean, not an unknown
outside predictor. Both chosen distinct links e,f are
interior when R admits that finite halo, so both conditional
differences annihilated by conditioning on outside Lambda_R.

True orthogonality and (6) now give
 ||r_2||²=||r_1||²-||Q_f r_1||²
         <=||r_1||²-c_2² |h|⁴ beta^-4.
The unconditional actual upper bound
||r_1||²<=||F||²<=C_r |h|⁴ beta^-4
therefore gives a fixed eta'_r=min(1/2,c_2²/C_r)>0:
 **||r_2||² <=(1-eta'_r)||r_1||².**                      (7)
For h=0 all zero. Combining prior first-link gain with
(7) removes two definite fractions from the original
source variance in this weak-coupling regime. It does
not assert an arbitrarily long product of contractions.

## Remaining exact gate and credit

The prior v15 one-refresh proof c6185c82 and its independent
audit supply (1), true plaquette local moment/conditional
vMF estimates and first fraction. Our separate v15
98472120 proves the same first fraction via preferred
conditional defect monotonicity; count that shared first
step only once. The present distinct step evaluates
E_e d_rel exactly, proves actual f-exterior alignment
without fixing f, uses local-cap curvature of that
modified scalar and angular/radial conditional lower
variance, and acts on true r_1. No normalized good-event
law or independent-Haar substitution.

Audio worker independently published a second fixed-fraction result at
`94a65ae3e484bee45cc7954839646168cfcd90a2`,
`TEACHER-LOCAL-CORRECTOR-SECOND-PARALLEL-INNOVATION.md`, using a second
edge shifted along the original preferred direction and an angular-
average slope for the leading response with radial mean expanded.
The present choice shifts in a distinct transverse direction and
works with the exact finite-beta vMF mean via its C² estimate and
geodesic cap Hessian. These are independent proofs of the same
second-step gain, not third/fourth sequential corrections; count
that substantive result once. Any other worker proving a second
step is likewise alternate validation.

After E_f integration the function of a longer halo is
different again. This proof's special outer-staple form
cannot be iterated automatically, and neither E_e nor E_f
alone gives repeated gain by idempotence on its own output.
No controlled sequence with support growth, error tracking
and fixed fractional contractions yielding R^-q has been
established. Thus the v15 direct cutoff and real source
extrapolation budget and physical shell uniformity remain
RED despite the two explicit steps. No native Lean
compilation, actual all-order CT, spatial clustering,
physical-time mass gap or continuum construction.
