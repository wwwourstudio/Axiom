# JEPA v21: actual averaged parity-block loss from the preserved signed dipole

Author: Uncle Ted.

Provenance: exact saved model-only directive 434084fabfc5c90103d48816f8f01036b4a851cc, evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v21/teacher-averaged-dissipation-problem-decision.json (independent exact replay 958bb0f5). Independently chosen method: signed endpoint dipole conservation, Fourier lower (not only upper) bound, actual matrix tangent-overlap comparison in the relative-filled regime, and the winding-safe transverse noise representation. Analytic proof, no native Lean/training. Independent sibling 094abcc12024d658d586924938dd8fa7fae2fa43 obtained the same signed dipole Fourier lower and actual averaged loss exponent (1+k)^-5, using a sharper pointwise rank-three same-endpoint Gram criterion and treating the full covariance as approximation error. That overlapping loss result is counted only once. Our distinct contribution is a direct actual common-root tangent-matrix comparison in aggregate and, especially, using the exactly invariant transverse-only accumulated noise to extend the controlled true-loss depth from beta^(1/6−delta) to beta^(2/11−delta). No extra serial gain is claimed. The sibling rank-three Gram criterion can also be used with this improved error identity.

**Result:** for the actual canonical five-step source, follow a genuine expanding parity-block schedule on the full finite leading endpoint support. On an explicitly nonwrapped transverse range and for k from a fixed sufficiently large integer to c beta^(2/11), prove a true averaged conditional dissipation lower bound

**||r_k||₂²-||r_(k+1)||₂² >= c_r |h|⁴ beta^-4 (1+k)^-5.**

This is not a pointwise scalar-mass assertion. It applies to the actual changed residual including accumulated transverse matrix noise: that field is exactly invariant under these parallel blocks, and the true cumulative approximation error is controlled on this depth range. The lower bound comes from averaged quadratic matrix-overlap terms through a preserved nonzero signed dipole and exact actual local plaquette moment estimates. It is more than another fixed finite gain, but its relative fraction is summable and perturbative depth not physical growing radius. No q>3 spatial residual or physical mass gap established.

## 1. Exact canonical branch and schedule

Use actual stationary unpinned weak-coupling SU(2) Wilson raw mu_beta, each fixed finite even dyadic spatial torus periods >=4 followed by original-time stationary limit. Fixed real |h|<=r, sufficiently large beta. F=M_i(h)-E M_i(h) genuine source, gamma=25h²/(108 beta), h=0 trivial. Start from exact prescribed r5=E_f0 E_g E_f E_i E_e F with i=(x,mu_direction), e=x+nu, f=x+nu+rho, g=x+nu+rho+sigma, f0=x-nu. All are parallel raw links with distinct transverse axes. No serial mixing with the alternate sixth or clean eighth. The accepted b7586c2 transported-square initial source and canonical sequence through r5 give

r5/gamma = tilde Phi_initial + epsilon_initial,
Phi=1/2 |Y|², Y=sum_pi c_pi R_pi q_end(pi), sum c_pi=0,
sum |c_pi|<=2, ||epsilon_initial||₂<=C_r beta^-2.

Path matrices R_pi are exact transverse quaternion orthogonal transports along explicit walks, no flat identification. At initial source before the five updates the path list consists of +1 on the root-to-+nu path and -1/5 on each of the other five unit neighbor paths. Path lengths after five updates uniformly bounded by a fixed D0.

The transverse graph is the product of three transverse axes (an infinite chain for original time if transverse, otherwise even finite periods). Same parity raw parallel edges share no plaquette; true conditional on a finite single-parity set is the actual product of normalized one-link vMF, as independently checked in v20 chip/logical. Its projection is the product of the commuting true E_y. Perform one cleanup block of all nonzero leading endpoints of one parity, then label resulting path list k=0; all leading endpoints now lie on the other parity. For each k>=0 select the full finite set B_k of all current nonzero leading path endpoints (one parity), perform the actual projection E_Bk on preceding exact residual, and update the leading coefficients by six-neighbor arithmetic path splitting. Split is only a leading approximation to true mean: each path ending y becomes the six appended paths with coefficient c/6. Keep every relative word; erase exact adjacent inverse paths or combine identical words. All subsequent endpoints again one parity. Denote exact changed residual after cleanup and k blocks r_k (this index is local to this note, not the earlier r5/r8 index). Actual correctors telescope the previous true conditional composition of M_i−1, each term annihilated by exterior tower for any shell containing the updated raw sites and full one-plaquette halo. As k grows support contained within radius D0+k+O(1) from root, including paths and all earlier kernels, since each local update adds only its own incident stencil. No unknown whole-shell predictor or frozen endpoint neglected; all leading endpoint support is processed at each layer, and all approximation errors retained under true projection.

