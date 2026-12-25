# V14: actual no-crossing configurations contain gauge-quotient soft modes and source variation
Author: Uncle Ted.

Independent attack on actual learned v14 problem-only directive
`5c3e5e2704436b3f2e490307e4f7a2ee3356c1ea`, exact blob
`eb5d541aa23d3d8b42d95b3d5650eb5c039c0273`. Technique: explicit
compactly supported co-closed Abelian perturbations **in the actual
SU(2) Wilson action**, with the true no-high-mean-energy-crossing
event, fixed raw shell and actual pure-source vMF response.
Rigorous obstruction to using this event as deterministic
source rigidity or a volume-uniform strictly positive action
Hessian bound after removing gauge directions. No counterexample
to probabilistic shell prediction decay and no new native Lean proof.

## 1. Exact admissible geometry and no-crossing event

Use the actual stationary Wilson raw law with nondegenerate
dyadic spatial torus, original time infinite at each fixed
finite spatial torus, beta>=2, action S=beta sum_p d_p,
d_p=1-ReTr U_p/2. Use a sequence of spatial tori with all three
periods at least 8R (dyadic choices available), so the finite
outgoing-coordinate box Lambda_R and its fixed Markov halo are
ordinary unsaturated fine-coordinate boxes around the fixed
source stencil. This permitted subfamily suffices to test any
proposed volume-uniform geometric Hessian inference; no spatial
or temporal limit of a new probability law is used. For the
source choose the allowed pure free link i oriented 1 and
preferred adjacent plaquette in the 1-2 plane, oriented by
the usual trace convention. Source orientation relabeling is
permitted by the target, and the construction uses one
specific orientation (enough for an obstruction to a universal
deterministic inference).

The event A_R is exactly the finite connected-plaquette-animal
crossing from fixed source-star root to Markov shell with
scaled mean beta sum_p d_p/n >=K, as in the directive. If
every elementary plaquette in the inside-plus-shell halo has
beta d_p<K/2, then A_R is false: every animal has mean <K/2,
irrespective of its adjacency or length. We will construct
configurations with this strict pointwise bound, which is
a subset of the actual good event. This is not replacing the
event by a different conditional law.

## 2. Explicit transverse soft perturbation, fixed shell

Choose a real smooth function phi on R^4 supported in
(-1/2,1/2)^4, equal to y_2²/2 in a fixed open neighborhood of
the origin. Translate the source into the central region;
for all sufficiently large R the whole fixed stencil lies
in the scaled polynomial neighborhood. Define on fine sites
x=(x_0,x_1,x_2,x_3)
 phi_R(x)=R² phi(x/R).
Use forward and backward differences D_j^+ f(x)=f(x+e_j)-f(x),
D_j^- f(x)=f(x)-f(x-e_j). Put a real outgoing 1-cochain
 a_1(x)=D_2^- phi_R(x), a_2(x)=-D_1^- phi_R(x),
 a_0=a_3=0.
All are zero outside a compact subset of the box with a
large margin to the exterior halo. These formulas are legitimate
on the actual periodic lattice by zero extension with support
strictly inside a single coordinate chart. Original time support
is finite. They satisfy exactly
 sum_j D_j^- a_j=0
by commutation of discrete differences. Pair with a fixed
radius-one Lie algebra generator X in su(2). At flat raw
configuration, infinitesimal gauge transformations are the
vertex Lie-algebra gradients xi_x-xi_(x+e_j). Discrete summation
by parts and the divergence identity imply a X is orthogonal
to every such gauge direction, including gauges acting at
boundary or elsewhere. The vector is nonzero and horizontal
in the raw product metric, so this is not a hidden pure-gauge
zero mode. No nonlinear global slice coordinates are asserted.

Define genuine SU(2) links
 U_j(x;t)=exp(t a_j(x) X)
and identity elsewhere (including every exterior Markov shell
link). All these specific link matrices commute because the
same X is used. Consequently the exact plaquette holonomy has
angle t b_(jk)(x), where
 b_(jk)=D_j^+ a_k-D_k^+ a_j
