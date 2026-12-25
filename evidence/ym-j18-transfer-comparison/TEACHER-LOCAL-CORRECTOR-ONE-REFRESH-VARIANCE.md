# Teacher v15: constructive one-refresh neutral-source corrector with a uniform leading-variance reduction

Author: Uncle Ted.

Provenance: [actual learned v15 problem-only decision e0a1ed648a39eeced7765a180df17add09178734](https://github.com/wwwourstudio/Axiom/blob/e0a1ed648a39eeced7765a180df17add09178734/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v15/teacher-local-corrector-problem-decision.json). Independent method: actual local neutral-mark expansion in the direction of its preferred staple and a **lower** bound on genuine conditional scalar variance at an adjacent raw link. This constructs a finite local conditional difference that removes a fixed positive fraction of the actual source variance at weak coupling. It does not give a sequence of fractions for arbitrarily enlarged supports or the requested summable residual.

## 1. Actual law, stencil and next-link geometry

Use actual unpinned stationary raw SU2 Wilson μ at β≥2, finite nondegenerate dyadic spatial torus with stationary original Euclidean time. Let the actual pure free exterior source link i have unit oriented normalized plaquette trace A=q_i·a_0, a_0 one of the six actual unit staple quaternions, and H=Σ_(j=0..5)a_j. Its conditional law in the genuine exterior and its lift is the actual local vMF on unit S³ proportional to exp(β q_i·H); no generated selected-neighbor normalizer incident to i by assumption. The neutral source is M=M_i(h)=E_i e^{hA} E_i e^{−hA}, real |h|≤r fixed, and F=M−Eμ M. This M depends only on the local exterior staple links, not on q_i. All projections E_e below are genuine single-raw-link Wilson conditional expectations under μ, not independent Haar.

Choose the raw shifted parallel link e in the preferred staple a_0: if i has direction 1 and preferred transverse side +2, use the parallel link at x+e_2 in direction 1 (change axes/sign for other types). This edge occurs once in a_0 and in no other a_j of the six. The other staples a_1,...,a_5 do not depend on it. In nondegenerate periods ≥4 the shifted links/staples are distinct and all are within fixed source stencil. For fixed other raw links, a_0 as a function of U_e is a left/right multiplication and possibly inversion of a unit quaternion, an orthogonal bijection preserving Haar. The true raw conditional law of U_e is itself vMF with concentration κ_e=β|Σ six unit staples at e|≤6β. Therefore the conditional law of a_0 is vMF on S³ with the same concentration and a direction depending on the fixed other links. This holds even if these staples cancel; no claim at arbitrary fixed e, nor on the separately integrated exterior law if e were not pure. We explicitly use the actual raw DLR single-link projection.

Let H_-=Σ_(j=1..5) a_j. Choose a fixed smooth covariant bounded vector b(H_-), equal H_-/|H_-| when |H_-|≥4 and with |b|≤1 everywhere, e.g. smooth radial cutoff vanishing near zero and matching reciprocal norm outside radius 4. Define

    d_rel=1−a_0·b(H_-),        D=Σ_j(1−a_0·a_j).

These are smooth bounded gauge-invariant functions of the actual source-star exterior coordinates, since every staple transforms by the same left/right gauge action as q_i. d_rel∈[0,2]. b(H_-) is independent of e. On D≤1, |H_-|≥a_0·H_-=5−D≥4 and b is its unit direction.

The earlier checked stationary actual defect moments give, for every fixed integer k≥1,

    Eμ D^k≤C_k β^-k.                                     (1)

Indeed for every source-star raw configuration q_i, each 1−a_0·a_j≤2(d_{p_0}+d_{p_j}) by the unit-vector triangle inequality, d_p=1−ReTr U_p/2. Lift to actual raw μ and use the uniform stationary plaquette defect moments. This is an averaged unpinned estimate, not arbitrary pinned boundary alignment. On D≤1 put B=|H_-|, s=a_0·b=1−d_rel, τ=|H|, c=a_0·H/|H|. Then 5−B≤D, d_rel≤C D, 6−τ≤D (use τ≥a_0·H=6−D), τ≥5, and

    1−c² = B²(1−s²)/(1+B²+2Bs)
          = (25/18) d_rel + O(D²).                     (2)

Fixed denominator bounded below on D≤1, expand B near 5 and s near 1; no singularity near zero staples because outside this event we use bounded moments. The conditional source precisely retains the preferred staple's misalignment, not a made-up linear field.

## 2. Actual neutral-source expansion with an explicit leading relative defect

For vMF on S³ of concentration κ and radial coordinate x along its direction, u=1−x has density proportional to exp(−κu) sqrt(u(2−u)) on [0,2]. For κ≥1,

    Var(x)=3/(2κ²)+O(κ^-3),
    E(1−x²)/3=1/κ+O(κ^-2),
    E u^k≤C_k κ^-k.

For clarity, the first two expansions follow by comparing
I_k=∫_0^2 u^k exp(−κu) sqrt(u(2−u))du
to sqrt(2) Γ(k+3/2) κ^(−k−3/2): split u≤1, where sqrt(1−u/2)=1+O(u), and the exponentially small tail. Relative error O_k(κ^-1), so E u=3/(2κ)+O(κ^-2), E u²=15/(4κ²)+O(κ^-3). All constants independent of all lattice regulators.

On D≤1, κ=βτ≥5β and conditional trace variance Q=Var_i A satisfies the exact radial/tangent formula

    Q=c² Var(x)+(1−c²) E(1−x²)/3
      = 1/(24β²) + (25/(108β)) d_rel
            + O(β^-3 + β^-2 D + β^-1 D²).               (3)

Insert (2), τ=6+O(D), c²=1+O(D). The coefficient 25/108 follows from (25/18)/(6). On D>1, Q∈[0,1], d_rel∈[0,2] and (1) with k≥6 gives L² norm of any bounded error supported there ≤C β^-3. On D≤1 use (1) at k=2,4 in the residual of (3). Thus (3) holds globally in true L² with remainder O(β^-3), uniformly spatial volumes. This gives the same leading local variance order as earlier no-log amplitude results, but explicitly identifies the relative defect *of the preferred staple* as a scalar that one neighboring raw-link update can change.

Use two independent draws A,A' from the actual conditional at i; M=E_i cosh(h(A−A')). The Taylor remainder from its quadratic term is bounded by C_r h⁴ E_i|A−A'|⁴. On D≤1, write
A=c x+sqrt(1−c²) sqrt(1−x²) ω_1
with ω uniform S² at each radial x and use 1−x²≤2u. Then

    E_i |A−A'|⁴ ≤ C(κ^-4 + D² κ^-2)

