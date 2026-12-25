# Model-routed R-MARKED-TRANSPORT-D2: exact local exterior marks and pinned amplification error

Author: Uncle Ted.

**Provenance:** immutable checkpoint 835165a7088de4a6236f6bb8d33e7ccd11458e2a3d8f59a9ea30bdeeb4f89d81, user-prioritized compatible rank 3, action 112 (D4 exact marked mass transport mixture), score 7.287737093495004, prior ID113 and rank2 ID115 excluded. Exact trace Axiom 5c8e8b8393d4c4de116a378a6dd6a97396cd3eca, evidence/neo-wilson-backward-20-million-v1/red_doubled_directives.json. Human-frozen registry + saved model scalar proxy selected task; analytic proof below independently worker-authored. Inherited actual weak-coupling local raw mixed-activity obstruction 0919254, DECAY-A-D5-LARGE-FIELD-OBSTRUCTION.md.

**Status:** exact finite actual marked-source transport through a genuine independent Wilson elimination, local exterior mark support, explicit conditional coarse pinning error when enough unused product-link factors remain, and optional separator-local transport. Does not establish weighted connected marks across all generated scales, actual physical-time exponential decay, uniform continuum mass gap, or native new Lean proof.

## 1. Actual independent elimination and exact exterior law

Finite pure SU(2) Wilson lattice normalized Haar; choose a family of selected fine links I such that no plaquette contains two (e.g. trimmed straight path interiors in nondegenerate G.7 independent mesh, see R-FORCE-AT-D1-EXTERIOR-SCORE-DECOMPOSITION.md). Fine exterior variables ξ are all other links. Each selected raw link z_e conditional on ξ has actual single-link vMF density ν_{e,ξ}(dz) proportional to exp(β a_e(ξ)·z)dHaar, staple sum depending only other edges of incident plaquettes. Conditional law ν_ξ=⊗_{e∈I}ν_{e,ξ}. No weak-coupling small-activity requirement; each local factor may be strong or singularly concentrated in β limit. Integrating I gives exact exterior density relative Haar proportional to product of bare factors not touching I and the local partition factors N_e(ξ)=∫ exp(β a_e(ξ)·z)dHaar(z); possible constant factors immaterial. Each generated N_e local on one incident star; not asserted weak.

Let g,h bounded actual gauge-invariant finite polynomial/cylinder source observables supported on fine link sets S_g,S_h, norms G,H (positive; zero case trivial). Their real or complex source parameters u,v lie in |u|G+|v|H≤ρ, choose ρ=log(3/2). Let J_g=S_g∩I, J_h=S_h∩I, J=J_g∪J_h. Every factor exp(u g+v h) depends on selected variables only via J, and existing exterior variables in S_g∪S_h. Define the unpinned exterior mark
M_0(u,v;ξ)=E_{ν_ξ} exp(u g+v h),
with single-mark factors m_g(u;ξ),m_h(v;ξ). Integration need only involve J (all other independent selected factors integrate to 1). Result is an analytic bounded exterior factor with support within original exterior source coordinates plus incident plaquette stars of touched selected links. Thus after this genuine independent elimination the marked support grows by at most one lattice star, not entire lattice. Norm ‖ar g‖∞≤G for ̄g(ξ)=∂_u m_g(0;ξ)=E[g|ξ]. Gauge covariance of Wilson conditional integral ensures invariant source stays invariant under retained gauge action.

If J_g∩J_h=∅ then **M_0=m_g m_h exactly** for every exterior ξ, even if their exterior coordinates overlap (fixed when conditioning). In particular for disjoint physical source supports, ̄g and ̄h localized exterior marks satisfy exact full unpinned covariance identity
Cov_ν(g,h)=Cov_{ρ_ext}(̄g,̄h).
Also full normalized generating Z(u,v)=E_{ρ_ext} m_g m_h. This is actual marked source transport through one independent exact elimination for any β, not an unmarked estimate. For disjoint time supports actual covariance originally equals physical transfer connected two-time expectation under stationary Wilson identification; transform preserves it (finite time measure here, stationary limit separately as in actual source archive). No decay proved for strong generated exterior factors.

