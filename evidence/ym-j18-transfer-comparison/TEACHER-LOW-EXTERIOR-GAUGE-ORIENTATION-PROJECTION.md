# Teacher low-exterior-mode sibling: actual gauge-orientation projection and quasilocal cycle remainder

Author: Uncle Ted.

**Provenance:** independent sibling of learned saved JEPA problem-only selection, Axiom main 280406f12c1e5a866dea5dae644948c8f9240c23, `evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v3/teacher-low-mode-problem-decision.json`. Exact problem: only unresolved projected actual mean force onto extremely-low exterior diffusion modes; seek o(L/β²) denominator comparison or volume-uniform direct small norm. No proof technique prescribed. Worker independently uses true gauge-orientation disintegration and weak conditional gauge spin system. No claimed automated proof or native compilation.

**Status:** actual exterior residual low-mode overlap reduces to **gauge-invariant quasilocal cycle marks and gauge-averaged low test functions**. Gauge-orientation fluctuations rigorously controlled, conditional gauge-averaged score suppressed by shortest cycles, and genuine spatial localization in exterior dependence (not covariance). Remaining gauge-invariant exterior physical covariance/low-mode overlap OPEN. This is an alternative full direct retained covariance route via all-path trimmed exterior, not full color-class AT denominator or physical mass gap.

## 1. Actual gauge-augmented exterior posterior

Use pure SU(2) finite nondegenerate periodic Wilson Euclidean measure, normalized Haar, retained independent straight source path mesh at one time slice. Select noninteracting interiors of **all** retained paths, trimming O(1) endpoint edges as in R-FORCE-AT-D1. Raw exterior ξ all other fine variables, unpinned marginal ν(dξ) positive smooth and invariant under genuine fine gauge transformations (selection preserved). Conditional source endpoints V=(V_e) independent given ξ with actual path endpoint densities q_e(V_e|ξ)>0. Under β=O(log L) actual conditional path amplification gives log oscillation δ→0 exponentially/stretched-exponentially, normalized rows
e^{-δ}≤q_e≤e^δ, ||q_e−1||∞≤ε:=e^δ−1.
Actual source endpoint slope bound ||∇_V log q_e||≤G=O(sqrt(βδ/L)), ||∇q_e||≤B=e^δ G (prior e1e463f/D1). All constants independent volume; no exterior mixing assumed.

At coarse vertices x choose independent Haar gauge variables g_x, extend to fine gauge transformation identity at every other vertex. For oriented coarse edge e:x→y, actual covariance
q_e(g_x V_e g_y^{-1}|g ξ)=q_e(V_e|ξ)
by gauge invariance and exact conditional selected link law. In particular q_e(V_e|gξ)=q_e(g_x^{-1}V_e g_y|ξ). Let
Q(g,ξ,V)=∏_e q_e(g_x^{-1}V_e g_y|ξ),
Z_ξ(V)=∫Q(g,ξ,V)dg,
p(V)=∫∏q_e(V_e|ξ)ν(dξ).
Exterior invariance gives ∫ Z_ξ(V)ν(dξ)=p(V). Define joint augmentation at fixed V
dmathcal M_V(ξ,g)=p(V)^{-1} Q(g,ξ,V)ν(dξ)dg.
Its ξ marginal ρ̄_V=p(V)^{-1}Z_ξ(V)ν(dξ); conditional g law π_g^{ξ,V}=Q/Z_ξ relative product Haar. Pushforward (ξ,g)→ξ'=gξ is exactly actual pinned exterior posterior ρ_V(dξ')=p(V)^{-1}∏q_e(V_e|ξ')ν(dξ'), by gauge-change of variables. All original source pins accounted; inactive-path color constraints are not being separately fixed here (would break independent coarse vertex gauge covariance). This is full trimmed exterior direct covariance route.