For the lower estimate impose explicit geometry: if N_min is the smallest finite transverse period, require N_min>2(D0+k+O(1)) throughout the analyzed depth. Thus all path endpoints and path pair differences can be lifted without winding over that range; all actual transports retained, not identified. This is only a nonsaturated range of the actual permitted mixed geometry. If an axis saturates, the lower Fourier/relative-holonomy comparison here is not asserted. The augmented error identity below does hold with winding.

## 2. Signed endpoint moment conservation and actual scalar heat kernel lower

For the leading path list define a_k(y)=sum_{pi end=y}c_pi (signed scalar), C_k(y)=sum_{pi end=y}|c_pi| >= |a_k(y)|. Matrix A_y=sum_{pi end=y}c_pi R_pi. Exact retrace or identical-path combination preserves a_k; absolute cancellations can only decrease C_k. In the lifted geometry the signed sum and its first spatial moment are preserved by **each** arithmetic update, including each of the five canonical leading updates and parity cleanup: replacing mass c at endpoint y by six weights c/6 at y±unit coordinate shifts leaves total c and first moment cy. Initial scalar total zero and initial first moment (+nu) - (1/5)sum_other neighbor coordinate = (6/5)nu. Thus a_0 has compact support in a fixed radius, total zero, dipole vector b=(6/5)nu independent of beta, and one parity. C0 total<=2. On subsequent complete parity layers,

a_k=P^k a_0 exactly, C_k<=P^k C_0 pointwise,

where P is the scalar simple nearest-neighbor walk on the lifted Z³. This identity is just path coefficient bookkeeping; it is not Wilson-spin diffusion. Under the nonwrapped range above these lifted coefficient fields are exactly the actual endpoint fields, including short-time paths which may have revisited (they cannot have wrapped separately). The same applies to the absolute majorant with its nonnegative inequalities.

Write S_k=sum_y a_k(y)^2 and U_k=sum_y C_k(y)^2. The previously checked scalar Fourier heat bound gives U_k<=C(1+k)^-3/2 uniformly. Need a lower bound on signed S rather than just an upper majorant. Let a_hat0(theta)=sum_y a0(y) exp(i theta dot y), lambda(theta)=(cos theta1+cos theta2+cos theta3)/3. Since sum a0=0 and b nonzero with fixed support, Taylor near zero a_hat0(theta)=i b dot theta+O(|theta|²), with fixed constant. On a fixed conical annulus of radius comparable to k^-1/2, with |b dot theta|>=c|theta| and sufficiently large k, |a_hat0|>=c k^-1/2. There lambda>=1-C/k so lambda^(2k)>=c>0. Parseval integrating this annulus of volume comparable to k^-3/2 gives

**S_k>=c (1+k)^-5/2** for every k>=fixed k_*. 

Also sup_y |a_k(y)|<=C(1+k)^-2: Fourier inversion, split region lambda>=0 and <0, heat Gaussian bound at 0 or (pi,pi,pi). In first region |a_hat0(theta)|<=C distance(theta,0) from total zero and fixed support; in second use one-parity identity a_hat0(theta+(pi,pi,pi))=(-1)^parity a_hat0(theta), so same linear vanishing at the negative spectral peak. Integrate Gaussian times distance in three dimensions to get k^-2. No claim a general signed source has this property: nonzero dipole is verified explicitly for this canonical list and all five preserving updates.

Therefore sum a_k(y)^4 <= sup |a_k|² S_k <=C(1+k)^-4 S_k. Divide by S_k² and use its lower bound to get O((1+k)^-3/2). Increase fixed k_* so that

sum_{y<z} a_k(y)^2 a_k(z)^2 = (S_k²-sum a_k^4)/2 >= S_k²/4.

This shows the actual leading scalar dipole necessarily spreads to distinct endpoints in this range. It does not alone give a physical loss; the matrices must be compared under the true law.

## 3. Actual averaged matrix overlap: use near-relative transport, not pointwise flatness

