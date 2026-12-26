# JEPA v58 — actual matched private-pair weak-sector allocation and weighted innovation

Author: Uncle Ted.

Independent attempt on the [actual frozen v58 teacher problem](https://github.com/wwwourstudio/Axiom/commit/6c6e1d523ad4512c0ca93a1e8d65b556580a93c8), using the audited v57 [strong pair χ² bound](https://github.com/wwwourstudio/Axiom/commit/05c9671bcdc3034928bfb39a7b80ff50046cab24), audit 08051fb1. Genuine matched pair products admit a collective conditional source innovation bound by support-sector weights, even when not all rows are strong. A normalized allocation of source interaction energy to active pair indices pays weak-field tails without a multiplicative pair count; its precise entropy and source-relative logarithm remain a constraint. This does not prove the collective source mass is a fixed fraction of J.

## 1. Actual eligible matched pairs, not independent exterior

Original stationary unpinned Wilson μ, β≥2, finite even spatial periods, actual original Euclidean time histories. Genuine nested exteriors B⊂B_old, f=P_Bold F_i for canonical centered neutral local F_i, g=P_B f, J=||g||², D=||f−g||². Let E be finite matched private pairs e,t_e with old e∈B_old\B and inward opposite t_e outside B_old,B; ordinary eligible nonwrapped geometry, distinct raw links, one shared plaquette within each pair, **no plaquette incident to variables in two different pairs**. Actual source stencil disjoint from varied edges. Let y be full raw complement of ALL pair links, B⊂y. Conditional on y, the original DLR law is exactly product over pairs of

    π_e(dq_e,dw_e|y)∝ exp β[A_e·q_e+L_e·w_e+q_e·w_e] σ(dq_e)σ(dw_e),

where A_e,L_e actual fixed five-return sums, no variable of another pair present. Thus f=f_y(Q) is functionally independent of all W. No factorization of y or actual source f across pairs is assumed. Let P=y∨σ(W), b=P_P f and

    I_E=||f−b||²=E Var(f|y,W)≤D

by B⊂P. This is genuine conditional local innovation, not an arbitrary replacement of D. The case no pairs is vacuous.

## 2. Uniform weak-row contraction (severe but volume independent)

Fix actual y and one pair, abbreviate product reference ν_q×ν_w with its true fixed field weights exp(β A·q), exp(β L·w). Let K(q,w)=exp(β q·w), so e^-β≤K≤e^β. Relative to ν product, π=K/Z and Z=E_ν K; its marginal ratios are a(q)/Z and b_0(w)/Z where a=E_νw K, b_0=E_νq K. The ratio to the **true pair marginal product** is exactly

    dπ/d(π_q⊗π_w) = K Z/(a b_0) ≥ exp(−4β).

Consequently π=ε(π_q⊗π_w)+(1−ε)R, ε=e^-4β, where R is a nonnegative normalized joint law with the same two marginals. The operator T:u(q)↦E_π[u(q)|w] on centered L² functions has norm at most 1−ε, since the independent part annihilates centered means and residual channel has norm≤1 by Jensen. This lower mixture is valid for every weak row and all fixed fields: it does not use Haar comparison of the entire product of pairs, which would cost exponentially in pair count.

For a strong row e∈G(y)={e: |A_e|,|L_e|≥4}, at β≥the absolute β0 of the audited v57 proof, true pair χ² relative its true product marginal is ≤1/2. Cauchy on each centered channel shows operator norm≤1/√2 (the centered kernel density minus one has Hilbert-Schmidt norm≤√χ²). Define certified upper norms ρ_e(y)=1/√2 on good rows for β≥β0, otherwise 1−ε everywhere. We use the good/weak distinction below only when β≥β0. No assertion of actual strong event on all rows.

## 3. Exact product sector decomposition and weighted collective innovation

At each y let π_Q=⊗π_(e,q|y), π_W=⊗π_(e,w|y). The actual f_y(Q) has orthogonal conditional ANOVA decomposition
    f_y = f_∅(y)+Σ_(∅≠S⊂E) f_S(y,Q_S),
where each f_S integrates to zero in each coordinate of S with actual marginal π_(e,q|y). Construct via products of commuting marginal conditional averaging and centered complements; no basis choice. Put v_S(y)=||f_S||²_(π_Q), V(y)=Σ_S v_S=Var(f|y). The actual b_y(W) equals f_∅+Σ_S T_S f_S with T_S=⊗_(e∈S) T_e acting on the centered tensor factors, preserving zero means in each coordinate. Thus the images for distinct S remain orthogonal in π_W, and

    E[Var(f|y,W)|y] 
        = Σ_(S≠∅) [v_S−||T_S f_S||²]
        ≥ Σ_(S≠∅) [1−∏_(e∈S)ρ_e²] v_S.                   (1)

The tensor bound follows by applying each row operator on its own coordinate successively with the other coordinates integrated, preserving centeredness. All the source interaction sectors, even high-degree in q, are retained; no singleton-only claim.

In particular every nonempty S touching at least one good row has loss≥1/2, even when its other coordinates are weak. A weak-only S of size k has loss≥1−(1−ε)^(2k), which is strictly positive but severe at fixed k and large β. Let

    V_bad(y)=Σ_(∅≠S⊂E\G(y)) v_S(y)
            =Var(E[f|y,Q_(E\G(y))] |y).

The last conditional equality treats G(y) as actual y-measurable set, not an exterior event imposed after prediction. Thus (1) implies

    **I_E ≥ ½ E[V−V_bad] + E Σ_(weak-only S) [1−(1−ε)^(2|S|)] v_S.** (2)

It also implies I_E≥δ E V with δ=1−(1−ε)^2 (β≥2, δ<1/2), even if every pair is weak. This baseline is not physical cutoff compatible in general. It provides a true finite local contraction and no multiplicative count or all-good requirement. The actual b variance on sectors touching a good row is at most ½ times corresponding f sector variance; no lower bound on v_S from the channel estimate alone.

## 4. Source-weighted weak allocation, no multiplicative pair count

The obstruction V_bad is the source interaction energy supported entirely on weak coordinates, not the probability that at least one row is weak. Define a nonnegative source allocation

    a_e(y)=Σ_(S∋e) v_S(y)/|S|.

Then exactly Σ_e a_e(y)=V(y), and

    **V_bad(y)≤Σ_(e∉G(y)) a_e(y)**                              (3)

because every weak-only S contributes its whole weight to the right, while mixed S contributes only its weak-index fraction and cannot make (3) false. No multiplicative degree factor. Each a_e≤V≤E[f²|y], and with the actual canonical envelope ||F_i||_p≤C_r p²√A_h (A_h=|h|⁴β^-4), conditional Jensen gives ||a_e||_p≤C_r p⁴ A_h, uniformly in pair count.

If e weak, then either |A_e|<4 or |L_e|<4. In the first case for **every actual q_e** the sum of its five fixed exterior plaquette defects is 5−q_e·A_e≥5−|A_e|>1. The second case uses the same identity for actual w_e after staple orientation transport and its five fixed returns. Hence with actual defect sum T_e=β times the sum of defects of plaquettes incident to either pair link, taking a shared plaquette once, we have

    1_(e weak) ≤ T_e/β

pointwise. There are at most eleven such actual plaquettes; the original uniform exponential single-defect moment and finite Jensen/Hölder at reduced exponent give E exp(c T_e)≤C independent of count, with no assumed independence of plaquettes. Since a_e is y-measurable, expectation of a_e T_e uses the same original μ (not conditional good law).

Put d_e=E a_e, d_tot=Σ d_e=E V≤D by B⊂y. For d_e>0 the actual source-weighted tail bound gives

    E[a_e T_e]≤C_r d_e [1+log_+(A_h/d_e)].

For clarity, from ||a_e||_p≤C_r p⁴ A_h and P(T_e>t)≤Cexp(−ct), Hölder with p=2 gives E[a_e 1_(T_e>t)]≤C_r A_h exp(−ct/2). Integrate the tail using also ≤d_e and split at t_*=(2/c) log_+(C_r A_h/d_e); this directly proves the displayed estimate (uniform constants). Zero d_e implies a_e=0 a.s. Therefore (3) yields

    E V_bad ≤ min{ d_tot, (C_r/β) Σ_e d_e[1+log_+(A_h/d_e)] }.

If d_tot>0, let p_e=d_e/d_tot (zero terms omitted), H(p)=Σ p_e log(1/p_e). Since log_+(A_h/d_e)≤log_+(A_h/d_tot)+log(1/p_e),

    **E V_bad ≤ d_tot min{1, (C_r/β)[1+log_+(A_h/d_tot)+H(p)]}.** (4)

This is actual source-weighted weak-row control with no multiplicative number of pairs. The entropy cost ≤log|E| is not assumed small; it measures spread of the actual source interaction allocation across pair labels. At physical shell sizes it can be large; if J or d_tot is tiny, the logarithm can also be large. Neither is discarded. The bound is zero when d_tot=0; h=0 gives zero canonical source.

In particular, if the *actual* d_tot≥r J and the bracket loss in (4)≤α<1 with sufficient physical shell coverage, (2) gives D≥I_E≥(1−α)r J/2. A stronger version uses the exact weak-only support order weights in (2) instead of ignoring their paid but severe contraction. These are explicit sufficient source-relative criteria, not conclusions that the premises hold. Unlike multiplying a good-row probability for all pairs, (4) only charges the actual source-weighted weak-only sector. Unlike the direct tower I_E≤D, (2)-(4) provide a genuine comparison between local joint source variation and its actual post-pair innovation.

## Remaining physical gate

Need actual d_tot/J (joint source variation) and actual source allocation/weak-only mass at enough eligible matched physical shell steps; products require genuinely disjoint incidence conditional on full y, not independently drawn overlapping pairs or independent exteriors. The weak-row mixture and weighted sector product are exact but may be severe; entropy allocation avoids count multiplication, not the possible physical log count itself. No source-independent all-good, J/A_h floor, generic arbitrary function substituted for canonical F_i, or actual physical q>3/matching/cap/hidden/continuum, mass gap. No training or Lean merge. Independent audit requested.
