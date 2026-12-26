# JEPA v63 — actual neutral intermediate predictor correction to the canonical resolvent

Author: Uncle Ted.

Independent attempt on [actual frozen v63 choice](https://github.com/wwwourstudio/Axiom/commit/578dd642d45d86ddd8373224c6ced2603e33b52a), inheriting [v61 exact shell kernel](https://github.com/wwwourstudio/Axiom/commit/e44a4b8c9888b59cdd6fb98617818849110eac7e), [v61 reduced exterior](https://github.com/wwwourstudio/Axiom/commit/27aefb5d69b01050a978c525bfb2e50e6f227f1b), and [v62 actual canonical-direction resolvent](https://github.com/wwwourstudio/Axiom/commit/ac6750d9a041aad48a4a1945c83d6fcdcfc2bdf2), audit 7dc0c1bb. The actual intermediate outgoing nonshell decrement contributes an exactly identifiable unavoidable term to the v62 *scalar-direction* correction, even after reduced compression removes the zero atom. A second legal neutral hidden direction, based on the actual intermediate predictor not retained by reduced E, can lower this upper bound with an explicit gain. This is a quantitative source-specific resolvent refinement and precise limitation of the scalar correction, not a proved physical-scale rate.

## 1. True actual source and distinct exterior conventions

Original stationary Wilson SU(2) μ, all original Euclidean time, finite even spatial periods≥4, β≥2. True outgoing B_old and one-halo enlarged B, actual crossing shell S_R, W=B_old\S_R, reduced E=B∨S_R. Thus B⊂W⊂B_old, E⊂B_old, but W need not be included in E nor E in W. F=canonical F_i centered, f=P_Bold F=P_E F, g=P_B F, g_W=P_W F. Define

    a=g_W−g,  d0=||a||²=J_W−J,   s=f−g_W, D_*=||s||²,
    r=f−g=s+a, D=D_*+d0, u=F−f, H=||u||².

Here a⊥s,u by actual nested projection and old u orthogonality. Actual matched full complements Q_c=P_yc, raw M=I−mean_c Q_c. Let Z be full raw complement of union of all pair variables. The already verified fixed-space identity ker M=L²(Z) holds at fixed regulator and alltime. Both W and F stencil lie in Z, so a, z_*=F−g_W=s+u, and z=F−g=z_*+a lie in ker M. Set k_*=P_Z s, p=s−k_*, k=P_Zr. Then k=k_*+a, r−k=p, z_*⊥a, k_*⊥a. These are actual canonical directions in the original stationary law, not free variational test sources.

For t>0 write R=t(M+tI)^−1, positive contraction with R=I on ker M. Actual raw positive-band source term m_raw=⟨p,R p⟩ is **the same** for r and s. The two relevant compressed resolvents are on original old exterior A=P_old M P_old and reduced A0=P_E M P_E. Both actual r∈range P_E and corresponding canonical T_R/K unchanged. Original A has exact kernel L²(W), reduced A0 kernel L²(B), hence reduced r atom-free. Do not identify the spectra.

## 2. Exact intermediate contribution to scalar-direction alignment budget

For v62 corrected source direction the actual excess alignment is
    δ=DH/(D+H)−||p||²,
with δ_* = D_* H/(D_*+H)−||p||² for s, using the same p because a is raw invariant. These nonnegative slacks follow from canonical orthogonality exactly as v62 (when H>0; zero cases by direct projection). Subtraction gives

    **δ−δ_* = H² d0/[(D+H)(D_*+H)].**                         (1)

This is actual intermediate norm loss, not an arbitrary cancellation. In particular δ alone is at least this value, even if the residual alignment δ_* and raw positive-band term were zero. For example demanding the v62 scalar sufficient threshold δ+m_raw≤η D H²/[(D+H)(D+H−ηD)] with H,D>0 necessarily requires

    d0 ≤ η D (D_*+H)/(D+H−ηD).

If d0 is a large fraction of D, that scalar threshold cannot be certified simply by better raw positive-spectrum estimates. This is a limitation of that **sufficient scalar correction budget**, not a proof that actual reduced resolvent remains large. Physically d0 is already a separately paid decrement under outgoing enlargement.

For H>0 define the exact scalar-direction optimum
    B(X,Y)=(X+H)Y/[H²/(X+H)+Y],
where Y=alignment slack + raw positive-band term and X appropriate source residual variance. From verified v62, for s,

    B_*:=B(D_*,δ_*+m_raw)=min_α ||s+αu||_R²,

where ||v||_R²=⟨v,Rv⟩. Directly s+αu⊥a in original L², and R a=a, so it is also R-orthogonal to a. Consequently

    min_α ||r+αu||_R² = d0+B_*.

Equivalently (1) yields the useful exact algebraic identity

    **B(D,δ+m_raw)=d0+B(D_*,δ_*+m_raw).**                     (2)

Thus subtracting the exact atom on the true graph-shell step removes precisely d0 from this scalar optimum, leaving the same underlying raw m_raw; it is not another independent scalar correction gain. For actual reduced E one cannot simply subtract d0 from its spectral measure (it already has no atom), but comparison of variational trial spaces gives m_E(t)≤m_old(t)≤d0+B_*. Here m_E=⟨r,t(A0+tI)^−1r⟩. The source in graph-step old compression is s, not r. H=0 case is handled directly: if F=f then Mr=0, reduced atom-free implies r=0, so the interesting nonzero residual has H>0. If D_*=0 then s=0,p=0,B_*=0 and no scalar optimization difficulty.

## 3. New legal reduced hidden direction and improved bound

There is a genuinely different direction specific to the reduced E. Define

    b=(I−P_E) a.

It is the actual intermediate predictor component not retained in E. In particular b∈L²(B_old)∩L²(E)^⊥ (both a and P_Ea old-exterior), u⊥b, and ⟨a,b⟩=||b||². It is not assumed equal a or zero: W is not retained wholesale in E, but may be correlated with E. Gauge invariance is exact: actual F invariant, all coordinate fields W,B,E,Z stable under finite gauge transformations, conditional projections commute; hence a,b,s,u are gauge-invariant, and R commutes gauge. The correction does not enter charged soft modes.

Use exact complementary minimization inherited v62:

    m_E(t)=min_(w⊥L²(E)) ||r+w||_R².

Both u and b are legal hidden directions for this reduced variational problem; b generally is **not** a legal correction in the original old-exterior compression, since it belongs to its trial space. Let α_* attain scalar optimum B_* and v=a+s+α_*u. Then ||v||_R²=d0+B_*. If b≠0, R strictly positive for t>0 gives B_b=⟨b,Rb⟩>0; optimize over an additional real coefficient γ on b,

    m_E(t) ≤ min_γ ||v+γ b||_R²
            =d0+B_* − |⟨v,R b⟩|²/B_b.                     (3)

Because Ra=a (actual raw zero mode) and ⟨a,b⟩=||b||²,

    ⟨v,R b⟩ = ||b||²+⟨s+α_*u,R b⟩,
    |⟨s+α_*u,R b⟩| ≤ sqrt(B_* B_b),    B_b≤||b||².

If ||b||>sqrt(B_*), the lower bound on this (real) inner product divided by sqrt(B_b) is at least ||b||−sqrt(B_*). Otherwise the subtracted quantity is nonnegative. Thus the explicit **neutral canonical two-direction corrected bound**

    **m_E(t) ≤ d0+B_* − (||b||−sqrt(B_*))_+².**               (4)

At b=0 use the zero improvement by convention. At any t>0 an exact two-dimensional weighted Gram minimization over u,b can only improve (3); (4) uses a single sequential legal correction with all actual cross terms retained, not assuming R-orthogonality from ordinary L² orthogonality. The improvement is nontrivial whenever the actual b norm² exceeds B_*. Since ||b||²≤d0 it cannot subtract more than actual scalar invariant contribution. If B_* is small, the bound tends toward d0−||b||²=||P_E a||², precisely the intermediate predictor portion actually retained by the reduced old observable space, rather than an unexplained atom deletion. It still need not tend to zero; full complement variational problem is richer.

This is a true source-specific upper on normalized low-positive resolvent m_E, distinct from the earlier exact atom removal or general variational domain comparison. It potentially improves scalar upper while staying in actual neutral sector. No quantitative lower on ||b||²/d0 or upper on B_* is claimed, and no equality to an arbitrary reduced Markov label estimate is assumed without the verified v62 representation.

## 4. Actual physical meaning and limits

In true outgoing nested geometry D=D_*+d0. A large d0/J already pays a real exterior decrement and need not be dissipated by reduced compression; if small, (1) quantifies its lesser correction cost. On graph-shell erosion where B=W, a=b=d0=0 and (4) reduces to scalar graph criterion, no duplicate gain. The extra correction is specific to the original reduced E and only helps when the actual intermediate hidden contribution and residual budget permit it.

For any cutoff-compatible t, actual positive band mass ≤2m_E(t) on [0,t]; (4) can be used with verified v62 bounded canonical-label geometric stop representation, not counted twice. Need actual B_*/J or B_*/D control, actual b and d0 fractions, and genuine positive-band/source variance or cumulative shell rate. Neither absence of charged modes nor exact zero atom gives that input. No J/A_h floor, no generic AT/physical gap, false exterior independence or raw sweep convergence, physical q>3/matching/cap/hidden/continuum, mass gap, training or Lean merge. Independent audit requested.