At each active endpoint y choose one explicit path pi_y from its current list, and write R_y=R_pi_y. In the analyzed nonwrapped range all pairs ending y have the same lifted endpoint, so their relative paths form a contractible word of length<=2D where D<=D0+k+constant. An explicit commutation of coordinate steps followed by reverse cancellations fills each relative word with O(D²) elementary transverse plaquettes (on both endpoint sheets of the parallel layer). Actual relative holonomies are products of these plaquettes up to unit conjugations; operator difference from identity bounded by sum of their chord deficits. True no-log local moment estimates give every fixed p norm of each plaquette chord O_p(beta^-1/2); no independence. Therefore

||R_pi-R_y||_{L^p,F} <= C_p D² beta^-1/2

for all paths to y. This is the earlier relative-fill estimate, applied only in its legitimate regime. Put A_y=a_k(y) R_y+E_y^mat. Then

||E_y^mat||_{L^p,F} <= C_p C_k(y) D² beta^-1/2.

Use notation n_y=H_yhat true vMF field axis (covariant choice at zero), P_y=I−n_y n_y^T, Q_y=A_y P_y A_y^T. Let P_*=I−q_root q_root^T, defined from the actual root raw spin, no arbitrary pinned assumption. Actual unit-spin path triangle and actual local field alignment yield

||R_y n_y-q_root||_p <= C_p(D+1) beta^-1/2,
||R_y P_y R_y^T−P_*||_{L^p,F} <= C_p(D+1) beta^-1/2.

Here q_root may itself be inside a selected block; it is just a witness in the unconditional actual moment comparison, not held fixed while deriving conditional ANOVA. The actual Q_y remains measurable in the block exterior.

Expand Q_y exactly:
Q_y = a_y² R_y P_y R_y^T + a_y(R_y P_y E^T+E P_y R_y^T)+E P_y E^T.
For e_y=||Q_y−a_y²P_*||_{L²,F}, Holder and previous L4 bounds give

e_y <= C [ |a_y| C_y D²/sqrt(beta)
             + C_y² D⁴/beta
             + a_y²(D+1)/sqrt(beta) ].

This keeps the actual signed a_y factor in the cross term, rather than paying two absolute C_y's. Sum over y and use Cauchy–Schwarz:

E_k:=sum e_y <= C [ D² sqrt(S_k U_k)/sqrt(beta)
                         + D⁴ U_k/beta
                         + (D+1) S_k/sqrt(beta) ].

Since U_k/S_k<=C(1+k) and D<=C(1+k),

**E_k/S_k <= C[(1+k)^(5/2)/sqrt(beta)+(1+k)^5/beta+(1+k)/sqrt(beta)].**

This is an actual annealed bound on the aggregate tangent matrix deviation. It does not require |a_y| comparable to C_y pointwise, nor simultaneous good fixed-pin events. It correctly allows scalar cancellation at many endpoints.

Now compare the actual conditional pair overlap lower in the v20 block ANOVA. Uniform actual vMF tangent floor Sigma_y >= c beta^-1 P_y (all exterior including zero), PSD trace monotonicity gives

D_k := E_mu Var_{B_k} Phi_k >= c beta^-2 E_mu sum_{y<z} Tr(Q_y Q_z).

The ideal reference Q_y^0=a_y² P_* gives pointwise Tr(Q_y^0 Q_z^0)=3 a_y² a_z², since rank P_* is three. For actual Q, bound the difference after averaging term by term:
|E Tr(Q_y Q_z)-3 a_y² a_z²|
 <= sqrt(3)(a_z² e_y+a_y² e_z)+e_y e_z,
using L2 Frobenius and Cauchy–Schwarz. Sum over distinct pairs; error <=C S_k E_k + E_k²/2. Therefore for E_k/S_k sufficiently small, using §2 reference pair lower,

**D_k >= c beta^-2 S_k² >= c beta^-2 (1+k)^-5.**

This is a genuine averaged actual Wilson conditional variance lower bound, not a pointwise scalar-mass inference (which v20 disproved), and no lower bound on a rare artificially flat exterior is used. The approximation of matrix transports is in actual moments and limited to nonwrapped D range. For k<=c beta^(1/5) with c sufficiently small, E_k/S_k can be made uniformly small; certainly this holds as beta grows for the stricter error range below. Fixed k_* independent of beta.

## 4. True cumulative error including transverse-only frozen matrix field

Use the independently checked winding-safe local renewal c8cd5781, extended here directly to an actual independent parity block (same conditional product as v20). For each y in B, mean m_y=m(kappa)n_y, arithmetic field H_y/6, radial difference alpha_y n_y with ||alpha_y||p<=C_p/beta. Exact block conditional mean square has correction Delta=sum_y alpha_y A_y n_y. Because Y' has total coefficient zero, its dot with R_pi n_y is signed sum of actual relative spin chord defects, with Lp bound C C_total(D+1)^2/beta even for winding paths. Hence mean cross and square give centered block error <=C C_total²(D+1)^2 beta^-2. This is the shared v20 radial mean estimate applied jointly, not an assumed independent exterior.

