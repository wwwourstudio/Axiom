# JEPA v22: genuine collective-transverse dissipation and repeatable finite-spatial-volume mixed renewal

Author: Uncle Ted.

**Exact machine-selected problem:** [v22 7689e8c4](https://github.com/wwwourstudio/Axiom/blob/7689e8c40e3d3b6fd549502f6b2042f9b7722402/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v22/teacher-mixed-residual-problem-decision.json). Independent method: exact conditional-space decomposition, raw finite DLR comparison, Haar product variance and actual sequential projection losses; then genuine mixed temporal/spatial schedule on growing finite time slabs. No model training, prescribed tactic, native Lean or numerical Wilson simulation.

**Result.** For the allowed time-directed source specialization and fixed finite even dyadic spatial torus, this proves a strict actual loss of the *collective conditional spatial invariant itself* after a mixed sequence from exact canonical r5, and an actual repeatable mixed renewal on any centered slab-supported residual. The fractions are exponentially small in β and finite spatial volume/slab depth and can be summable over expanding slabs. No required physical-scale q>3 rate or mass-gap proof. Unlike the previous private transverse-link full-residual innovation, this result explicitly measures the conditional spatial invariant and controls its cross terms against the full residual. No frozen path matrix or omitted covariance error.

## 1. Exact conditional invariant and finite mixed support

Let μ_β be the actual stationary raw SU(2) Wilson probability, fixed finite nondegenerate even dyadic spatial torus with V=NνNρNσ, original Euclidean time stationary limit. β≥1. Consider exact time-directed source F_i=M_i(h)−EμM_i(h), real bounded |h|≤r, and canonical r5=E_f0 E_g E_f E_i E_e F_i as in the machine directive. No alternate sixth/clean eighth branch. All canonical links time-directed in the same slab, so r5 bounded, centered and depends only on the temporal links of one layer (time t to t+1) and spatial links on the two endpoint sheets, by exact six-incident-plaquette single-link conditionals. We allow an arbitrary finite centered actual L² residual r supported on a finite *full-spatial-torus* time slab [a,b] with integer original lattice time a<b: spatial raw links on sheets a,…,b, time raw links q_(t,y) for a≤t<b.

Write 𝒢=σ(all spatial-direction raw links of the actual stationary process), P=E_μ[·|𝒢], G=Pr and u=r−G, so ||r||²=||G||²+||u||². Conditional on all spatial raw links, any finitely many time-link layers have product probability ∏_t π_(T_t), each exact normalized finite layer law π_T(q) ∝ exp[−βΣ_(yz)(1−q_y·T_yz q_z)] relative product normalized S³ Haar. Indeed every mixed time-space plaquette couples only time links in a single layer, through actual spatial connectors on its two sheets; no coupling between different time-link layers. Finite joint DLR conditioned on all other raw links is exactly this product for a finite chosen set of complete layers, and the displayed density depends only on the spatial sheets, hence tower also gives that product conditional law given 𝒢. This is a genuine product *conditional* on the whole spatial environment, not independent spatial sheets nor physical spin diffusion. In particular P r is a function of precisely the finitely many spatial sheets a,…,b; there are M=3V(b−a+1) spatial raw variables on those sheets. P is used entirely as an analytic orthogonal decomposition. No operation in the sequence below applies P, an unknown whole-shell projector, or an inverse.

For r=r5 this G equals E[F_i|𝒢], since all previous true E_y in canonical branch preserve P. The accepted ea3dde27/c3afd742 flat-vs-center-seam calculation proves ||G||²>0 at each fixed allowed spatial torus and sufficiently large β depending on that geometry, h≠0. It is useful but not necessary for the general renewal theorem below.

## 2. A collective averaged spatial loss criterion, not a private-edge gain

For any finite set B of M positive spatial raw links (later B all sheets a,…,b), denote product normalized Haar on those links by H_B. Real bounded or L² function G depending only on B, centered under true μ, not necessarily Haar-centered. Write Q_ℓ=I−E_ℓ for actual true normalized conditional given all other raw links. Finite DLR conditional density for any k specified raw links, relative product Haar, obeys

    exp(−12βk) ≤ ρ ≤ exp(12βk).                              (1)

There are at most six incident plaquette terms per moved positive link, each defect in [0,2]; conditional unnormalized factor lies between exp(−12βk) and 1, and its normalized partition function also lies in that interval. Distinct plaquette counting can only improve this bound. Averaging over the complement preserves both pointwise bounds for the actual marginal (Radon–Nikodym density). This applies to arbitrary raw exterior and stationary DLR; no high-probability weak-field event.

For a probability measure ν and real function g, variance is inf_c ∫(g−c)² dν. Therefore a single actual raw-link conditional law with density ≥e^(−12β), with all other variables fixed, gives actual Var_ℓ G ≥e^(−12β) Var_{H_ℓ} G, pointwise almost everywhere. The Haar variance on the RHS depends only on B\{ℓ}; integrating actual marginal of those M−1 links and applying (1) gives

    ||Q_ℓ G||² = E_μ Var_ℓ G
       ≥ e^(−12βM) ∫ Var_{H_ℓ}G dH_(B\{ℓ}).

This is actual **unconditional** stationary average. Product Haar Efron–Stein inequality (orthogonal independent-coordinate ANOVA, each nonconstant component counted at least once) implies sum_ℓ ∫ Var_{H_ℓ}G ≥Var_{H_B} G. Conversely the actual marginal upper density in (1) gives Var_μ G≤e^(12βM) Var_{H_B}G by using Haar mean as trial constant. All L² claims justified by the two-sided density (or truncation). Hence

    Σ_{ℓ∈B} ||Q_ℓ G||² ≥ e^(−24βM) ||G||².                  (2)

No assumption G local on a single raw link, no pointwise path mass, no assumption independence of the actual spatial marginal. G itself may vary collectively over every sheet. In particular at least one such link has strictly positive actual averaged innovation if G nonconstant. We do not use that observation to select a hidden best link; instead prove a full fixed sweep lower bound.

Let B enumerated in any fixed order ℓ₁,…,ℓ_M, S=E_ℓM…E_ℓ1 a true sequential spatial sweep on functions. For f=G define f_0=G, f_j=E_ℓj f_(j−1), d_j=||Q_ℓj f_(j−1)||. Pythagoras gives exact sum D=Σ_j d_j²=||G||²−||S G||². Since Q_ℓj contraction,

    ||Q_ℓj G|| ≤ ||Q_ℓj f_(j−1)|| + ||G−f_(j−1)||
                 ≤ Σ_{m≤j} d_m,
    ||Q_ℓj G||² ≤ j Σ_{m≤j} d_m² ≤ j D.

Sum over j and use (2):

    ||G||²−||S G||² ≥ c_M ||G||²,
    c_M = [2/(M(M+1))] exp(−24βM) ∈ (0,1].                  (3)

Since P is contraction, also ||G||²−||P S G||²≥c_M||G||². This is genuine averaged dissipation of a collective invariant in the true μ inner product, no synthetic independent benchmark. Formula (3) is independently valid for any centered sheet function, even with winding, arbitrary relative transport matrices, or no useful private path. Its constants are explicitly severe. It does not say what a spatial sweep on a full actual r=G+u does without controlling u; that is next.

## 3. True finite temporal relaxation in the slab, simultaneous layers

Given fixed actual spatial environment, exact finite conditional layer π_T has density relative Haar ≤exp(6βV); each actual normalized temporal one-link conditional ≥exp(−12β). A full true temporal sweep through V raw links, each once, is Markov transition density ≥exp(−12βV) relative product Haar, regardless order, by multiplying sequential one-link densities. Thus sweep kernel K_T≥απ_T with α=exp(−18βV). (Same verified finite-layer comparison ea3dde27.) It preserves π_T, hence (K_T−αΠ_T)/(1−α) is stationary Markov, where Π_T denotes π_T averaging, and contraction by Jensen. Consequently ||K_T f||_{L²(π_T)}≤(1−α)||f|| for conditional-centered f. Reversal of kernel order for composition on functions does not affect the density or stationarity bound, each site still visited once.

Let T be actual complete temporal sweep on every time-link layer in [a,b−1]; order layers arbitrary, and use true one-link sweeps within layers. Given 𝒢's value, the collection of layer laws is the genuine conditional product just proved, so T is tensor product of the individual actual sweeps. For clarity, in that conditional Hilbert space decompose any f of finitely many layers into orthogonal product ANOVA components indexed by subsets of layers: use the layer averaging projection Π_t or I−Π_t on every factor. Π_t and I−Π_t commute across distinct independent conditional layers; each actual layer sweep commutes with its Π_t (stationarity and constants), preserves each subspace, and is a norm contraction there. A component indexed by nonempty subset has at least one centered layer, yielding norm factor ≤1−α on that component (tensor product with all other factors contractions; elementary by successive integration of squared sections). Distinct components remain orthogonal. Thus on the entire conditional-centered complement of the constant-in-all-layers component the same factor ≤1−α holds, **not** a deterioration by product of α over slab depth. This computation is conditional on actual spatial environment, not an independence assertion across its marginal. Integrate over that environment:

    P T=P, T G=G,
    ||T^n u||₂ ≤ (1−α)^n ||u||₂.                            (4)

Every T^n is a finite sequence of real normalized raw-link projections. It preserves slab support: temporal layer conditional depends only on same layer and its two existing spatial sheets. No G is used as a computed corrector.

## 4. Actual mixed renewal, full energy and transverse invariant

Given actual centered r supported [a,b], M=3V(b−a+1), choose a deterministic positive finite integer

    n_M = ceil( log(16/c_M) / α ).

Do n_M full actual temporal sweeps, then one fixed-order actual spatial sweep S across all M spatial raw links in sheets a,…,b. This is the algorithm; no measurement of G, no unknown P operation and no selecting best proof technique after checking its result. α and c_M only explicit β/V/slab geometry. Using (4) and (1−α)^n≤e^(−α n),

    r^pre = T^(n_M) r = G+u_pre,
    ||u_pre||₂ ≤ (c_M/16)||u||₂ ≤ (c_M/16)||r||₂.

Let r^next=S r^pre, the true output. Since S contraction, (3) and sqrt(1−c)≤1−c/2 give

    ||r^next||₂ ≤ ||S G||₂ + ||S u_pre||₂
                 ≤ (1−c_M/2)||G||₂ + (c_M/16)||r||₂
                 ≤ (1−7c_M/16)||r||₂.                     (5)

In squared norm, in particular ||r^next||²≤(1−7c_M/16)||r||² via (1−x)^2≤1−x on [0,1]. The actual sequential raw conditional losses sum exactly to this actual full-residual decrease; cross terms bounded by the actual small conditional-centered pre-sweep residual, not presumed absent in arbitrary mixed updates.

We also have actual next spatial invariant G^next=P r^next. If ||G||₂≥||r||₂/2, the same bound on P S yields

    ||G^next||₂ ≤ (1−c_M/2)||G||₂ + (c_M/16)||r||₂
                 ≤ (1−3c_M/8)||G||₂.                     (6)

This addresses loss of the actual collective transverse conditional component, rather than attributing previous private-edge innovation to it. For a generic r with tiny G we do not claim relative G decrease by (6); total renewal (5) still holds. Quantitative additive condition is explicit from first inequality of (6).

For **exact canonical r5** with nonzero G under previously proved sufficiently-large-β fixed-spatial-torus hypotheses, one can always get invariant reduction, even if ||G||<||r5||/2. Use the explicit certified lower g_low>0 for ||G|| from ea3dde27/c3afd742, and source upper A_up≥||r5|| from Var F≤C_r|h|⁴β^-4 (or simply bounded M_i−1≤e^{r²}h², so A_up=2e^{r²}h²). Choose pre-sweep count

    n = ceil( log(max(16/c_M, 8 A_up/(c_M g_low))) / α ).

Then ||u_pre||≤c_M||r5||/16 by first term, and also ≤ c_M g_low/8 ≤ c_M||G||/8 by second. The true mixed output still obeys (5) and now (6) unconditionally for this exact r5 whenever G proven nonzero. This is a strict actual decrease of the collective invariant norm itself after a finite mixed sequence, no claim private-link gain alone proves it. The extremely small explicit g_low from the earlier actual open-neighborhood floor is enough; this is not a tractable physical-scale runtime bound. No G value needed to run the schedule other than analytic constants, and h=0 trivial.

## 5. Exact support/error renewal and limitations

Spatial sweep S on links of times a,…,b has true raw conditional interactions only in spatial plaquettes within their own sheet and mixed plaquettes on adjacent time layers, involving time links in [a−1,b] and spatial sheets [a−1,b+1]. Each update index is within original sheets, so taking the union of all updated incident stencils once suffices to bound support throughout sequential sweep: if f depends on current support A, E_ℓ f depends on (A\{ℓ}) union N(ℓ) provided ℓ actually used; inclusion holds regardless. No new index outside [a,b] updated within this S. Thus actual output r^next is supported in slab [a−1,b+1]. All operations preserve centering and gauge invariance (actual raw normalized Gibbs kernels equivariant), remain bounded for bounded initial r, and all one-link correctors are preceding exact local-on-finite-slab residuals; no discarded matrix, conditional mean, covariance, retained transverse noise, or approximated loop relation. Cumulative approximation error **zero**, because proof and schedule use exact true conditional projections; the price is full finite spatial layers and huge sweep counts, not a computationally cheap local approximation.

Therefore repeat on expanding integer time slabs: stage j has M_j=3V(b−a+1+2j), times [a−j,b+j]. Choose n_(M_j) as above (or first enhanced count for r5), actual T on that finite slab then S as stated. This yields exact centered bounded mixed residual family with

    ||r_j||² ≤ ||r_0||² ∏_{k<j}(1−7c_(M_k)/16),
    c_(M_k)=2 exp(−24βM_k)/(M_k(M_k+1)).

All spatial variables of the fixed finite torus can be used at each stage. The method handles actual winding without flattening (no path representation needed); treats genuine retained transverse contributions as part of full r and actual G, including interactions in the pre-sweep residual bound. This is valid also for an arbitrary centered exact finite successor on this same orientation supported in a finite slab, **not** importing any new result serially from the alternate sixth/clean eighth branch. Actual local support spans the full spatial torus; no claim that G or sweep is spatially localized uniformly as V grows. In particular, even in finite spatial geometry, M_j grows linearly with j and the lower fractions are summable. The product bound does not force decay to zero. Number of temporal sweeps is exponential in β V through α and increases with slab depth; constants degenerate with β and V. No quantitative physical spatial radius estimate for a growing torus, no spatial-directed infinite-time transverse-axis generalization, no q>3 cutoff budget, higher CT, hidden recovery, continuum or Yang–Mills mass gap. A stronger localization and true collective mixed-direction contraction beyond these finite comparison constants remain red.

Distinguish prior work: v21 accepted private transverse-link innovation after preparatory y (21177c4) proves one full residual fraction, not G itself; here the entire sheet sweep and explicit pre-relaxation yields both genuine full residual and actual invariant decrease. The actual temporal-only nonzero floor c3afd742 is inherited, not contradicted. v21 signed dipole/presaturation loss is different and stronger in its applicable microscopic window; do not add these routes as serial certified physical gains. No model or learner update.
