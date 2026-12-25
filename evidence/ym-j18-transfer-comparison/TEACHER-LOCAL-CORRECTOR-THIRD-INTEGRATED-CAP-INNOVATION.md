# V17: genuine third innovation on the canonical two-step residual by integrated cap curvature
Author: Uncle Ted.

Independent attack on exact learned v17 problem-only directive
`401c0810a8b3fda1116c3f29ee74b9e7bc923774`,
decision blob `ced38edad3a2af08896eb42fbf5283392b97c58a`.
Technique: start from the independently verified canonical
second-step residual E_i E_e F, explicitly retain its two
normalized local integrations, choose an outer parallel edge
whose variation affects the inner response but not the second
integration's law, and transfer positive local response
curvature through the second integration using its actual vMF
concentration. This proves a genuine third fixed fractional
variance gain at sufficiently weak coupling uniformly spatial
volume. No arbitrary iteration, unknown shell predictor,
assumed auxiliary gap, native Lean proof or training.

## 1. Canonical branch only and exact local geometry

Use actual stationary unpinned SU(2) Wilson raw mu at finite
nondegenerate dyadic spatial periods >=4, original Euclidean
time stationary limit at each fixed torus, beta sufficiently
large. The actual pure free exterior source i, preferred
a_0 among six unit staples a_j, paired mgf M=M_i(h),
F=M-E_mu M and fixed real |h|<=r are exactly those of the
directive. Relabel directions so source i is positive direction
1 at x, preferred side +2. Let e be opposite raw parallel
edge at x+e_2, as in all verified first-step notes.

The canonical second update is the original raw source edge
i, *not* our alternative transverse or audio same-side second
edges. We use only r_1=E_e^mu F, r_2=E_i^mu E_e^mu F
as established in the compute second-step note
`bad9dead0590371cd2be02e9ce8d5e3227b2c70b`,
TEACHER-SECOND-INNOVATION-AFTER-OPPOSITE-EDGE.md.
Write q=U_i, B=sum other five source staples, b=B/|B|
when |B|>=4 (use that note's bounded covariant direction
choice outside good region). T is the orthogonal quaternion
map from raw U_e to a_0, fixed by the two transverse links
of the preferred plaquette and independent of raw q,e.
The other five e-staples transported by T sum to C; the
remaining e-staple containing q maps to q, because the
actual shared plaquette real trace is q dot a_0. Thus
the true e conditional integrated in a_0 coordinates is
vMF field beta(C+q). C,b are independent of raw q,e.
For all orientations the shared-plaquette sign is positive
by matching normalized preferred trace; left/right/inverse
maps preserve Euclidean dot products.

That canonical verified note gives the actual integrated
leading changed response and error:
 T_beta(q)=1-m(beta|C+q|) b dot(C+q)/|C+q|,
 r_1=(25 h²/(108 beta))(T_beta-E_mu T_beta)+rho_1,
 ||rho_1||_{L²(mu)}<=C_r |h|² beta^-3.                   (1)
At zero field take continuous mean zero. Here m is exact
radial mean on unit S³ vMF. This follows from the checked
preferred conditional defect expansion and actual one-link
integration E_e, not reapplying original source dependence.
The second operation in this branch is E_i, and both earlier
actual fractions are known. True near-field
||r_2||²<=Var_mu M<=C_r |h|⁴ beta^-4.

Choose f to be the parallel direction-1 raw edge at
x+e_2+e_3, with a third distinct coordinate axis 3
(if axes include original time, that direction is infinite;
otherwise periods >=4 ensure distinct coordinates).
This f belongs to exactly one e-staple among the five
constituting C, in transverse +3 side. It is outside the
original i six-staple support, so B,a_0, and the original
i conditional Wilson field B+a_0 are independent of f.
The map T is also independent of f. Split C=D+v, where D
sum of remaining four transformed e-staples and v is the
single transformed e-staple containing f. Neither D nor
b nor a_0 depends on f. The map from raw U_f to v is
orthogonal unit quaternion left/right multiplications
(and inversion if needed) followed by T, hence transports
the actual raw conditional f-vMF to a vMF of identical
strength kappa_f=beta |H_f| and unit axis z. All geometric
claims are local on the nondegenerate lattice; f is not
one of the canonical first two edges. It happens to be
an alternative second-edge choice in another proof, but
we do not apply that other result here. We prove the gain
on the exact canonical E_i E_e residual.

