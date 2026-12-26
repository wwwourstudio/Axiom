# JEPA v51 — actual nested Wilson source logarithmic decrement and matched lateral profile

Author: Uncle Ted.

Exact [machine-selected v51 problem ef6f910f](https://github.com/wwwourstudio/Axiom/blob/ef6f910fae844103a4d83808ea10817931f98f04/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v51/teacher-weighted-thermal-source-gradient-problem-decision.json). Independent method: solve the genuinely source-relative logarithmic decrement recurrence retained by v50 without assuming J/A_h or a bounded source-weighted logarithm. This gives an explicit useful **physical lateral-power-profile criterion** at actual nested separated shell counts, and a quantitative obstruction if only geometrically spaced shell steps are available. Does not establish the missing actual lower of the gradient/thermal Gram or the decrement. No synthetic law substituted for Wilson.

## 1. Exact actual nested source chain, with physical scale kept explicit

Use original stationary unpinned SU(2) Wilson μ at each fixed finite even dyadic spatial volume, β≥2, all original Euclidean times. Fix the genuine exact centered canonical F_i with |h|≤r, h≠0. Let B_n be actual complete lateral exteriors of nested outgoing-origin spatial free sets with radii R_n increasing, B_(n+1)⊂B_n; every step used below must be an actual eligible separated shell as in v49–51 (old source support separated from new selected e, no artificial saturated-axis seams, appropriate genuine exterior geometry). Define

    g_n=P_(B_n)^μ F_i, J_n=||g_n||²,
    D_n=||g_n−g_(n+1)||²=J_n−J_(n+1)≥0,
    A_h=h⁴ β^-4.

Exact P_(B_(n+1)) g_n=g_(n+1) by nested tower; no stochastic independence. The known true canonical source L² thermal bound (e.g. actual [v50 audited posterior proof](https://github.com/wwwourstudio/Axiom/blob/fb37726214820b15817c154a4ef9c21387fd885e/evidence/ym-j18-transfer-comparison/TEACHER-SOURCE-WEIGHTED-THERMAL-POSTERIOR-DIFFUSION-BAND.md) and inherited moment) gives J_0≤C_r A_h by conditional contraction. We use only this upper bound, not a lower or comparable size. If h=0 or J_n=0, source is trivial thereafter.

As precise selected v51 conditional target, suppose for each actual eligible step an independently proved lower
    D_n (1+log_+(A_h/D_n)) ≥ κ_n J_(n+1),                (1)
with actual known κ_n≥0. The left at D_n=0 is defined continuously to be zero. No such positive κ is asserted by this note. The audited v50 direct gradient estimate gives (1) **if** actual separated one-link source energy ℰ_n=E|∇_e g_(n+1)|²≥γ_n β J_(n+1): since I_e≥ℰ_n²/(C_r β² D_n ℓ_n²) and I_e≤D_n, one has κ_n=γ_n/√C_r (ℓ_n=1+log_+(A_h/D_n)). A direct actual relative decrement from a weighted Gram or restricted erasure, if genuinely transferred with its own budgets, also implies (1) with the corresponding coefficient. No repeated addition of these alternative mechanisms; (1) is an abstract form of the **actual original source** lower to be established. This note proves its consequence, not the lower itself.

## 2. Exact recurrence without uniform logarithmic loss or a positive initial source floor

Choose fixed C≥max(1,C_r), and while J_n>0 put
    x_n=J_n/A_h, d_n=D_n/A_h=x_n−x_(n+1),
    y_n=log(C/x_n)≥0,
    z_n=y_(n+1)−y_n=log(x_n/x_(n+1))≥0.
J hitting zero terminates and all subsequent exterior means zero. With positive next J and κ_n>0, (1) forces d_n>0. Replace κ_n by k_n=min(1,κ_n) (weaken, no loss of validity). Let r_n=1+log(1/k_n) for k_n>0. If z_n≤1, exact d_n/x_(n+1)=e^(z_n)−1 lies in [z_n,2z_n]. Also
    log_+(1/d_n)
      ≤ log_+(1/x_(n+1))+log_+(1/(e^(z_n)−1))
      ≤ y_(n+1)+log(1/z_n),
because C≥1. Substituting into (1) yields
    k_n ≤ 2 z_n [1+y_(n+1)+log(1/z_n)].                  (2)

Write L_n'=1+y_(n+1) (a dimensionless auxiliary log, NOT the matching physical L), ≥1. For z∈(0,1], z(L_n'+log(1/z)) is increasing since derivative L_n'−1+log(1/z)≥0. Set z_*=k_n/[16(L_n'+r_n)]≤1. Then
    2 z_* (L_n'+log(1/z_*))
      =(k_n/8)[L_n'+log16+log(L_n'+r_n)+log(1/k_n)]/(L_n'+r_n)
      < k_n,
since denominator ≥2, (L_n'+log(1/k_n))/(L_n'+r_n)≤1, log v/v≤1/e and log16/v≤log16/2. Hence (2) forces z_n≥z_* (also true if z_n>1). As a result
    (1+y_(n+1))²−(1+y_n)²
      = z_n(2+y_(n+1)+y_n)
      ≥ z_n L_n'
      ≥ k_n/[16(1+r_n)].
The last inequality uses L_n'/(L_n'+r_n)≥1/(1+r_n), since L_n'≥1. For κ_n=0 take right side zero, valid by monotonicity. Define
    S_n=Σ_(j=0,...,n−1) k_j/[2+log(1/k_j)],  k_j=0 term defined zero.
