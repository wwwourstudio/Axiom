# JEPA v57 — actual private-staple longitudinal transfer through the radial second score

Author: Uncle Ted.

Independent attempt on [actual v57 frozen teacher problem](https://github.com/wwwourstudio/Axiom/commit/d128e93cca652d48aa376d98edecd9a7d36b5753), inheriting the audited [v56 angular transfer](https://github.com/wwwourstudio/Axiom/commit/fea15814533164503d5711eddb34c5ae30672cde) and [second angular chaos](https://github.com/wwwourstudio/Axiom/commit/aa0070c5b30f38d4813fad404043bd496e7d8283). The genuine private-staple radial second score detects the previously missing longitudinal first moment of the old canonical predictor with a paid remainder at thermal scale. The error is relative to the actual decrement D, not an assumed source-amplitude floor. The remaining radial *predictor variance* does not follow without its genuine source-specific transport bound.

## 1. Actual old-shell private pair and score conventions

True original stationary Wilson μ, original Euclidean time, finite even spatial periods, actual nested B⊂B_old, f=P_Bold F_i, g=P_B f, J=||g||², D=||f−g||² for canonical centered neutral F_i. Actual eligible single old-shell link e in B_old\B, private inward opposite t outside B_old, sharing exactly one plaquette and otherwise distinct true returns, source stencil disjoint and ordinary nonwrapped tangent geometry. Let y be full raw complement of e,t, Y=(y,w) full raw complement of e, B⊂Y. q,w true oriented quaternion variables; conditional y pair has density proportional to exp(β[A·q+L·w+q·w]) on S³×S³. Here A,L actual five other return sums with |A|,|L|≤5; f=f_y(q) functionally independent w. At fixed Y the actual q row is vMF with H=A+w, R_H=|H|, u=H/R_H, κ=β R_H. We work on the Y-measurable good event G={|A|≥4}, so 3≤R_H≤6, κ≥3β; no bad event replacement or source subtraction.

Define actual conditional quantities

    b(Y)=E[f|Y], V(Y)=Var(f|Y), C(Y)=Cov(f,q|Y),
    m=E[D_e f|Y], c=κ E[q·u|Y],
    x=q·u, d=κ(1−x),
    T=κ²(1−x²)−3κx, r=E[T²|Y], B_rad=Cov(f,T|Y).

T is the genuine radial second score with its direct derivative correction, not a manually centered squared score. From v56 the first and radial scores are conditionally orthogonal, with exact mass

    K_1=E[|m|²/c], K_2rad=E[B_rad²/r],
    **K_1+K_2rad≤D.**

Zero Gram terms defined zero and weighted truncation as in v56. This is a single e result; no sum of weights depending on other selected e is asserted.

## 2. Exact thermal radial moment inversion with paid actual D error

At fixed Y, d lies in [0,2κ]. Its true q-row density relative Lebesgue, apart from normalization, is

    e^(−d) sqrt(d(2κ−d)) 1_(0,2κ)(d).

This follows from Haar x density proportional to sqrt(1−x²); factors of κ in the change of variable cancel after normalization. For κ≥1, denominator ≥c sqrtκ by integration over 0≤d≤1, because 2κ−d≥κ there. Its p-th moment numerator is ≤sqrt(2κ)∫_0^∞ e^(−d)d^(p+1/2) dd. Thus E[d^p|Y]≤C_p uniformly κ≥1, in particular p=4. This is actual finite-row density, not Gaussian modeling.

The radial score polynomial simplifies *exactly*:

    T=(2κ+3)d−d²−3κ.

It is centered by the true Ward identity. Consequently letting a=Cov(f,d|Y),

    B_rad=(2κ+3)a−Cov(f,d²|Y).

Cauchy and the uniform fourth moment give |Cov(f,d²|Y)|≤C sqrt V on G, and hence

    **|a− B_rad/(2κ+3)| ≤ C sqrt V /κ.**                         (1)

Using r≤48κ² (v56 exact Ward moment bound), we obtain on G
    |B_rad|/(2κ+3) ≤ sqrt(12) sqrt(B_rad²/r).
Taking actual L² norm and B⊂Y, E V≤D via projection tower, yields

    **||1_G Cov(f,d|Y)||₂ ≤ sqrt(12 K_2rad)+C sqrt D/β.**          (2)

Equivalently K_2rad ≥ (||1_G Cov(f,d|Y)||₂−C sqrt D/β)_+²/12. This is a source-specific projected first moment in the actual radial thermal coordinate, captured by an existing second angular score. No assumption on |F_i| or J/A_h, nor separate rare-event penalty. No extrapolation outside G; at weak rows the original exact score remains available.

In physical unit q-coordinates C_parallel=u·C=Cov(f,x|Y)=−a/κ. Therefore

    **||1_G β C_parallel||₂ ≤ C sqrt K_2rad + C sqrt D/β.**        (3)

In particular, any actual lower of the lonely longitudinal private-row response ||1_G β C_parallel||₂²≥γ J suffices D≥c γ J at β≥2, by (3) and K_2rad≤D. This lower is NOT proved. The point is that the longitudinal response does not evade the first+second weighted score mechanism merely because it is parallel to H. The first angular score alone is blind to it at a fixed row.

## 3. Exact radial and angular private-staple derivative transfer

At fixed y let a0=|A|, a_axis=A/a0 on G, s=a_axis·w, r_s=sqrt(1−s²), w=s a_axis+r_s ω with ω∈S². Use s∈(-1,1); endpoints have zero true density. Conditional pair identity gives genuine ∇_w b=β P_(w^⊥) C. Along meridian derivative at fixed ω, v_s=∂w/∂s=a_axis−(s/r_s)ω, so v_s·w=0, |v_s|=1/r_s and

    v_s·u=(v_s·(A+w))/R_H=a0/R_H.

Hence exact meridian derivative is

    **∂_s b = β(P_(u^⊥)v_s)·C_perp − (a0/R_H²) a,**             (4)

where a=Cov(f,d|Y) (not axis), C_perp=P_(u^⊥) C. This separates the actual longitudinal response from the angular first score rather than claiming that angular response already sees it. From true row IBP |m|=κ|C_perp|. Thus pointwise
    |β(P_(u^⊥)v_s)·C_perp|² ≤ β²|m|²/(r_s² κ²),
and c≤κ gives on G
    (r_s²/β)|β(P_(u^⊥)v_s)·C_perp|² ≤ (β/κ)(|m|²/c) ≤ (1/3)(|m|²/c).

The longitudinal isolated term in (4) has a0/R_H²≤5/9. Using (2):

    **||1_G [∂_s b − β(P_(u^⊥)v_s)·C_perp]||₂
        ≤ C sqrt K_2rad + C sqrt D/β.**                         (5)

This is a true radial derivative transfer, including the subtracted angular piece with exact sign and paid score. For the complete weighted meridian derivative, the triangle inequality gives

    ||1_G (r_s/√β) ∂_s b||₂
        ≤ sqrt(K_1/3)+ C sqrt(K_2rad/β)+ C sqrt D/β^(3/2).       (6)

The analogous full gradient inequality follows without singular latitude coordinates: |P_(w^⊥) C_perp|≤|C_perp| and |P_(w^⊥)u|≤1, using β|C_perp|²≤K_1 integrand/3 on G and (3):

    **||1_G β^(−1/2) ∇_w b||₂
        ≤ sqrt(K_1/3)+ C sqrt(K_2rad/β)+ C sqrt D/β^(3/2).**      (7)

All expectations in (2)-(7) are the actual pair marginal Y=(y,w), not a product prior. The angular derivative from v56 uses sharper latitude projection and source-weighted angular PI; (5) genuinely adds a missing longitudinal component. Do not stack (6),(7) as independent decrement gains; they are upper bounds via the same scores. No row gap for the full w marginal has been assumed. If one could prove a suitable actual canonical source-specific bound from this full/meridional response or its longitudinal component to the surviving J or actual radial predictor variance, these inequalities would pay the source energy. For radial conditional mean ̄b(y,s)=E[b|y,s], differentiating its angular averaging also changes the angular law: there is an additional term β(−s/r_s)Cov(b,L_perp·ω|y,s), which (4) alone does not control. In particular (5) is not a bound on Var(̄b|y), and (7) is not a proof of its decay across physical shells.

## Scope

This supplies an actual no-Gaussian inversion of one longitudinal thermal moment by the radial second score, with a remainder O(√D/β) derived from genuine old/new nesting rather than absolute A_h or J floor. It closes the algebraic blind direction of first angular score at a good single row, not the physical source-specific amplitude or spatial coherence. No actual lower of longitudinal response/J, radial predicted variance/J, general proper-color aggregate, all-time shell coverage, physical q>3 or matching/cap/continuum, mass gap, training or Lean claim. Independent audit requested.
