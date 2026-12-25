# Teacher v8: actual weak-coupling conditional moment amplitudes via Wilson folding and staple geometry

Author: Uncle Ted.

**Provenance:** exact learned teacher problem-only [v8 decision](https://github.com/wwwourstudio/Axiom/blob/71e8910f6fdf4e60c0850cdf5f68bf8c4fd1fe2d/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v8/teacher-moment-field-problem-decision.json). Target is summable spatial covariance of the true local conditional variance fields of separated exterior Ward/trace marks under the unpinned Wilson exterior, with explicit cutoff budget (necessary for CT, not sufficient). Independent chosen method: exact finite Wilson site reflection, partition cap comparison, and general-orientation vMF variance. No model-authored proof, new training or native Lean compilation.

**Result and overlap accounting:** the site-reflection tail and trace variance amplitude in Sections 1–3 were obtained independently in parallel with the compute worker's stronger stationary no-log tail route based on [9375a06](W2-STATIONARY-ACTION-BOUND.md). Do not count the overlapping weak-tail technique as a distinct breakthrough; this note's exact finite dyadic four-torus estimates retain a separate scope, while the stationary improvement needs its own independent check. Distinct new contribution here is the general-orientation Ward variance identity of Section 4 and resulting normalized amplitude for both fields. The results are actual volume-uniform weak-coupling amplitude bounds on both conditional moment covariance fields, including a precise finite spatial distance window in the requested budget. Uses ordinary dyadic periodic nondegenerate 4D tori (all fine periods powers of two ≥4) and pure-staple exterior patches. No unproved mass/decay hypothesis, no engineered model. The estimate does NOT decay in separation beyond that finite window and does not resolve the arbitrary-volume spatial summability target.

## 1. Actual uniform one-plaquette tail by finite reflection folding

Work first in full unconditioned periodic SU2 Wilson measure μ_β on a 4D rectangular torus, each fine period a power of two ≥4, with normalized Haar reference and action β S, S=Σ_p d_p, d_p=1−χ(U_p), χ=Re Tr/2. There are N sites, 4N positive links, 6N unoriented elementary plaquettes counted once. The actual unpinned exterior ν is exactly the marginal of μ_β after integrating the selected raw links; thus all exterior observables below have their true Wilson law.

For β≥1, constrain each raw link to the SU2 metric ball of radius r=1/(4√β) around identity. The unit S³ Haar probability of each ball is ≥c r³ by the sine-squared radial volume formula. Product bi-invariant triangle gives d_{S³}(U_p,I)≤4r and d_p≤(4r)²/2=1/(2β). Hence the actual full partition function satisfies

Z_β≥(c r³)^{4N} exp(−3N)≥exp[−N(6 log β+C_1)].

No gauge fixing or approximate Gaussian introduced.

For any reflection through a plane of sites perpendicular to a coordinate axis and the opposite plane on the torus, split links into the two closed halves, with shared in-plane links conditioned. Each elementary plaquette belongs to one half or the common planes, since its width is one fine step. Haar product and Wilson action factor into reflected half weights given shared links, with shared factors counted once. Reflection preserves Haar and real trace. Thus for real observables F,G of one closed half,

|E_μβ F θG|²≤(E_μβ F θF)(E_μβ G θG).

This is direct Cauchy–Schwarz of the half integrals against the positive shared-link density; no general infinite-volume reflection theorem required.

Let F be the indicator of d_p≥u for a specific elementary plaquette in a fixed closed unit cube, 0≤u≤2. Use G=1 and reflect through a boundary of that cube to double the constrained cube strip in one coordinate: E F≤(E F θF)^{1/2}. Continue reflecting through the outer boundary of the current contiguous strip; at each doubling its width is at most half the corresponding period and its observable lies in the requisite closed half. Dyadic periods attain the full axis exactly. Repeat in all four coordinates, with previous doubled axes unrestricted. This produces a reflected copy of the designated plaquette event in each of the N unit cubes, with

P_μβ(d_p≥u)≤P_μβ(all reflected plaquette events)^{1/N}.

Reflections may change plaquette orientation, which does not change d_p. Each distinct elementary plaquette is a face of at most four unit cubes (two choices on each of the two transverse axes). The final event therefore forces at least N/4 distinct plaquettes to have deficit ≥u, so S≥Nu/4. Its unnormalized Gibbs mass is at most exp(−βNu/4) since Haar has total mass one. Dividing by Z_β proves

**P_μβ(d_p≥u)≤min(1, exp[6 log β+C_1−βu/4]).**

This proof works for any plaquette orientation, no assumption of equal periods. It is uniform in N and passes to any weak limit along such periodic tori by continuous approximation (e.g. use strict inequalities then let threshold approach). No extension to all non-dyadic periods asserted here. Integrating the tail, choose u_0=C_2 log(2+β)/β large enough that past u_0 the remaining upper bound is ≤exp[−β(u−u_0)/4]. For every fixed integer k≥1,

**E_μβ d_p^k≤C_k [log(2+β)/β]^k.**

If u_0>2, the bound follows by increasing C_k. These are actual one-point bounds, not connected correlation estimates.

## 2. True pure-staple geometry and low staple-strength rarity

Use the actual local pure-staple exterior patches from [2011bfa](TEACHER-UNPINNED-CUMULANT-WARD-HIERARCHY.md): raw exterior link i such that none of its incident plaquettes contains a selected link, hence no integrated selected-link normalizer involves i. Such patches fit in a fixed enlarged path-star halo provided fine temporal/spatial room as in the checked note. The true conditional law under ν is then exactly vMF on S³,

ν(dq|ξ_{≠i})∝exp(β h_i·q)dH(q),    h_i=Σ_{p∋i} h_p, |h_p|=1,

with six unit staple quaternions in common oriented coordinates. Fix one incident plaquette, trace f_i(q)=v·q with v=h_{p_i} unit. Define the local gauge-invariant outside deficit D_i=6−|h_i|≥0; if h_i≠0 put u_i=h_i/|h_i| and c_i=v·u_i. Since Σ_{p∋i}(1−h_p·u_i)=D_i, we have 1−c_i≤D_i and 1−c_i²≤2D_i. These hold without a flat-field approximation. For any q including the actual full random link,

D_i≤6−h_i·q=Σ_{p∋i} d_p.

Consequently under actual ν (or full μ_β, same for the outside observable),

E D_i^k≤C_k [log(2+β)/β]^k,

using the finite sum moment inequality. Also if |h_i|<3, then D_i>3, so one of the six deficits must exceed 1/2 for every q. The tail above gives

**P_ν(|h_i|<3)≤6 exp[6 log β+C_1−β/8].**

In particular this bad-staple probability is exponentially small at large β. Uniform across pure-staple sites and all stated volumes. This is not saying rare events at distant sites are independent.

## 3. Trace innovation conditional variance amplitude

Let r_i=f_i−E_ν[f_i|ξ_{≠i}], and v_i=E_ν[r_i²|ξ_{≠i}], the exact selected moment field. Write κ=β|h_i|, m(κ)=E_κ(u_i·q). Radial Hessian of log ∫ exp(κ u·q) dH gives the exact covariance tensor, with longitudinal eigenvalue m'(κ)=Var_κ(u·q), transverse m(κ)/κ. Thus as verified in [dcb2bdee](TEACHER-UNPINNED-INNOVATION-COVARIANCE-CUMULANTS.md),

v_i=c_i² m'(κ)+(1−c_i²)m(κ)/κ,

continuous Haar value 1/4 at κ=0. For κ≥1 an elementary uniform bound is m'(κ)≤C/κ²: put y=1−u·q in [0,2], its density proportional to exp(−κ y)√(y(2−y)); denominator ≥c κ^(−3/2) by integration for 0≤y≤1/κ, and second-moment numerator ≤C κ^(−7/2) by extension of exp(−κ y)y^(5/2) to [0,∞). Thus Var y≤E y²≤C/κ². Also 0≤m(κ)≤1 by symmetry and bounded trace.

On |h_i|≥3, κ≥3β, alignment gives

v_i≤C β^(−2)+C β^(−1)D_i.

On the exceptional set use the trivial variance bound v_i≤1. Squaring and taking actual expectation using Section 2 with k=2,

**E_ν v_i² ≤ C [log(2+β)]²/β⁴.**

The exponentially small exceptional term is absorbed by increasing C uniformly for β≥1. More generally any fixed positive integer moment k satisfies E v_i^k≤C_k [log(2+β)]^k/β^(2k) by the same argument. Thus for any two such sites including separated marks,

**|Cov_ν(v_i,v_j)|≤C [log(2+β)]²/β⁴.**

This is an actual volume-free weak-coupling amplitude at every separation, obtained without CT or clustering. It cannot be summed over infinitely many sites at fixed β without further spatial information.

## 4. General-orientation Ward conditional variance and normalized amplitude

For the same trace f_i=v·q let W_i=L_{ν,i} f_i be the actual Ward mark. Put x=v·q, y=h_i·q. On the unit S³,

W_i=−3x+β(h_i·v−xy),
D_i^W W_i=−3(1−x²)−β[(1−2x²)y+x(h_i·v)],

where D_i^W=∇_i x·∇_i denotes the directional derivative (distinct from deficit D_i). Both follow from ∇x·∇y=h_i·v−xy and Δx=−3x. Exact conditional IBP gives E W_i²=−E D_i^W W_i, and E[xW_i]=−E(1−x²). The latter yields β E[x²y]=1−4E x²+β(h_i·v)E x. Substitution into the former proves

**m_i^W := E_ν[W_i²|ξ_{≠i}] = 1+5E[x²|outside] + κ m(κ)(1−c_i²).**

For κ=0 the last term is zero, agreeing with Haar value 9/4. When h_i parallel v the last term vanishes, recovering the checked aligned Ward formula. This new expression holds at arbitrary staple orientation, not just the special aligned or canceled configurations.

Since κ≤6β, 0≤m(κ)≤1 and 1−c_i²≤2D_i, pointwise m_i^W≤6+12β D_i (if h=0 this bound remains true). Hence E(m_i^W)^k≤C_k [log(2+β)]^k and in particular

|Cov_ν(m_i^W,m_j^W)|≤C [log(2+β)]².

The scale differs from the ordinary trace variance. For the concrete Ward mark norm, ||W_i||∞≥6β by the actual aligned-staple configuration h=6v and q orthogonal to v. For ordinary trace innovation ||r_i||∞≥1 by canceled staples and q=v. These are supremum bounds (also essential sup via positivity and continuity, as checked in earlier notes), requiring no lower probability of those configurations uniform in β.

Therefore for either family, or mixed pairs by Cauchy, writing Q_i the genuine corresponding conditional variance and g_i the original mark,

**|Cov_ν(Q_i,Q_j)|/(||g_i||∞²||g_j||∞²) ≤ C [log(2+β)]²/β⁴.**

This gives actual weak-coupling smallness in the exact normalization of the v8 target, but not a decay exponent.

## 5. Precise finite spatial window in the requested cutoff budget

Let U_i,U_j be allowed local enlarged coarse support labels of the marks, D=d_coarse(U_i,U_j), A_i=ω(U_i,U_i)≥1, C_ij=ω(U_i,U_j)≥(1+D)^(−s) for nonempty finite labels. The requested fourth-order necessary envelope is

4 K_L⁴ ||g_i||∞²||g_j||∞² [A_i A_j C_ij+(A_i+A_j)C_ij²+C_ij³].

The amplitude just proved guarantees this inequality whenever

(1+D)^s ≤ c K_L⁴ β⁴/[log(2+β)]²,

for a fixed suitably small c>0. In the matching regime ε→0, g₀≥4, choose e.g. K_L=ε^(−(g₀−2)/2). Then K_L δ≤C ε (δ≤C ε^(g₀/2)), and K_L² B² ε^(g₀−2)=B²→0, so the exact required cutoff tolerances hold for all sufficiently large L. The certified window in coarse distance is explicit and diverges quickly with L, but at each fixed L it is finite. In particular one must not silently interchange L→∞ with arbitrary-volume supremum. No uniform pair decay or extension of CT has been proved beyond this window. The necessary pair estimate on bounded-diameter tori is far weaker than all-order CT.

## 6. Remaining physical estimate

The folding argument supplies strong local rarity and moment bounds in the actual weak Wilson measure. It does not control long-distance alignment of ordinary or Ward conditional moment fields; distant covariance may persist despite small one-point amplitudes. The actual dyadic-volume restriction, pure-staple geometry, and exact normalization have been preserved. To close v8 still needs a summable spatial estimate at arbitrary distances uniformly at fixed cutoff, or a genuine collective equivalent that avoids all pair covariances. Even that pair estimate would be necessary only for CT, not sufficient for all connected cumulants or a physical-time mass gap. No continuum construction, hidden complement, or Clay theorem inferred.
