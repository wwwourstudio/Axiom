# v65 actual source-weighted thermal frame cost and opposite-frame innovation fallback

Author: Uncle Ted.

Independent attempt on [actual frozen v65 decision](https://github.com/wwwourstudio/Axiom/commit/43a0a6d65327fc22d517a2e503db5d6b16ccb74c), inheriting the checked [v64 genuine four-return frame](https://github.com/wwwourstudio/Axiom/commit/bf1e8deb), audit aa697e12, and [v58 actual polynomial matched-pair innovation](https://github.com/wwwourstudio/Axiom/commit/516c27ce1171b456d264611e4f3d2bf8b426b990), audit feefd61d. New result: source-weighted fractional inverse frame moment **relative to actual surviving J**, for the genuine survivor g, and a bad-frame variance dichotomy for the old source residual which either pays local opposite-frame matched innovation or leaves most actual local q variation in well-conditioned neutral coordinates. It does not establish that this actual local variation is itself a fraction of J.

## 1. Actual flat exterior frame and measurable weights

Keep original stationary unpinned Wilson SU(2) μ, β≥2, finite even dyadic spatial periods≥4, all original Euclidean times, actual nested outgoing B_old⊃B with one-halo enlarged exterior. Canonical centered F=F_i, f=P_Bold F=P_E F (E=B∨S_R), g=P_B F, J=||g||², r=f−g, D=||r||², A_h=|h|⁴β^-4. Inherited true all-order source envelope ||F||_p≤C_r p²√A_h, fixed |h|≤r_0; h=0 trivial. Use a genuine eligible nonsaturated flat old tangential exterior link q with sufficient tangential inset and source halo from checked v64. Its four actual tangential-plaquette returns w_j, j=1..4, have selected opposite parallel edges at the ± offsets in the two directions distinct from normal n and tangent direction τ. All four old plaquettes and opposite edges lie in actual S_R⊂E and outside new B. Let Y=full raw complement of those four opposite raw edges, containing q and the fixed return connectors. In particular **B⊂Y**, so the true survivor g is Y-measurable. No such measurability assumed for f or its actual residual r.

Let determinant scale X=β^(3/2)|det[w_1,...,w_4]|, tangent frame V from checked v64 with columns √β P_(w1^⊥)w_j, j=2,3,4, in an orthonormal basis. Then |det V|=X, actual ||V||²≤C T, T=βΣ_(j=1..4)d_j where d_j=1−q·w_j are genuine old plaquette defects. By the checked actual four independent opposite rows conditional on Y and sequential perpendicular-distance estimate,

    **E[X^-α |Y]≤C_α for all 0<α<1.**                       (1)

This is conditional inverse-determinant control with arbitrary actual row modes; no assumption on conditionally typical V norm. Original true finite-set thermal tail gives E exp(cT)≤C (reduce exponent for four actual defects). Frame variables w_j and thus the norm of V are all measurable in old E\{q}, although T also involves q.

For any nonnegative Y-measurable weight b with d=Eb>0, (1) immediately gives E[b X^-α]≤C_α d. More generally for a finite or countable family of eligible frames, with separately actual complements Y_j and nonnegative Y_j-measurable weights b_j, sum the exact inequalities to obtain Σ E[b_j X_j^-α]≤C_α Σ E b_j (whenever finite), with no independence or count penalty. This conditional inverse determinant result cannot be used with arbitrary q or opposite-edge-dependent source weights; the following pays that distinction explicitly.

## 2. True source-weighted inverse fractional moment including frame norm

Suppose additionally the nonnegative Y-measurable b has the inherited canonical-type envelope ||b||_p≤C_{r_0} p⁴ A_h for p≥1. This holds for b=g² and b=(P_Y r)² by actual conditional Jensen and triangle for r. With d=Eb>0 define the actual b-tilted probability dμ_b=b dμ/d. Let ℓ_d=1+log_+(A_h/d). The original thermal tail and source-weighted tail estimate give, for fixed a>0,

    E_(μ_b) T^a ≤ C_(a,r_0) ℓ_d^a.

For completeness, E[b 1_(T>t)] ≤ min(d,C_{r_0}A_h e^(-ct/2)) by Hölder p=2, then integrate the a-th moment splitting at Cℓ_d. This bound uses the actual stationary joint law of b,T and does not require conditional T tail under Y. In contrast, (1) gives exactly E_(μ_b) X^-α≤C_α because b is Y-measurable.

The algebraic tangent inverse bound ||V^-1||≤C ||V||²/X≤C T/X now gives, for 0<p<1 choose α∈(p,1), Hölder with conjugate exponents α/p and α/(α−p),

    **E[b ||V^-1||^p] ≤ C_(p,r_0) d ℓ_d^p.**                (2)

This is an actual source-weighted fractional inverse estimate with still-explicit logarithm; no claim determinant inverse exponent ≥1 or inverse second moment. In particular, for J>0,

    **E[g² X^-α] ≤ C_α J,
       E[g² ||V^-1||^p] ≤ C_(p,r_0) J [1+log_+(A_h/J)]^p.**  (3)

The determinant cost relative to actual surviving J is uniformly bounded, not assumed; total inverse frame cost has logarithmic loss from its positive thermal norm. If J=0 then g=0 and unnormalized expectations zero. For any deterministic normalized mixture of eligible actual frames (finite or countable weights λ_j≥0, Σλ_j=1), the same bounds (3) hold summed with λ_j, since g is measurable in each respective Y_j and constants uniform. This is an actual source-weighted aggregate estimate even for overlapping frames; it does not add their cycle energies or assert stochastic independence. Arbitrary source-dependent normalized weights need their own positive-norm budget; only (1)'s inverse determinant aggregation was for arbitrary complement-measurable weights.

For bad event Bad_L={||V^-1||>L} with L>0, (3) gives E[g²1_Bad]≤C J(ℓ_J/L)^p. Actual f=g+r then by L² triangle
    **(E[f²1_Bad])^(1/2)≤C sqrt(J)(ℓ_J/L)^(p/2)+sqrt(D).**
Thus if D is small relative J, the old predictor's squared amplitude on badly conditioned frames is also controlled after paying ℓ_J. This is not a uniform inverse moment of f², nor does amplitude alone establish local cycle variation.

## 3. Actual residual/innovation bad-mass dichotomy

Let d_Y=||P_Y r||²≤D and I_frame=E Var(f|Y)=||r−P_Y r||²; g Y-measurable so equality exact. Apply (2) to b=(P_Y r)² and use Markov:

    E[(P_Y r)²1_Bad] ≤ C d_Y (ℓ_(d_Y)/L)^p.

For p<1 the function d↦d[1+log_+(A_h/d)]^p is increasing (derivative on d<A_h has positive factor ℓ−p, and larger d linear). Thus

    **E[r²1_Bad] ≤ 2C D(ℓ_D/L)^p + 2 I_frame.**           (4)

Use zero conventions for d_Y=0,D=0. This is a rigorous alternative to pretending r² is complement measurable or that source-weighted inverse moment under f² tilt is automatically finite. In particular arbitrarily unfavorable source concentration on Bad only enters via actual frame innovation plus the controlled complement-posterior tail.

Let X_q be either raw full complement of q, or actual reduced old E\{q}, and V_q=E Var(f|X_q) the corresponding genuine local q variation (distinguish raw and marginal, no comparative lower). Bad_L is X_q-measurable because all returns w_j and V depend on other E coordinates, and g X_q-measurable because q∉B. Conditional variance infimum over X_q-measurable predictors yields

    **E[1_Bad Var(f|X_q)] ≤ E[r²1_Bad]
                  ≤ 2C D(ℓ_D/L)^p+2 I_frame.**            (5)

Thus this bounds bad-frame mass of the **actual local source variance**, not only unconditional frame reliability. It allows f to vary strongly in the opposite edges or to place source mass on rare frames, paying the resulting term explicitly.

## 4. Four actual opposite links have disjoint inward private pairs

For each of the four old flat tangential opposite edges used in w_j, select its true inward parallel mate by shifting one step in the old face normal. The flat inset ensures its origin inside the old base and disjoint original source, while the old selected opposite edge lies in B_old\B. Each pair has the sole shared normal/tangent plaquette. For distinct opposite offsets ±ν in the two other transverse directions, the tangential displacement has graph length at least two: opposite signs of one axis give separation two, and distinct axes differ in two coordinates. Adding possible one-normal-layer differences between private and old mates cannot make this a unit transverse displacement. Under periods≥4 and local nonwrap, no two parallel raw edges from different pairs share any elementary plaquette or are identical. Thus the four are a genuine matched family (not necessarily the original globally chosen class), with true conditional product only given their entire raw complement y_pair. This y_pair is contained in Y, since it removes both opposite edges and their private mates. B⊂y_pair, canonical old f independent of all four mates.

Consequently the audited v58 all-row joint pair innovation applies exactly, without assuming frame alignment:

    D ≥ E Var(f|y_pair, private mates) ≥ εβ E Var(f|y_pair)
      ≥ εβ E Var(f|Y) = εβ I_frame,     εβ≥cβ^-3.           (6)

The middle conditioning comparison uses y_pair⊂Y, not a claim of equal marginals. This is a real fallback when residual frame dependence large, not an extra cost counted independently from D. No summing overlapping such four-pair frame families as if independent.

## 5. Conditional local exposure consequence

For V_q>0, D>0, 0<η<1 choose L≥1 such that
    2C D(ℓ_D/L)^p ≤ η V_q/2
(e.g. L≥ℓ_D(4C D/(η V_q))^(1/p)).
If I_frame>η V_q/4, actual (6) pays D≥εβ η V_q/4. Otherwise (5) ensures

    **E[1_(||V^-1||≤L) Var(f|X_q)] ≥ (1−η)V_q.**            (7)

On each such genuine good frame, the exact v64 trace coordinates a1,b2,b3,b4 (b_j thermal) reconstruct q. For two possible q,q' in the same frame the radial and tangent components separate:

    β|q−q'|² = β|a1−a1'|² + |(V^T)^−1(b−b')|²
             ≤ β|a1−a1'|² + L² |b−b'|².

Thus (7) places most of the actual local q variance on genuinely conditioned neutral trace coordinates with bounded stated local thermal reconstruction cost, or (6) already exposes substantial actual variation through opposite-link refresh. No conclusion that linear covariance with any one trace detects nonlinear canonical f, or that V_q is scalar-independent of other old shell information. In particular a lower V_q≥κJ would be a genuine additional sufficient source input for the fallback; it is not obtained by local completeness or weighting.

## Remaining red

Actual source-weighted determinant cost of surviving g has a uniform conditional proof; full tangent inverse fractional moment has explicit source logarithm, and old residual bad-frame source variance is paid by (5)–(6). Overlapping-frame aggregation only for weighted integrability, not summing class energies. Still need actual V_q/J (or collective neutral source mass), suitable inverse budgets and geometry for remaining degree-three/corner and winding sectors, actual physical conditional information contraction and cumulative q>3. No J/A_h floor, generic PI/AT/gap, arbitrary source or independent exterior. Original alltime and actual cutoff/geometry retained. No training, merged Lean or mass-gap claim. Independent review requested.
