# V15: explicit first actual local corrector removes a fixed fraction of neutral-source variance
Author: Uncle Ted.

Independent attack on actual learned v15 problem-only decision
`e0a1ed648a39eeced7765a180df17add09178734`, exact directive blob
`b6b5941a436ff5dc6b6911210af3d059c8674f5d`.
Method: choose the raw link opposite the pure source in its preferred
plaquette, use true one-link vMF variance and the checked local
neutral-source/plaquette relation. This constructs a nontrivial
explicit conditional-difference corrector with a strictly positive
fraction of the actual source L² variance removed uniformly in
spatial volume at weak coupling. It is a **first local step**, not a
distance-decaying residual or proof of the v15 target. No global
heat-bath gap, unknown shell predictor, density-of-range argument,
new native Lean proof or training used.

## 1. True raw source and chosen neighboring link

Use exactly stationary actual raw SU(2) Wilson mu_beta at fixed
finite nondegenerate dyadic spatial torus, beta>=2, original
Euclidean-time stationary limit, actual pure free exterior source
i from the directive. Let its chosen trace be A_i=q_i dot a_0,
where a_0 is preferred unit staple quaternion, other five unit
staples a_1,...,a_5. H_i=sum of six staples, all transform
with common endpoints. M_i(h) is the actual bare vMF
paired conditional moment-generating integral lifted unchanged
to raw mu, F=M_i(h)-E_mu M_i(h). |h|<=r fixed small real.
We use the known stationary source variance amplitude
 Var_mu M <= C_r |h|^4 beta^-4.
The selected link e is the link opposite i in the preferred
elementary plaquette (parallel to i at the opposite side of
that square, with reversal if orientation convention demands).
For the stipulated nondegenerate geometry, e belongs to that
one staple path for i, not any of the other five. Thus varying
raw e varies a_0 via left/right unit quaternion translations
and possible inversion; these are orthogonal linear maps on
the quaternion coordinates (inversion on unit SU(2) is
quaternion conjugation). The other raw links, including
 B=sum_(j=1)^5 a_j,
are fixed when e is changed. This uses the actual raw law:
even if e is not itself a pure free exterior link of the
marginal nu, its conditional law under raw mu is the true bare
Wilson one-link vMF. We do not replace it by its possibly
different conditional law under an integrated exterior model.

The event |B|>=4 is measurable without e. The actual source
link q_i has dot product with B equal to
 5 - sum_(other five incident plaquettes) d_p.
Since |q_i|=1, if |B|<4 then that sum of five nonnegative
deficits exceeds 1. The accepted stationary actual plaquette
defect moments (v8/v9, first moment O(beta^-1) uniform
geometry) and Markov's inequality give
 P_mu(|B|>=4)>=1-C/beta.                                  (1)
No assertion of conditional alignment at every fixed earlier
pin. Use beta sufficiently large so the probability is >=1/2.

## 2. Exact local preferred-plaquette conditional defect and monotonicity

Let d_pref=1-A_i be the actual preferred elementary
plaquette deficit when q_i is integrated. Define
 b_i=E_i^mu d_pref
