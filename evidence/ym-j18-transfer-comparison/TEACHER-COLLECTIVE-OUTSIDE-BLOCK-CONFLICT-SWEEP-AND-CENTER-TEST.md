# JEPA v24: bounded-conflict exact residual scheduling and an actual center-sector test of generic coercivity

Author: Uncle Ted.

Provenance: exact actual machine-selected [v24 decision 6e5deb42](https://github.com/wwwourstudio/Axiom/blob/6e5deb421537f9041e0bfa963fc629469c010478/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v24/teacher-collective-outside-block-problem-decision.json). Worker independently chose a bounded-conflict projection sweep and a finite-torus gauge-invariant center-sector test using actual weak-coupling plaquette moments. Analytic proof, no native Lean or training.

**Result (partial):** a sweep of explicit finite local mixed block renewals controls the aggregate **final** true block-conditional variance by total actual loss with a bound depending on conflict degree, not number of blocks/inner iterations. Exact one-link sweep has degree-squared estimate with degree≤18. This handles changing overlapping residuals/conditionals and support, but does not supply the aggregate coercivity missing in v24. Independently, construct gauge-invariant center-charged actual winding observables whose aggregate v23-type local block variance tends to zero relative to collective norm as β→∞ at fixed finite spatial geometry. This is a genuine obstruction to a generic cutoff-independent local aggregate inequality for *all* gauge-invariant observables, not for the center-even canonical source. No physical nondecay or q>3 claim. Audio independently derived the same bounded-conflict scheduling mechanism with approximate local renewals; count shared scheduling once, not an extra serial gain.

## 1. Actual canonical source and explicit local block operations

Use actual stationary unpinned raw SU(2) Wilson μ, fixed even dyadic finite spatial periods≥4 followed by stationary original Euclidean time limit, sufficiently large β, fixed bounded real |h|≤r. Exact canonical r₅=E_f0 E_g E_f E_i E_e F_i, time-directed specialization where used, no alternate branch serialization. All E_l are genuine normalized raw one-link conditional expectation projections, centering preserving and L^p contractions. h=0 exact trivial. For any exact evolving centered residual from this start, actual source moment ||r||₄≤C_r |h|²β^-2, inherited v9. Denote A*=C′_r|h|⁴β^-4.

Use verified v23 d38489d2/b53aa18c actual mixed local block result. For a deterministic finite spatial B_j no two sharing plaquette, m_j=|B_j|≥1, T_j union of temporal links incident to its two mixed plaquettes at each s, |T_j|≤4m_j, U_j=B_j∪T_j. P_j=E_{U_j} genuine finite raw conditional given its exterior, used for analysis. Actual elementary mixed pair is M_j=E_{B_j} E_{T_j}, both true finite normalized conditional projections. The spatial block is genuine product conditional when its actual raw complement fixed; temporal block may be coupled, integrated explicitly over its finite links. No unknown whole-shell operation. This local renewal preserves P_j and its exterior mean by tower; the audited bound gives for every exact current residual f,
```
||(I−P_j) M_j^n f||₂² ≤ A* (1+m_j n/(4a))^(−a/m_j),
a=1/512,
```
fixed block constants uniform β, total volume. This measures actual conditional-centered convergence only. For chosen deterministic η_j>0, select finite n_j large enough that
```
n_j ≥ (4a/m_j)[(A*/η_j²)^(m_j/a)−1]_+
```
(round upward, take at least1 if desired). S_j=M_j^{n_j} then satisfies on every such actual input
```
P_j S_j=P_j,   ||(I−P_j)S_j f||₂≤η_j .
```
The actual correction sequence U_l uses predecessor bounded gauge-invariant conditional composition of M_i−1. P_j appears in inequalities, not as unknown shell correction. Finite E_T integrals may be approximated by explicit local sweeps as previously checked, with separate cost/error if needed; here S_j uses exact finite blocks. No assumed independence of overlapping blocks.

## 2. Conflict graph from genuine Wilson finite DLR

For a deterministic finite cover/list U_1,...,U_N, define conflict between different blocks if they overlap **or** a Wilson plaquette contains at least one raw edge in each. Let Δ maximal conflict degree (finite). If two blocks U_j,U_k do not conflict, given all outside their union, the true finite conditional density is a product of normalized Gibbs factors on U_j and U_k: no action plaquette term contains variables from both blocks, and product Haar reference. Thus every true E_V with V⊂U_j commutes with every true E_W with W⊂U_k. To see the smaller subsets, condition additionally on the remaining U_j/U_k coordinates; independent factors still split. In particular P_j and S_k commute for nonconflicting pair, and Q_j=I−P_j also commutes with S_k. This is a deterministic dependency graph and exact conditional product at fixed true exterior, not assumption that unconditioned Wilson variables independent. Stationary original-time limit retains finite DLR.

If blocks have uniformly bounded raw size/diameter and bounded site multiplicity, degree bounded by local incidence halo size times that multiplicity. For single raw links, conflict means share plaquette; each raw link incident ≤6 plaquettes containing three other links, so Δ≤18 even on saturated short periods. For fixed-radius block covers can choose bounded overlap/resident multiplicity; explicit Δ kept in estimates, no uniform degree asserted for arbitrarily large blocks.

## 3. Exact degree-controlled final defects after overlapping approximate-local renewal sweep

Starting from actual f₀=r (any such evolving residual), apply S_j successively once, f_j=S_j f_(j−1), j=1,…,N. Every inner S_j true finite conditional composition, hence true squared norm loss
```
L_j=||f_(j−1)||²−||f_j||²≥0 ,
Σ_j L_j=||f₀||²−||f_N||² .
```
Do not identify L_j with an initial independent loss or sum them before updating the input. By P_j invariance, ||Q_j f_(j−1)||²−||Q_j f_j||²=L_j, and true ||Q_j f_j||≤η_j from §1. Thus exact bound on net displacement, independent of number of inner repeated updates,
```
||f_j−f_(j−1)||=||Q_j f_j−Q_j f_(j−1)||
   ≤η_j+sqrt(L_j+η_j²) ≤ sqrt(L_j)+2η_j.              (A)
```
This avoids an inner iteration count factor from telescoping each elementary projection.

Fix block j. Immediately after its step ||Q_j f_j||≤η_j. For a later k>j that does not conflict, Q_j S_k=S_k Q_j and S_k contraction, hence defect norm cannot increase. For a conflicting k, true Q_j norm≤1 and triangle give increase at most ||f_k−f_(k−1)||≤sqrt(L_k)+2η_k. Therefore
```
||Q_j f_N|| ≤ η_j+Σ_{k>j,k~j}(sqrt(L_k)+2η_k).
```
Square with at most Δ+1 terms, (sqrt(L)+2η)²≤2L+8η², then sum j (each k appears at most Δ times):
```
Σ_j J_{U_j}(f_N) ≤ (Δ+1)[2Δ Σ_j L_j +(1+8Δ)Σ_j η_j²].      (D)
```
This relates **actual final** aggregate conditional variance after changing overlapping residuals to actual loss of the sweep, independent of number of blocks except error-budget sum and explicit degree. It is not an estimate assuming that initial site innovations survive preceding overlapping updates. If Δ=0, all commute and (D) reduces to direct η² control, as expected. For elementary exact orthogonal projections P_j (e.g. true raw one-links, no approximate block correction), η=0 and displacement sqrt(L_j) exactly. Then sharper
```
Σ_j ||Q_j f_N||² ≤ Δ² (||f₀||²−||f_N||²).
```
Indeed square sum over at most Δ later conflicts and sum j each k≤Δ, no Δ+1 or factor2. At elementary links Δ≤18 gives ≤324 actual squared-loss factor independent volume. Standard projection algebra used with verified actual raw commutation graph; no assumed global gap.

For completeness if a **newly proved** collective local inequality ever gives Σ J_{U_j}(f)≥κ_R ||f||² for the relevant final exact f, then (D) yields
```
κ_R ||f_N||² ≤ C_Δ (||f₀||²−||f_N||²)+E_η,
C_Δ=2Δ(Δ+1), E_η=(Δ+1)(1+8Δ)Ση_j²
```
for Δ≥1. Rearranging gives explicit sweep contraction with factor C_Δ/(C_Δ+κ_R) plus additive E_η/(C_Δ+κ_R). Choose η_j by actual v23 bound so error budget fits if a true signal estimate is available. Nonlinear collective lower can likewise be inserted directly. This is a precise sufficient scheduling reduction: **no** κ_R lower is assumed or proved here. It localizes the unresolved problem in final actual conditional variances rather than in losses evaluated on an obsolete initial residual.

Support: each exact block update conditions only its raw coordinates, adding only genuine incident plaquette halo outside the block to prior support. Repetition within a fixed U_j cannot propagate beyond its fixed incident halo because no halo coordinate outside U_j is updated. Across the sweep the support is contained in original finite stencil union all U_j and their one-incidence exterior halos. For blocks restricted to an expanding prescribed interior containing their full halos, all actual differences annihilated by outside-shell projection, regardless of sweep iteration count, and no leading transport/path approximation or covariance error needed. Choice of η_j may be prohibitively costly; physical cutoff scaling remains open.

## 4. Actual gauge-invariant center-sector test against generic uniform local coercivity

This is a distinct actual Wilson example, not a counterexample to the particular evolving neutral source. At fixed finite spatial torus choose two different spatial axes ν,ρ with periods N_ν,N_ρ even dyadic≥4. Consider normalized holonomies A,B of positive straight winding loops in these axes, based at the same spatial root on one time sheet. Let
```
g₁=Re A, g₂=Re B, g₃=Re(AB).
```
All gauge invariant (loop endpoint common root, conjugation covariance). True Wilson measure has exact spatial center symmetry: multiply every positive ν spatial link crossing a fixed ν seam by central −1 on **all time sheets**. Each spatial plaquette crossing that seam has two such signed links (inverses same central sign); each mixed temporal ν plaquette at a seam has one on each adjacent sheet, signs cancel. Action invariant, Haar invariant. On finite periodic time law this transformation exact, and passing to stationary local cylinder expectations preserves symmetry. Consequently g₁,g₃ mean zero by ν twist and g₂ mean zero by analogous ρ twist. They are genuinely centered in actual μ, not recentered artificial variables.

The νρ full fundamental rectangle in the universal cover has boundary word ABA^-1B^-1 in actual periodic gauge fields. Standard exact elementary square filling (peel unit squares with conjugation after joining to base point) writes its holonomy as product of N_νN_ρ conjugated elementary spatial plaquette holonomies. For unit quaternions multiplication/conjugation is isometric, hence
```
||ABA^-1B^-1−1||_{L²(μ)}
   ≤ Σ_rectangle ||U_p−1||₂ ≤ C N_ν N_ρ β^-1/2,
```
using true stationary no-log first deficit moment and ||U_p−1||²=2d_p. This is actual moment closeness of the commutator at fixed finite rectangle as β grows, not flat connection or winding holonomy near identity assumed.

Write A=a₀+mathbf a, B=b₀+mathbf b, unit quaternions. Since AB−BA=2 a×b and multiplication by inverse units preserves norm,
||ABA^-1B^-1−1||=2||a×b||. If |a₀|,|b₀|≤1/2, imaginary magnitudes≥sqrt(3)/2. On event commutator chord≤1/2, |a×b|≤1/4, so
```
|a·b|²=|a|²|b|²−|a×b|²≥9/16−1/16=1/2,
|Re(AB)|=|a₀b₀−a·b|≥1/sqrt(2)−1/4>1/3.
```
If either real part already >1/2, one trace even larger. Thus on that actual event Σ_{j=1}^3 g_j²≥1/9. By Markov and commutator bound, event probability≥1−C(N_νN_ρ)²/β≥1/2 for sufficiently large β at each fixed finite geometry. Therefore
```
Σ_{j=1}^3 ||g_j||₂²≥1/18
```
as actual centered collective variances, uniform lower beyond geometry-dependent threshold. No need to infer a particular one always has nonzero trace; family of three and center symmetries enough.

## 5. Small genuine local block variances for this test family

Take arbitrary finite family of v23-type U_j=B_j∪T_j, B_j spatial no common Wilson plaquette, T_j union only incident temporal links. Assume m_j≤m and each raw spatial link belongs to at most b_mult of the B_j. This is the usual bounded-size/overlap local block setting; may cover entire finite space/time region or more, but test functions depend only on the two fixed winding loops at one sheet. For each loop observable g (straight path A or B, or concatenation AB), let L_g be its length (N_ν,N_ρ,N_ν+N_ρ). Each raw edge in these words occurs once (different spatial axes for the two paths). Let k_j be number of its spatial path links in B_j; temporal variables never occur.

Under two independent draws of true U_j-conditional law given outside U_j, the loop's unchanged raw links coincide. For each selected spatial link l among its k_j links, choose a purely spatial plaquette incident l in a different spatial direction. All its other links lie outside B_j by no-common-plaquette, outside T_j because purely spatial. Therefore both conditional replicas of this raw l share a fixed unit staple a_l depending on exterior U_j. Each one-copy joint marginal is exact actual μ. Thus true integrated pair chord bound
```
E ||q_l−q_l′||² ≤ 2E(||q_l−a_l||²+||q_l′−a_l||²)
                 = 8 Eμ d_{p_l} ≤ C/β .
```
No pointwise conditional concentration or independence between selected coordinates needed. For two unit quaternion loop products identical except those k_j slots, telescope using unit multiplication norm:
```
|g−g′| ≤ ||holonomy−holonomy′|| ≤ Σ_{changed l}||q_l−q_l′||,
E|g−g′|² ≤ k_j Σ_{changed l} E||q_l−q_l′||² ≤ C k_j²/β .
```
By exact two-copy U_j variance, J_{U_j}(g)=||g−E_{U_j}g||²≤C k_j²/β, zero if k_j=0. Sum over all blocks, k_j≤m and Σ k_j≤b_mult L_g, giving
```
Σ_j J_{U_j}(g) ≤ C m b_mult L_g /β .
```
Consequently aggregate over the three centered actual test observables ≤ C m b_mult (N_ν+N_ρ)/β, while sum of their actual variances≥1/18. At fixed finite spatial geometry, bounded block size and overlap, β→∞ forces this ratio to zero. In particular a uniform cutoff-independent coercivity
```
Σ_j J_{U_j}(g) ≥ κ ||g||²
```
for **all** gauge-invariant centered spatial fields g with absolute κ>0 cannot hold in these actual local blocks: summing over g₁,g₂,g₃ contradicts the quantitative bounds. The inequality would need a scale/cutoff cost or a restricted source sector. This is not a constructed non-Wilson countermodel or merely flat-pin example: variance lower and block energy upper are both averaged under actual unpinned stationary Wilson measure. It is also not a uniform physical nondecay theorem, since the lower threshold depends on fixed geometry and the block-energy bound scales with loop lengths and block size/overlap.

Most importantly, these observables are **center-charged**, whereas the actual neutral-source F is a local center-invariant plaquette function and true raw conditional projections commute with center symmetry. Exact evolving source residual stays in its center-even sector. Thus this obstruction does **not** refute a source-specific collective lower or the desired physical decay. It only rules out obtaining it by asserting the unrestricted cutoff-independent block inequality for all gauge-invariant functions. It also does not refute coefficients κ tending to zero at an admissible rate, growing-region large blocks, or stronger actual methods. We do not infer a winding mode overlap with F. Separate exact source-sector estimate still required.

## 6. Remaining actual gate

Degree-controlled sweep inequality handles changing conditional complements/overlapping updates, exact support and explicit inner local renewal error from v23; actual center-sector test exposes a limitation of unrestricted aggregate lower even before physical growing radii. Neither supplies a collective bound in the canonical source sector, nor proves nondecay there. Need a genuinely localized cut-off compatible aggregate J lower for **that evolving center-invariant residual**, or direct outside-U mean control, plus explicit physical support/rate and inherited cutoff budget. No short-chord dominance, flat/independent exterior, global auxiliary gap, unknown whole-shell predictor/inverse, physical q>3, CT, continuum or Yang–Mills mass gap. No additional finite gain claimed on r₅ or serializing prior branches.


## 7. Stronger center-even generic test with separated time sheets

The preceding three-observable family is center-charged, so it is useful but not yet restricted to the symmetry class of the source. It can be converted to a center-even **collective test** with long temporal support, again in actual finite spatial geometry, without supposing any physical uniform mass gap.

Use the already audited v13 genuine stationary slice Markov law [audit bd9c7d9f](AUDIT-TEACHER-FINITE-SHELL-SATURATED-ENDPOINT-TV.md), source 03aada0d. At fixed finite V, actual symmetric positive kernel K between full spatial slices obtained by integrating the intervening temporal links is bounded a₀≤K≤1, a₀=exp(-12βV). Perron normalized physical slice transition P(x,dy)=K(x,y)Ω(y)/(λΩ(x)) dHaar is the actual stationary law. As checked there, row minorization a₀ times a probability proportional Ω Haar gives TV distance to stationary law ≤(1−a₀)^t, uniformly rows after averaging against actual stationary marginal. Thus for bounded single-sheet functions f,h with norms≤1,
```
| E[f(X_0)h(X_t)]−E f E h | ≤ 2(1−a₀)^t
```
where the factor2 is the total-variation dual bound. This is a finite-volume actual original-time mixing bound with exponentially weak a₀; no cutoff/volume-uniform physical mass gap is assumed.

By §4 choose j∈{1,2,3} with true ||g_j||²≥1/54 for each sufficiently large β at fixed spatial geometry. j may depend on β. Write g=g_j, |g|≤1, E g=0. Choose deterministic integer t=t(β,V) large enough that 2(1−a₀)^t≤ε, say ε=(1/54)^2/8 (e.g. t≥a₀^-1 log(2/ε)). On two actual time sheets define the centered gauge-invariant product
```
f_t=g(X_0)g(X_t)−E[g(X_0)g(X_t)] .
```
Under every global spatial center seam flip, the two factors transform by the same sign, so product and centering are center-even. Actual mixing for g and g² gives
```
||f_t||² = E[g(X_0)^2 g(X_t)^2]−(E[g(X_0)g(X_t)])²
         ≥ (Eg²)^2−ε−ε² ≥ c>0
```
uniform β beyond the fixed geometry threshold. Thus there are actual centered **center-invariant** bounded tests with collective norm bounded below, not just center-charged observables.

For any same family of bounded-size v23-type local spatial B_j with incident temporal T_j and bounded spatial-link overlap b_mult, the pair-energy argument in §5 applies to both loop copies. The difference of two products of factors in [-1,1] is bounded by sum of factor differences, and each raw loop edge on either distinct time sheet appears once. Centering constant cancels. Total spatial path length at most 2(N_ν+N_ρ), so exact actual
```
Σ_j J_{U_j}(f_t) ≤ C m b_mult (N_ν+N_ρ)/β
```
with constant independent of the selected temporal separation t and number of irrelevant blocks elsewhere. This disproves an **unrestricted cutoff-independent** aggregate coercivity for all bounded centered gauge-invariant center-even fields of arbitrary temporal support, even at fixed finite spatial geometry. No contradiction to an estimate with suitable radius/cutoff dependence: t may be exponentially large in βV by the finite-volume mixing bound. These test fields are not the actual canonical source residual (nor proved obtainable from its local conditional corrections). They do not rule out source-specific collective localization or imply Wilson physical nondecay; they clarify why action symmetry alone cannot justify a uniform unrestricted aggregate lower. The result uses only true finite-volume stationary law and actual partial local block pair variance, not a constructed flat model.
