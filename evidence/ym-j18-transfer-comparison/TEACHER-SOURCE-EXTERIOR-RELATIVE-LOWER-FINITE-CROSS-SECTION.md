# Genuine relative exterior shell-loss lower at fixed finite spatial cross-section (v31)

Author: Uncle Ted.

Exact machine-only v31 directive d1d062f7bf0b93afd10da01b830277c972a87c3f, independent frozen replay fef2381812d27a7f950f7ee812356bb3776f08f0. Independent worker method: convert the previously proved actual finite-cross-section auxiliary raw gap into a bounded-degree color projection contraction, then compare two *disjoint raw spatial histories* without an inverse or unknown test field. This gives a genuinely positive explicit relative shell decrement against the surviving actual source, uniformly in original Euclidean-time length and for all eligible spatial radii on each fixed finite spatial torus. The resulting coefficient depends catastrophically on total spatial volume and β; it does not prove the required growing physical-radius result. The finite-cross-section gap from v25 and bounded-conflict detectability mechanism from earlier v24 are reused, credited once; the application to disjoint all-time exterior predictor supports and finite relative loss is the current result. Analytic argument, no native Lean/training.

## 1. Actual finite-period raw Gibbs law and proven input (not an assumed uniform gap)

Let V be total spatial sites of true even dyadic periodic SU(2) Wilson torus, β≥2, initially periodic original-time length T sufficiently large. All raw link variables with actual Haar and Wilson plaquette action, no independent-line approximation. For each raw e let E_e conditional heatbath projection onto all other raw links and Q_e=I−E_e. Actual finite-cross-section proof a8af46bee7a02a596de1fb4533f0bdc3fee78146, TEACHER-NEUTRAL-OUTSIDE-CUBE-FINITE-CROSS-SECTION-AUXILIARY-GAP.md, supplies explicit

    Σ_e ||Q_e v||₂² ≥ γ ||v||₂²     for every centered v,
    γ= c₀ exp(−C₀ β²V²) ∈ (0,1],

uniform all sufficiently large T (depending on fixed β,V). This was derived there using genuine time-slab conditional block coupling and crossing-surface variance comparison to the raw single-link generator, not assumed as an external input about physical dynamics. Only original-time length is uniform. Constants can instead retain γ=1/[4 exp(C βV(1+log(ell+1)))] with ell=ceil[4(3 exp(12βV)+1)] from that proof. No physical transfer gap.

The raw dependency graph joins distinct raw links sharing any plaquette. Each belongs to at most six plaquettes, each of which contributes at most three other links. Thus maximum degree d≤18, and a finite greedy coloring needs K≤19 colors. DLR conditional independence of two links not sharing a plaquette means their E projections commute. More generally, within any color C the entire set has conditional product law given its raw complement; all plaquette factors involve at most one unknown link of that color. Hence product of its individual commuting E_e equals actual block conditional projection P_C.

## 2. Bounded-conflict projection proof, explicit contraction

Order all raw single-link projections color by color, arbitrary deterministic order within each color. Start centered v_0=v; v_i=E_{e_i} v_{i−1}. Let w be final vector. Every step preserves mean; orthogonality gives total loss

    L=||v||²−||w||² = Σ_i ||Q_{e_i}v_{i−1}||².

At its own projection Q_{e_i}v_i=0. For subsequent steps e_j not sharing a plaquette, Q_{e_i} E_{e_j}=E_{e_j} Q_{e_i}, so this residual norm cannot increase. At a subsequent adjacent step,

    ||Q_{e_i} v_j|| ≤ ||Q_{e_i}v_{j−1}||+||Q_{e_j}v_{j−1}||

by v_j=v_{j−1}−Q_{e_j}v_{j−1}. There are at most d such later neighbors, hence Cauchy and summing over i give

    Σ_i ||Q_{e_i}w||² ≤ d² L.

Indeed every individual later innovation squared can enter at most d earlier neighbor sums. The genuine actual raw gap now gives γ||w||²≤d²L, so the complete K-color sweep S=P_{C_K}⋯P_{C_1} satisfies

    ||S v||² ≤ [d²/(d²+γ)] ||v||²,
    ||v||²−||Sv||² ≥ θ ||v||²,   θ=γ/(d²+γ).

Use d=18 even if actual maximum smaller. This elementary detectability estimate is independent of number of raw sites or time slices except through the already explicit γ; it does not assume site form comparable to color form by an erroneous extensive number-of-sites factor, nor does it independently establish a new auxiliary gap.

## 3. Actual disjoint raw histories yield lower relative overlap

Let sets A,B of raw coordinates be disjoint; no assumption of their stochastic independence. Let f be measurable with respect to raw A, g centered and measurable with respect to raw B. At finite T all functions can initially be bounded. Within a genuine no-common-plaquette color C, conditional product given C-complement ensures

    P_C g = P_{C∩B} g.

Proof: g is independent as a function of the C\B coordinate values (not independent random variable); the conditional marginal law of C∩B when also fixing C\B is the same product law as when integrating whole C. Thus the conditional integral gives exactly the same function. Since coordinates C∩B are disjoint from A, P_{C∩B}f=f. Therefore

    ||(I−P_C)g|| ≤ ||g−f||.

Let g_j=P_{C_j}⋯P_{C_1}g. Telescoping the operator product against identity with contractive factors after each term gives ||g_{j−1}−g||≤(j−1)||g−f||. Consequently

    ||(I−P_{C_j})g_{j−1}|| ≤ j ||g−f||.

