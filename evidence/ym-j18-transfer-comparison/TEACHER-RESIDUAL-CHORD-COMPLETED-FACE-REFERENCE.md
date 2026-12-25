# Teacher v12: actual completed-face chord ordering, conditional vMF comparison and two-sided score decomposition

Author: Uncle Ted.

**Provenance:** actual saved teacher problem-only [v12 decision](https://github.com/wwwourstudio/Axiom/blob/9f30717eefb94418a088ae50ac2fb39757acbdbd/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v12/teacher-residual-chord-problem-decision.json), actual interacting forest-first chord score covariance square with spatial p>3 and cutoff tolerances. Independent method: exact completion of tangential plaquettes in a deterministic axial forest order, conditional vMF reference from fully pinned plaquettes, and full-plane conditional covariance decomposition. No prescribed tactic, model training or native Lean proof.

**Result:** true partially pinned one-link Poincaré cost depends on the number of unresolved incident plaquettes, not always all six. A deterministic forest-first order on each actual 3D tangential torus ensures every non-winding chord completes at least one tangential face, many complete two or more, and the three exceptional base winding chords have exact long series-chain geometry. A second exact identity isolates source-side normal-plaquette scores and boundary-mediated responses after conditioning the full plane histories. This improves the geometric cutoff accounting, not the missing spatial covariance exponent. Also an explicitly structural vMF-mixture example demonstrates why a degree-independent reverse Poincaré estimate cannot follow from conditional positivity alone. No actual Wilson decay failure inferred.

## 1. Actual conditional marginal with a pinned-plaquette reference

Use exactly finite genuine raw periodic SU2 Wilson μ_β on nondegenerate dyadic spatial torus and admitted finite original-time periods (≥4 for this ordinary 3D plane graph), S=βΣ_p(1−χ(U_p)), χ=ReTr/2; normalized Haar. Source M_i(h) is the verified pure exterior neutral source lifted unchanged to raw law, star disjoint from planes, fixed real |h|≤r. Prior actual pin set c includes forest and arbitrary earlier chord values; candidate e with g. Its score J_{e,X}=β^-1 D_X S. All conditionals below are true raw Gibbs normalized integrals, not independently Haar-distributed pin assignments.

Every tangential plane edge lies in six plaquettes, exactly four tangential (two other tangential axes, two orientations each) and two normal, one on each strict half side. Let q_e be the number of its incident plaquettes whose **other three raw links** are already pinned in c. For plane reveals these are at most four tangential faces on that plane; nondegenerate normal period≥4 prevents both other links lying in the two revealed tangential planes. Put k_e=6−q_e.

Each completed face contributes a known unit staple a_p(c), so all its g-dependence in the action is −β a_p·g plus constants. Therefore the true one-link conditional marginal given earlier pins factors exactly as

p_c(g) = [exp(β H_pin(c)·g) Z_free(c,g)]/[∫ exp(β H_pin(c)·g') Z_free(c,g') dH(g')],

H_pin=sum of those q_e known stapled vectors. Here Z_free integrates the remaining raw variables with all prior values fixed, and with the completed-face action factored out. Such factors are constants in the free integration, not a replacement action. Only k_e leftover plaquettes have g-dependent terms; at fixed remaining raw variables action oscillation as g varies is at most 2β k_e. Integrating their positive weights gives

max_g Z_free(c,g)/min_g Z_free(c,g) ≤ exp(2β k_e).

Thus relative to the normalized **vMF reference** ρ_c(g)∝exp(β H_pin·g) dH, exact density ratio p_c/ρ_c has max/min ≤exp(2β k_e), with no second normalization factor in the ratio. We do not claim p_c is itself vMF or that chord links independent.

For completeness unit S³ vMF has Poincaré constant at most one uniformly any field strength κ≥0. Orient field to axis u, x=u·g, angular variable ω∈S²; radial density proportional to exp(κx)√(1−x²). Its potential V(x)=−κx−(1/2)log(1−x²) has V''=(1+x²)/(1−x²)². The one-dimensional weighted Brascamp–Lieb estimate Var_x f≤E f'^2/V'' can be derived on any truncated compact interval by solving w'−V'w=f−E f with w=0 at endpoints, integrating its square to get ∫[(w')²+V''w²]dρ, and integrating f against the equation to obtain −∫f'w dρ; Cauchy then gives the inequality. Limit the truncated intervals to (−1,1) for smooth sphere observables, whose weighted gradient integral is finite. Apply this to angular mean of f and Jensen, since 1/V''≤1−x². Angular S² uniform PI is 1/2 (first eigenvalue2); conditional angular variance ≤(1/2)E||∇_ω f||²≤(1/2)E[(1−x²)^−1||∇_ω f||²]. Sum radial and angular using exact unit S³ energy (1−x²)|∂_x f|²+(1−x²)^−1||∇_ω f||² gives PI≤1. At H_pin=0 normalized reference is ordinary S³ Haar with PI=1/3.

Transfer PI by max/min relative-density comparison: choose the reference mean in minimizing true variance, compare energies using minimum relative density. Hence at every previous pin c, no uniform boundary mixing assumption,

**C_PI(p_c) ≤ exp(2β k_e)** if q_e≥1, and **≤exp(12β)/3** if q_e=0.

For u_c(g)=E[M|c,g], source independent of e so exact derivative ∇u_c components =−β Cov(M,J_{e,X_a}|c,g). Let C_e be actual E_(c,g) sum of these normalized covariances squared, Δ_e the reveal martingale increment variance as in v11. We obtain

**Δ_e ≤ β² exp(2β(6−q_e)) C_e** for q_e≥1,
with ordinary inherited β² exp(12β) C_e/3 for q_e=0.

Completed-face contributions to J are constants given (c,g), and therefore vanish exactly from the requested covariance (no independence of unresolved contributions asserted). This is an actual geometry-sensitive refinement of the averaged criterion cutoff cost. It is not a bound on C_e with distance.

## 2. Deterministic axial tree, three base winding chords and face-propagation order

On each actual tangential plane graph choose cyclic positive-coordinate axes x,y,z (two transverse spatial directions and original Euclidean time), periods n_x,n_y,n_z≥4; root (0,0,0); V=n_x n_y n_z vertices, E=3V edges, 3V elementary tangential squares. Coordinates below wrap periodically; the order is deterministic and independent of realized links.

Spanning tree consists of:

- all x-links with x=0,...,n_x−2 in every row (y,z);
- all y-links with x=0, y=0,...,n_y−2 in every z;
- all z-links with x=y=0, z=0,...,n_z−2.

Count (n_x−1)n_y n_z+(n_y−1)n_z+(n_z−1)=V−1; paths go from the common root along coordinate-ordered tree edges, so connected and acyclic. Reveal both planes' forests first. Their martingale increments zero by the already checked v11 gauge forest argument, not counted as new.

Now reveal the three base seam/winding chords **first among chords on that plane**: z seam at x=y=0, y seam at x=z=0, x seam at y=z=0. (The order among these three fixed.) These are the closures of private winding cycles along the three root axes. Each has post-reveal serial-chain geometry of length n_z,n_y,n_x respectively, with other base cycles meeting only at the root and all other pinned tree branches attaching singly. Thus the checked v11 series-chain result [91bfaea](TEACHER-REVEAL-SCORE-DISTRIBUTED-SERIES-CHAIN.md) applies to each, without reproducing its proof or assuming its length implies spatial distance. No tangential face completes at these three steps: the neighboring parallel seam in each transverse direction is not yet revealed.

Reveal the remaining chords in the following order (within each described sweep use fixed lexicographic ties).

1. Propagate z-links from x=0,y=0 through y=1,...,n_y−1, for every z including its wrap. Each next z-link completes the yz square with the previous y-position z-link and the two nonwrap y-links in tree at z,z+1. All z-links at x=0 now revealed.
2. Propagate y-seam links (y=n_y−1→0) at x=0 from z=0 through z=1,...,n_z−1. Each completes a yz square with previous z-position seam and the two now revealed z-links at y=n_y−1 and y=0. All y-links at x=0 now revealed.
3. Propagate every y-link and z-link from x=0 through x=1,...,n_x−1; the previously revealed parallel link at x−1 plus two tree nonwrap x-links at its endpoints complete the relevant xy/xz face. All y,z links on plane now revealed.
4. Propagate x-seam links (x=n_x−1→0) from y=z=0 through y=1,...,n_y−1 at z=0, using the previous x seam and two now revealed y-links at x=n_x−1 and x=0. Then propagate x seams from z=0 through z=1,...,n_z−1 at every y, using corresponding z-links. All x-links now revealed.

No other chords exist: tree nonwrap x's and specified tree y/z lines were already revealed; the four sweeps fill exactly the remaining y,z links and x seams. Each non-base chord completes at least one true elementary tangential plaquette by the explicit preceding edges. Hence q_e≥1 for all but three base winding chords. Their actual conditional PI cost is at most e^(10β), strictly smaller than e^(12β)/3 for β≥2. Base chords use their series-chain comparison ratio e^(Cβ/n_axis) and exact series-chain score bound; if a period short relative to β the direct universal comparison still valid.

Further counting: every one of the 3V tangential plaquettes is completed exactly once, at its last revealed edge. Forest has no cycles, so none completed in forest. Hence Σ_{chords} q_e=3V. There are E−(V−1)=2V+1 chords; exactly three base chords q_e=0 and all 2V−2 others q_e≥1. The excess count Σ_{nonbase}(q_e−1)=V+2, and each q_e−1≤3. Therefore at least ceil((V+2)/3) of the non-base chords have q_e≥2 and PI cost ≤e^(8β); q_e=3/4 give e^(6β)/e^(4β). Applies separately to both opposite plane components; no assumption of independence between them. This order is **not** the previously developed far-prefix-compatible tree/order [4268ae2b](TEACHER-RESIDUAL-CHORD-FAR-FOREST-INVERSE-HARMONIC.md). Do not silently combine its exact far-prefix projection with this axial order. The v12 pointwise spatial profile is sufficient for any deterministic order; if that profile could be proved for this specific order, generic chord cost improves, but base-winding terms still require distance control or their own genuine bound. In particular winding chain length need not scale as the required power of source distance.

## 3. Full-plane decomposition separates the source-side score from boundary-mediated response

Let B be the entire pair of finite temporal tangential planes. Given B in the actual raw Wilson law, the two strict spatial halves are conditionally independent by site-plane factorization: no elementary plaquette meets both strict halves, all tangential plane variables fixed, raw Haar product splits. At the actual stationary limit, this exact conditional product for complete histories is already checked in [de88929](TEACHER-NEUTRAL-SOURCE-PLAQUETTE-LOOP-BASIS-BOUNDARY.md). For the v12 actual finite-period proof no limit is needed.

For candidate tangential chord e, given the entire B its normalized score in any invariant direction splits exactly as

J_a=J_a^tan(B)+J_a^+(B,half_+)+J_a^−(B,half_−),

with four tangential incident plaquettes and one normal plaquette on each side. Choose + to be the source half (whole star sufficiently far and disjoint from planes). Then

Cov_μ(M,J_a|B)=Cov_μ(M,J_a^+|B).

Tangential term constant, opposite normal term conditionally independent. This is not true for arbitrary partial pins alone because the remaining unknown plane links can mediate interaction.

For p=(c,g) already pinned (subset of B including e), let m(B)=E[M|B], j_a(B)=E[J_a|B], and d_a(B)=Cov(M,J_a^+|B). Exact conditional law of total covariance gives

**Cov(M,J_a|p) = E[d_a(B)|p]+Cov(m(B),j_a(B)|p).**

Therefore with D_e=E_B Σ_a |d_a(B)|², actual Jensen/Cauchy and removal of q_e completed-face score constants under p give

C_e ≤ 2 D_e + 6 k_e² E_p Var(m(B)|p).

Indeed residual score in each of three directions has modulus ≤k_e, so residual conditional j variance sum ≤3 k_e². The final factor equals the remaining martingale variance tail Σ_(later chords) Δ_e' exactly, because E[m(B)|p]=E[M|p], full forest-first increments final at B. When e is literally final reveal of both planes, p=B and only source-side normal face remains, C_e=D_e without factor 2. This provides an exact finite-period separation of actual dense-chord response into full-boundary one-sided conditional score and the remaining mediated loop-uncertainty term. D_e itself equals β^-2 E_B||∇_e m(B)||² by the actual normalized derivative identity for full finite pins and one-sided factorization. No estimate on its distance profile, or on the tail factor in the needed order, is inferred. The tail is known to vanish at the end of any finite sequence, not uniformly small at an arbitrary distant step.

All covariance statements hold without replacing raw gauge quotient by independent chords, including generic centralizers. Any stationary-limsup application uses the previously established finite-reveal/finite-plane predictor variational passage, not pointwise conditioning on infinite raw boundary configurations.

## 4. Separate structural high-harmonic obstruction (explicitly not Wilson)

The inverse harmonic criterion in [4268ae2b](TEACHER-RESIDUAL-CHORD-FAR-FOREST-INVERSE-HARMONIC.md) correctly retained logarithmic losses. Here is a concrete mathematical reason one cannot simply replace a reverse PI by a uniform constant using only positive source weights and the one-link vMF-mixture structure. This is **not** a Wilson model or the actual neutral source.

Take latent y Haar on SU2, g conditional density ∝exp(κ χ(g y^-1)) for fixed κ>0, actual marginal g Haar by convolution. Let H_n(y) be the normalized SU2 character of irreducible dimension n+1, highest weight n≥1, real |H_n|≤1 and Haar mean zero. Choose bounded positive latent weight F_n(y)=1+a H_n(y), fixed 0<a<1. The density is a positive one-link vMF kernel and F_n independent of g. By central character convolution, E[F_n|g]=1+a c_n(κ) H_n(g) with c_n(κ)>0 (each irrep occurs with positive coefficient in the fundamental-character power exponential as in the actual transfer argument). H_n is radius-one S³ harmonic with eigenvalue n(n+2), nonzero Haar variance. Hence exactly

∫||∇_g E[F_n|g]||² dH / Var_H(E[F_n|g]) = n(n+2) →∞,

despite positivity, fixed κ, bounded F_n, exact Haar marginal and its excellent forward PI. Harmonic amplitudes c_n may be very tiny, but ratio arbitrary. This rigorous structural diagnostic does not contradict the verified reverse estimate with smoothing/error terms, and does not show such arbitrarily chosen latent F_n are Wilson-local neutral sources. It only refutes a generic argument based solely on vMF mixtures, bounded positive independent source, and local link density comparison.

## Remaining actual red

No spatial distance appears in the completed-face cost or the exact mediated/direct decomposition. Even optimized axial order requires actual far residual chord covariance, including dense cores and winding cycles. The three winding chords' series-chain length bound cannot generally be converted to the fixed p>3 distance profile. A priori q-completion count improves the eventual coefficient if a distance profile is proved; it is not fulfillment of that profile. A full-boundary derivative profile plus actual control of mediated tail in a compatible order would be another sufficient predecessor, not established here. The all-order CT, physical Euclidean-time decay, hidden sectors and continuum mass gap remain open. No model training, native Lean or other task initiated.
