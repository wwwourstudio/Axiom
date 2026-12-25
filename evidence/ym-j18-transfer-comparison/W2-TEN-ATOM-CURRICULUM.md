# W2 ten atomic obligations and 1,000,000 variation design

Author: Uncle Ted.

**Scope:** conditional block correlation of the *true reflected Wilson cell channel* in REFLECTED-CELL-BLOCK-CHANNEL.md, not the stay W1 or stationary factorization W3 teams. Exactly ten obligations below, each with 100,000 distinct finite parameterized test instances proposed. None marks the actual Wilson uniform physical estimate as established. A proposed corpus is not an executed corpus or a trained model. Finite positive fixtures test algebra and counterexamples, not actual four-dimensional Yang--Mills.

Use i=0..999, j=0..99; p=(i+1)/1001, t=(j+1)/101, both in (0,1). The ordered input pair is injective; keep unique IDs W2.atom.i.j. Use exact fractions or arbitrary precision integer cross-products, not floating tolerances, and record statement, input, expected true/false, arithmetic check, proof action, source and model-specific status. One record per input pair per atom; positive and deliberately invalid checks are subtests of the record, not extra counted records. Vary orientation, summation order and premise order deterministically by index if desired without inflating count. Across 10 atoms total =1,000,000 distinct fixtures; this note does not claim they were run. For negative controls use explicit invalid strengthened goals or invalid-premise detector, never label a valid theorem false. Feed only training-side statements; preserve sealed exam holdout.

## W2.1 — actual reflected edge law and fiber support

**Statement.** True cell C with m=μ(·|C), actual reversible P, s(x)=P(x,C), sbar>0. Joint ρ=m(dx)P(x,dy)1_C(y)/sbar is symmetric probability with marginal ν=m s/sbar. For each exterior V=Y_{A^c}, obtain compatible regular conditional laws on the actual cell fiber, not assumed rectangular. W1 handles lower s.

**Dependencies/status.** Actual source/kernel/cell from W0; finite normalization algebra checked in analogous native CoarseProjection and restricted forms, physical matching/disintegration and support remain model-specific.

**100k exact test.** On two inside states use m=(p,1−p), inside edge M diagonal=(p/2,(1−p)/2), offdiagonal e=t p(1−p)/2. Set s_x=sum_y M_xy/m_x. Check s≤1, sbar=sum M>0, ρ=M/sbar symmetric normalized, marginal equals m*s/sbar. Invalid control: omit sbar; resulting mass <1. Source lesson: marginal normalization, weighted sum rearrangement. Actual support construction never certified by this fixture.

## W2.2 — reverse row cancellation

**Statement.** Physical kernel k_b normalized by top eigenvalue, T_b Ω=Ω>0. Q_i(y,dx)=P_b(y,dx)1_C(x)/s(y) = Ω(x)k_b(y,x)1_C(x)dμ_base(x) / ∫_C Ω(z)k_b(y,z)dμ_base(z). The destination-relative reverse source law conditioned inside cell cancels source Ω(y), not Ω(x).

**Dependencies/status.** W2.1 and exact Doob source identity (native conditional row identity in NeoWilsonDoobEscape), physical blocked kernel and eigenfunction matching open.

**100k exact test.** Three states, Ω=(1+p,1+t,1); define symmetric k with offdiagonal c=t/8 and diag k_ii=1−c Σ_{j≠i}Ω_j/Ω_i, giving positive k and kΩ=Ω exactly. With counting base, P_ij=k_ij Ω_j/Ω_i; C={0,1}. For both inside rows check stochastic P, reflected-renormalized row equals above Ω(y)-cancelled formula; check detailed balance with weights Ω². Negative control remove destination factor Ω_j, reject unless equality incidentally holds; use y=0, destination 1 vs 0, p≠t guaranteed as denominators distinct prime/coprime with numerators constraints (or record coincidence explicitly). Lesson action: substitute eigenrelation and cancel positive denominator.

