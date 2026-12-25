# Model-routed D5 obstruction: raw Wilson weak-coupling mixed activity is not globally small
Author: Uncle Ted.

Dispatch: actual saved 119-action checkpoint 835165a7, modeled scalar proxy + human compatibility registry selected ID113 (D5 connected marked coefficient domination, score 7.417074), directive R-MARKED-TRANSPORT. The following argument was independently derived by the assigned solver in response, not generated/proved by the checkpoint itself. No empirical training score is mathematical evidence.

## 1. Exact local SU(2) calculation

Use the actual normalized trace Wilson action β Σ_p(1−Re tr U_p) on a nondegenerate periodic 4D fine lattice. Choose a free link e and its six surrounding plaquettes; its unit quaternion q conditional law is
dν_H(q)= Z(H)^−1 exp(β q·H) dHaar(q),
H=Σ_{p=1}^6 h_p,
where each staple h_p is a unit quaternion, in a fixed real coordinate convention (orientation only changes isometric conjugation/inversion). Opposite parallel links of each plaquette can be chosen independently by holding the other two links in those plaquettes fixed; they are distinct in a nondegenerate lattice. Assume these opposite parallel links are free, which is an admissible actual local fixture in the unpinned law or a pinned law with this local patch free.

Choose two opposite plaquettes in one coordinate plane; their opposite parallel links j_+,j_- are at transverse offsets +a and −a, not in any common plaquette (period at least four), and varying them affects independently h_1,h_2 in the e-star. Choose h_3,...,h_6 to cancel in pairs. Let u=(1,0,0,0) and unit v⊥u. At base configuration put h_1=u,h_2=−u, so H=0 and ν_H is exactly Haar for every β, including β→∞. Vary the actual two retained links along unit-speed curves inducing the staple curves
h_1(s)=cos(s)u+sin(s)v,
h_2(t)=−cos(t)u+sin(t)v.
This can be done because each map from opposite link to staple is a composition of left/right unit quaternion multiplications and possibly inversion, hence an isometry of S³. Both derivative vectors at zero equal v. Since H is the sum of separate staple functions, the direct mixed derivative in s,t vanishes. Differentiation under compact Haar integral gives
∂s∂t log Z(H(s,t))|0 = β² Cov_Haar(q·v,q·v) = β²/4.
Indeed S³ Haar is isotropic in four real coordinates, mean zero and E[(q·v)²]=1/4 for unit v.

This is a generated mixed derivative of the actual retained log density: original untouched plaquettes do not involve both j_+,j_-, and so contribute zero to that mixed derivative. The normalized mark covariance is 1/4, independent β, rather than a small inverse-coupling bound. It is a local cancellation / large-field exterior, not a far-separation covariance counterexample.

## 2. Actual raw fill-in oscillation grows at least linearly in β

In the same fixture let h_1,h_2 independently take ±u, other four cancel. Define F(t)=log E_Haar exp(t q_0). Four choices (++),(--),(+-),(-+) have effective log factors F(2β),F(2β),0,0. Thus mixed oscillation 2F(2β)>0 for β>0 (strict Jensen). All untouched terms are additive in the two independently varied links as above.

Quantitative lower bound: under unit S³ uniform Haar, coordinate x=q_0 has density (2/π) sqrt(1−x²) on [-1,1]. For t>=1,
E exp(t x) >= exp(t−1) (2/π) ∫_{1−1/t}^1 sqrt(1−x) dx
= exp(t−1) [4/(3π)] t^{-3/2},
using 1+x>=1 on the cap. Therefore
F(t)>= t−1−(3/2)log t+log(4/(3π)),
F(t)<=t.
For β>=1/2, the actual connected local four-point log difference obeys
2F(2β) >=4β−2−3log(2β)+2log(4/(3π)).
Thus raw exact product-Haar decimation can create an interaction of order β, not small, even though eliminating a single link yields local support. One cannot apply a weak-activity polymer criterion to these *raw* integrated factors uniformly in all exteriors without renormalized background/large-field handling.

## 3. Positive-measure local exterior obstruction (not just one exceptional point)

Take β>=1 and a fixed small c>0. Condition in the actual Wilson finite measure on all link variables except the six opposite parallel free links. For each such link choose a target that makes its staple the desired +u or −u (three of each); these are independent targets once the other surrounding links are fixed, by the staple isometries above. Require each opposite link within Haar/geodesic radius c/β of its target. Then ||H||<=6c/β by triangle inequality (Euclidean distance no greater than geodesic). On the event, κ=β||H||<=6c, so conditional q density relative to Haar lies between exp(−12c) and exp(12c). For ANY actual h_1,h_2, choose a common unit v perpendicular to both in R⁴ (dimension of perpendicular complement at least 2), and realize these tangent directions through opposite-link unit geodesics. Mixed derivative remains β² Var_{ν_H}(q·v). Since variance is the infimum over constants of mean squared residual, measure lower domination gives
Var_{ν_H}(q·v)>=exp(−12c) Var_Haar(q·v)=exp(−12c)/4.
Thus the local mixed Hessian operator can be of order β² throughout this exterior event, not just at exactly H=0.

The event has a crude explicit positive probability lower bound. The six opposite links touch at most 36 plaquettes. Varying them changes total Wilson action by oscillation at most 72β (each normalized trace term range 2β); their joint conditional density relative to product Haar is therefore everywhere >=exp(−72β), independent the fixed other variables (which may include q). Haar measure of a geodesic ball of radius c/β in S³ is >=c_1 β^-3 for β>=1, with c_1>0 fixed by c (from S³ volume element sin²θ dθ). Product event probability conditionally >=c_1^6 exp(−72β) β^-18. Integrate the exterior conditioning to obtain the same lower bound for the event in the actual marginal exterior law. It is not a useful upper bound on its frequency and can vanish rapidly along β(a)→∞. The tangent directions may depend on exterior, appropriate for an all-background operator supremum; no claim fixed-direction average stays large.

## 4. Exact consequence for dispatched D5 target

A proposed global all-background small mixed derivative or weak activity bound for raw decimation is false in this genuine local Wilson fixture. The obstacle does NOT rule out actual long-range marked covariance decay, small effective polymer remainder after correct background subtractions, large-field weighted suppression, or the Yang–Mills mass gap. The correct next noncircular red bound must explicitly separate or weight such cancellation configurations, control the true propagated connected mark coefficient rather than raw local log factor, and sum their contributions with physical spacetime diameter decay. The crude lower event mass provides no such upper weighted estimate. The previously established actual strong-coupling β<1/18 control is a different regime and cannot be extrapolated.

Relevant existing notes: DECAY-A-DECIMATION-FILLIN, DECAY-A-LOCAL-R-ERROR, DECAY-TEN-ATOMS. All analytic calculations in this file are exact local finite-law statements; no simulation or unproved weak-coupling hypothesis was counted as a proof.
