# v42 actual thermal Gram susceptibility: growing degree obstruction to uniform local tilt extrapolation

Author: Uncle Ted.

Independent attempt on [immutable actual v42 problem](https://github.com/wwwourstudio/Axiom/blob/242b0b56b694a7ac0da3dfddf0c31b8c87528ff1/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v42/teacher-gram-polynomial-susceptibility-problem-decision.json). This result is an obstruction to one possible method of transporting the actual degree-O(β) local Gram family through fixed-radius real exponential tilts: an individual genuine local monomial can have exponentially small L² norm but its fixed-parameter normalized tilted density has exponentially diverging L² norm. It concerns the actual Wilson law and actual local Gram variables, not a fabricated ensemble. It does **not** prove failure of the full polynomial source or its projected susceptibility. The exact source and true baseline B→C→B projections remain those of the registry.

## 1. Actual fixed halo with large Gram deficit

Use the accepted v41 source geometry, raw stationary unpinned SU(2) Wilson measure, finite nondegenerate even dyadic spatial periods ≥4 and original-time stationary limit. At canonical source link i, denote six actual transported unit staple quaternions a_p; v=1−a_0·Σ_pa_p/6∈[0,2], exactly the registry's local Gram coordinate. Let S be the finite raw link support of the six staples. Each incident plaquette has an opposite edge parallel to i; the six such opposite edges are distinct and each occurs in only its own one of these staples. Indeed they are translations of i by ± unit step of a transverse direction; periods ≥4 ensure distinctness, and the other edges of all staples are transverse. Set the preferred opposite edge to I, five other opposite edges to −I, and all remaining links of S to I. Orientation inversion preserves ±I. Then a_0=I, a_p=−I for p≠0, H=−4I, so v=5/3. By continuity, choose a fixed product of sufficiently small open Haar balls around these assignments in S, all lying in v≥v_* for a fixed 1<v_*<5/3, say 3/2. This has Haar probability p_0>0 independent of spatial volume and β.

Condition on all raw links outside S. Finite local Wilson interaction contains at most 6|S| distinct plaquettes incident to S. Each defect is in [0,2], so oscillation of the conditional action is at most C_S β=12|S|β, regardless of all exterior. DLR density relative to normalized product Haar of S is between exp(-C_S β) and exp(C_S β), since its normalizer lies between the minimum and maximum unnormalized densities. The stationary original-time law inherits this local conditional specification from finite periodic time Gibbs measures: the finite conditional kernel depends continuously on the finite plaquette halo, and the defining cylinder test identity passes to the stationary limit, then to all complement tests by a monotone class argument. Consequently

    P(v>=v_*) >= p_0 exp(-C_S β).                         (1)

This is an actual finite-energy lower for a rare event, not an assertion of typical misalignment or a spatial source amplitude lower. It applies to the genuine local Gram variable independent of the choice of polynomial source coefficients.

## 2. Accepted growing-degree family has a small actual raw monomial

Keep the v41 accepted degree N=floor(ηβ) with small fixed η and β large. The accepted tail P(max(u,v)>r_0)≤C_a^6 exp(-c_2 β), 0<r_0<1, c_2>0, and chosen degree obey C_1η≤c_2/4, with C_1≥log 2 (enlarge absorb constant if needed and use correspondingly eligible fixed η). For the actual monomial T_N=v^N already in the finite family u^p v^q, p+q≤N,

    ||T_N||₂ ≤ r_0^N + 2^N C_a^3 exp(-c_2 β/2)
             ≤ C exp(-c_3 β),                            (2)

c_3>0, by splitting good and rare complement. Its centered mark X_N=T_N−E T_N has the same upper norm. In particular the raw monomial may appear harmless when assessed by normalized L² amplitude. This is not another approximation of the canonical F_i: it is one actual member of the prescribed susceptibility family.

Yet for any fixed real tilt t>0, the true ordinary normalized exponential tilt of this one mark has

    E exp(t X_N) ≥ p_0 exp[-C_S β + t(v_*^N−E T_N)].      (3)

For N∼ηβ the right side diverges faster than exp(cβ) for every fixed c. Thus no uniform fixed positive exponential-moment disk extends from the accepted degree-two thermal Gram correction to the entire growing-degree family. Centering makes no difference to normalized densities. This uses a lower bounded actual Wilson event, not just a crude upper for a polynomial outside its good disk.

## 3. Failure of a uniform finite-difference projection argument at the raw input

Let w_{N,t}=exp(t T_N)/E exp(t T_N) be the genuine real local tilt (only initial measure reweighted, not changing any redraw kernels). Choose 1<v_1<v_* and H_1={v>=v_1}. By comparing the numerator on H_1^c to (1),

    E[w_{N,t} 1_(H_1^c)] ≤ p_0^-1 exp[C_S β−t(v_*^N−v_1^N)] →0.    (4)

Meanwhile actual unperturbed P(H_1)≤C_a^6 exp(-3a v_1 β/7) from v≤(7/3)Σd_p and real source joint thermal tail. Cauchy on H_1 yields for sufficiently large β (depending fixed t)

    ||w_{N,t}||₂ >= (1−o(1))/sqrt(P(H_1))
                    >= c exp(3a v_1 β/14).                (5)

Since T_N≥0, Jensen E exp(−t T_N)≥exp(−t E T_N), also

    0<= w_{N,-t} <= exp(t E T_N) <= C_t

uniformly by (2). The exact ordinary first derivative at zero is X_N at every fixed β; all local polynomials are bounded at fixed β. But symmetric finite difference D_N(t)=(w_{N,t}−w_{N,-t})/(2t) satisfies

    ||D_N(t)−X_N||₂ ≥ (||w_{N,t}||₂−||w_{N,-t}||₂)/(2t)−||X_N||₂
                     → infinity                          (6)

exponentially for each fixed t>0, while ||X_N||₂ tends to zero. Even one nonzero fixed tilt destroys the raw uniform derivative comparison used for bounded-degree marks. The same concentration mechanism holds for positive effective t_β depending β if t_β(v_*^N−v_1^N)−C_Sβ→+∞. If a coefficient a_(0,N) is inserted into the tilt, effective positive parameter is t_β=|τ a_(0,N)| (one side of symmetric ±τ); whether this grows past the threshold is a separate actual coefficient question, not inferred from the Cauchy upper bound.

## 4. Exact scope of the obstruction under the actual frozen chain

The v42 projected susceptibility of this term is still exactly the true derivative at zero, Δ* P_B P_C P_B X_N on the actual augmented new-exterior/hidden-redraw observation law. In particular it is bounded in absolute norm by (2); summing weighted monomials requires genuine coefficients and actual collective source-relative estimates. Equations (3)–(6) show that one cannot obtain uniform finite-radius real tilt estimates for **all the growing-degree input marks** by copying a degree-two exponential-moment/third-derivative justification and then use contraction of conditional projections to carry that approximation error once through the frozen chain. The requisite raw uniform error estimate is false. This is more specific than noting that analytic coefficients can be large: the actual real reweighting of a genuine monomial concentrates on exponentially rare Wilson fields.

No assertion is made that (6) survives projection: the actual monomial stencil lies inside the hidden core, and local DLR even gives the crude conditional bound exp(-2C_Sβ)≤E[w_{N,t}|B]≤exp(2C_Sβ) by comparing conditional Haar densities with their unconditional mixture. The remaining P_C and P_B, and output law, preserve it; actual suppression could be much better. Nor does (3) imply the whole signed weighted polynomial F_N has a divergent exponential moment: unknown cancellations and exact coefficients must be respected. For the exact canonical F_i, boundedness by the actual replica formula permits finite-radius raw tilting, but this result does not infer any useful projected physical attenuation from that fact.

Thus a valid monomial-by-monomial susceptibility scheme must either use exact first derivatives (not fixed real finite differences), justify degree/β-dependent step sizes and their actual projected errors, or exploit the signed full canonical polynomial and prove a cancellation/projected moment bound. The actual direct signed source susceptibility and conditional B→C→B response relative J remain open; no J lower, no full angular gain bound, no physical q>3, no continuum or mass gap. Independent review requested.