## W2.3 — conditional Bayes two-sample identity

**Statement.** For fixed valid fiber v, let ν_v(du)=Law(U|v), H_u=Law(X|U=u,V=v), H_v=∫H_u dν_v, h_u=dH_u/dH_v. Then conditional U|X,V density h_u(x)ν_v(du). Exact:
E_{X|v} Var(f(U)|X,V=v) = (1/2)∫ν_v(du)ν_v(du') (f_u−f_u')² ∫h_u h_u' dH_v.
Actual measurable conditional versions/common domination must be justified; positive finite fixture automatic.

**Dependencies/status.** W2.1–2; finite Bayes/variance identity analytic F, analogous native finite two-hop marginal identities. No direct native claim for this named theorem.

**100k exact test.** U binary with weights (p,1−p), X|U=0 law (t,1−t), X|U=1 law ((1+t)/2,(1−t)/2); f(U=0)=p, f(1)=1+t. Build joint by multiplication, compute H_v, posteriors using Bayes, both sides via exact fractions. Check equality; negative control drop factor 1/2 when ordered pairs and f difference nonzero. Lesson action: two-sample variance expand, swap sums.

## W2.4 — pair affinity to local residual loading

**Statement.** For probability H_v and nonnegative h_u,h_u', pair loading ∫h_u h_u' dH_v≥(∫sqrt(h_u h_u')dH_v)²≥(∫min(h_u,h_u')dH_v)². Uniform same-fiber affinity η>0 implies conditional residual variance ≥η² Varν_v f. Does not require global row overlap between unrelated cell states.

**Dependencies/status.** W2.3; Cauchy and pair loading F/L; likelihood and squared inequalities in native InfluenceAtoms. Actual affinity uniformity not established.

**100k exact test.** H0=(p,1−p), H1=(t,1−t), H_v=(H0+H1)/2. δ=Σ min(H0_x,H1_x), L=Σ H0_x H1_x/H_v,x. Check L≥δ² and explicitly calculate binary f variance residual via W2.3 when mixture weights equal. Negative control insist L≥1 for distinct H0,H1: L<1 (derive from symmetric mixture identity); demonstrates mere probability does not grant unit loading. Lesson action: exact weighted Cauchy or min-square product.

## W2.5 — likelihood mixed oscillation to local TV