For fixed collective direction X in left-invariant product coarse metric, actual selected residual r_X(ξ,V)=−D_X log∏q_e(V_e|ξ). Under augmentation r_X(gξ,V)=−D_X log Q; each edge contribution depends only its endpoint gauges and ξ,V and has |r_{X_e}|≤G||X_e|| (generator adjoint rotation preserves norm). Define gauge-averaged mean
̄r_X(ξ,V)=E_{π_g} r_X(gξ,V)=−D_X log Z_ξ(V).
It is genuinely gauge invariant as a function of exterior ξ (coarse gauge absorbed by g Haar integration; internal fine gauges fixing coarse endpoints already preserve q). Total variance decomposition:
Var_{ρ_V}r_X = E_{ρ̄_V} Var_{π_g}(r_X(gξ,V)) + Var_{ρ̄_V}(̄r_X).
Only second term may retain physical exterior correlations.

## 2. Actual conditional gauge mixing and volume-free orientation fluctuations

At fixed ξ,V, π_g is a genuine nearest-neighbor spin system on coarse vertex graph, compact SU2 variables, all edge factor log oscillation≤δ uniformly. Let Δ graph degree counted with incident multiplicity, bounded lattice constant. Changing one neighbor gauge g_y in conditional g_x changes log conditional unnormalized density by difference of one (or bounded multiplicity) edge log factors of range ≤2δ per edge. Likelihood ratio oscillation bound TV≤tanh(D/4) gives influence C_xy≤m_xy tanh(δ/2) (m_xy edge multiplicity, tanh subadditive). Both row and column norm bounded by θ=Δ tanh(δ/2)<1 for small δ.

For completeness actual conditional variance factorization follows by random-scan single-vertex heatbath R=(1/N_g)Σ E_x on N_g coarse vertices. Couple updates maximally; from configurations differing at one vertex y expected Hamming after step≤1−(1−θ)/N_g by column influence. General pairs telescope along Hamming paths. Iterating coupling for bounded test functions gives centered sup/L² contraction with finite prefactor N_g and rate 1−(1−θ)/N_g. R is selfadjoint positive (average orthogonal conditional projections); spectral theorem and dense bounded functions imply gap≥(1−θ)/N_g. Thus for any g-observable f,
Var_{π_g} f≤(1−θ)^{-1}Σ_x E Var(f|other gauge variables).
No volume-dependent constant remains; this is the actual weak **orientation** subsystem given ξ, not full Wilson exterior.

For f=r_X(gξ,V), varying one g_x affects only incident edge contributions, each bounded G||X_e||. Conditional variance ≤(GΣ_{e incident x}||X_e||)^2≤Δ G²Σ_inc||X_e||². Sum sites each ordinary edge counted twice:
**Var_{π_g} r_X(gξ,V)≤2Δ G²/(1−θ) ||X||².**
So gauge-orientation force fluctuations uniformly vanish as L grows, no physical exterior assumption.

## 3. Gauge-averaged force has loop suppression and genuine locality

At fixed ξ, write φ_e(g,V)=q_e(g_x^{-1}V_e g_y|ξ)−1, |φ_e|≤ε, unit V_e derivative ≤B. Expand Q=∏(1+φ_e), integrate g. For edge subset S, activity z_S=∫∏_{e∈S}φ_e dg. If S has degree-one vertex, its independent Haar variable integrates sole edge factor to zero, so z_S identically zero in V,ξ. (Self-loops or degenerate graphs need separately count girth.) If S components have disjoint vertex sets, gauge integrations factor exactly **at fixed ξ**. Thus Z_ξ is exact finite polymer sum over connected edge subsets, incompatible if share vertex, activities |z_S|≤ε^{|S|}. This is unlike averaging over correlated exterior ξ, where disconnected components need not factor.

