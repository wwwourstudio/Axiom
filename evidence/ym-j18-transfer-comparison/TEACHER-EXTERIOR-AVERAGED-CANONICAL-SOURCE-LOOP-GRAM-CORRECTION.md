# Actual canonical source: next thermal-order local loop correction to exterior susceptibility
Author: Uncle Ted.

Independent v41 attempt on [immutable actual teacher directive](https://github.com/wwwourstudio/Axiom/blob/4f64d556029609d0737c7ab115b25f902d302d8a/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v41/teacher-exterior-averaged-canonical-modal-problem-decision.json). New actual canonical-source quantitative refinement: one more inverse-temperature order of the radial/transverse source expansion gives an explicit fixed-stencil **loop-Gram correction** to the ordinary preferred-plaquette susceptibility. It lowers the uniform absolute source remainder from O(h²β^-3) to O(h²β^-4) on the true exterior-averaged response, including coherent original-time observations. This is not another row/denominator approximation, sign decoder or generic hidden variance; nor does the improvement prove the true corrected susceptibility small. The previous v9 leading source expansion and v40 frozen-projection/tilt mechanism are counted once.

## 1. Actual canonical source, thermal Gram variables and moment scales

Use actual stationary unpinned raw Wilson μ for finite even dyadic spatial periods ≥4 followed by original-time stationary limit, β≥2, genuine canonical interior source link i and fixed preferred staple a₀ among its six unit transported quaternion staples a_p. H=Σ a_p, x=q_i·a₀, true chosen elementary plaquette defect d=1−x, actual bare conditional P_i=E[·|all raw other links]. Let κ=β|H|, c=a₀·H/|H| where H≠0, and s=6−|H|, u=1−c. At H=0 choose c in [−1,1], irrelevant on good |H|≥3. True x is not Gaussian or independent of neighboring stars. Inherited no-log defect tail and actual s≤Σ_(p∋i)d_p give for every fixed p≥1,

    ||s||_p≤C_p/β,   0≤u≤s (when H≠0),  P(|H|<3)≤6C_* e^(−β/16).

The inequality u≤s follows Σ(1−a_p·H/|H|)=6−|H|; on H=0 simply u≤2≤s. Define local actual gauge-invariant Gram scalars

    w=(36−|H|²)/12 = s−s²/12,
    r=1−(a₀·H)/6 = u+s/6−us/6  (on nonzero H),
    ũ=r−w/6 = u−us/6+s²/72 (there).

Both w,r are explicit fixed-degree polynomials of ordinary relative-staple loop traces a_p·a_q, with support exactly the finite source halo; no division by random strength. Actual ||w||_p,||ũ||_p≤C_p/β; for every fixed p, ||w−s||_p+||ũ−u||_p≤C_p/β² (also on bad set using inherited exponential tail). Indeed formulas hold on good and bounded s,u globally; same norm estimates on bad. Thermal-scaled variables U=βũ, S=βw therefore have uniform moments per fixed order. These are canonical source's actual local Gram marks, not external arbitrary modal contrasts.

## 2. Explicit second-order true vMF variance expansion

For central vMF radial X=q_i·H/|H| on unit S³, set t=1−X. Density proportional e^(−κt)√(t(2−t)) on [0,2]. For κ≥1 expand √(2−t)=√2(1−t/4+O(t²)) on [0,1], with uniform error; on [1,2] tails exponentially small. Integrating Gamma powers and dividing by denominator ≥c κ^-3/2 gives fixed-order normalized moments

    Eκ t = 3/(2κ) − 3/(8κ²) + O(κ^-3),
    Eκ t² = 15/(4κ²) − 15/(8κ³) + O(κ^-4),
    Varκ(X) = 3/(2κ²) − 3/(4κ³) + O(κ^-4).

For clarity, denominator relative coefficient at κ^-1 is −3/8 from Γ(5/2)/(4Γ(3/2)); numerator for Et is −5/8 (difference −1/4), numerator for Et² −7/8 (difference −1/2). All ratio remainders controlled using denominator lower, not formal expansion of stationary Wilson law. Also exact IBP Eκ(1−X²)/3=Eκ X/κ (integrate derivative exp κx(1−x²)^1.5), so

    Eκ(1−X²)/3 = 1/κ − 3/(2κ²)+O(κ^-3).

Let b=P_i d=1−c Eκ X and Q=Var_i(x)=c² Varκ(X)+(1−c²)Eκ(1−X²)/3, exact conditional rotational decomposition. On good |H|≥3, κ=β(6−s), 0≤s≤3, u≤s. Expand inverse factors using bounded denominators; every omitted product with total thermal weight at least k has L^p norm O_p(β^-k) by the actual all-order moment estimates above (use Hölder products; assign s,u order β^-1). In particular

    b = u + 1/(4β) + s/(24β) − u/(4β) − 1/(96β²)
            + O_Lp(β^-3).

Radial part:
    c² Varκ X =
       1/(24β²) + s/(72β²) − u/(12β²) − 1/(288β³)
       + O_Lp(β^-4).

Tangential part:
    (1−c²) Eκ(1−X²)/3 =
       u/(3β) + us/(18β) − u²/(6β) − u/(12β²)
       + O_Lp(β^-4).

For example inverse strength 1/(6−s)=1/6+s/36+O(s²), inverse square 1/(6−s)²=1/36+s/108+O(s²); cubic term at s=0, and multiply c²=1−2u+u² or 1−c²=2u−u². Leading coefficient checks at perfectly aligned staples s=u=0: b=1/(4β)−1/(96β²)+O(β^-3), Q=1/(24β²)−1/(288β³)+O(β^-4). On bad |H|<3, raw conditional b,Q bounded, Gram quantities bounded unscaled, actual exponentially small mass gives the same L^p remainder orders for every fixed p. Subtract b/(3β)−1/(24β²) to obtain the **new correction**:

    Q = b/(3β) − 1/(24β²)
          + us/(18β) − u²/(6β) − u/(12β²)
          + O_Lp(β^-4).                                   (1)

Replace u,s in these order-β^-3 corrections by ũ,w: errors are L^p O(β^-4) because differences O(β^-2) and products paired with another O(β^-1). Hence with true local polynomial thermal correction

    C_i = US/18 − U²/6 − U/12

one has for every fixed finite p

    **Q = b/(3β) − 1/(24β²) + β^-3 C_i + O_Lp(β^-4).**     (2)

The local polynomial has degree at most two in the actual scaled loop-Gram coordinates; ||C_i||_p≤C_p. This improves the inherited v9 unstructured O(β^-3) residual by evaluating its leading random dependence, not another generic high-temperature covariance statement.

## 3. Actual corrected canonically signed exterior observation response

For true canonical F_i=M_i(h)−E M_i(h), |h|≤r, inherited actual v9 conditional replica fourth moment gives M_i(h)−1=h²Q+O_Lp(h⁴β^-4). Since |h| bounded, (2) implies

    F_i = (h²/(3β²)) P_i[βd−E(βd)]
           + h²β^-3(C_i−E C_i) + e_i^(2),
    **||e_i^(2)||₂ ≤ C_r h²β^-4=:δ₂.**                     (3)

C_i is actual staple-measurable, independent of the source q_i conditional integration. At h=0 both terms zero. Put c_h=h²/(3β²), new *effective local raw perturbation mark*

    S_eff = β d + (3/β) C_i,     S_eff,0=S_eff−E S_eff.

Then F_i=c_h P_i S_eff,0+e_i^(2). Leading part is the ordinary raw preferred-plaquette energy; correction is an explicit, separate local fixed-degree loop polynomial, not merely another ordinary plaquette coupling. No claim actual correlations of the polynomial are controlled by the leading energy.

Use actual full outer exterior B, source link i interior so P_B P_i=P_B; actual full color complement C=C_j. With v_eff=P_B S_eff,0 and u_eff=P_C v_eff,

    ||g−c_h v_eff||₂ ≤δ₂,    ||h_j−c_h u_eff||₂≤δ₂.

For genuine whole coherent original-time O⊃Z (actual data or same-law output proxy as in v40) and actual nested projection Δ_O=P_O−P_Z, this yields

    | ||Δ_O h_j|| − c_h ||Δ_O u_eff|| | ≤δ₂,
    |√J−c_h ||v_eff||||≤δ₂.                                 (4)

This is a uniform corrected **source** error paid once over all observation modes/histories, not sum of per-prefix perturbation residuals. In particular actual latent heat/modal response after true B-conditioned redraw uses k_B=P_B h_j and the same actual (B,Y*) law as in audited v40; replacing h_j in its actual projection by u_eff gives the same δ₂ error (extra P_B contraction). No hidden-only innovation bound repeated. An actual upper on the corrected exterior susceptibility relative to ||v_eff||:

    ||Δ_O P_C P_B S_eff,0|| ≤η ||P_B S_eff,0||

would give true sqrtQ/√J ≤η+(1+η)δ₂/√J. Here J>0; no J/A_h lower assumed. The regime J/A_h≫β^-4 (A_h=h⁴β^-4) makes δ₂/√J→0, instead of J/A_h≫β^-2 for prior leading source correction. This is a strict improvement of the sufficient remainder budget, not a proved property of actual physical J.

## 4. Actual local tilt implementation without new approximations of rows

The corrected source mark has a true uniformly bounded exponential moment at some numerical scale. Indeed s≤Σ_incident d_p, s≤6, ũ=O(s), w=O(s), so |C_i|/β≤C β(s²)+Cs≤C′βΣ_incident d_p. Thus |S_eff|≤C″ βΣ_incident d_p; actual distinct local joint exponential moment yields E exp(a′|S_eff|)≤C (small genuine fixed a′>0). Hence a real exponential reweighting of the **actual** stationary ensemble by exp(τ S_eff) normalized, |τ|≤a′/8, has uniformly bounded L² derivatives through order three; normalizer Jensen lower and absolute exponential moment justify them as in v40. This is an actual local action perturbation by one plaquette plus fixed loop-Gram polynomial, not changing original physical clock or source definition. Applying inherited frozen baseline interior and color conditional kernels in the true order yields actual response derivative Δ_O P_C P_B S_eff,0; symmetric real τ finite difference has uniform L² error O(τ²), multiplied by c_h in canonical comparison. We do not count the previously audited frozen-kernel derivative/Bayes projection identity as new proof. Alternatively directly evaluate **two separate** signed susceptibilities of βd and C_i and combine linearly with 3/β, with actual cross terms respected; the single corrected local mark represents the same first derivative.

No actual corrected susceptibility is evaluated numerically or shown small. This narrows the source-local residual problem beyond v40 and gives an explicit new local test that must be bounded; it does not replace the physical request by an arbitrary all-function covariance. The higher-degree local Gram field can remain relevant when leading ordinary plaquette response cancels or J is smaller still. Can use the exact source expansion instead if one can control every local correction; no growing-order asymptotic claim made from fixed-order L^p constants.

## Remaining actual physical gate

Actual exterior-averaged/complement-correlated latent source response and true signed corrected local susceptibility compatible with J and coherent original-time history. Hidden-only innovations tied D from v40 separately; no implication actual total S+A+C0−Λ+L small or actual source output loss large. The improvement from δ₀ to δ₂ removes one explicit inverse-β order of local source approximation error, but the remaining local error must be localized if physically J≪h⁴β^-8. Need actual total angular/sign/thermal/high-band/coherent source budgets and cumulative q>3 squared physical profile, matched A_L and renormalized trajectory, actual finite-prism cap, hidden/continuum. No uniform physical attenuation, assumed global gap, mass gap or native Lean claim.