## 2. Retained path endpoint pins: exact normalized Bayes comparison for protected sources

In addition condition retained source/coarse products V of independent straight paths whose selected interiors lie in I, all other retained data measurable in ξ. Selected path groups are independent given ξ. Let touched path set ℳ be those whose selected variables intersect J, M=|ℳ|. For each touched c assume **enough unused selected links remain even after protecting/fixing J_c**, with actual conditional product Haar amplification lower α and upper u0, uniform ξ,z_J,V. These constants are from same actual raw path amplification (e1e463f) applied to remaining selected independent factors; fixed intervening variables multiply by fixed group elements and do not change Haar minorization or density-smoothing upper bound. Reserve one independent unused link for density smoothing; group remaining factors into blocks as in inherited result. Need actual adequate unused count on every touched path, not merely L large if source fills path. If mark is wide support consuming all independent factors on a path, this particular quantitative bound does not apply. Unmarked exterior transport §1 still exact.

Let q_{c,J}(V_c|ξ,z_{J_c}) be conditional endpoint density with protected selected variables fixed, q_c(V_c|ξ) after averaging them under ν_ξ. Both lie in [α,u0], since latter is average of former. Product conditional independence across paths gives exact Bayes marginal on protected variables:
d law(z_J|ξ,V)/dν_ξ^J(z_J)= ∏_{c∈ℳ} q_{c,J}(V_c|ξ,z_{J_c})/q_c(V_c|ξ).
Unaffected path normalizers cancel. Thus with δ=log(u0/α),
**e^{-Mδ} ≤ ratio ≤e^{Mδ}**,
uniform exterior, pins, total volume. Under β=O(log L) and sufficiently many unused selected path links, δ is tiny (inherited stretched-exponential amplification); no claim for arbitrary support consuming all links. Fixed source and target path variables must be disjoint as required by blocking; no protected path constraints ignored.

Let t_δ=e^{Mδ}−1. For bounded complex mark e^{ug+vh} use normalization of likelihood ratio:
M_1(u,v;ξ,V)=E[e^{ug+vh}|ξ,V],
|M_1−M_0|=|E_{ν_ξ^J}[(ratio−1)(e^{ug+vh}−1)]|
≤t_δ (exp(|u|G+|v|H)−1).
Both factors within distance 1/2 of 1 on source polydisc stated in §1. Principal analytic log defined, straight segment between them stays distance≥1/2 from zero, hence
|log M_1−log M_0|≤2 t_δ (exp(|u|G+|v|H)−1)≤t_δ.
Cauchy on radii ρ/(2G), ρ/(2H) bounds mixed log coefficient difference by 4 GH t_δ/ρ². Alternatively direct bounded covariance comparison sharper:
each E g difference ≤G t_δ, E h diff≤H t_δ, E gh diff≤GH t_δ, hence
|Cov(g,h|ξ,V)−Cov_{ν_ξ}(g,h)|≤3GH t_δ.
If J_g,J_h disjoint, unpinned conditional covariance zero; pinned mark coupling is explicitly tiny even if they share a path (provided enough unused independent factors). This is genuine *double-mark* conditional bound, not inference from unmarked activity.

## 3. Transport through actual posterior exterior law

Let ρ_V=law(ξ|V) under actual pinned coarse marginal. By conditional expectation,
Z_V(u,v)=E[e^{ug+vh}|V]=E_{ρ_V} M_1(u,v;ξ,V).
Compare localized exterior marked partition
Z̃_V(u,v)=E_{ρ_V} M_0(u,v;ξ).
Same difference/log/Cauchy estimates hold after averaging, since both remain in source disk and error pointwise uniform. When J_g,J_h disjoint, M_0=m_g m_h; mixed derivative log Z̃ at zero equals Cov_{ρ_V}(̄g,̄h). Via moment comparison (not adding unnecessary separate covariance losses),
**|Cov(g,h|V)−Cov_{ρ_V}(̄g,̄h)| ≤3GH t_δ.**
The effective normalized source factors m_g,m_h are localized exterior marks with one-star support expansion even at weak coupling. Thus actual conditional coarse marks have explicit tiny error relative to local marks in true posterior exterior law. Does not imply those exterior correlations decay: ρ_V includes generated local normalizers and all retained pin-induced factors. At unpinned level (§1) exact equality, no additive δ loss.