## 2. The true twice-integrated scalar

Under E_i, conditional on all other raw coordinates, q
has actual vMF density with field beta(B+a_0), with strength
kappa_i=beta|B+a_0| and center u=(B+a_0)/|B+a_0|,
arbitrary choice of direction at cancellation. This is
the genuine raw i kernel and involves neither f nor the
variable v it transports, because f lies outside i's
staple support. It may depend on the raw e value through
a_0, as it must after alternating updates. Therefore after
integrating q the exact changed leading scalar is
 G_beta(v)=int_{q in S³} T_beta(q,v) d lambda_i(q),
 T_beta(q,v)=1-m(beta|D+v+q|) b dot(D+v+q)/|D+v+q|.
Here lambda_i is the actual normalized local i-vMF with
its other raw coordinates fixed; **the integration
measure is constant as v varies**, which is essential.
G_beta may depend on e again via lambda_i; this is not
idempotence of independent projections.

Apply actual E_i contraction to (1), and preserve true mean:
 r_2=(25 h²/(108 beta))(G_beta-E_mu G_beta)+rho_2,
 ||rho_2||_2<=C_r |h|² beta^-3.                            (2)
This identity acts on the exact canonical r_2, not the
v15 source nor the alternative second-transverse residual.

## 3. Actual high-probability conditional parameter event

Define an actual low-defect event that all elementary
plaquette deficits incident to i,e,f are <=epsilon_0, a
fixed small positive number. The finite union has true
probability >=1-C/(epsilon_0 beta) by verified stationary
first moments E d_p<=C/beta uniform in spatial geometry.
Each unit staple differs from its actual link by squared
quaternion chord length 2d_p. Therefore on this event:

- |B|>=5(1-epsilon_0)>=4, b unit and O(sqrt(epsilon_0))
  close to actual q; preferred a_0=T(U_e) also within
  sqrt(2epsilon_0) of actual q. Thus dist(a_0,b) small,
  and u is close to b, kappa_i>=3 beta.
- Each of the six transported e-staples is within
  sqrt(2epsilon_0) of actual a_0=T(U_e), so the four
  making D obey |D-4b|<=C sqrt(epsilon_0), |D|>=7/2
  for sufficiently small epsilon_0.
- The actual v is one transported e-staple and close to
  a_0. The actual f conditional center normalized H_f
  is close to actual U_f, with |H_f|>=5; transport to
  v coordinates gives z close to v and hence b, and
  kappa_f>=5 beta.

Choose fixed small tolerance delta>0 (specified below by
compactness). Take epsilon_0 small enough that the above
errors are <=delta. Thus the **parameter event**
 E={ |B|>=4, dist(a_0,b)<=delta, |D-4b|<=delta,
     |D|>=7/2, dist(z,b)<=delta, 5 beta<=kappa_f<=6 beta }
has actual probability >=1-C_delta/beta, at least 1/2
for large beta. Every quantity in this event is independent
of the raw f variable: B,a_0,D,b do not use f,
the conditional parameters z,kappa_f are functions of
all raw links except f (may involve actual other values,
including q and e; that is permitted). We derived its
probability from the actual full raw law, using actual v
and q as intermediate alignment witnesses, without
conditioning all plaquette defects to be small or claiming
uniform arbitrary pin alignment. This permits averaging
the subsequent conditional-f variance inequality.

On E, u=(B+a_0)/|B+a_0| lies within the cone of b and
a_0, hence dist(u,b)<=delta, kappa_i in [3 beta,6 beta].
These are also f-independent parameters. All estimates
below use lambda_i at these exact given parameters.

## 4. Integrating local cap curvature through the first two updates