**Statement.** Common support and oscillation D of log k_b(y,x)/k_b(y',x) across x∈C imply reverse normalized row likelihood ratio h/l≤R=e^D. Then TV≤(sqrt R−1)/(sqrt R+1)=tanh(D/4), by affine-envelope inequality; overlap ≥2/(1+sqrt R). Uniform D is actual unknown. Conditional support mismatch needs different coupling.

**Dependencies/status.** W2.2, W2.4. Scalar affine envelope and ratio bound both native InfluenceAtoms.lean (db7d022); expectation algebra F.

**100k exact test.** R=(1+t)², l=1−p(1−1/R), h=1+t(Rl−1), x=l+p(h−l); check 0<l<1<h≤R l, max(0,x−1)(h−l)≤(h−1)(x−l), and (1−l)(h−1)/(h−l)≤t/(2+t). Test a two-point likelihood with expectation 1 using weight of h=(1−l)/(h−l), whose TV attains envelope. Negative control supply h>Rl to premise checker. Lesson action: cases x≤1, positive cross multiplication.

## W2.6 — positive time-composition propagation

**Statement.** For k_b composition in precise matching source, ratio k_b(y,x)/k_b(y',x) is weighted average of k_1(y,z)/k_1(y',z) with weights k_1(y',z)k_{b−1}(z,x) ≥0, denominator positive. Therefore lower/upper row ratio and log oscillation carry to b. This is not a claim compressed P²=P_{2b}; compose physical kernel before compression, if archive permits. Actual fixed-scale source identification remains an input.

**Dependencies/status.** W2.2, W2.5, positive composition. F finite/measure algebra.

**100k exact test.** Lower ℓ=1−t/2, upper h=1+t. Rows k'_1=(p,1−p), k_1=(ℓ p,h(1−p)); test next-column positive factors c=(1+p,1+t), plus reversed c. Compute R=(Σk_1 c)/(Σk'_1 c) and check ℓ≤R≤h. Negative control allow c=(−1,positive) and detect violation of nonnegative premise, not claim ratio universally bounded. Lesson action: multiply pointwise inequalities by nonnegative weights and sum.

## W2.7 — actual Wilson boundary mixed ratio

**Statement.** Within a common actual coordinate fiber, using Wilson temporal gauge and fixed representatives, changing m entering spatial links affects m temporal plaquette scores in ordinary nearest-neighbor time slab. Re tr U/N ∈[−1,1] gives log ratio's oscillation ≤4βm; finer bound ≤(2β/sqrt N)∑||δU||_F. Spatial half-weight cancels from oscillation; positive gauge projection inherits pointwise comparison when source/kernel matching justified. Actual macroblock D uniform at calibrated physical scale is **red**; crude bound generally diverges.

**Dependencies/status.** W2.6, actual gauge quotient/interaction-incidence/normalization. Bare Wilson algebra is F, model-specific coarse escape of βm bound open.

**100k exact test.** Rational positive factors (exponentiation-free representation): for x∈{0,1}, let entering ratios a_1=(1+p,1/(1+p)), a_2=(1/(1+t),1+t). Compute product ratios R_x=a_1(x)a_2(x). Check maxR/minR≤[(1+p)(1+t)]² and source-only multiplier (1+p+t) cancels from max/min. Repeat product with m=2+(i mod 3) factors to expose multiplicative budget; many-copy deterioration exact. Negative control claim fixed mixed ratio bound independent of m for repeated factor, rejected for sufficiently large m. This is proof pattern for adding local log oscillations, not a physical Wilson sample or actual bounded D assertion.

## W2.8 — actual conditional macroblock influences

**Statement.** If large-color macroblock affinity fails, derive conditional influence matrix from actual restricted edge-law conditional source/target interaction and compatible supports. In weighted ℓ1 norm on A and B, a_A=||C_AA||<1, a_B analog, cross b_AB,b_BA and η=b_AB b_BA/[(1−a_A)(1−a_B)]<1 uniformly. Actual conditional cells include constraint boundaries and Ω factors; ordinary bare Wilson interaction graph alone does not certify this.

**Dependencies/status.** W2.1–2 for source law; mixed effective action row bounds; actual conditional influence norms **R**. Finite weighted norm algebra F. This is independent alternative to needing W2.7 small D across entire macroblock.

**100k exact test.** 4-coordinate two-block toy: C_AA=[[0,p/4],[t/4,0]], C_BB swap p,t, C_AB diagonal p/4,t/4, C_BA diagonal t/4,p/4. Weights w=(1+p,1+t) in each block. Compute column maxima Σ_i w_i C_ij /w_j exactly for each block; check a,b<1/2, then η<1 (strict positive limits). Negative control choose C_AB=C_BA diag entries 1 and same positive within a; η≥1, reject proposed sufficient criterion. Lesson action: sparse weighted sums and denominator gap; not actual conditional plaquette influence samples.

## W2.9 — conditional block channel contraction

**Statement.** Under W2.8 and finite/full-support conditional Gibbs chain, stationary maximal coupling gives mismatch p_A≤C_AA p_A+C_AB δ_B; weighted elimination yields κ_AB=b_AB/(1−a_A), and reverse κ_BA. Alternating conditional expectation centered eigenmode contraction ≤η=κ_ABκ_BA implies squared max correlation ≤η. Continuous extension actual model still needed. Separate product special case: if conditional channel factors into independent coordinate pairs, centered tensor norm max of individual centered norms, not product of full-row overlap; approximate factorization must be proved from restricted law.

**Dependencies/status.** W2.8 or independently proved channel factorization. Scalar block_weighted_elimination native; coupling/eigenmode/tensor proof F. Actual Gibbs conditioning, gauge quotient support, weights and extension red.

**100k exact test.** Two independent unbiased binary symmetric channels with pair correlations p,t. Centered basis characters {χ1,χ2,χ1χ2}; choose coefficients c1=1+p,c2=1+t,c12=p+t. Var=∑c²; χ output conditional expectation coefficients (pc1,tc2,pt c12). Check sum squares≤max(p,t)² Var exactly. Also test scalar elimination a=p/2,b=t/2,D=1+t,N=bD/(1−a) ⇒ N≤aN+bD equality and solution bound. Negative control claiming tensor centered norm product p t fails on χ1. Lesson actions: orthogonal centered expansion, weighted elimination.

## W2.10 — uniform conditional residual lift (final W2)

**Statement.** If same-fiber loading W2.4 or actual contraction W2.9 gives uniform r²<1, then for every f in true restricted cell
E_ρ Var(f(Y)|X,V_j)≥(1−r²) E_ν Var(f(Y)|V_j), hence after conditioning away V, E_ρ Var(f(Y)|X)≥ same bound. All j in bounded macroblock count L. This is precise W2 input to full-cell comparison with separate W1/W3. It is NOT obtained by assuming full reflected gap.

**Dependencies/status.** W2.3 + W2.4 + W2.5–7 OR W2.8–9 (conditional actual proof), common uniform r. Conditional variance tower and integration F; scalar projection Cauchy native but actual uniform r **R**.

**100k exact test.** Two exterior fibers v with masses p,1−p and binary target conditional variances V1=1+p,V2=1+t in an abstract moment test, contractions r1=p/2,r2=t/2, r=max(r1,r2). Residuals D1=(1−r1²)V1,D2=(1−r2²)V2. Check p D1+(1−p)D2≥(1−r²)(p V1+(1−p)V2) exactly. Conditional-variance tower extension uses auxiliary positive extra t p to model loss under less conditioning. Negative control choose r=0, fails because positive r1,r2. Lesson action: weighted lower sum integrate and variance conditioning monotonicity.

## Native representative template ideas (4, not all compiled here)

1. `likelihood_ratio_tv_bound` (actual native theorem already in InfluenceAtoms.lean): reorder premises, use rational square-ratio parameters, verify #print axioms.
2. New small template: `weighted_ratio_propagation` prove ℓ∑w_j denom_j≤∑w_j numer_j≤h∑w_j denom_j from pointwise inequalities and w_j≥0; then division by positive denominator. Exact source-like structure; native check before admitting lesson.
3. New small template: `bayes_pair_variance_binary` expand a two-point distribution with normalized probabilities using ring and positive denominator; verify ordered-pair 1/2. Native check before admission; no model-specific conditional assertion.
4. `block_weighted_elimination` or `min_sq_le_product` (both actual native in InfluenceAtoms.lean) for coupling/affinity scalar path, with renamed types/premises and contrapositive invalid control. New extensions to tensor sum require native testing separately.

Actual source: Axiom main REFLECTED-CELL-BLOCK-CHANNEL.md (5f9c053), BLOCK-CONDITIONAL-ROUTE.md (6449af7), InfluenceAtoms.lean (db7d022), ROW-TILT-OBSTRUCTION.md (4d3dadf). These ten atoms are proof/lesson decomposition, not independent finished physical facts. W2.7 bounded macroblock oscillation or W2.8 actual uniform influence remain decisive red gates; W2.1–2 actual matched law and support, W2.9 continuous extension, W2.10 uniform lift also need rigorous connection to actual Wilson archive. W1 survival and W3 stationary conditional factorization remain assigned separately.