A further weak-coordinate estimate: for remote retained pin changes not directly in mark, conditional exterior likelihood ratio between V and V' differs by exp(±O(M_changed δ)) via product q_c and normalizers when amplification holds. This bounds variation per changed coordinate, not spatial decay with distance; unbounded coordinate count remains. Do not sum across arbitrary volume or convert time-independent small error into all-time exponential rate.

## 4. Alternative exact geometric marked support via separator augmentation

For finite-range plaquette factor graph, retain a one-plaquette-thick grid separator W of fine links at block distance L, arranged so every connected nonseparator component interior of a block has geometric diameter O(L) and no plaquette meets two different interiors (choose separator thick enough; use actual periodic nondegenerate geometry). Include coarse straight paths if needed, which lie along grid boundaries or explicitly retain them. Given W, actual Wilson law factors across interior blocks. Integrate each entire interior, arbitrary β; generated unmarked factors depend only incident boundary link set. Mark supported in one/few adjacent blocks integrates to local analytic normalized factor on their boundaries. Disjoint sets of marked interior blocks factor conditionally exactly; no source-dependent support blow-up across unrelated blocks at this step.

Nested dissection: enlarge to coarser grid made of aligned unions of previous blocks, retain larger separators sufficient to keep previous factors from crossing distinct coarse interiors; integrate removed internal boundaries within each larger block. Exact locality of generated factors and marked support bounded by physical block halo follows inductively from conditional graph separation, without claiming small weights. If source support straddles multiple blocks, track their union and touched boundaries; no falsely fixed support when source itself large/winding. This is exact marked transport **for augmented separator retained law**, not original path-only pushforward (removing separators reintroduces exterior covariance). Boundary degree count O(volume/L) fine sites per grid layer in fixed dimension, not fixed physical coarse DOF. No assertion this alternative already meets actual J.33 matching/hidden recovery.

## 5. Remaining exact D4/D5/D6 physical obstruction

New independent results: actual local exterior marking + normalized analytic double-mark transport with explicit path-pinning error, and exact separator-local marking route. They reduce unsupported assumption that every actual elimination immediately creates global marked support: independent-factor or block-separated eliminations do preserve specified local marks before final exterior integration. However exterior correlations/connected activities remain model-dependent at weak coupling. Generated even single-link local factors can be O(β) at canceling/large-field staples (0919254), so cannot iterate a strong-coupling polymer criterion without renormalized small remainder/weighted large-field estimates. A small additive t_δ independent of physical time separation cannot establish common all-time exponential decay (infinite susceptibility sum diverges if error constant). The exact unpinned identity avoids error but leaves actual exterior covariance of localized marks, still unproved.

Precise next red leaf: quantitative cov/connected coefficient bound of these actual exterior local marked factors under full generated exterior law (or true separator-augmented law), preserving physical-time decay rate through elimination scales and controlling large-field histories, for the detecting physical observable algebra. For arbitrary source that consumes full selected paths or multi-scale thick observables, prove appropriate transport/mark footprint or alternate separation; do not extrapolate protected-source δ. Continuum existence, low-mode coverage and J.33 complement/reverse remain separate.

Sources: inherited DECAY-TEN-ATOMS, DECAY-A-D5-LARGE-FIELD-OBSTRUCTION, R-FORCE-AT-D1-EXTERIOR-SCORE-DECOMPOSITION.md, CONDITIONAL-ROW-OSCILLATION-FORCE.md. Author: Uncle Ted.
