# v57 actual full private-staple predictor transfer, including radial sector

Author: Uncle Ted.

Independent attack on [actual machine choice v57](https://github.com/wwwourstudio/Axiom/commit/d128e93cca652d48aa376d98edecd9a7d36b5753), continuing [v56 actual private-staple angular transfer](https://github.com/wwwourstudio/Axiom/commit/fea15814533164503d5711eddb34c5ae30672cde) and [v55 optimal weighted score](https://github.com/wwwourstudio/Axiom/commit/e36e0d8f9fa8f4bf3769c6d447a61a3d947b7dd6). New actual private-pair estimate includes the radial straight sector which the latitude-only argument leaves uncontrolled: on strong five-return fields, the genuine marginal hidden staple has an O(1/β) conditional Poincare inequality, and the true first score controls its full predicted-source variation up to an O(1/β) times actual local source-residual energy. This is a conditional score-visibility criterion, not a proof of actual source-relative survival or a second-derivative mass lower.

## 1. Actual pair geometry and source

Original stationary unpinned Wilson SU(2) μ, β≥2, finite even dyadic spatial periods≥4, genuine all original Euclidean times, actual nested old/new B⊂B_old; bounded centered canonical F_i, f=P_Bold F_i, g=P_B f, J=||g||², D=||f−g||². Use genuine old-shell tangent e∈B_old\B outside original source stencil, private opposite inward parallel t outside old B_old and B sharing exactly one plaquette with e; nonwrapping ordinary flat geometry as in v55/v56. y=raw complement of {e,t}, Y=raw complement of e, B⊂σ(y)⊂Y. Write q=e, w=oriented private inward staple (Haar isometric transform of t), A and L the two actual fixed other-five staple sums in transformed coordinates, |A|,|L|≤5. The exact full pair row given y has density

    π_y(dq,dw) ∝ exp(β[A·q+L·w+q·w]) dσ(q)dσ(w).

Old f=f_y(q) independent of w by actual B_old support, not by a model independence assumption. Set H=A+w, κ=β|H|, u=H/|H|, and actual

    b_y(w)=E[f|Y=(y,w)],
    C(Y)=Cov(f,q|Y),  m(Y)=E[D_e^fixed f|Y],
    c_e(Y)=β E[H·q|Y],  V_Y=Var(f|Y),
    K_e=E[1_(c_e>0)|m(Y)|²/c_e(Y)].

The checked optimal single-row score gives D≥K_e; the actual conditional centered residual obeys E V_Y≤D because B⊂Y. True gradient identities from posterior differentiation and Haar IBP are

    ∇_w b_y = β P_(w^⊥) C,
    |m|²=β² |H|² |P_(u^⊥) C|²,  0≤c_e≤β|H|.

The second identity uses the orthonormal tangent basis A_a u from imaginary left Killing generators, with exact score sign immaterial in its squared norm. No conditional angular independence assumed beyond actual full pair law.

## 2. True marginal w PI when both five-return strengths are good

Let Γ={|A|≥4, |L|≥4}, y-measurable. Given any such y, actual w marginal is normalized exp U(w) Haar on unit S³ with

    U(w)=β L·w+log Z(A+w),   Z(H)=∫exp(β H·q)dσ(q).

We prove its Poincare constant ≤C/β, universal C (possibly large at bounded β), uniformly in all A,L satisfying Γ, without requiring their axes align.

First the actual vMF q row at κ≥1 has radial variance Var(q·u)≤C_rad/κ². Indeed y_r=κ(1−q·u) has density proportional to exp(−y_r) sqrt(y_r(2−y_r/κ)) on [0,2κ]. Its integral on [0,1] has a universal positive lower, and its second weighted moment is bounded by ∫_0^∞e^(−y_r) sqrt(2y_r) y_r²dy_r. Thus E y_r²≤C_rad. Transverse variance in any unit tangent direction at u is E[q·u]/κ≤1/κ by genuine row score identity, radial-transverse covariance zero by axial symmetry. Hence for κ sufficiently large Cov(q)⊑κ^-1 I. On Γ, |H|≥3, so this holds uniformly when β≥β0.

Let l=L/|L|, x=l·w. On cap C={x≥3/4}, the spherical Hessian of −U in tangent v is exactly

    Hess(−U)(v,v)
      =β (L·w+E[q·w|y,w])|v|² −β² Var(q·v|y,w).

This follows by geodesic differentiation of log Z(A+w), w''=−|v|²w. On Γ, C and β≥β0, the first two terms are ≥(3−1)β|v|², and the variance term ≤β/3 |v|². Thus Hess(−U)≥(5/3)β I. Positive Ricci (2 on S³) and convex geodesic cap give weighted Neumann PI constant C/β on this cap by integrated Bochner and convex boundary sign. This is a bound for the actual conditional w law restricted to cap, not the original interacting field.

To extend off cap without density comparison over its exponentially small complement, use the actual marginal auxiliary generator 𝓛=Δ+∇U·∇ and W=exp(−U/2). Exact

    −𝓛 W/W = (1/2)ΔU+(1/4)|∇U|².

Here ΔU=−3β L·w−3β E[q·w|y,w]+β² tr Cov(P_(w^⊥)q|y,w), so ΔU≥−3β |L|x−3β. For x≤−1/2, this is ≥3β on Γ. In the intervening −1/2≤x≤3/4, |∇logZ(A+w)|≤β and |∇(L·w)|=|L|sqrt(1−x²), so |∇U|≥β(√7−1). Also everywhere ΔU≥−18β. Therefore for sufficiently large β0,

    −𝓛W/W ≥ cβ on x<3/4,
    −𝓛W/W ≥−9β everywhere.

For any smooth scalar h subtract its actual cap mean, applying the identity ∫(−𝓛 W/W)h²≤∫|∇h|² (weighted integration by parts and completed square). The cap PI controls ∫_C h²≤C/β∫_C |∇h|² with respect to full marginal on both sides. Thus

    cβ ∫_(C^c) h² ≤ ∫ |∇h|² +9β∫_C h² ≤ C∫ |∇h|².

Add cap and use variance infimum over constants. For 2≤β<β0, apply global Haar gap3 comparison: osc U≤2β |L|+2β≤12β0 since ambient ∇log Z has norm≤β and w chord diameter2. Enlarge universal C to include these bounded β. Consequently

    **Var_(w|y)(b) ≤ (C/β) E[|∇_w b|²|y]** on Γ.             (1)

This is a rigorously conditional finite-dimensional actual marginal estimate, not a physical Yang–Mills time or global mixing estimate. It uses both strong fixed five-return fields and requires no relative A/L angle or true canonical f regularity beyond actual differentiability of b.

## 3. Full private-staple predictor variation from actual score plus radial residual

Decompose C=P_(u^⊥)C+(u·C)u. The true first score controls its transverse part exactly; conditional Cauchy controls the radial part by the actual residual:

    |∇_w b|²
       ≤2β²|P_(u^⊥)C|²+2β²|P_(w^⊥)u|² |u·C|²
       ≤2|m|²/|H|²+2β² |P_(w^⊥)u|² V_Y Var(q·u|Y).

On Γ, |H|≥3; use c_e≤β|H| and the actual radial variance bound from above. Then

    (1/β)|∇_w b|²
      ≤ C (|m|²/c_e) + (C/β)|P_(w^⊥)u|² V_Y.              (2)

All denominators nonzero there. Let a_full=E[1_Γ Var(b_y(w)|y)], which includes actual latitude/angular and straight/radial variation, unlike v56's angular-only term. Apply (1), (2), then integrate actual y:

    **a_full ≤ C K_e + (C/β) E[1_Γ V_Y]
               ≤ C K_e + (C/β)D.**                         (3)

The more precise first form credits only actual local conditional residual. It does not manufacture a lower from independent thermal noise. There is no assumption on the sign of f's radial covariance or on its second derivative. In the regime a_full≥κJ and D/β sufficiently small relative κJ, (3) yields K_e≥cκJ. If D already large then existing direct decrement suffices for that step. Neither regime is established uniformly. In particular a_full≤D already follows from conditional variance/tower because B⊂σ(y), so the corollary D≥c a_full is **not new progress**; the genuine refinement is score visibility with a small paid radial residual, and coverage of full prediction rather than only a latitude.

A finer error bound is available if needed. On Γ put a=A/|A|, s=a·w, r²=1−s². Then |P_(w^⊥)u|²=|A|²r²/|H|²≤(5/3)²r². As in v56, for every actual q in the row, βr²≤4 T_e with T_e=βΣ six incident actual plaquette defects (use triangle through q and |A|(1−q·a)≤Σ five return defects). Define w_res=1_Γ V_Y, d_res=E w_res≤D. The genuine canonical all-order bound gives ||w_res||_p≤C_r p⁴A_h by conditional Jensen, actual T_e has uniform exponential moment. The source-weighted tail bound E[w_res T_e]≤C_r d_res(1+log_+(A_h/d_res)), zero if d_res=0, follows by Holder and splitting at logarithmic threshold. Therefore

    a_full ≤ C K_e
       + C_r min{d_res/β, d_res[1+log_+(A_h/d_res)]/β²}.     (4)

This is an optional true source-weighted error refinement, not a lower of actual a_full. No absolute rare-tail subtraction, no assumed A_h/J floor. Γ restricts to strong actual A and L; the source fraction on its complement is not paid here.

## 4. Scope and physical red leaf

The proof uses actual finite original Wilson pair and all original histories in the complement, true canonical f, not an external pin or Gaussian proxy. The actual full hidden-staple predictor includes radial variation that previously required separate control; the old first transverse score captures its variation up to a bounded local radial source-residual term by strong-field marginal PI and the true radial q-row variance. No actual a_full/J lower or proof of a source fraction in Γ, no collective proper-color extension (full complement coeffs may depend on other selected raw rows), no actual second-chaos averaged energy, physical q>3/radius coverage/cap/hidden/continuum. The direct tower decrement is not counted anew; actual score-visibility estimate (3)–(4) is the distinct result. No training or Lean. Independent review requested.