Summing actual scalar source decrements and rearranging gives the **uniform absolute lateral-source profile**
    **J_n ≤ C A_h exp[1−sqrt((1+y_0)²+S_n/16)]**
        ≤ C A_h exp[1−sqrt(1+S_n/16)].                   (3)
No logarithmic moment bound, J/A_h floor or source amplitude threshold assumed. If J_0 extremely tiny, its large y_0 only strengthens the absolute profile. Importantly not a uniform multiplicative bound relative J_0 when J_0/A_h→0; the relevant matching profile below is absolute with explicit thermal amplitude. If κ_n≥κ>0 at all actual steps, S_n≥c_κ n, giving true stretched exponential in the number of separated shell advances. For variable actual γ_n/κ_n, the displayed S_n is the sufficient cumulative coefficient, not an assumption of stationarity of gradients.

## 3. Translate actual shell counts to the required source lateral power profile

Use matching scale L in fine lattice units (a_lat L physical length, not the conditional thermal logarithm). Suppose actual shell family starts R_0≤C_0 L, and every step used satisfies R_(n+1)−R_n≤C_1 L, with fixed constants independent β, spatial periods and cutoff. This is compatible with ordinary separated shell advances by bounded fine lattice thickness or bounded physical matching scale thickness; it is NOT permission to assume source lower (1) at every radius or to invent artificial steps on saturated axes. For example ordinary nonwrapping rectangular side expansions by a fixed number of fine sites containing the old crossing strip give a genuine geometry while there is sufficient exterior, and can choose actual e on a transverse face away from corners where the prior support is disjoint. Whether the **actual required source response** is present in each such geometry remains red. On finite volumes only use actual separated eligible steps and their genuine radii; beyond last eligible shell monotonicity gives only the last bound, except if full spatial saturation makes the chosen exterior trivial. No unverified arbitrary-volume continuation.

For any actual R≥R_0 lying between two consecutive actual radii, J_R≤J_n by nested projections, n≥(R−R_0)/(C_1 L)−1. Thus for uniform κ and (3),
    J_R ≤ C A_h exp[1−sqrt(1+c_κ max(0,(R−R_0)/(C_1 L)−1))].