For marked edge e, derivative exact finite partition:
D_e Z_ξ = Σ_{S connected, e∈S} (D_e z_S) Z_{outside Vert(S)}.
Outside partition equals gauge integral of product q over edges with no endpoint in Vert(S) (same expansion); positive. Full Z≥e^{-δ N_inc(S)} Z_outside since removed factors ≥e^{-δ} and remaining Haar variables integrate to 1; N_inc≤Δ |Vert(S)|≤2Δ|S|. Hence ratio ≤e^{2Δδ|S|}. No analytic cluster convergence required. Activity derivative ≤B ε^{|S|−1}; if support has leaf derivative identically zero. Let g0 actual graph girth (e.g. ≥4 for simple periodic cubic mesh with coarse side lengths≥4), every nonempty connected leafless subset contains cycle, size≥g0. Connected edge subsets containing e of size k count ≤C_Δ^k via line-graph bounded degree and deterministic spanning-tree depth-first walk length 2(k−1). For small ε with C_Δ e^{2Δδ} ε<1/2,
**||D_e log Z_ξ(V)||≤C'_Δ B ε^{g0−1}.**
Thus each gauge-averaged source force coordinate much smaller than raw G (cycle suppression). This uniform coordinate bound is at fixed actual exterior, not uniform collective covariance.

### Quasilocal exterior dependence by actual conditional gauge coupling