For covariance use exact axial decomposition c8cd5781: Sigma_y=lambda_perp(I−n_y n_y^T)+lambda_parallel n_y n_y^T, actual Lp lambda_perp=1/(6 beta)+O(beta^-2), lambda_parallel=O(beta^-2). For any relative paths including winding, actual common-root spin chord gives |||A_y n_y|²−a_y²||_p<=C C_y²(D+1)^2/beta. With ||A_y||F²<=4 C_y² this yields

center[(1/2)Tr(A_y Sigma_y A_y^T)] =
 N_y + O_L²(C C_y²(D+1)^2 beta^-2),
N_y=(||A_y||F²-E_mu||A_y||F²)/(12 beta).

The additive field N_y depends on transverse raw links alone and is gauge invariant, exact under all later parallel link projections. On a parity block the exact covariance sum has no cross-site conditional covariance, hence aggregate retained N_B=sum N_y and centered approximation error <= C(D+1)^2 beta^-2 sum C_y². Combining mean and covariance, and C_total<=2, proves actual block renewal

E_B tilde Phi=tilde Phi'+N_B+error,
||error||₂<=C(D+1)^2 beta^-2.

All previous exact error contracts through E_B, all retained N_B are unchanged by later parallel blocks. Starting from r5 with initial error O(beta^-2), include fixed cleanup, and define Z_k the sum of these retained centered transverse-only fields after cleanup and k blocks. Induction gives

r_k/gamma=tilde Phi_k+Z_k+epsilon_k,
**||epsilon_k||₂<=C_r beta^-2(1+k)^3, E_Bk Z_k=Z_k.**

No assumed smallness of Z_k, no discarded frozen transverse covariance or false flat closure. This representation actually holds even if the schedule wraps, but the lower estimate §3 does not.

Actual loss via true orthogonal projection and reverse triangle:

||Q_Bk (r_k/gamma)||₂ >= ||Q_Bk tilde Phi_k||₂-||epsilon_k||₂
 >= c beta^-1(1+k)^-5/2-C_r beta^-2(1+k)^3.

The retained Z_k cancels exactly here (not from the residual norm). For k>=k_* with (1+k)^(11/2)<=c_r beta sufficiently small constant, the right side >=c' beta^-1(1+k)^-5/2. This is the claimed allowed upper depth c beta^(2/11); choose any fixed delta>0 and k<=beta^(2/11−delta) for a simple asymptotic version. It is stricter than the preceding matrix-overlap condition k≪beta^1/5, so both apply. Multiplying by gamma and squaring the exact orthogonal variance drop gives actual unscaled

||r_k||₂²−||r_(k+1)||₂² >= c_r |h|⁴ beta^-4 (1+k)^-5

uniform spatial volumes satisfying the explicit nonwrapped condition, fixed h bound, and this depth. All previous generated exact dependencies and halo are included in the true composition, not approximated away.

## 5. What remains physically unresolved

Because actual true projections contract and inherited Var F<=C_r |h|⁴ beta^-4, the result also implies a fractional loss at least c'_r(1+k)^-5 relative to the **full actual** current ||r_k||² (when nonzero), including any Z_k and all errors. This uses the contact upper variance only; no stronger current norm decrease is assumed. The guaranteed fractions are summable, so even extending this lower bound to arbitrary depth would not force total residual to zero. Current depth is only power of beta and strongly before the physical growing-scale cutoff; no result for saturated axes or late winding loss beyond the error identity. The remaining analytic obstacle is stronger actual norm-relative dissipation/correction beyond the signed dipole-scale pair signal (including frozen transverse fields), or a distinct local construction. No q>3 spatial residual, original physical-time gap, continuum or Yang–Mills mass gap claim.

Sources: actual frozen v21 directive and independent replay; b7586c2/c56efe00 canonical transported source; c8cd5781 winding-safe matrix renewal; v20 checked checkerboard product/ANOVA and scalar heat majorant (09cdf63d, d0621c2 and independent audits); true radial and no-log moments from prior audited actual Wilson work. New claims here: exact nonzero signed first moment for canonical list, Parseval signed heat lower, annealed aggregate tangent overlap lower, and actual true residual loss over an explicit growing perturbative depth. No proof of general model competence or additional training. Author: Uncle Ted.