(the true one-link conditional mean, a local function of the
source star's other links). On |B|>=4 set s=|B| in [4,5],
x=a_0 dot B/s in [-1,1], D=(s²+1+2sx)^(1/2).
The strength of the true source vMF is kappa_i=beta D,
and cosine of a_0 with H_i is c(x)=(1+sx)/D. The exact
vMF radial first moment m(kappa)=E_kappa(x_radial) gives
 b_i=1-c(x)m(beta D).
D>=s-1>=3, D<=6. Direct differentiation gives
 c'(x)=s²(s+x)/D³>=16*3/6³=2/9.
Also |c|<=1, kappa_i'(x)=beta s/D<=5 beta/3.
By the checked deterministic S³ vMF radial asymptotics
m(kappa)=1-3/(2kappa)+O(kappa^-2),
m'(kappa)=Var_kappa(x_radial)<=C/kappa² at kappa>=1
(the derivative is exact normalized-integral covariance).
Thus, uniformly over s in [4,5] and x in [-1,1],
 -b_i'(x)=c'(x)m(beta D)+c(x)m'(beta D)kappa_i'(x)
             >=1/9-C'/beta >=c_* >0                      (2)
for sufficiently large beta. Bounds independent of raw
pin values satisfying |B|>=4. This is monotonicity of the
actual preferred-plaquette conditional expectation as its
sole varying staple rotates relative to B; no claim that
source conditional moments are uniformly small for arbitrary
fixed exterior. For any x,x' in [-1,1], (2) implies
|b_i(x)-b_i(x')|>=c_*|x-x'| by integration.

## 3. An actual one-link conditional variance lower bound

Conditional on all raw links except e, q_e has genuine SU(2)
Wilson vMF law of strength kappa_e=beta |H_e|<=6 beta
since at most six unit staples. Its direction may be entirely
unrelated to B, or strength may be zero. The orthogonal
map q_e->a_0 preserves vMF strength and transforms its
direction. We need a lower bound valid in **every** projection
direction. For vMF on unit S³ of strength kappa, covariance
eigenvalues along the mean direction and its three transverse
directions are respectively Var_kappa(x_radial) and
E_kappa(1-x_radial²)/3. At large kappa the checked exact
radial density gives
 Var_kappa(x_radial)=3/(2kappa²)+O(kappa^-3),
 E_kappa(1-x_radial²)/3=kappa^-1+O(kappa^-2).
Both therefore >=c/(1+kappa)^2 for kappa above a fixed
threshold. For kappa in the remaining compact interval
including zero, the strictly positive smooth full-support
density makes every nonconstant coordinate variance positive;
the two displayed eigenvalues depend continuously on kappa,
so the same lower bound holds with a smaller universal c.
Consequently, in any unit quaternion direction and for any
true conditional e strength/direction,
 Var_e^mu(a_0 dot v)>=c/(1+kappa_e)^2>=c' beta^-2.          (3)
This needs neither a uniform lower bound on |H_e| nor
conditional alignment between the two neighboring staples.

On the e-independent event |B|>=4 compare two independent
replicas of the exact conditional e law with all remaining
raw links fixed. Variance is half the expected squared
difference. By (2) applied to their projected x values and
(3) at v=B/s,
 Var_e^mu(b_i)>=c_*² Var_e^mu(x)>=c'' beta^-2.
Average using actual previous-remaining-links marginal
and (1). With Q_e=I-E_e^mu the genuine conditional projection
difference, for beta>=beta_0 sufficiently large,
 ||Q_e b_i||²_{L²(mu)}=E_mu Var_e^mu(b_i)>=c_b beta^-2.     (4)
All constants are volume-independent and fixed local
orientation choices are equivalent by cubic relabeling.
This is a **lower bound on actual local innovation power**,
not a lower bound on shell prediction variance. A high
innovation is something a corrector can remove.

## 4. Explicit source corrector and true fractional gain

Use the already checked v9 actual local bare-source expansions
(de88929, TEACHER-NEUTRAL-SOURCE-PLAQUETTE-LOOP-BASIS-BOUNDARY,
Sections 2 and 3):
 Q_i=Var_i(A_i)
     = b_i/(3 beta) - 1/(24 beta²) + epsilon_i,
 ||epsilon_i||_{L²(mu)}<=C beta^-3;
 M_i(h)-1 = h² Q_i + eta_i(h),
 ||eta_i(h)||_{L²(mu)}<=C_r |h|^4 beta^-4.
These are **actual integrated** stationary error estimates,
including bad staple probability; their deterministic vMF
ingredients do not assume arbitrary conditional small fields.
The factors follow from true local conditional-copy Taylor
bound on M and vMF preferred-trace defect relation. In
particular Q_e kills all constants (including the unknown
global expectation), and is an L² contraction. Thus by
triangle and (4),
 ||Q_e F||_2 = ||Q_e(M_i(h)-1)||_2
 >= |h|²/(3 beta) ||Q_e b_i||_2
       - C |h|² beta^-3 - C_r |h|^4 beta^-4
 >= c_1 |h|² beta^-2                                    (5)
for beta>=beta_1 fixed large depending only r and universal
local constants. This holds uniformly for all allowed
h with h!=0 (h=0 trivial), source orientation and spatial
periods, no unknown variational solution.

Now choose explicit single corrector set I_R={e} and
 U_{e,R}=M_i(h)-1 (the exact known local source function,
 not its unknown centered mean). For any R large enough
that the fixed source star and chosen e are interior, this
is gauge invariant, bounded and supported wholly in Lambda_R.
The actual conditional projection E_e^mu U uses only the
one-link Wilson staple neighborhood of e and original
source support minus e, so its support is a fixed finite
halo independent of R; enlarge fixed interior allowance as
necessary. Gauge invariance preserved by Haar change of
variable at e. Define the actual explicit local residual
 r_R=E_e^mu(M_i(h)-1)-E_mu(M_i(h)-1).
The unknown scalar in the residual is precisely the target's
given centering, not any unknown conditional outside-shell
predictor. Exact local identity and orthogonality:
 F=(I-E_e^mu)U_{e,R}+r_R,
 ||r_R||²=Var_mu M-||Q_e F||².
Together with (5) and true upper amplitude,
 Var_mu M<=C_r |h|⁴ beta^-4,
gives for fixed eta_*>0 (e.g. min(1/2,c_1²/C_r)),
 **||r_R||² <= (1-eta_*) Var_mu M**,                       (6)
uniform in spatial volume, beta>=beta_1 and R admitting the
fixed stencil. This is a nonzero **actual** local corrector
gain of a definite fraction, not the empty identity U=0.
No training/Monte Carlo or fit produces (6). The proof
uses actual Wilson conditional integration and exact
conditional variance of a chosen link. As usual its
outside projection vanishes by nested tower because e
is interior. Hence also a fixed-factor shell contact
improvement, not a summable distance profile.

## 5. Limits, relation to prior work and the genuine remaining step

All moments above are actual stationary finite-spatial-volume
ones, with constants inherited uniformly from accepted
stationary plaquette and source moments. The local conditional
vMF laws and source support used in the proof are finite
coordinate specifications, valid directly in stationary mu
by the already checked v10 finite DLR passage. Any saturated
short spatial axes retain the stipulated nondegenerate
incidence, so the opposite-edge construction and finite
halo support are unaffected. No temporal or spatial mixing
or limit interchange is assumed.

Prior v9 provides the actual source/defect relation and
vMF asymptotics; prior v10 local corrector tower identity
also noted that source link i itself gives zero innovation
because M independent of q_i. Count those shared results
once. New content is the **different** neighboring raw
link e and proof of an actual uniform conditional-innovation
lower bound, giving positive explicit corrector gain rather
than merely transferring the problem to an unknown
Poisson inverse.

One cannot apply this fixed fraction repeatedly without
a new theorem: after E_e integration the residual depends
on a larger true local halo and is no longer the same
six-staple source function; the monotonicity proof for
b_i does not apply automatically. In particular projecting
again at e gives no further change since E_e is idempotent.
A sequence of distinct local differences achieving the
teacher's R-dependent residual would need further uniform
innovation or exact constructive identities on those
altered residuals. No rate q>3, no bound for all beta>=2
beyond the weak-coupling threshold, no A_L meeting inherited
real source cutoff/extrapolation, no conditional or global
auxiliary Gibbs gap, no higher CT, physical-time or
continuum mass gap proved. RED remains noncircular
multi-step localized residual contraction/shell prediction.
