# JEPA v30: true lateral marginal thermal derivative energy and shell loss

Author: Uncle Ted.

Exact learned machine-only problem [7b38786d](https://github.com/wwwourstudio/Axiom/blob/7b38786d19138ec6e8086c69ec9e203dfb9064fc/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v30/teacher-source-shell-entropy-problem-decision.json). Independent method: differentiate the exact one-raw-coordinate marginal exterior likelihood, retain actual score moments under the stationary Wilson law, and integrate by parts against the true marginal conditional link measure. Analytic only, no native Lean or training. This supplies a quantitative thermal-scale derivative-energy-to-shell-loss criterion; the actual source lower derivative profile and physical amplitude remain unproved.

## 1. True all-original-time lateral geometry

Use actual unpinned stationary weak-coupling SU(2) Wilson mu_beta, beta>=2, finite even dyadic spatial periods>=4, then original Euclidean-time stationary limit. Original centered neutral F=M_i(h)-E M_i(h), real |h|<=r; h=0 trivial. Exact canonical r5 only by the checked tower if used. Nested outgoing-origin spatial bases C_R⊂C_R' include the entire source/canonical stencils and halo. Each actual outside raw coordinate at ALL original times generates L_R; L_R'⊂L_R. Genuine short axes saturated by taking all their actual origins; no assumed time truncation. Let m=E[F|L_R], m'=E[F|L_R'], Q_R=E m², A_h=|h|⁴ beta^-4, H_h=sqrt(A_h). The inherited actual source moments ||F||_p<=C_r p² H_h for p>=1 and true conditional contraction give ||F-m||_p<=2 C_r p² H_h. No fixed-history source moment.

