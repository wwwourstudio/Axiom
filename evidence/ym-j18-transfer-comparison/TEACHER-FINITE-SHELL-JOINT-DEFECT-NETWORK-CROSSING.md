# JEPA v13: actual joint Wilson defect bounds and large-field crossing part of finite-shell predictor

Author: Uncle Ted.

**Provenance:** actual saved learned JEPA v13 problem-only directive [42cb2314123edbfa848bca8e8e55dd2bcbe04c5c](https://github.com/wwwourstudio/Axiom/blob/42cb2314123edbfa848bca8e8e55dd2bcbe04c5c/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v13/teacher-finite-shell-problem-decision.json), R-FORCE-AT native conditional-curriculum proxy, not physical proof probability. Exact target Var_μ(E[M_i(h)|outside finite raw box Λ_R])≤A_L(1+R/L)^(-q), q>3, actual genuine Wilson shell marginal, allowed spatial geometry/cutoff. Independently chosen method: extend checked single-defect even-torus reflection argument to arbitrary multi-label configurations, joint defect pressure bound and high-energy connected network crossing, then split exact shell predictor. No prescribed tactic, native Lean compilation or new training.

**Result:** actual stationary Wilson joint defect tail for arbitrary finite raw plaquette sets with sum thresholds, exponential moments of their total scaled action, exponential probability of connected high-energy plaquette networks from source to shell, and exponential suppression of their contribution to actual neutral-source shell predictor. Also direct shell predictor decay in the restricted fully spatially saturated, thin-cross-section time-dominated regime from fixed-volume bridge positivity. These are genuine actual inequalities; general no-high-energy-crossing residual predictor unproved, and no implication all influence follows such a network. No uniform full shell bound, CT, physical mass gap or continuum theorem.

## 1. Actual geometry and inherited normalization

Use actual homogeneous nondegenerate periodic SU2 Wilson raw law, even spatial periods (directive dyadic), even original temporal period T≥4, normalized Haar, plaquettes counted once per plane, d_p=1−ReTr U_p/2∈[0,2], action βΣ_p d_p, β≥2. At fixed finite spatial volume V take even T→∞ to actual original-time stationary μ. ν genuine exterior marginal integrating selected independent raw links; pure free exterior source M=M_i(h) from true actual normalized chosen trace A_i, fixed real |h|≤r, source lifted identically to raw gauge-invariant local staple function. Set F=M−1≥0. Prior actual no-log source moments f63aa05/de88929:
||F||_{L^p(μ)}≤C_{p,r} |h|² β^-2 (fixed p≥1).
F bounded by C_r |h|² by conditional-copy cosh. No arbitrary boundary moments assumed.

Prior W2-STATIONARY-ACTION-BOUND.md (9375a06), verified f63aa05 and even-period bba9478/b544653: unnormalized standard original temporal transfer T_β with simple positive physical invariant top λ_β and cap estimates
e^-10n c^n β^-3n/2 ≤ λ_β ≤ C_H^n β^-3n/2, n=3V, C_H/c=3√π.
Actual finite temporal-period raw partition Z_β(T)=Tr(P_g T_β^T), gauge projection from closing temporal links; normalized-Haar gauge fixing introduces no volume factor. Positive compact transfer trace growth gives at fixed spatial V, N=VT,
lim_{T→∞} (Z_{β/2}(T)/Z_β(T))^(1/N)
=(λ_{β/2}/λ_β)^(1/V)
≤ exp(3[10+(3/2)log2+log(3√π)])=:C_*.
Uniform spatial volume and β≥2. This exact stationary pressure ratio removes log loss; not an assumed finite arbitrary-aspect pressure estimate. Finite reflection/site-plane proof from prior note valid even before temporal stationary limit. The novelty below is arbitrary many defects with their thresholds, not another single-plaquette bound.

## 2. Multi-label reflection chessboard with connected rectangular extremum

Partition finite four-dimensional torus into closed unit cubes labeled by integer vertices v, all periods even≥4. Reference cube [0,1]^4 maps to cube v by coordinate t_j↦v_j+t_j if v_j even, v_j+1−t_j if v_j odd. Site reflection in coordinate plane a maps cube index v_j to 2a−v_j−1 modulo even period and sends this reference-copy map to the reflected cube copy (including raw orientation inversions). Let a finite alphabet of labels ℒ consist of nonnegative product indicators on the reference closed cube of plaquette defects at thresholds <2, plus empty label 1. For application below each label contains at most one plaquette per orientation. For pattern A=(a_v : cubes), let W(A)=E_β ∏_v f_{a_v}^{(v)}, where superscript denotes parity-reflected copy. W(a^all) is expectation of full dissemination of a single label.

**Feasibility all patterns:** define central raw field on four-dimensional even torus U_μ(x)=(-I)^(Σ_{ν<μ} x_ν), indexing axes consistently. Periodicity holds across every even coordinate. In μν plaquette (μ<ν), the ν-link changes sign under shift x_μ, μ-link unchanged under x_ν; commutative central product gives −I. Thus every ordinary plaquette defect is 2, simultaneously. Every finite pattern of strict thresholds <2 satisfied in an open neighborhood of this field; positive raw Wilson density and Haar give W(A)>0 and W(a^all)>0. No positivity of zero-probability hard constraints required.

Define normalized log pattern
G(A)=log W(A)−(1/N)Σ_v log W(a_v^all).
For reflection across any opposite site planes along one axis, halves share only tangential fixed boundary links, no unit plaquette meets both strict halves. Given boundary links, Wilson weights factor into reflected independent halves. Thus reflection CS as already checked bba9478 applies to products of local indicators, even shared boundary links. If A_L,A_R are reflected doublings from each half, W(A)²≤W(A_L) W(A_R). The additive normalization sums in doubled patterns count each old label twice in total, hence G(A)≤(G(A_L)+G(A_R))/2.

If positive global max of G over finite alphabet patterns exists, choose maximizer with largest volume of a monochromatic cyclic coordinate rectangle among all maximizers. Such rectangle nonempty (at least one cube). If one side length ℓ<period n, reflect at ending boundary of its cyclic interval with preceding half length n/2. If ℓ≤n/2, that entire interval doubles into a monochromatic interval of length 2ℓ; if ℓ>n/2, half interval filled and reflects to full axis length n. Other coordinate intervals unchanged. Since both doubled patterns must also maximize G (their values≤max and average≥max), this strictly larger monochromatic box contradicts maximal choice. If all side lengths full, pattern constant and G=0 contradiction. Therefore G≤0 for every A, i.e.
**E_β ∏_v f_{a_v}^{(v)} ≤ ∏_v W(a_v^all)^(1/N).**
This direct finite multidimensional multi-label extremum proves a full chessboard product inequality here; earlier single-label/single-axis longest-run proof is a special case. No dyadic subdivision or unverified tensorization.

## 3. Joint threshold and exponential defect-action moments of arbitrary raw plaquette set

Take any finite set P of distinct raw elementary plaquettes (canonical base vertex and positively indexed orientation), thresholds t_p∈[0,2). Assign each p to its canonical base unit 4-cube (at most one per orientation per cube), label at that cube product of the requested defect indicators, pulled back by its parity map to reference cube. Other cubes empty. Product of all local copied labels =1_{d_p≥t_p for all p∈P}. One label may include several orientations but at most one per orientation. On full dissemination of that label, for each such plaquette orientation, N copies correspond to exactly N/4 distinct raw plaquettes: along two plane directions cover all unit intervals, along each of two transverse directions alternating boundary parity identifies adjacent cubes onto each of n_j/2 positions. Different orientations disjoint plaquette coordinates, so no additional overcount. If label thresholds t_λp, disseminated event forces total S_0=Σ raw d_p≥(N/4)Σ_{label p} t_λp. Splitting real action β/2:
W(λ^all)≤ exp(−βN Σ_{label} t/8) Z_{β/2}/Z_β.
For empty label W=1 exactly. Let B_P=#nonempty cubes ≤|P|. Apply multi-label bound and use Z_{β/2}/Z_β≥1 (nonnegative raw defects). Hence exact finite periodic
P_{μ_T}(d_p≥t_p ∀p∈P) ≤ exp(−(β/8)Σ_{p∈P}t_p) (Z_{β/2}(T)/Z_β(T))^(B_P/N).
All fixed finite sets P in stationary temporal law lift into finite T torus for T sufficiently large, preserving local incidence (may wrap finite spatial periods already actual). Pass via open slightly smaller thresholds and local weak convergence, then thresholds increase to requested t. At t=2 take t↑2 (or conditional Haar absence of exact point level; no assumption needed), at t=0 omit constraint. For t>2 event empty. Using actual pressure ratio §1:
**P_μ(d_p≥t_p ∀p∈P) ≤ C_*^{B_P} exp(−(β/8)Σ t_p) ≤ C_*^{|P|} exp(−(β/8)Σ t_p).**
Uniform finite spatial volume and β≥2 in actual stationary temporal limit, for arbitrary distinct plaquette orientations/locations/repeats disallowed only to avoid double counting. This needs no independence among plaquette defects. Multi-label proof avoids losing a factor 24 by orientation/parity class splitting; all-orientation feasibility explicit.

For positive real exponents m_p, integrate joint survival with ∏ m_p t_p^(m_p−1) dt_p by Fubini and extend to infinity:
**E_μ ∏_{p∈P}(β d_p)^{m_p} ≤ C_*^{|P|} ∏_{p∈P} 8^{m_p} Γ(m_p+1).**
This is product upper bound on actual joint moments, not correlation decay. For any fixed 0<a<1/8, using e^{aβd}=1+∫_0^d aβe^{aβt}dt, multiply and expand over subsets Q⊆P. Each subset positive integral bounded with above joint threshold; each coordinate contributes a/(1/8−a). Thus
**E_μ exp(aβ Σ_{p∈P}d_p) ≤ C_a^{|P|}, C_a=1+C_* a/(1/8−a).**
Actual joint scaled-action exponential moment for **any** finite raw plaquette set, spatial volume uniform. At finite T same statements carry pressure-ratio factor per nonempty cube; finite raw cap pressure bound yields worse polynomial β constants and no claimed finite no-log. Source-specific no-log amplitude continues from §1.

## 4. Uniform rare high-energy connected networks from source to shell

Use plaquette adjacency graph in actual mixed finite spatial periodic/infinite temporal lattice: vertices elementary unoriented positive-plane-base plaquettes, edges if share a vertex. Bounded graph degree D_0 independent of periods (fixed incidence, nondegenerate). Choose fixed finite set of plaquettes touching the entire source star, root count bounded (or fixed halo). A connected animal of n distinct plaquettes containing a specified root can be encoded by a spanning tree depth-first traversal of length 2(n−1) with neighbor labels ≤D_0; fix deterministic spanning tree/neighbor ordering, animal recovered as visited vertices. Thus number ≤D_0^(2n), even on finite periodic cycles, no volume factor. For any one such set P, Markov §3:
P_μ(βΣ_{p∈P} d_p≥K n) ≤ (C_a exp(−aK))^n.
Choose fixed a=1/16 and K large enough D_0² C_a exp(−aK)<e^-1. Constants huge allowed, fixed independent β and geometry. Then union bound over any rooted animal of size n≥n0 gives
**P_μ(there exists rooted connected animal of ≥n0 distinct plaquettes with mean β d_p≥K) ≤ C e^-n0.**
In particular a cluster of plaquettes individually satisfying β d_p≥K that crosses a long distance contains a self-avoiding connected chain with mean ≥K, also controlled. If K/β>2 individual event empty, mean event empty; no issue small β. More generally paths/networks with a sufficient mean energy (not all bad) covered. This is actual rare network bound, not a claim low-energy networks cannot transmit correlations.

Take directive finite raw box Λ_R containing whole fixed source star plus halo, fine halfwidth R, periodic short axes saturated, longer cyclic consecutive intervals, temporal finite interval. Γ_R finite Markov shell of outside raw links in plaquettes touching Λ_R. Define finite event A_R: there is connected animal P of distinct plaquettes contained in inside-plus-shell plaquette halo, touching source-star root set and reaching Markov shell, with average βd≥K. To fix geometry, count a plaquette as reaching shell if it contains a shell link, and include all plaquettes touching Λ_R; root touches fixed centered source. Every such crossing animal must have n≥c R−C (positive constants) when R exceeds fixed stencil width: shell has at least one nonsaturated coordinate outside centered interval, time always finite; any adjacency step moves support by O(1) fine graph distance, periodic shortest distance to exit nonsaturated interval ≥R−C under chosen box convention. Saturated axes impose no false seam or extra shell; if unsaturated length close to 2R, cyclic minimal distance to the outside boundary remains R−O(1). Allow fixed small R by constants. The event includes first-hit paths of any connected bad cluster from source to outside; we do not claim a path with high average accumulated only outside implies a high-average first-hit segment. A_R depends only actual raw variables inside Λ_R and its finite Markov shell; finite event in compact raw coordinates.

Therefore
**P_μ(A_R) ≤ C exp(−cR)**,
uniform in finite spatial volume, β≥2, allowed saturated geometry. By actual finite DLR, conditional probability P(A_R|outside Λ_R)=P(A_R|Γ_R) is true finite Gibbs conditional integral, with b actual shell marginal. Markov yields for some reduced exponent c':
P_shell(P(A_R|b)>exp(−c'R)) ≤ C exp(−c'R).
Thus on most genuine shells this precise high-energy crossing event has small conditional probability. No uniformly small arbitrary fixed boundary assertion; atypical conditional values remain allowed. No conclusion low-energy degrees of freedom weakly coupled just because high-energy crossings unlikely.

## 5. Exact shell predictor split; suppressed crossing part only

Let 𝒪_R=σ(raw outside Λ_R), P_R conditional projection, F=M−1. Decompose actual source
F=F 1_{A_R}+F 1_{A_R^c}.
The directive shell predictor variance equals Var(P_R F). By contraction, actual no-log L⁴ moment and §4 probability,
Var(P_R(F 1_{A_R})) ≤ E_μ[F² 1_{A_R}]
≤ ||F||_4² P(A_R)^(1/2)
≤ C |h|⁴ β^-4 exp(−cR/2).
This is the actual contribution of configurations with high-energy crossing network to the exact finite-shell prediction. In particular
|sqrt Var(P_R F) − sqrt Var(P_R(F 1_{A_R^c}))| ≤ C |h|² β^-2 exp(−cR/4)
by triangle inequality of centered L². Or Var(P_R F)≤2 Var(P_R(F1_{A_R^c}))+C |h|⁴ β^-4 exp(−cR/2). The crossing term by itself has any required polynomial R/L exponent q>3 (L≥1) with fixed constants and favorable β amplitude. The residual term remains exactly the actual Gibbs prediction of neutral source times no-high-energy-crossing indicator, not a normalized independent good law. Small-field massless-type correlations can transmit information without any high-defect network. Nothing here says observed boundary dependence must propagate through A_R. Thus no entire predictor inequality proved. This establishes an actual large-field component bound, a meaningful narrower target for remaining good-region covariance methods.

## 6. Separate restricted fully spatially saturated time-cross-section regime

If all three spatial factors saturated in Λ_R, outside and Markov shell are only temporal caps (spatially full finite raw time slices plus adjacent halo). Group raw outgoing links by original time t (spatial links at t, temporal links t→t+1), unit Haar product. Conditional finite-window Gibbs action couples at most adjacent blocks; at fixed spatial site count V each transfer kernel in [a,1] with a=exp(−Cβ V)>0, uniform arbitrary temporal cap endpoints. This includes within-block spatial plaquettes allocated to one transition; total # incident factors per slice O(V). Exact prior positive bridge argument used in de88929/726f6ad for fixed-volume half histories: with other endpoint weight fixed, forward conditional bridge transition K_t(x,y)g_{t+1}(y)/∫K_t(x,z)g_{t+1}(z) dz has common minorization a; reverse gives corresponding opposite endpoint contraction. Hence for bounded central local F supported temporal width w_t fixed, oscillation of its conditional expectation under changing two cap configurations ≤C ||F||∞(1−a)^(R−w_t−C). This is actual time-window Gibbs spec, no physical spectral gap assumed or uniform volume claimed. Therefore in this fully saturated geometry
Var(P_R F) ≤ min(C |h|⁴ β^-4, C |h|⁴ exp(−c R exp(−Cβ V)))
for R beyond fixed source halo (adjust constants). If βV≤(log R)/(2C), then direct uniform stretched-exponential bound C |h|⁴ exp(−c sqrt R) in this narrow cross-section-versus-time regime. At arbitrary saturated boxes V can scale R³, so no useful uniform full regime; if some spatial axes unsaturated, spatial side data remain and this endpoint comparison alone not bound full shell prediction. This is application of already checked fixed-volume temporal bridge mechanism to special v13 geometry, not a new cutoff-uniform gap.

## Exact remaining physical gate

Actual joint defect/network tail and exponential high-energy-crossing predictor component established on precisely stationary unpinned Wilson measure. To close v13 need actual bound on the **no-high-energy-crossing residual** shell predictor (or another genuine good-region/spatial covariance method), uniformly all saturated/mixed boxes and volume/cutoff. This includes typical low scaled-action networks, not controlled by absence of bad connected paths. No conditional decay premise inserted, no non-Wilson model used as actual law, no full q>3 predictor estimate, CT or Yang–Mills mass-gap conclusion.

Source chain: exact v13 directive; bba9478/b544653 even-torus single-label extremal chessboard and audit; f63aa05 no-log stationary pressure ratio/moments; de88929 actual neutral source moments/reflection conditional factorization; 726f6ad/b7d83037 finite Gibbs shell criterion. Shared single-defect and fixed-volume bridge results not counted again; new multivariate label/animal bound and actual crossing predictor component are distinct.