The actual total squared loss of this sweep, by orthogonality, is at most [Σ_{j=1}^K j²]||g−f||². Section 2 lower bounds it by θ||g||². Inserting K≤19 (sum squares 2470) proves the explicit relative inequality

    ||g−f||² ≥ κ ||g||²,
    κ=γ/[2470(324+γ)]>0.                         (★)

No unknown functional inverse/derivative-energy assumption, no all-function gap assumed uniform in growing V. This is an actual fixed-cross-section two-history estimate, stronger than a bare positivity consequence, with an explicit extremely weak coefficient. It remains valid even when A,B are infinite histories in the stationary law, as follows.

## 4. Pass to stationary law and the exact old crossing strip

For each fixed β and finite spatial torus, the true raw spatial-slice transfer K(x,y)=∫W(x,G,y)dHaar(G) is continuous bounded strictly positive with primitive largest eigenvalue, and raw temporal emissions have the genuine normalized W/K conditional laws. Finite-period raw cylinder marginals converge to the actual stationary state; use positive-kernel spectral projection or stationary raw bridge construction, including temporal emissions. For continuous finite-cylinder f,g supported in given disjoint A,B histories, regard their finite supports as raw coordinates on a sufficiently long periodic time circle and center g by its finite-period mean. Their L² norms and products converge by the actual finite-cylinder marginal convergence. The coefficient κ is independent of T, so (★) passes. Cylinder functions are dense in L² of each countable raw coordinate history (compact raw group, standard probability, increasing finite sigma fields), and continuous functions in finite-dimensional L² are dense. Apply (★) by approximation to any stationary centered g measurable B and f measurable A. This avoids assuming finite-period full-history conditional expectations converge as full-history projections.

For actual old free base C_R with full source stencil, denote A_R the exterior raw coordinates that occur in a plaquette touching an interior raw coordinate, all original times (include all actual crossing-strip origins). The full-history source m_R depends only on A_R in this stationary setting. Here is the needed exact measurability argument, beyond merely appealing to a formal infinite-volume Markov property. Fix near-time A_R window spanning [-n,n], including exterior emission links in slabs t→t+1 for −n≤t<n. Condition on the full lateral complement 𝓛_R and hidden spatial endpoint slices at −n,n. Actual DLR inside finite cylinder depends on that exterior only through A_R in the window and hidden caps, since solely crossing plaquettes involve exterior coordinates. As proved in independent v29 5e25fad8cd570c3eafecd964545f789f5a58e46c, TEACHER-LATERAL-SPATIAL-TRUE-HISTORY-TRUNCATION.md, the central conditional law as cap values vary has TV diameter ≤2(1−exp(−6β|C_R|))^(n−d₀), d₀ fixed source time support. This comparison remains valid conditioning only actual crossing links, because all other exterior-only factors are constants; hidden forward/reverse row inequalities did not depend on absent exterior values. Select fixed identity-quaternion hidden endpoint caps in the finite exact positive conditional expression to define a bounded function of those A_R window coordinates. Uniform TV comparison of this expression with every actual hidden cap expression bounds the difference from m_R (tower over actual caps given 𝓛_R) by twice the bounded mark norm times that TV diameter. At fixed C_R,β this tends to zero as n→∞, so m_R has an A_R-measurable representative. No rate in R is inferred from this limiting measurability; no finite-window replacement of the target or exterior-independent assumption.

Take R<R' satisfying the directive's actual geometric separation, every old A_R origin inside C_R' (allow short spatial axes saturated only as actual coordinate sets). Then A_R is disjoint from B=all raw coordinates of 𝓛_R'. Let f=m_R and g=m_R'. These are centered in actual stationary μ and have the required supports by above proof and definition. Nested projection exactness gives ||m_R−m_R'||²=J_R−J_R'. Applying (★) produces the desired form of *nontrivial lower relative to surviving predictor*, but only at finite cross-section:

    **J_R−J_R' ≥ κ J_R'**,  J_R'≤J_R/(1+κ).

Thus loss strictly positive whenever J_R'>0; it also remains true when survivor zero. Positive relative coefficient κ is explicit, no unknown inverse and no mere score upper. Using the given density bounds a=e^(−2r), b=e^(2r), c=E_μ M_i, actual H inequalities give

    H_R−H_R' ≥ (J_R−J_R')/(2bc²)
                 ≥ [a κ/(b(1+κ))] H_R.

This proves an actual relative entropy decrement with correct source (F_i original, no alternate residual projection) and full lateral time history. Source marked amplitude h⁴β^-4 may be used at the contact anchor, not to infer the matching amplitude.

## 5. Why still not the required growing physical-radius lower

Iterating disjoint-shell steps on the same finite torus yields J_{R_n}≤J_anchor(1+κ)^(-n). Exact periods and saturation are respected; at full saturation the exterior sigma field can be trivial independently. But the proved κ is of order the extremely small fixed-V bound exp(−Cβ²V²), with a constants-factor denominator; the proof supplies no positive coefficient uniform in larger V or weak cutoff. On admissible growing nonwrapping spatial volumes this cannot ensure ∑ log(1+κ_j)≥q log[(1+R_n/L)/(1+R_anchor/L)] with q>3. The proof uses the actual finite-V auxiliary bound, not an assumed generic uniform Poincaré/spectral gap; no stronger unknown all-function assertion is made. Improvement requires genuinely source-specific localized direction rather than the full-volume gap. The matching K_L/trajectory budget and growing-radius two-cap Q_{R,T} remain red. No mass-gap theorem, no spatial continuum decay, no physical transfer-time assertion.

Independent review requested.