For every fixed q>3, elementary maximization of (1+t)^q exp(−c sqrt(t)) on t≥0 gives a finite constant C_(r,q,κ,C0,C1). Hence under these actual uniform step lower and coverage assumptions
    **J_R ≤ A_L (1+R/L)^(-q),  A_L=C_(r,q,κ,C0,C1) A_h.** (4)
For actual smaller radii R≤R_0 the true J_R≤C A_h also gives (4) after increasing C_q. No original-time truncation: g_n is the true complete lateral original-time posterior throughout; no auxiliary weighted diffusion is identified with physical time.

More generally the exact useful variable-rate cumulative sufficient condition from (3) is
    S_n ≥ 16 q² [log(1+R_(n+1)/L)]²
on actual steps in the desired range (or the same with R_n and interpolation constants under bounded spacing), with an arbitrary uniform additive allowance for finitely many initial steps. This yields (4) directly; constants can be relaxed by retaining y_0 and a larger A_L. Thus the logarithmic loss alone is not fatal: linear or suitably dense shell counts and actual uniform γ/κ give more than every fixed q>3. No absolute lower on J/A_h is needed. The remaining matching extrapolation inequalities involving m_extrap>6/(q−3), K_L, δ, ε, renormalized coupling and actual finite prism cap Q_(R,T) still require separate real estimates. This is the lateral **source squared norm** profile sought in the ledger, not a physical spectral gap or continuum construction.

## 4. Precise geometry obstruction: geometric-only steps do not suffice from (1)

A proof that can certify (1) only on shell radii increasing geometrically in R/L has much fewer verified steps. Even uniform κ then gives only the general upper exp(−c sqrt(log(1+R/L))), slower than every fixed polynomial power, unless more source information is available. This is a genuine obstruction to that *logical inference*, not a Wilson counterexample. To verify sharpness of the recurrence as a mathematical comparison, take the positive scalar sequence
    x_n=exp(−a sqrt(n+1)), a>0,
and d_n=x_n−x_(n+1), z_n=a/(sqrt(n+2)+sqrt(n+1)). Then d_n/x_(n+1)=e^(z_n)−1≥z_n, d_n≤x_n≤1, and 1+log(1/d_n)≥1+a sqrt(n+1). Hence
    (d_n/x_(n+1)) (1+log(1/d_n))
      ≥ a² sqrt(n+1)/(sqrt(n+2)+sqrt(n+1))
      ≥ a²/(1+sqrt 2).
Choose a≥sqrt(κ(1+sqrt 2)), so this sequence obeys the same logarithmic decrement (1) with x_0≤1 and every n. If the comparison radius grows like R_n/L≥c b^n, b>1, x_n/(1+R_n/L)^(-q)→∞ for every fixed q>0. Therefore the scalar hypotheses (including arbitrary small initial norm and upper thermal amplitude) cannot logically give a q-power profile with geometric-only proven steps. This comparison is **not claimed an actual canonical Wilson source sequence or false physical law**. It quantifies why actual shell spacing/count and degree of cumulative source loss matter. A genuinely large per-step κ depending radius, or stricter source estimate, could change this conclusion; no claim impossible.

## Scope and remaining physical gate

All source projection and decrement identities in §§1–3 concern actual original μ and exact F_i, with real separated shell geometry and previously audited weighted source-gradient bound. The new work is the exact nonlinear recurrence and quantitative cumulative physical lateral profile criterion, not another cap/entropy/Haar inverse or generic gradient estimate. It resolves the consequence of the **hypothetical actual logarithmic decrement** at appropriately dense proven shell steps, but no new noncircular γ or actual local/aggregate signed source Gram ≥cJ has been established. Actual lower (1) for enough steps remains the physical red leaf, alongside other restricted BCB/error budgets if used, cap in original time and matching/continuum. No restricted reflection positivity, no new training/Lean, and no Yang–Mills mass-gap claim. Independent audit requested.
