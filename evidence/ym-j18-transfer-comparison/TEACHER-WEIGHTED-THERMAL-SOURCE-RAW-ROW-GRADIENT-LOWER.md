# v51 actual source-weighted gradient lower from strong-thermal raw-row Poincare

Author: Uncle Ted.

Independent attempt on [immutable actual v51 machine decision](https://github.com/wwwourstudio/Axiom/blob/ef6f910fae844103a4d83808ea10817931f98f04/evidence/neo-research-frontiers/physical-ym/teacher-weighted-thermal-source-gradient-problem-decision.json). New local direction: genuine one-link normalized vMF Poincare with inverse-strength constant for **all** strengths (including weak rows), then the exact source-weighted logarithmic cost of weak thermal alignment. This yields a quantitative lower of actual canonical exterior gradient energy in terms of actual raw source innovation, with no additive absolute rare-event subtraction. It does not establish that raw innovation is a fixed fraction of J, or a lower on J/A_h.

## 1. Uniform inverse-strength Poincare for a true conditional row

On round unit S³ with normalized Haar, take actual Wilson one-link conditional law ρ(dq)∝e^(κx)dq, x=q·m, κ≥0, fixed mode m∈S³ for nonzero κ (arbitrary at zero). The weighted diffusion L=Δ+κ∇x·∇ is an auxiliary row generator, not physical original-time transfer. We prove for a universal numerical C (fixed curvature convention)

    Var_ρ F ≤ C/(1+κ) E_ρ |∇F|².                        (1)

This is not a uniform global Gibbs or spatial gap; only the exact compact one-link row at fixed exterior.

For κ≥6, consider the geodesic closed cap A={x≥1/2}, radius π/3 about m. Its smooth boundary is geodesically convex (outward second fundamental form cot(π/3) times boundary metric, positive). On the cap Hess x=−x metric and Ric=2 metric, so weighted Ric−Hess(logρ)=(2+κx)metric≥(2+κ/2)metric. Actual normalized restriction to cap with Neumann boundary consequently has Poincare constant at most (2+κ/2)^−1≤2/κ. Here is the usual direct proof in this particular geometry: integrated weighted Bochner/Reilly identity for a Neumann eigenfunction of −L on the cap gives
    ∫(LF)²ρ_A = ∫[||Hess F||²+(2+κx)|∇F|²]ρ_A
                         + ∫_boundary II(∇_boundary F,∇_boundary F)ρ_A,bdry
                ≥ (2+κ/2)∫|∇F|²ρ_A.
All boundary terms have the stated sign by Neumann derivative and convexity. The smooth positive-density elliptic Neumann problem on the fixed compact cap has compact-resolvent variational spectrum; for nonconstant eigenvalue λ, energy λ||F||² and square-generator λ²||F||² give λ≥2+κ/2. This proves the stated conditional cap Poincare (or apply eigenfunction expansion). It is a local analytic calculation, not a comparison to an exterior marginal or a source rare-cap subtraction.

To control the rest of the true row, use positive smooth Lyapunov multiplier W=exp(−κx/4). Exact Δx=−3x, |∇x|²=1−x² imply
    −LW/W = (3/16)κ²(1−x²)−(3/4)κx.
For x≤−1/2, this is ≥3κ/8; for −1/2≤x≤1/2, it is ≥9κ²/64−3κ/8≥3κ/8 for κ≥6. Everywhere it is ≥−3κ/4. On full compact S³, integration by parts gives for any smooth u
    ∫ (−LW/W)u² dρ
      =∫ [2u ∇log W·∇u−u²|∇log W|²]dρ ≤∫|∇u|²dρ
by square completion. Set u=F−E_(ρ|A) F; cap mean vanishes, so
    ∫_A u² dρ ≤ (2/κ)∫_A|∇F|²dρ.
Lyapunov inequality implies
    (3κ/8)∫_(A^c)u² ≤ ∫|∇F|²+(3κ/4)∫_A u².
Combine to give full ∫u²≤(26/(3κ))∫|∇F|². Since global variance ≤∫u² this proves inverse-κ estimate without discarding any rare configurations. For 0≤κ<6, comparison with Haar uses true ratio of max/min density exp(2κ), Haar first nonzero eigenvalue 3; Varρ F≤e^(2κ)/3∫|∇F|². Enlarging fixed C proves (1) for all κ. Sobolev extension by smooth approximation if needed. This is the stronger thermal row estimate rather than the older PI uniformly O(1) for vMF; no bootstrap from uniform physical mixing.

## 2. Actual canonical gradient lower and source-weighted log cost

Use the v51 exact original stationary unpinned Wilson raw μ, original Euclidean times, finite even dyadic spatial periods≥4, genuine outgoing nested exterior B⊂B_old with true separated crossing support. Let F_i original exact canonical centered source, f=P_Bold F_i, g=P_B F_i=P_B f, J=||g||², D=||f−g||². Select genuine eligible immediate-exterior tangent e with old f support disjoint e as in v49-v51. X=B except e, Y=all raw except e. Actual q_e row conditional Y is normalized vMF with κ(Y)=β|H_e(Y)|, H_e sum six genuine unit oriented staples (even under arbitrary actual exterior). g as function in q_e has smooth versions by the audited actual posterior identity; all-time X,Y permitted. f is Y-measurable in this separated geometry. Put

    V_Y=Var_μ(g|Y),    I=E V_Y=I_e(g),    ℰ=E|∇_e g|².

Actual conditional application of (1), then average, gives the exact thermal-strength weighted gradient lower

    **ℰ ≥ c E[(1+κ(Y)) V_Y].**                            (2)

No rare-field subtraction. Indeed (1) on each row rearranges pointwise given Y and then integrates. A first simple consequence is uniform ℰ≥c I. On actual thermal row |H_e|≥3 gives contribution ≥3cβ E[V_Y1_good]; but discarding rare rows is not needed for the following source-relative version.

Let T=βΣ_(six actual incident p) d_p with d_p=1−q_e·w_p. Triangle and actual alignment give |H_e|≥q_e·H_e=6−Σ d_p, so κ≥6β−T pointwise in raw field. Actual distinct-plaquette exponential moment from v13 ensures E exp(aT)≤C_a^6 for fixed 0<a<1/8 uniformly β, volume, time. It is unconditional actual law, not arbitrary conditional tail. From true source thermal moments and projection contraction ||g||_4≤C_r√A_h with A_h=h⁴β^-4. Since V_Y≤E[(g−f)²|Y] for the actual Y-measurable f, E V_Y²≤E|g−f|⁴≤C_r A_h², and I≤D also. One may use the same moment upper via conditional mean competitor zero. No lower on I or D or J.

If I>0 define actual source-innovation weighted probability dμ_I=(V_Y/I)dμ (density can vanish). Its relative entropy against μ obeys

    KL(μ_I||μ) ≤ log(E V_Y²/I²)
              ≤ C_r + 2 log_+(A_h/I),

by Jensen under μ_I (define 0 log 0=0). Entropy variational inequality with aT gives

    E[V_Y T] ≤ (I/a)(KL(μ_I||μ)+log E e^(aT))
              ≤ C_r I [1+log_+(A_h/I)].

Thus (2) and κ≥6β−T give the **actual logarithmic gradient lower**

    **ℰ ≥ c I [1+(6β−C_r ℓ_I)_+],  ℓ_I=1+log_+(A_h/I).** (3)

For I=0 no quotient needed, lower zero. Proof: EκV_Y≥6βI−E TV_Y and also ≥0. This requires no rare term of absolute A_h scale and no assumption of a source lower relative A_h. It pinpoints weak/poorly aligned actual row energy concentration with the correct source-weighted cost. If log_+(A_h/I)=o(β) on an actual sequence then ℰ≥c′β I. Conversely ℰ=o(β I) with I>0 along growing β forces log_+(A_h/I)≥c_r β eventually (actual exponentially small innovation relative A_h); this is a necessary condition, not a proof the actual sequence has such behavior.

A supplementary simpler localization is possible in an eligible flat tangent geometry with five actual exterior returns: H_ext(X) sum of five known exterior staples, H_e=H_ext+one inward W. If |H_ext(X)|≥4 then every actual hidden completion has |H_e|≥3, so conditional on such genuine exterior X the raw gradient controls the whole actual raw innovation. The bad X event probability ≤Ce^-cβ by |H_ext|≥5−Σ_five actual defects. Still its **source-weighted** variance must be paid; (3) avoids asserting it negligible relative J. No ordinary exterior mixture Poincare or projected gap is inferred by this observation.

## 3. Relation to selected physical criterion and limits

This provides a direct actual conversion from true original raw immediate-shell deletion innovation I_e(g) into the selected v51 gradient energy ℰ with β thermal scaling, under explicit logarithmic source budget. It is a lower, not the posterior derivative upper already established. If one can independently prove I_e≥κ₀J at eligible matched radii and ℓ_I≪β (or appropriate constants in (3)), then ℰ≥c′κ₀βJ. Inserting into the already audited v50 actual score relation could prove Dℓ≥cJ under compatible budgets; alternatively a useful raw I_e itself feeds the prior direct spatial partial-erasure mechanism. These are alternative routes, not serial multiplication of independent proven gains. Neither I_e/J nor ℓ_I/β along the actual renormalized physical trajectory is established here, and no lower J/A_h is assumed. The all-order source tails at fixed thermal amplitude do not themselves rule out exponentially small I/A_h. For many e, sums of these inequalities need genuine compatible weights and actual source coverage; no full spatial decomposition asserted.

This local row cap is used only to prove an exact global one-row Poincare via Lyapunov; distinct from v48 thermal cap **comparison of exterior mixture vs raw posterior** and no discarded rare event in (1)-(3). Genuine original μ only, not restricted ν whose hard conditional Fisher may diverge. Actual source-relative immediate-shell gradient/raw variance and weighted Gram lower across expanding radius and original time, physical q>3/loss accumulation, cap, hidden/continuum remain red. No mass-gap claim or native Lean. Independent review requested.
