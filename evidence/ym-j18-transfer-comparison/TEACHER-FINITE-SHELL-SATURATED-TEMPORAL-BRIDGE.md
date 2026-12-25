# V13: exact saturated spatial shell as a stationary temporal bridge
Author: Uncle Ted.

Independent attack on immutable learned v13 problem-only directive
`42cb2314123edbfa848bca8e8e55dd2bcbe04c5c`, exact blob
`069971862b8f29711af4d867e25501e4d0bd2109`. Technique: actual raw
lower-crossing gauge elimination, positive temporal-transfer bridge
and explicit fixed-spatial-volume Doeblin ratio. New quantitative
bound for the **fully spatially saturated** shell in the actual
stationary Wilson law. Its constants deteriorate with spatial volume;
it does not prove the v13 uniform estimate. Analytic result only,
no native Lean compilation or mass-gap claim.

## 1. Physical model and precise saturated window

Fix a nondegenerate dyadic spatial torus with N_s sites and three
periodic axes, beta>=2. Original Euclidean time is infinite in the
actual stationary limit at this fixed spatial volume. Let X_t be
all spatial raw links based at time t, and U_t all outgoing temporal
links t to t+1. Spatial configuration space is
Omega=SU(2)^(3 N_s) with normalized product Haar H. Write
V(X)=sum_spatial plaquette defects d_p, W(X,Y,U)=sum_temporal
plaquette defects spanning t,t+1, each d_p=1-ReTr U_p/2 in [0,2].
The local pure source M=M_i(h) is exactly the actual gauge-invariant
bare paired mgf of the teacher; it depends on the fixed finite
raw stencil, on some X_t and U_t within a central finite time block.
Choose fixed integers a0<=b0 containing this stencil and endpoints
of its temporal links. Fixed |h|<=r and actual stationary
Var(M)<=C_r |h|^4 beta^-4, inherited from v8/v9.

Consider the v13 outgoing-coordinate box Lambda_R with all three
spatial axes saturated and time based-link interval [ell+1,u-1]
around source, with ell<a0<=b0<u. This includes spatial X_ell+1
through X_u-1 and outgoing temporal U_ell+1 through U_u-1.
Its true exterior Markov data involve X_ell, X_u and the lower
crossing temporal U_ell (as well as outside links not meeting the
box, which cancel in the finite Gibbs ratio). There is no artificial
spatial seam. This is ordinary raw finite Gibbs shell, not
conditioning on an arbitrary gauge-fixed product boundary.

At every fixed exterior boundary value, perform a vertex gauge
transformation at inside time slice ell+1 with gauge values chosen
to transform each lower crossing U_ell(x) to identity:
g_(x,ell+1)=U_ell(x), gauges on all outside vertices identity.
This changes only integrated inside links and the fixed crossing
U_ell; outside spatial X_ell,X_u and other outside links are
unchanged. Haar, actual Wilson action and M are gauge invariant.
Hence both the local conditional numerator and denominator for the
source are individually independent of lower-crossing U_ell
at given X_ell,X_u. We may integrate that lower crossing with
Haar without changing the conditional ratio. Upper crossing
U_u-1 was already included. This uses the full spatial saturation:
no lateral exterior edges are changed by the inside gauge.
No claim of independence of raw temporal and spatial links
under the actual law. Therefore the exact shell predictor is the
true two-endpoint temporal bridge conditional mean given X_ell,X_u.

## 2. Positive transfer kernel and explicit quantitative ratios

For completeness the genuine integrated symmetric temporal kernel is
 K(X,Y)=exp[-beta (V(X)+V(Y))/2] int exp[-beta W(X,Y,U)] dH(U).
Each spatial slice has 3 N_s spatial plaquettes, each temporal
interval 3 N_s temporal plaquettes. Thus pointwise
 a=exp(-12 beta N_s) <= K(X,Y) <=1.
Time reversal and inversion of U preserve Haar and the real
plaquette trace, so K symmetric. This is positive continuous,
strictly positive on the compact space; the standard positive
Perron eigenfunction psi>0 and largest eigenvalue lambda>0
are those giving the genuine stationary original-time limit at
fixed spatial volume. Normalize int psi² dH=1. The exact
stationary Markov kernel and invariant law of spatial slices are
 P(X,dY)= K(X,Y) psi(Y)/(lambda psi(X)) dH(Y),
 pi(dX)=psi(X)² dH(X).
This follows also by the finite periodic transfer weights
prod_t K(X_t,X_(t+1)) and positive compact transfer limit.
Given the spatial-slice sequence, the temporal raw links on
each interval have the actual normalized density exp(-beta W)
relative to Haar, independently over intervals conditional on
the entire slice sequence. This is an exact factorization of
the original Wilson weight and not a new model. It allows
arbitrary bounded local observables of temporal links in the
central block, including the actual M.

Let I=int psi dH and nu(dY)=psi(Y)dH(Y)/I (reference for this
calculation only, NOT the physical exterior marginal nu of the
directive). The eigen-equation implies
 P(X,dY)/nu(dY) = K(X,Y)/(int K(X,Z)nu(dZ)).
So a<=P/nu<=a^-1 uniformly. Stationarity pi=int pi(dX)P(X,.)
gives a<=pi/nu<=a^-1, whence the exact pointwise bridge ratio
 eps=a² <= r_1(X,Y)=P(X,dY)/pi(dY) <= eps^-1.
