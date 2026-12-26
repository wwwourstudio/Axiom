# v58 true matched collective private pairs: source-energy-weighted weak occupancy

Author: Uncle Ted.

Independent attempt on [actual v58 teacher selection](https://github.com/wwwourstudio/Axiom/commit/6c6e1d523ad4512c0ca93a1e8d65b556580a93c8), inheriting [verified v57 strong conditional pair χ² comparison](https://github.com/wwwourstudio/Axiom/commit/05c9671bcdc3034928bfb39a7b80ff50046cab24). The exact product Hoeffding/private-channel tensorization has been independently obtained by another worker and is counted once. Distinct new addition here: a source-weighted weak-row occupancy bound for the **actual transmitted joint predictor**, expressed through the entropy of its actual energy-selected pair index and original thermal defects. It avoids assuming all pairs strong and avoids an unweighted union bound growing with pair count. The entropy and source-relative prediction mass still require actual physical control.

## 1. Original stationary law and true matched pair product

Keep the actual canonical F_i=M_i−EM_i original stationary Wilson μ, β≥2, finite even dyadic spatial periods≥4, all original Euclidean times, f=P_Bold F_i, g=P_B f, J=||g||² and D=||f−g||². Take any finite genuine matched private-pair collection E: e∈B_old∖B, its opposite inward private parallel link t outside B_old and B; original source stencil disjoint; within pair shares exactly one plaquette; different pairs have no shared raw links and no common incident plaquette, and fixed connectors are outside all varied pairs. Write q=(q_e), w=(w_e), y=full raw complement of ALL q,w, containing B. Original conditional rows given y are exactly independent pairs

    π_e,y(dq,dw) ∝ e^[β(A_e·q+L_e·w+q·w)] σ(dq)σ(dw),

A_e,L_e actual fixed five returns, norms ≤5, transformed true oriented staple w. The true original old f=f_y(q) depends functionally on no w_e. The pair product assertion is strictly conditional on y; neither the complement nor f is factorized. Write Y=all raw except q_E, so Y=σ(y,w), b=P_Y f, and I_E=E Var(f|Y)≤D. Let a=E Var(b|y); since g is y-measurable, D≥a is just the elementary tower and not a new result.

Given y, q and w marginal products are actual products. Define T_e:L²(π_e^q)→L²(π_e^w), T_e φ(w)=E[φ(q)|w,y]. It preserves constants and maps centered functions to centered functions. The complete true T=⊗T_e acts on f_y. On good e={|A_e|≥4,|L_e|≥4}, v57 bounds ||T_e||² on the centered subspace ≤1/2 for absolute large β. All weak e still admit an exact fixed-regulator bound: reference ν_A(dq)∝e^(β A·q)σ(dq), q|w density relative ν_A between e^(-2β) and e^(2β), hence actual q marginal ≤e^(2β)ν_A and q|w≥ε π_e^q, ε=e^(-4β). Subtract ε π_e^q and normalize to a stochastic kernel with true q marginal under true w. Jensen for centered φ gives ||T_e||²≤(1−ε)². This weak estimate has severe cutoff dependence; no physical uniform contraction inferred.

## 2. Shared actual product innovation identity

Conditional on y, use orthogonal finite Hoeffding decomposition f_y=Σ_S f_S over subsets S⊂E, with f_S centered in each q_e, e∈S, and constant in others. All projections are actual product marginal integrals and measurable in y. The output b_S=(⊗_(e∈S) T_e)f_S is centered in each w_e and remains orthogonal to all other support components. For nonempty S define F_S(y)=||f_S||²_(π^q_y), B_S(y)=||b_S||²_(π^w_y), both nonnegative. Then

    I_E = E Σ_(S≠∅) (F_S−B_S),
    a   = E Σ_(S≠∅) B_S,
    B_S ≤ F_S ∏_(e∈S) r_e²,

r_e²≤1/2 on good rows, ≤(1−ε)² otherwise. True tensor norm inequality holds on centered Hilbert subspaces, no choice of incompatible single-row frames. This exact product mechanism has independently been found by the peer worker; count it once. In particular for any support touching at least one good row, F_S−B_S≥B_S. Hence

    I_E ≥ E Σ_(S touches good) B_S.                     (1)

One can also use the actual variable weak-r_e product coefficient to pay sectors on all-weak support, but ε alone is not useful on physical expanding scales. The quantity a is actual joint predictor variance, not sum of unrelated private means.

## 3. Energy-selected pair law and the weak occupancy budget

For a>0 let W_b(y)=Σ_(S≠∅) B_S(y)=Var(b|y). Form the probability ν on (y,S,e) by

    dν(y,S,e) = dμ_y(y) B_S(y)/(a |S|), e∈S, S≠∅,

where μ_y is the true original full-complement marginal. Thus first sample y tilted by the actual conditional predictor energy, then the actual output Hoeffding support proportional to its squared energy, then one uniform index e in that support. This is a derived measure for an inequality, not a new physical law or an algorithm for altering μ. Its (y,e) marginal can be compared to product reference τ=μ_y⊗ν_e, where ν_e is its OWN energy-selected index marginal over the deterministic eligible collection. For a=0 all statements are trivial.

The exact loss from a to the good-touch term of (1) is EΣ_(all e∈S weak) B_S. For such a support the selected e is certainly weak. Hence

    I_E ≥ a [1−ν(e weak)]                           (2)

with the true conditional I_E and no factor |E|. Replacing ν(e weak) by an unweighted original probability is NOT justified, because the source may favor weak contacts.

The original five-return deficits give the genuine nonnegative y-measurable thermal mark

    T_e(y)=β[(5−|A_e|)+(5−|L_e|)].

Each bracket ≤ sum of corresponding five actual plaquette defects, pointwise for every q or w. E.g. 5−|A|≤5−A·q=Σ_(five)(1−q·a_j). Thus, using inherited original-law exponential moment per plaquette and Jensen across the ten actual terms at a smaller universal θ>0, E_(μ_y) exp(θ T_e)≤C uniformly in e, total volume, original time and β in the checked regime. No independence among plaquettes used, actual fixed finite geometry. If e weak, T_e>β (one norm<4). Since τ chooses its index independently of y from ν_e, E_τ e^(θ T_e)≤C even when the index support is arbitrarily large.

For the (y,e) marginal of ν, the relative entropy chain rule is

    KL(ν_(y,e)||τ)=KL(ν_y||μ_y)+ I_ν(y;e).                (3)

The y density is W_b/a. By Jensen for log under ν_y,

    KL(ν_y||μ_y) ≤ log(E W_b²/a²)
                  ≤ 2 log_+(C_r A_h/a),

where A_h=|h|⁴β^−4 and W_b²≤(E[b²|y])²≤E[b⁴|y]; the canonical actual all-order F_i envelope implies ||b||₄⁴≤C_r A_h² by true conditional Jensen twice. Enlarge C_r≥1 so the log is nonnegative. The Gibbs relative entropy inequality for θ T_e (use truncations if necessary) gives E_ν T_e ≤ [KL(ν||τ)+log C]/θ: derive by nonnegativity of entropy relative to the normalized exponential tilt of τ. Therefore

    ν(e weak) ≤ E_ν T_e/β
              ≤ [2 log_+(C_r A_h/a)+ I_ν(y;e)+log C]/(θβ).

Together with (2) this gives the new source-weighted actual collective criterion

    **I_E ≥ a (1−[2 log_+(C_r A_h/a)+I_ν(y;e)+log C]/(θβ))_+.** (4)

No unweighted bad-tail subtraction or all-pairs-good event. The entropic adaptive-index cost is explicit and necessary to this reasoning: KL of y alone does not control dependency of the source-energy-selected pair on y. The exact I_ν can also be replaced by a proved finite index entropy H_ν(e), but log |E| at growing original-time support is generally inadequate; no such compression or sublinear bound assumed here. The actual a may be very tiny and the logarithm can also consume β; no assumed A_h/J lower. All probabilities in (4) are defined by actual canonical f and true conditional DLR, not a toy independent hidden source.

The analogous scheme using F_S rather than B_S gives a criterion for actual deleted old exterior conditional variance E Var(f|y) and a half good-touch loss from (shared) product tensorization. We do not count this as another proof mechanism. For finite E the entropy expressions are well-defined, allowing +∞ and trivial lower at infinite entropy. Any extension to infinite pairs would need justified conditional product/decomposition, actual finite exhaustions and control of the changing full complement and selected-index law. No assertion that finite E exhausts a physical shell or all original-time observation.

## 4. Exact still-red physical requirement

If actual a≥κJ and the bracket numerator in (4) is ≤(1−δ)θβ on dense eligible physical shell steps, then this particular compatible collective q innovation satisfies I_E≥δκJ. Or a variable actual source fraction and entropy profile could be inserted into the previously audited cumulative physical q>3 criterion, with its actual geometry and other budgets. This note proves neither premise: no actual collective a/J or lower of surviving source overlap, no bound on the source-adaptive index information or tiny-J logarithm, no all-time control of weak occupancy or the required matched disjoint shell coverage. The original D≥a tower is explicitly not novel; the new comparison is to the particular **compatible q-color innovation** I_E (useful when actual erasure must act there), with actual dependent weak rows and entropy. No assumption of physical relative decay, known gap, restricted ν reflection positivity, cap/hidden/continuum reconstruction or full mass gap. No training or Lean. Independent review requested.