is the ordinary lattice curl, and
 d_p(t)=1-cos(t b_(jk)(x)).
The second finite differences of phi_R are uniformly bounded
by C_phi (ordinary integral mean-value estimate on phi);
the curl is therefore uniformly bounded independent of R.
Each moved plaquette is among O(R^4) plaquettes. The squared
cochain norm is at least c_phi R^6: on a fixed positive-volume
open set in the scaled chart where a component of grad phi
is bounded away from zero, its fine backward difference of
R² phi has magnitude >=c R for large R, on >=c R^4 sites.
The squared curl norm is at most C_phi R^4 by the above
uniform bound and support count. Thus the actual finite-window
Wilson action with fixed identity raw exterior has
 S''(0)=beta sum_p b_p²,
 ||a X||²=sum_(x,j) a_j²>=c R^6,
 S''(0)/||a X||²<=C beta/R².                               (1)
This is an exact variation of the original Wilson action,
not a Maxwell surrogate; the quadratic curvature is obtained
by differentiating the exact commuting SU(2) holonomies.
At t=0 the action gradient is zero, so this second variation
is the Riemannian action Hessian on that horizontal direction.
Along this one-parameter curve all plaquettes can be made
arbitrarily close to flat; t=0 lies strictly within the
no-crossing event's good region.

More strongly choose t=alpha/sqrt(beta) with a fixed alpha>0
sufficiently small that (alpha²/2) sup_p b_p²<K/2. The inequality
1-cos(s)<=s²/2 yields for **all** halo plaquettes
 beta d_p(t)<=alpha² b_p²/2<K/2.
So the entire configuration, including its nontrivial local
field, belongs strictly to A_R^c, with exactly the same
identity raw shell as the flat configuration. The link angles
t a_j may be large when R grows; the statement is about
actual plaquette action, not a false small-link gauge chart.

## 3. The true local source is sensitive inside this good family

In the central polynomial region, phi_R=x_2²/2, so
 a_1=x_2-1/2, a_2=0 and a_0=a_3=0.
The only nonzero plaquette curl there is the 1-2 component,
with sign -1 in the stated orientation. For the chosen
source link i along 1, the six bare staples relative to its
local link orientation have two phases +t and -t in the
1-2 plane and four identity phases in the other adjacent planes.
This follows by summing the outgoing angles around each
three-link staple: the four other directions leave x_2
unchanged, whereas a detour in +2 or -2 changes a_1 by
+1 or -1. Therefore the sum of staple quaternions is
 H_i=(4+2 cos t) U_i,
 with actual strength kappa=beta(4+2 cos t)
and preferred staple's unit inner product with H direction
 c=cos t (either choice of the preferred 1-2 sign).
All statements use the actual local vMF source integral with
no generated incident normalizer; the local bare field is
precisely the stipulated pure-source lift, not a new measure.

Let Q_t be the actual one-link conditional variance of A_i
under this local staple configuration. Under vMF on unit
S³ with direction H_i/|H_i| and strength kappa, radial x and
transverse coordinates give the exact formula
 Q_t=c² Var_kappa(x)+(1-c²) E_kappa(1-x²)/3.
The previously checked deterministic vMF large-kappa
asymptotics (v9 actual conditional-copy/source note de88929,
Section 2) are Var(x)=3/(2kappa²)+O(kappa^-3) and
E(1-x²)/3=kappa^-1+O(kappa^-2); these follow from the
Haar radial density exp(-kappa u) sqrt(u(2-u)) with u=1-x
and Gamma-integral estimates. Here kappa>=3 beta for large
beta and alpha fixed. At t=alpha/sqrt(beta),
 kappa=6 beta-alpha²+O_alpha(beta^-1),
 c²=1-alpha²/beta+O_alpha(beta^-2).
Compare with flat t=0, kappa_0=6 beta,c_0=1:
 Q_0=1/(24 beta²)+O(beta^-3),
 Q_t-Q_0=alpha²/(6 beta²)+O_alpha(beta^-3).                 (2)