This bounds the actual kernel relative to its invariant law,
not just convergence in total variation against selected tests.
At fixed N_s all quantities positive; no uniform-in-volume
spectral assumption. Put rho=1-eps in (0,1), Pi(X,dY)=pi(dY).
Q=(P-eps Pi)/rho is a Markov kernel with invariant pi. Since
Q Pi=Pi Q=Pi, for n>=1
 P^n = [1-rho^(n-1)] Pi + rho^(n-1) Q^(n-1) P.
The last product has density relative to pi in [eps,eps^-1],
because it is a probability mixture of the P rows. Therefore
 eps<=r_n(X,Y)<=eps^-1,
 |r_n(X,Y)-1|<=eps^-1 rho^(n-1).                           (1)
All identities can use continuous canonical kernel versions,
so no untracked exception at an endpoint. This quantitative
bound uses no actual physical mass gap, only finite-volume
strict positivity from the Wilson density.

## 3. Exact bridge-ratio bound preserving actual source variance

Let n=a0-ell>=1, m=u-b0>=1, and N=u-ell>=n+m.
In the stationary law, the raw central block C includes X_a0
to X_b0 and their intervening actual temporal links. Its
conditional law given endpoints X_ell=x,X_u=y has exact
density relative to the unconditioned stationary central-block
law
 w_(x,y)(C)=
   r_n(x,X_a0) r_m(X_b0,y) / r_N(x,y).                     (2)
To check (2), factor the Markov chain joint law into the left
transition P^n from x, stationary central transitions, and right
transition P^m into y; the pair-endpoint stationary density is
pi(dx) pi(dy) r_N(x,y), so divide. Local temporal link
conditionals within C are the same in both laws and cancel,
not discarded from the source. This holds also if the source
only needs one spatial slice. The gauge argument in Section 1
ensures this is precisely the original fully saturated raw
shell's conditional mean, not merely a bound about a
coarser conditional law that ignores extra exterior data.

Let k=min(n,m). By (1) and r_N>=eps,
 |w-1|
 <= eps^-1 [eps^-1 |r_n-1| + |r_m-1| + |r_N-1|]
 <= 3 eps^-3 rho^(k-1).
This coarse displayed constant is uniform over x,y and all
values of the raw central block. For F=M-E_mu M (actual
stationary mean), exact bridge prediction E[F|x,y]=E_mu[F(w-1)].
Cauchy gives
 |E[F|x,y]|² <= Var_mu(M) 9 eps^-6 rho^(2(k-1)).
Taking actual endpoint distribution, and independently using
conditional expectation contraction, yields the concrete
**true saturated-shell bound**
 Var_mu(P_R M) <= Var_mu(M) min{1, 9 eps^-6 rho^(2(k-1))}
 <= C_r |h|^4 beta^-4
     min{1, 9 exp(144 beta N_s)
                [1-exp(-24 beta N_s)]^(2(k-1))}.            (3)
Here k>=R-C with fixed stencil/halo convention once all three
spatial factors saturated. This is a bound in the actual
stationary Wilson model; no independence assumption about
the endpoint law, no conditional supremum of source amplitude,
and no replacement of the actual shell by independent Haar.
The geometric factor may be very weak (positive eps enormously
small). It is not a numerical estimate of the actual gap.

## 4. What the bound proves and what it cannot

For any fixed finite spatial torus and every fixed q>0, (3)
implies a polynomial saturated-shell bound as R increases,
for example with volume-dependent amplitude proportional to
 C_(r,q) |h|^4 beta^-4 eps^-6 [1+(L eps)^-1]^q
(after fixed stencil offsets), because rho^s<=exp(-eps s)
and sup_(x>=0) (1+x)^q exp(-c eps L x) is bounded by
C_q [1+(eps L)^-1]^q. It also gives triviality of the source
tail at each fixed finite spatial volume along these saturated
windows, with an explicit rate rather than qualitative
positive-transfer convergence alone. This is consistent with,
not evidence strengthening, the spatial periodic-limit source
tail criterion of earlier v10 726f6ad.

However N_s is the product of all spatial periods. When
spatial volume grows, eps=exp(-24 beta N_s) collapses and the
coefficient explodes. Neither this bound nor a finite-volume
Perron gap implies a volume-independent A_L. For boxes with
one or more unsaturated spatial directions, lateral shell
pins modify the true temporal conditional dynamics throughout
the box; the stationary homogeneous two-endpoint bridge
representation cannot simply be used. Those are precisely
the geometries required by v13 to bound spatially separated
sources. Even in saturated cases with N_s growing alongside R,
(3) need not decay on R. No quantitative mixing of arbitrary
lateral pins or actual spatial tail theorem is obtained.

Prior credit and overlap: positive temporal transfer and
finite-volume original-time stationarity were already used
throughout v9-v12. Earlier v10 726f6ad separately discusses
fixed-spatial-volume truncation of prescribed *plane histories*
using positive half kernels (not counted again). The present
specific finite-shell result is exact elimination of fixed raw
lower crossing under full saturation, endpoint bridge density
(2) for the true raw source, and explicit stationary
variance-preserving numerical scale (3). This is a special
geometry inequality, not an independent proof of the
physical spatial problem.

RED: v13 volume-uniform, cutoff-compatible A_L for all finite
shells and possibly saturated spatial dimensions, q>3 and
required real extrapolation tolerance. The actual bound (3)
does not meet that uniformity or inherited K_L budget.
No uniform spatial decay, physical-time mass gap, all-order
CT, continuum construction or Clay problem solution. Teacher
selected problem only; this bridge method is independently
worker-authored.