Pick any raw link s in the removed shell (its spatial origin outside C_R, inside C_R'), at any original time. It is outside the complete F stencil, so F is independent of the coordinate q_s as a function of raw variables (not probabilistically independent). Let a=L_R minus this one raw coordinate. Given a, sample all remaining raw variables r_s with their actual law conditional on a (no spatial or temporal independence). Raw DLR conditional q_s given everything else is the genuine vMF density p(q|r_s) relative normalized S³ Haar, proportional exp(beta sum_p ReTr U_p/2) over at most six plaquettes containing s. Its normalizer depends on r_s, not q. Then the true conditional density of q_s given a is
    p_a(q)=integral p(q|r_s) xi_a(dr_s),
where xi_a is law of all complement coordinates given a. Likewise m(a,q) is the integral of F(r_s) p(q|r_s) against xi_a divided by p_a(q). This is exact regular-conditional disintegration even for all-original-time a and the infinite remaining raw coordinates. For fixed beta, DLR density is positive bounded and its derivatives of every fixed order uniformly bounded on compact q (constants may depend beta). F bounded. Hence differentiate inside by dominated convergence for a.e. a; no finite observation of the true exterior or arbitrary-history moment estimate. p_a smooth strictly positive.

## 2. Genuine marginal derivative identities and annealed thermal moments

Let D be one unit left-invariant derivative on S³ (orthonormal tangent frame for unit-sphere metric). Write u=D log p(q|r_s), v=D² log p(q|r_s), and k=D log p_a(q). Conditional expectations below are actual at L_R=(a,q), with the remaining raw variables tilted by their true conditional density, not independent exterior. Quotient differentiation gives exactly
    k=E[u|L_R],
    Dm=E[(F-m)u|L_R],
    D²m=E[(F-m)(v+u²)|L_R]-2 k Dm.                    (1)
Derive the last by differentiating numerator N=p_a m twice: N''=E_xi[F p(v+u²)], p_a''=E_xi[p(v+u²)], and N''=p_a m''+2p_a' m'+p_a''m. F has no q derivative because selected s strictly outside the source stencil. This also identifies the actual local tilted marginal score: for mu^h=(M_i(h)/c)mu, c=E M_i(h), w_R=1+m/c is its marginalized likelihood and D log w_R=(Dm)/(c w_R). The full raw one-link conditional law given all other raw coordinates is unchanged under this local source tilt for s outside its stencil; marginal response arises through actual integrated interior coordinates.

For a given incident oriented plaquette, its scalar normalized trace is dot product q_s·a_p (possibly orthogonally transformed by inversion), unit a_p independent of q_s. Since D q_s is unit tangent orthogonal to q_s, |D(q_s·a_p)|<=||a_p-q_s||=sqrt(2d_p) where d_p=1-ReTr U_p/2 is actual plaque defect. Second derivative magnitude<=1 by unit great-circle motion. The checked true no-log stationary defect tail f63aa05 gives ||d_p||_k<=C_k beta^-1 for each fixed k>=1, hence for all fixed p>=2
    ||u||_p<=C_p sqrt(beta),    ||v||_infty<=6 beta.    (2)
No independence of incident defects, no sup over fixed exterior. These are true full-law moments, uniform in location/time, beta, total periods and R. In particular k has same Lp upper by conditional contraction.

Use the correct Haar-conditional marginal diffusion L_s^R f=sum_{alpha=1}^3 [D_alpha² f + k_alpha D_alpha f], where D_alpha orthonormal left-invariant unit fields, k_alpha=D_alpha log p_a. The left fields have Haar divergence zero; integration by parts for p_a times normalized Haar is exact. Combining (1),
    L_s^R m=sum_alpha [ E[(F-m)(v_alpha+u_alpha²)|L_R]
                        - k_alpha D_alpha m ].
Actual Jensen/Holder and fixed orders 4,8 give
    ||E[(F-m)(v+u²)|L_R]||_2 <= ||F-m||_4(||v||_4+||u||_8²)
                             <=C_r H_h beta,
    ||k Dm||_2 <=||k||_4 ||Dm||_4
                <=||u||_4 ||F-m||_8 ||u||_8 <=C_r H_h beta.
Thus uniform over every selected raw shell link
    **||L_s^R m||_2 <= C_r beta sqrt(A_h).**           (3)
Also ||D_alpha m||_2<=||F-m||_4||u||_4<=C_r sqrt(beta A_h), giving upper gradient energy C_r beta A_h. Squared generator bound is thermal beta² A_h, rather than crude beta⁴ from arbitrary exterior sup scores. This is a true conditional marginal generator bound, not the physical transfer Hamiltonian or an auxiliary gap assumption.

## 3. Actual shell decrement lower via derivative energy

For any finite set S of selected removed-shell coordinates (can lie at arbitrary original times) and nonnegative deterministic weights lambda_s not all zero, define
    E_S = sum_s lambda_s E |grad_s m|²,
    L_S = sum_s lambda_s L_s^R.
There is no product conditional measure between such sites asserted, and no summing independent site contraction. For each s, conditional integration by parts with p_a gives E grad_s m²=-E[m L_s^R m]. Moreover E[L_s^R m|a]=0 by integration of the divergence on S³. Since m' measurable a, E[m' L_s^R m]=0. Summing finitely and true Cauchy-Schwarz,
    E_S = -E[(m-m') L_S m]
        <= ||m-m'||_2 ||L_S m||_2.
All m' derivative issues bypassed by its constancy in each removed coordinate. From (3) and triangle ||L_S m||_2<=C_r beta sqrt(A_h) sum lambda_s. Exact nested projection loss Q_R-Q_R'=||m-m'||² therefore obeys
    **Q_R-Q_R' >= E_S²/[C_r beta² A_h (sum_s lambda_s)²].**       (4)
h=0 separate. Sharper retain actual denominator ||L_S m||² rather than triangle if collective cancellation can be proved. Zero denominator forces E_S=0; no division asserted then. This lower is actual source-specific loss for all-time nested lateral sigma fields and finite weighted shell derivative test. It uses no independence or generic one-site tensorization, and no arbitrary boundary source moment. It is not yet an evaluated loss because E_S may be small.

Registry positive tilt entropy H_R^KL=KL(mu^h_(L_R)||mu_(L_R)), a0=e^-2r<=w_R<=b0=e^2r, gives exact squared decrement c² E(w_R-w_R')². Conditional Taylor convexity of t log t with second derivative 1/t≥1/b0 gives H_R^KL-H_R'^KL >= (Q_R-Q_R')/(2 b0 c²). Thus (4) is also actual entropy loss lower. Conversely Q_R>=2a0 c² H_R^KL by same curvature upper, so a demonstrated fractional Q loss eta implies entropy fractional loss eta a0/b0. No source density bound stronger than registry used.

A sufficient new derivative-energy subgate: for nested R_j<R_(j+1), choose finite weighted removed shell coordinates with normalized average energy e_j=E_S/sum lambda_s. If actual
    e_j >= sqrt(C_r) beta sqrt(A_h eta_j Q_(R_j)), 0<=eta_j<=1,
then (4) gives Q_(R_(j+1))<=(1-eta_j)Q_(R_j). If actual anchor Q_(R_anchor)<=A_L(1+R_anchor/L)^-q and sum eta_j>=q log[(1+R_n/L)/(1+R_anchor/L)], iteration gives exact required **squared norm** Q_(R_n)<=A_L(1+R_n/L)^-q. Extension to intermediate R via nested monotonicity needs adequate mesh/constant. Matching amplitude and extrapolation budget of directive remain: m_extrap integer >6/(q-3), C_m beta^(-8/(m+2))(C A_L)^(m/(m+2))<=4K_L^4 and all remaining physical trajectory conditions. No inference A_h alone meets A_L. No new actual lower on e_j or sufficient sum eta_j derived. This identifies one concrete actual thermal derivative-energy criterion without circular assumption of uniform inverse or global gap.

## 4. Exact limitation of using raw local innovations as shell-loss tests

If a selected exterior s is far enough from the interior that all raw plaquettes incident to s are exterior coordinates, raw single-link expectation E_s preserves L_R: its conditional kernel depends only on the other exterior plaquette links. For any bounded exterior scalar G, (I-E_s)G is exterior, mean zero conditional on all other links and in particular orthogonal to farther L_R' when s removed. But F is a function of all other links, so **E F (I-E_s)G=0 exactly**. Such local raw refresh innovations have zero source capture, and cannot directly witness a nonzero shell decrement. Taking bounded G=m gives ||(I-E_s)m||²=0 because m actual exterior projection and E_sG exterior, confirming independence of m from that non-crossing raw coordinate a.e. At an actual crossing-plaquette boundary site the raw E_s may depend on hidden interior coordinates, so this step is not legal as an exterior-local innovation. The true marginal score (1) integrates those variables and can be nontrivial, but its lower derivative energy is the missing physical estimate. This is not a claimed vanishing of all shell innovations or nondecay of actual source.

## Scope

New exact actual marginal derivative identities and beta-thermal L² generator budget, sufficient lower shell/entropy loss (4) via actual weighted derivative-energy profile, with no finite time replacement, no conditional source moment assumption, no physical/auxiliary gap or independence. Need actual lower derivative-energy estimates at crossing shell over growing radii, successful cumulative eta and matching amplitude. True finite prism cap Q_{R,T} red at physical T~R separately. No physical q>3 rate, continuum or Yang–Mills mass gap proved.