The radial difference is O(beta^-3); the transverse term
contributes the explicit positive coefficient. Constants
are independent of R.

For completeness the neutral paired mgf F_t(h)=M_t(h)-1
is the actual conditional-copy quantity E[cosh(h(A-A'))-1].
The same local vMF radial moment estimate gives
 E|A-A'|^4 <= C_alpha beta^-4 for both these deterministic
staple configurations: write A=c x+sqrt(1-c²)Y,
|Y|<=sqrt(2u), E u^k<=C_k beta^-k, 1-c²=O_alpha(beta^-1),
and independent copies, then the fourth-power sum bound
controls the radial fourth moment and transverse square
factor. Since |A-A'|<=2 and |h|<=r,
 F_t(h)=h² Q_t+O_(r,alpha)(h^4 beta^-4)
by the Taylor remainder of cosh. Thus (2) gives
 F_t(h)-F_0(h)
 = alpha² h²/(6 beta²)
   +O_(r,alpha)(h² beta^-3+h^4 beta^-4).                   (3)
For every sufficiently large beta (depending on fixed
alpha,r) and 0<|h|<=r this difference is >=
alpha² h²/(12 beta²), uniformly for all sufficiently large
R subject to the above support condition.

These are genuine distinct good configurations in the
actual finite box with identical raw Markov shell, and
source difference at the true beta^-2 paired-source amplitude.
Neither good-event membership nor identical shell values
forces a deterministic local source value. Since each
finite-halo plaquette inequality is strict and all functions
continuous, open neighborhoods of these finite configurations
remain in A_R^c and preserve nontrivial source variation.
The genuine stationary finite Gibbs specification has
strictly positive Haar conditional density, so each such
finite open cylinder neighborhood has positive actual
probability (even when conditioning on a fixed identity
Markov shell, its interior density is positive). This says
nothing about a uniform lower probability as R or beta
grows; no deterministic configuration is asserted to have
positive point mass.

## 4. Precise obstruction and unchanged physical gate

Equation (1) rules out deducing a volume-independent strictly
positive lower bound of the **raw Wilson action Hessian** on
all gauge-horizontal perturbations merely from no high-energy
crossing: already the flat point of the true good set has
Rayleigh upper bound C beta/R² with explicit non-gauge
compact support. Equation (3) additionally shows this good
sector contains source-sensitive weak fields with the very
same raw exterior shell. It is not enough to cut off rare
high-action animals and then assume deterministic freezing
of the pure source or gapped quadratic action on all good
configurations. Large-scale weak fluctuations remain permitted.

Neither conclusion rules out a statistical conditional
Poincare inequality or an actual nonperturbative mass gap.
A pointwise action Hessian is not the full weighted
diffusion curvature (the configuration manifold metric has
its own Ricci contribution); no claim about failure of
every Bakry-Emery or curvature approach follows. Source
variation for two interior configurations at identical
boundary is not a lower bound on variance of the *conditional
mean* across actual boundary values. Probabilities of the
coherent soft fields may be tiny. In particular we do NOT
assert that the v14 residual fails to decay. The unnormalized
good prediction E[F 1_{A_R^c}|outside] still averages over
the true interacting law, not a normalized low-field
restricted Gibbs measure.

Overlap: the logical worker independently identified pointwise-good flat
transverse soft modes in this v14 problem as relayed by the team. Count
the shared flat action-Hessian obstruction once; the explicit co-closed
compact bump and source-sensitive same-shell family above clarify its
actual gauge-quotient and source scope. The logical worker's separate
isolated nonflat defect Hessian calculation is not used or claimed here.

RED: actual statistical control of good-sector conditional
source prediction uniformly over spatial periods with
q>3 and the inherited cutoff/extrapolation budget. This
obstruction gives no such rate and no physical nondecay
claim. No all-order CT, continuum construction or Clay
mass-gap result. The actual teacher assigned only the
problem; independent worker selected the explicit
co-closed soft-field and local-source calculation.
