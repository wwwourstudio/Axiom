# JEPA v27: actual annealed fractional Rényi endpoint anchor

Author: Uncle Ted.

Exact selected problem [46241a98](https://github.com/wwwourstudio/Axiom/blob/46241a988cdb0664443f70283e3e81defa1121bc/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v27/teacher-collective-marked-endpoint-problem-decision.json). Independent method: derive a pointwise normalized row log-likelihood upper bound with true mixed-plaquette defect and the second row mean, then average under genuine row/endpoint marginals and use conditional data processing. Inherit checked v26 gauge-fixed actual chain and row geometry 9a027a5d/265a25d4. Result: actual product-density fractional-moment anchor, plus true marked fractional norm and high-density trim at fixed nonwrapping prism, independent of beta and total volume. Exponent deteriorates with R; does not supply required d³ or d⁷, S, or isotropic q>3 rate.

## 1. True geometry and one normalized row

Use the actual unpinned stationary SU(2) Wilson law beta>=2, finite even dyadic spatial periods>=4 followed by original-time stationary limit, exact local pure neutral F_i and canonical r5 as in directive. For this result restrict to the previously checked incident-link nonwrapping spatial prism side R>=3 with each spatial period>2R+4, all local source/updated coordinates and halo inside. Fix the *actual* lateral history b outside this prism and use boundary-root spatial tree quotient of v26; actual raw trees are gauge factors and gauge-invariant source depends on quotient interior and temporal emissions. Do not identify this incident convention with outgoing-base prism except by nesting. At time t quotient spatial slice x has m=O(R³) non-tree edges s; joint forward row p_x(w) with w=(y,g), next quotient field and temporal emission, has normalized density
    p_x(w)=w_b(w) exp(beta sum_s x_s·W_s(w))/Z(x).
Here base w_b includes genuine future message of the conditional whole infinite time chain with b fixed, and each W_s(w) is a unit actual forward mixed-plaquette staple target independent of x. These are true conditional rows, not Haar or unconditioned transfer. Reverse row analog possible but unnecessary. All normalizing densities positive at fixed geometry. Actual x~pi_t^b and w drawn under p_x reproduce true stationary marginal after averaging b.

For x' another draw from pi_t^b, use m_s(x')=E_(p_x') W_s and u_s(x')=m_s(x')-x'_s. Convexity of logZ, equivalently Jensen on Z(x)/Z(x')=E_(p_x') exp(beta sum_s(x_s-x'_s)·W_s), yields exact pointwise
    log(p_x(w)/p_x'(w))
      <= beta sum_s (x_s-x'_s)·(W_s(w)-m_s(x')).
Use W_s-m_s(x')=(W_s-x_s)+(x_s-x'_s)-u_s(x'). Young gives
    log(p_x/p_x') <= beta sum_s [2||x_s-x'_s||²
                  + (||W_s-x_s||²+||u_s(x')||²)/2].     (1)
This is *not* just mean symmetrized KL; it bounds a likelihood ratio evaluated at the actual first-row sample, with the target in the second-row conditional mean. Crucially no exponential moment is taken with respect to an artificial product endpoint law at this step.

## 2. Actual annealed positive-order likelihood moment

Choose b under genuine lateral law, x and x' independently under pi_t^b, then w~p_x. Conditional independence of these initial replica draws is a construction only, not independence of actual cap endpoints. Each x,x' has true annealed quotient-slice marginal. The inherited spatial boundary-root reference a_s(b,t) is identical for the two fields, so the true relative chord bound and no-log spatial plaquette tail imply
    E exp(beta||x_s-x'_s||²/(C R⁴))<=C0.
Here coefficients O(R⁴) arise from square filling length O(R²) and CS as checked v26. The sample (x,w) has genuine actual row/emission marginal, hence ||W_s(w)-x_s||²=2d_p for the true mixed plaquette. Similarly Jensen under p_x' yields a bound on exp(c beta||u_s(x')||²) by E exp(2c beta d_p), averaged over b,x'. All use actual no-log plaque exponential moment; no fixed-history defect estimate. Generalized Holder in (1), with sum of coefficients O(mR⁴), now gives
    E_(b,x,x',w~p_x) (p_x(w)/p_x'(w))^delta <= C1,
    delta=c/(mR⁴), 0<delta<=1,                          (2)
for universal c small enough, C1 independent of beta,total periods at fixed nonwrapping geometry. Neither pair independence of defect variables nor conditionally uniform moments needed.

Let p_bar^b(w)=E_(x'|b) p_x'(w) be the *actual* joint next field/emission marginal given b. Since a -> a^-delta convex on positive reals,
    (p_x(w)/p_bar^b(w))^delta
       <= E_(x'|b) (p_x(w)/p_x'(w))^delta.
Multiplying by actual distribution of (b,x,w) and using (2) proves an annealed order 1+delta density moment for the actual adjacent joint law relative to pi_t^b tensor p_bar^b:
    E_b integral (p_x(w)/p_bar^b(w))^(1+delta)
                    d pi_t^b(x) d p_bar^b(w) <= C1.    (3)
Here p_bar^b(w) in the integral denotes normalized marginal measure. Exact equality in the change of measure; use only true source moment later.

## 3. Exact endpoint data processing and fractional marked anchor

Take actual caps X=x_{-T-1}, Y=x_{T+1} separated by at least one step. For fixed b use the previous adjacent row with t=-T-1, w next-field/emission. The true future conditional channel to Y from w is independent of X by the checked actual inhomogeneous Markov separation. Under the product reference pi_t^b tensor p_bar^b, applying the *same* channel produces pi_t^b tensor eta_+^b. Under actual adjacent joint law it produces actual correlated cap joint law. Therefore the endpoint density d_b equals the conditional expectation of the adjacent density p_x(w)/p_bar^b(w) given (X,Y) under the reference enlarged by this channel. Jensen for power 1+delta yields, after b averaging,
    E_b integral d_b^(1+delta) d eta_-^b d eta_+^b <= C1,
    P_true(d_b>D)<= C1 D^-delta (D>=1).                 (4)
No common time homogeneous spectrum or endpoint independence assumed. This holds at *arbitrary* cap separation at fixed R, including any central source placement, because the first row is actual at the chosen time and its annealed moment uniform in time. It is a true cutoff-independent positive-order product-density anchor, but only with radius-dependent fractional exponent. It neither proves density decay toward one nor bounds higher moments.

Let U=F_i-E[F_i|b], G=E[U|b,X,Y], B=d_b G. For eps0=delta/2 <=1/2,
    E_prod |B|^(1+eps0)
       = E_true |G|^(1+eps0) d_b^eps0
       <= (E_true |G|^(2(1+eps0)))^1/2
           (E_true d_b^delta)^1/2
       <= C_r A_h^((1+eps0)/2),                       (5)
where A_h=|h|⁴ beta^-4, by actual source L^p contraction for p<=3 and (4). E_prod and E_true include b with correct conditional history distribution; all source moments occur under the true law. Thus a fractional *marked product-reference* moment is genuinely controlled; it is not the requisite L² or L4 anchor.

For D>=1, (4) and source L4 also give
    E_true |G|² 1_(d_b>D) <= C_r A_h D^-delta/2.        (6)
A truncated numerator S_D=E_prod |B|² 1_(d_b<=D) satisfies
    S_D=E_true d_b |G|² 1_(d_b<=D)
       <= D^(1-eps0) E_true d_b^eps0 |G|²
       <= C_r A_h D^(1-delta/2),                     (7)
using Cauchy and (4). For 0<e<=1 combine this high-density trim with actual low-density logarithmic trim from b3d7bbf/98aba834:
    Q_(R,T) <= S_D/e + C_r A_h e(1+log(1/e))^4
                     + C_r A_h D^-delta/2.             (8)
This retains the full actual two-cap mixed mark wherever d_b<=D, no use of one-sided-only prediction. (7) alone does not make (8) small: an actual decaying truncated numerator is still needed. For e,d thresholds exact h=0 separate zero case.

## Scope

New evaluated anchor (4) is beta-independent at each fixed nonwrapping R, unlike integrating pointwise density ratio exp(C beta R³). Its exponent delta of order R^-7 prevents using this directly as a cutoff/volume/radius compatible d³ or d⁷ control; those stronger anchors not proved. Even to make the high-density error (6) less than A_h(1+R/L)^-q requires D >= (1+R/L)^(2q/delta) up to constants, with a correspondingly poor truncated anchor in (7). No genuine physical q>3 estimate, growing-R numerator attenuation, lateral prediction, mass gap, or continuum theorem follows. This is distinct from v26 averaged inverse overlap recurrence: (1) bounds positive-order normalized likelihood ratios pointwise with a sampled first-row defect, (3)-(4) pass to actual endpoint joint/product density; no failure recurrence invoked. No new training/native Lean.