For s-like parameter D with |D|>=7/2 and q,v unit,
|D+q+v|>=3/2. Thus T_beta(q,v) is smooth in v, with
deterministic bounds on first/second sphere derivatives
uniform in all these parameters at large beta. The
underlying limiting scalar
 T_infty(q,v)=1-b dot (D+v+q)/|D+v+q|
has at aligned parameters D=4b, q=b, v=b,
 geodesic Hess_v T_infty= (1/36) times the unit sphere metric.
Indeed along unit-speed geodesic from b with x=cos theta,
T_infty=1-(5+x)/sqrt(26+10x);
second theta derivative at theta=0 equals 1/36. Rotational
symmetry gives every unit tangent. This is response
curvature, NOT the Hessian of the Wilson action.
By compactness and continuity, fix a small angular radius
a_*>0 and an allowed small delta so that, uniformly
|D-4b|<=delta and dist(q,b),dist(v,b)<=a_*,
Hess_v T_infty>=c_*>0. Shrink all radii if needed.
On full q,v unit sphere with |D|>=7/2, Hess norm bounded
by a finite constant (D norm <=4, actual parameter).

The exact vMF radial function obeys m(k)-1=O(k^-1),
m'(k)=Var(x_radial)=O(k^-2), m''(k)=E[(x_radial-m)^3]
=O(k^-3) for k>=1 by prior deterministic radial defect
moments E(1-x)^j<=C_j k^-j. Differentiating denominator
norm D'=|D+q+v|>=3/2 yields bounded sphere derivatives
in v, with derivatives of beta D' at most C beta.
Thus exact T_beta-T_infty has C²-in-v norm O(beta^-1)
uniform over q,v and E values (this uses separation of
the local field from cancellation, not boundedness of a
conditioned many-body source). For sufficiently large beta,
Hess_v T_beta>=c_*/2 when both q,v in the small cap, and
its negative side globally bounded by -C_* metric.

For fixed E parameters, take delta<=a_*/2 so u close
to b. Under the **true** i-vMF lambda_i with kappa_i>=3beta,
P_lambda_i(dist(q,b)>a_*)<=P(dist(q,u)>a_*/2)
<= E_lambda_i(1-q dot u)/(1-cos(a_*/2))
<=C_(a_*)/beta
by the exact radial first moment. Thus bounded local
response derivatives allow differentiation under the actual
finite compact q integral; the q measure is independent
of v. For all v in dist(v,b)<=a_*,
 Hess_v G_beta
 = E_lambda_i Hess_v T_beta
 >= [(c_*/2)(1-C/beta)-C_* C/beta] metric
 >= c_G metric >0                                         (3)
for sufficiently large beta. This is the crucial new
step on **r_2**: the cap lower bound survives the second
actual conditional integration with its explicit concentration.
No independent approximation of q or determinant replacement
and no Hessian lower bound on an entire good Wilson action.

## 5. Third genuine local innovation via actual f-vMF

Now condition on all raw links except f in the event E.
Let v=exp_z(theta omega), omega uniform on unit transverse
S², actual radial u_rad=1-cos theta vMF of strength
kappa_f in [5 beta,6 beta]. Since dist(z,b)<=delta,
all geodesics from z for theta<=a_*/2 stay inside
the cap of (3) if delta<=a_*/2. Let
 bar G(theta)=E_omega G_beta(exp_z(theta omega)).
Its first derivative at theta=0 is zero by tangent
angular symmetry. Its second derivative is average
actual geodesic Hess at unit tangent, >=c_G in this cap.
Hence bar G(theta2)-bar G(theta1)>=
(c_G/2)(theta2²-theta1²) for theta2>=theta1 within cap.