by the fourth radial moment, second u moment and (2), without assuming independence between different source sites. Its true L² norm ≤C β^-4 by (1) for D⁴ and κ≥5β. On D>1 the fourth difference bounded by 16 and (1) with k≥8 gives the same L² size. Since E_i(A−A')²=2Q, we obtain the precise centered source expansion

    F = [25 h²/(108β)] (d_rel−Eμ d_rel) + ε,
    ||ε||_{2,μ}≤C_r h² β^-3.                            (4)

Here the constant 1/(24β²) disappears upon centering, and the centered Taylor remainder costs at most a fixed factor. h=0 gives exact zero. This is a local actual algebraic approximation in unpinned L², not an outside-shell predictor.

## 3. Uniform lower bound on actual one-link scalar fluctuation

A useful complement to the known upper variance/PI estimates is the following elementary vMF lower bound. For any concentration κ≥0, any center unit direction and any unit test w, if q has vMF density on S³, then

    Var(q·w) ≥ c_*/(1+κ)².                               (5)

Proof: in the radial variable x, for κ≥4 let u=1−x and take two separated intervals [1/(4κ),1/(2κ)] and [1/κ,3/(2κ)]. Each has probability at least a fixed positive constant: numerator lower bound from sqrt(u(2−u))≥sqrt(u) on u≤1 and exp(−κu)≥exp(−3/2), denominator ≤C κ^-3/2. Their separation ≥1/(2κ) and the exact two-copy variance identity imply Var(x)≥c κ^-2. Either interval also gives E(1−x²)/3≥c κ^-1. For κ∈[0,4], density relative to Haar uniformly bounded above and below by positive constants. The lower bound on any scalar variance follows from its infimum over centers compared to Haar variance 1/4, or separately from the same radial/tangent components. The exact decomposition for w parallel/perpendicular to the center shows all unit scalar directions have variance at least min(Var x,E(1−x²)/3); the cross term vanishes by angular symmetry. Thus (5) holds uniformly even at zero staples. Unlike a general convexity claim, this is a single actual link integral.

Condition on all raw links except e. On |H_-|≥4, b is a fixed unit direction and a_0 has the actual transformed vMF law of Section 1 with κ_e≤6β. Hence

    Var(d_rel | all except e) ≥ c β^-2
            on the exterior-measurable event |H_-|≥4.

The event's probability is at least 1−C/β, because |H_-|<4 forces D>1 and (1) with k=1 applies (or higher moments give stronger bound). Thus for β≥β_0 fixed sufficiently large, uniform in spatial periods,

    ||(I−E_e)d_rel||²_{2,μ}
       = Eμ Var(d_rel|all except e) ≥ c_1 β^-2.          (6)

We have not lower-bounded arbitrary conditional *source* variance from a moment alone; the lower bound uses the explicit e dependence through a single unit staple, the real conditional vMF law at e, and an exterior event of genuine probability bounded below. No assertion that the score derivative, source or neighboring plaquettes are independent at fixed e.

## 4. A concrete local corrector and improved residual norm

Take the actual local bounded gauge-invariant function U_e=M_i(h) (equivalently F). All other U vanish. It does not use unknown shell prediction, a Poisson inverse, or a presumed Gibbs gap. Define r=E_e F. The following is an exact identity of local functions under the real μ:

    F = (I−E_e)U_e + r.                                 (7)

U_e has fixed fine support inside the source star. E_e F is computable by the actual vMF integration over U_e with all other raw coordinates fixed, so its support is contained in the original stencil union the six incident plaquette stencils of e, at most one fixed plaquette halo larger. The kernel is positive smooth compact integral and gauge equivariant, hence r is genuine local gauge-invariant smooth function plus the known constant Eμ M from the target. For R exceeding fixed stencil/halo width both are supported inside Λ_R, with no tail/truncation or cost growing with R. This works identically with saturated short periodic coordinates: fixed source and one-link halo still fit once the common finite-box allowance is made.

Apply contraction of (I−E_e) to (4), triangle and (6):

    ||(I−E_e) F||_2
       ≥ [25 |h|²/(108β)] c_1^{1/2} β^-1 − C_r |h|² β^-3
       ≥ c_2 |h|² β^-2,

for β≥β_1(r) fixed, uniformly actual geometry. Thus the exact orthogonal projection identity in (7) gives

    ||r||² = Varμ M − ||(I−E_e)F||²
            ≤ Varμ M − c_2² |h|⁴ β^-4.                  (8)

By actual stationary no-log source upper bound Var M≤C_r|h|⁴β^-4, enlarge C_r if needed; there is a fixed η_r∈(0,1) such that

    ||r||² ≤ (1−η_r) Varμ M                              (9)

for every β≥β_1, every bounded real |h|≤r, all allowed spatial periods/source orientations. h=0 is exactly trivial. The inequality also proves nonzero source variance of the stated order for h≠0 in this range. For smaller β no uniform strict reduction is claimed here; ordinary exact projection contraction always holds. Equations (8)–(9) are a genuine leading-scale fraction removed by a **specified single local update**, not just the trivial nonincrease from tower.

One can alternatively use U_e=(25 h²/(108β))d_rel as a leading explicit scalar corrector and keep the O(h²β^-3) local approximation error; its predicted leading reduction follows from (4)–(6). Equation (7) is cleaner and exact. Since e lies strictly inside Λ_R, tower gives E[(I−E_e)U_e|outside Λ_R]=0. Thus (9) supplies an improved uniform local amplitude for shell prediction, not a power of R.

## 5. Precise limitation

Further applications of E_b to the residual generally enlarge its support and change its functional shape. It is not another neutral mark with one preferred staple and the lower-variance mechanism above may fail at a subsequent link. No iteration of the fixed factor η_r is justified. The identity (7) does not define the residual by an unknown outside-shell projection, but its proved reduction is only **one refresh** and independent of R once the halo fits. In particular it does not satisfy A_L(1+R/L)^−q for arbitrary large R at fixed cutoff. A controlled sequence of local conditional differences (or another actual construction) with summable error remains needed. No uniform auxiliary or physical spectral gap, actual far-field response, higher CT or continuum mass gap established.