Each q_e and its source score depend on exterior local staple stars along its fine path and fixed endpoint segments. If two raw exterior configurations ξ,ξ' coincide on all such neighborhoods for paths in coarse graph radius R around edge e, then conditional gauge edge factors identical in that neighborhood and local r_e(gξ,V) function identical. Only outside factors differ. Couple stationary marginals π_g^{ξ,V}, π_g^{ξ',V} via random-scan maximal heatbath. Site mismatch probabilities p(t) satisfy
p(t+1)≤(1−1/N)p(t)+(1/N)(C p(t)+b),
b_x=1 allowed for vertices touching changed factors, 0 otherwise, C influence upper matrix. Marginals remain exact stationary under each update; iterate linear inequality and θ<1 gives limsup p≤Σ_{n≥0} C^n b. At endpoints of e at graph distance≥R from changed vertices, p≤θ^R/(1−θ) (adjust R by fixed halo radius if needed). Thus local mean score difference bounded
**|̄r_e(ξ,V)−̄r_e(ξ',V)|≤C G θ^R/(1−θ)**,
unit direction, since identical local score and differing endpoint gauges only. This is actual quasilocal dependence of gauge-averaged score on exterior path-star coordinates. Local approximant by conditional expectation on retained local exterior halo under ρ̄ inherits same uniform oscillation/error (or fix an admissible outside value), with gauge invariance by using gauge-stable local variable sigma-field. Does not imply exterior correlations decay, since ρ̄ exterior physical law still unknown mixing. Distinct from prior formal disconnected-cycle expansion: gauge integration itself has controlled local dynamics at each ξ.

## 4. Specifically low exterior diffusion overlap: orientation modes eliminated

Use actual full trimmed exterior ρ_V on raw product Haar nonselected variables, positive smooth density, auxiliary diffusion A_V=−ρ_V^{-1}div(ρ_V∇) in unit product intrinsic metric as prior exterior spectral note (not physical H). Fix λ*>0 and centered test ψ in spectral subspace (0,λ*], ||ψ||₂ finite, E_ρ||∇ψ||²≤λ*||ψ||². Smooth/dense spectral domain at finite compact law. Internal fine gauge group fixing all coarse endpoints preserves ρ_V and metric; A_V commutes, and r_X invariant under it. Thus replace ψ by projection onto this invariant subspace without increasing norm/energy or changing pairing (optional; do not assert generic full source quotient).

Apply actual gauge subsystem AT to g→ψ(gξ). Given other gauges, each g_x conditional density has sup/inf ratio ≤e^{Δδ} vs Haar (product of incident weak factors), hence one-gauge PI≤e^{Δδ}/3 on unit S³ by Haar gap3 and density comparison. Coarse vertex gauge derivative of ψ(gξ) changes only incident fine exterior raw links (≤8 in 4D), by unit left/right directions; square sum across vertices bounded by fixed fine degree times ∥∇_ξ ψ(gξ)∥² (each link touches ≤2 such vertices, apply Cauchy in incident sum). Integrate augmentation pushforward:
E_{ρ̄} Var_{π_g}(ψ(gξ))≤C E_{ρ_V}||∇ψ||²≤C λ*||ψ||².
For complex ψ use modulus variance, real/imag separately. Let ̄ψ(ξ)=E_{π_g}ψ(gξ), invariant under coarse gauges by Haar change (and if internal invariant chosen, fully gauge invariant). Conditional projection contraction ||̄ψ||≤||ψ||.

Exact covariance decomposition of actual low overlap:
⟨r_X−Eρ r_X,ψ⟩_{ρ_V}
=E_{ρ̄} Cov_{π_g}(r_X(gξ),ψ(gξ)) + Cov_{ρ̄}(̄r_X,̄ψ)
(with conjugation conventional).
By Section2 and above,
**|first term|≤C G sqrt(λ*) ||X|| ||ψ||.**
Therefore low projection norm obeys
||P_(0,λ*)(r_X−mean)|| ≤ C G sqrt(λ*)||X||
 + sup_{ψ centered low,||ψ||≤1}|Cov_{ρ̄}(̄r_X,̄ψ)|.
The unresolved low overlap is now solely gauge-invariant exterior mean score against gauge-averaged low functions; no gauge orientation slow modes independently remain. Per-edge ̄r small cycle order and quasilocal (§3), but collective sum can align over arbitrary volume. Need actual physical exterior covariance/orthogonality, not assumed.

## 5. Full direct retained covariance criterion, not full AT

For all-path trimmed selected residual, prior differentiated-convolution actual gradient bound (TEACHER-EXTERIOR-FORCE-LOW-MODE-DECOMPOSITION.md) applies to raw exterior with endpoint multipliers and bounded incidence: E||∇r_X||²≤C L β⁴ ε_run²||X||², where ε_run from unused long contiguous path runs, stretched-exponential under β=O(log L). Choose λ*=ε_run, high diffusion projection variance≤C L β⁴ ε_run||X||². Prior D1 within-path conditional force variance k_in||X||²→0 and original spread difference fiber derivative Var≤Cβ/L||X||². Thus source original spread covariance controlled via centered L² triangle and:
Var selected force ≤ k_in||X||² + C L β⁴ ε_run||X||²
 + [C G sqrt(ε_run)||X|| + sup_{low ψ unit}|Cov_{ρ̄}(̄r_X,̄ψ)|]^2.
Only last covariance remains actual nonlinear collective low-mode gate. If bounded by o(1)||X|| uniformly pins/cutoff/volume, full retained raw source covariance K→0 and prior forward/backward score criterion applies (matching/hidden complement/continuum still separate). This avoids comparing color-class denominators and trimmed boundary force to original D_full; no full AT ratio claimed.

Structural obstacle: prior 3c50637 actual gauge-pruned cycle expansion + latent vMF-cycle countermodel shows tiny local cycle marks and product conditional factors alone cannot control collective exterior covariance. Our gauge mixing estimates do not contradict it; latent common gauge-invariant mode remains. Need real Wilson exterior physical locality/low-mode orthogonality, not generic small orientation system or reflection positivity alone.

**Outcome:** independent machine-selected problem attempt partially reduces exact low exterior overlap to gauge-invariant quasilocal cycle marks and removes gauge orientation fluctuations quantitatively. Remaining gauge-invariant exterior diffusion low overlap still open. No physical gap or continuum construction claim.

Sources: TEACHER-EXTERIOR-FORCE-LOW-MODE-DECOMPOSITION.md, R-FORCE-AT-D1-EXTERIOR-SCORE-DECOMPOSITION.md, TEACHER-FORCE-SIBLING-GAUGE-CYCLE-COVARIANCE.md (3c50637), actual path amplification e1e463f. Author: Uncle Ted.