Actual density of u_rad in [0,2] is proportional to
exp(-kappa_f u_rad) sqrt(u_rad(2-u_rad)). As in prior
checked single-link variance calculations, both intervals
I1=[1/(4kappa_f),1/(2kappa_f)] and
I2=[1/kappa_f,3/(2kappa_f)]
have probability bounded below by a universal positive
constant (integral denominator <=C kappa_f^-3/2 via
Gamma bound; each numerator >=c kappa_f^-3/2 by scaling).
They both lie within theta<=a_*/2 for large beta.
The derivative of theta² with respect to u_rad is
2theta/sin theta>=2, so their bar G ranges separated
by at least c_G/(2kappa_f). Two independent copies of
this actual conditional radial law and total variance over
angular/ radial variables give
 Var_f^mu(G_beta) >= Var(bar G(theta)) >=c/kappa_f²
 >=c' beta^-2
on E. Average true exterior f distribution, P(E)>=1/2:
 **||(I-E_f^mu)G_beta||_2²>=c_3 beta^-2.**                (4)
This is a local actual variance lower bound of the twice-
integrated response, not a bound for reapplying projection
to r_1 or F.

Apply orthogonal projection difference Q_f=I-E_f^mu
(norm<=1, annihilates constants) to the true r_2 expansion (2).
Then
 ||Q_f r_2||_2 >=(25 |h|²/(108 beta)) sqrt(c_3)/beta
                      - C_r |h|² beta^-3
                 >=c_r |h|² beta^-2                      (5)
for sufficiently large beta>=beta_3(r) fixed, uniform
over allowed volume/source geometry and h (h=0 trivial).
No unknown outside-shell conditional mean is used.

## 6. Exact third conditional difference and controlled locality

Use precisely U_f=E_i^mu E_e^mu(M_i(h)-1), a bounded,
gauge-invariant local function obtained by two known
positive compact normalized one-link quadratures. It
requires no unknown global centering scalar; subtract
E_mu(M-1) only in r_2 as defined in the problem. Its support
contained in original stencil plus e halo plus i halo,
independent of R (i halo already present in original
stencil except possibly i itself). Then
 r_2=(I-E_f^mu)U_f+r_3,
 r_3=E_f^mu E_i^mu E_e^mu F
holds exactly. The final integration adds at most the
fixed six-plaquette halo of f. For every allowed mixed
or saturated Lambda_R containing that entire fixed
three-update halo, the three corrector terms are supported
inside and their conditional differences vanish upon
outside Lambda_R projection by the tower property.
Gauge equivariance of actual Haar vMF conditional
integrals preserves gauge invariance; no gauge coordinates
chosen and no truncation tails.

Orthogonality and the actual source variance upper bound yield
 ||r_3||²=||r_2||²-||Q_f r_2||²
 <=||r_2||²-c_r² |h|⁴ beta^-4
 <=(1-eta''_r)||r_2||²,                                   (6)
where eta''_r=min(1/2,c_r²/C_r)>0 uses actual
||r_2||²<=Var M<=C_r |h|⁴ beta^-4. Uniform in spatial
volume and fixed bounded source at sufficiently weak
coupling; no strict constant for small beta claimed.
This proves the exact requested third local gain on
the canonical branch. Prior alternative second-edge
proofs have not been composed as additional steps.

## Remaining gate and credit

The prior v16 compute canonical second-step proof supplies
(1), actual raw geometry of q and first conditional
integration. The true vMF cap lower-variance argument
and ingredient moment bounds were used in multiple
v16 alternative second proofs, including our transverse
note 521770b7; count that second milestone only once.
Here the new actual step is differentiating the **twice-
integrated** response past the genuine second integration
whose law is independent of the next candidate, controlling
the integrated cap curvature by its actual vMF tail, and
subtracting a true third local conditional difference on
r_2 itself. If other workers derive alternative third
steps, count the substantive third milestone once.

After E_f the local dependence can change again, and the
independence of a chosen next field from previous integration
laws cannot be assumed for arbitrary growing update
sequences. No invariant residual family with repeatable
fraction, support and error tracking has been established
here. Three fixed steps do not imply an R^-q shell
residual, admissible A_L, inherited cutoff tolerances, or
any physical spatial decay, higher CT, physical-time gap
or continuum mass gap. RED is controlled iteration or
another noncircular uniformly decaying local construction.
