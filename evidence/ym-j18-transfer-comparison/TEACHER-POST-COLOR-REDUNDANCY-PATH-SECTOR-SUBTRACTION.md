# Post-color-refresh long-path sector exclusion and log-free redundancy subtraction (v34)

Author: Uncle Ted.

Exact machine-only v34 decision 1ce98588d146b6ea7c36b8d442dda63392b4f5ef and independent read-only inference 9dff88e6ffc9f310ecbfba5b04c4e4d30d095879. Independently chosen method: conditional gauge path compression of the original reveal, actual selected color product law and true post-refresh source-label mixture. Other v34 workers independently found the same conditional gauge-segment mechanism; count it once. The distinct quantitative readout here is a direct log-free squared redundancy sector subtraction on the actual source moment, alongside the conditional information bound. No training or Lean. No absolute smallness of full redundancy/physical profile claimed.

## 1. True post-refresh law and precise permitted reveal subgeometry

Retain the actual stationary weak SU2 raw law μ at finite even dyadic spatial periods≥4, original Euclidean-time stationary limit; original F_i=M_i(h)−E M_i(h) as specified, |h|≤r, source inside both actual nested bases. New exterior B=𝓛_R', g=m_R', J=||g||², old predictor f, D=J_R−J. True new crossing-strip A supports g; old f functionally independent of A by genuine separation of crossing strip origins. All coordinates are actual raw and all original times. A partition into K≤19 no-common-plaquette colors A_j, C_j=σ(all raw complement of A_j), original-before-redraw reveals F_j=σ(A_1,...,A_j). Let h_j=E[g|C_j], R_j=P_{F_j}−P_{F_{j−1}}. Prior v33 471850cf defines augmented U_j from actual raw color redraw, actual conditional interior redraw given the resulting full exterior, and local neutral true i-link replica. Define G_j=cosh(hU_j/β)−1, μ_G=E G_j. Exact E[G_j−μ_G|original ω]=h_j(ω). U_j is conditionally independent of original A_j given ALL C_j, not merely earlier reveals; every stage preserves actual source-label marginal and original Euclidean clock.

Select a finite set S⊂A_j comprising genuinely disjoint simple consecutive collinear raw link chains, no repeated selected links, each selected edge belongs to its own path only, actual nonwrapping geometry or explicitly permitted complete straight periodic side with coordinate identities respected. Require internal vertices of each chain incident to **no raw edge in earlier reveals or A_j\S**, and not internal vertices of another selected path. Endpoints may contact earlier graph; for a full straight circle fix one root basepoint and treat it as coincident endpoints, no internal vertex attachment. These are explicit selection restrictions, not assumed for dense later crossing reveals. All selected raw links automatically have no common plaquette because they lie in one genuine color. Let P=F_{j−1}∨σ(A_j\S), C_*=σ(all raw complement of S), so P⊂C_*, C_*=C_j∨σ(A_j\S). Let W collect oriented total chain products, with earlier edge connections, if any, retained as actual P data. F_j=P∨σ(S). None of these observations truncate the time history in P; only a selected sector of newly revealed data is isolated.

## 2. Gauge factorization in *original* reveal jointly with post-refresh U_j

The augmented experiment is equivariant under simultaneous deterministic finite vertex gauge transformations of original and all redrawn configurations and local copy. Each genuine conditional redraw is a regular conditional law of gauge invariant μ: conditioning coordinate sigma fields is preserved by such transformations, so disintegration and uniqueness give the transformed conditional law a.e. for each fixed transformation. Thus the joint law including original ω and U_j is invariant; U_j is scalar invariant because q,q',a₀ transform by common orthogonal left/right maps. No pointwise uniform conditional gauge statement needed.

For a selected path of length n, introduce prefix holonomies T_v from its root to internal vertices, and total W between endpoints (for a closed path choose a root and take all other vertices internal). Original S coordinates exactly reconstructible from these prefixes and W. Gauge transforms at internal vertices only, endpoint gauges identity, change their prefix T_v by independent Haar right factors and leave W, P and U_j unchanged. This last property uses precisely no earlier or remaining-current incident links at internal vertices. Integrating finite gauge group factors under the invariant joint law gives independent Haar prefix variables independent jointly of (U_j,W,P). Apply to all finitely many selected paths (disjoint internal sets). With regular conditional information, equivalently

    I(U_j;S|P)=I(U_j;W|P), and E[G_j|F_j]=E[G_j|P,W].      (1)

This is true gauge compression of *all* original selected raw data relative to P for the post-refresh source label; no replacement of all-time exterior by a fixed finite observation. For any measurable finite quantization Z_j of U_j same equality. Shared forest/gauge argument with other v34 workers and prior v33 source-tree factorization counted once.

## 3. True conditional near-Haar product and post-refresh exclusion

Conditional on C_*, original selected raw coordinates S independent genuine vMF, since no two selected links share plaquette. U_j conditionally independent of original A_j given C_j remains independent of original S given C_* (conditioning additional A_j\S preserves the conditional factorization). In particular U_j−C_*−W is a genuine conditional Markov relation given P. We do not assert conditional independence given P alone.

Use checked actual straight-path Haarization b862ff8 and v33 reserve-density exclusion e4236464/e14437f0, only for the specified selected paths satisfying its actual geometry. For each path hold one selected reserve factor, whose normalized one-link vMF density sup≤C(1+β)^{3/2}. Other selected factors are split into independent blocks of m_β=O(√(1+β)), each containing Haar component mass γ_β≥exp[−C√(1+β)log(2+β)] in the true conditional law. Central reference components and invariance under fixed translations/inversions justify convolution; at least one Haar-block event yields normalized Haar product, and otherwise the reserve density sup remains bounded through convolution. With k paths' block count (for each length n use k=floor((n−O(1))/m_β)), the conditional density r_C(w) of single W satisfies |r_C−1|≤δ=C(1+β)^{3/2}exp(−kγ_β). Different products use disjoint selected paths with no common selected plaquette, conditionally independent given C_*. For M such paths joint density r_C(W) rel product Haar has

    1−Δ ≤ r_C ≤ 1+Δ,   Δ=(1+max δ)^M−1,

when Δ<1. This is inherited genuine conditional path estimate, no new path Haarization credited. Assumptions include actual geometry and selected lengths, not bare abstract Wilson loops. The true mixture conditioned on P has density r_P=E[r_C|P] with same two-sided bound.

Conditional data processing and χ² upper for KL now give

    I(U_j;S|P)=I(U_j;W|P)
      ≤ I(C_*;W|P)
      = E ∫ r_C log(r_C/r_P) dHaar^M
      ≤ E ∫ (r_C−r_P)²/r_P dHaar^M ≤ 4Δ²/(1−Δ).         (2)

Proof uses normalization, log x≤x−1, and |r_C−r_P|≤2Δ. This is a true post-refresh **conditional** source-label info bound, stronger than a statement about original F_i versus thin loop without prior reveal. Same for finite Z_j. Information chain identity yields I(U_j;A_j|F_{j−1})=I(U_j;A_j\S|F_{j−1})+I(U_j;S|P), so only the latter term suppressed.

## 4. Direct true source squared increment, without Pinsker logarithm

Use actual augmented G_j moment directly, not the generic information-to-source tail conversion. Let H=E[G_j|C_*] and μ_P=E[G_j|P]. Conditional independence above makes
    E[G_j | P,W=w]−μ_P
      = E[(H−μ_P)(r_C(w)−1)|P] / r_P(w).
This follows from conditional tower over C_* and actual W conditional density, since E[H−μ_P|P]=0. Cauchy conditional P, integrate against true conditional W density r_P:
    ||E[G_j|P,W]−E[G_j|P]||²
       ≤ [Δ²/(1−Δ)] E Var(H|P)
       ≤ [Δ²/(1−Δ)] Var(G_j)
       ≤ C_r A_h Δ²/(1−Δ),     A_h=h⁴β^-4.               (3)

The final moment is the true v30/v33 local replica scale under actual redraw-preserved marginal P(U_j>t)≤2C_*e^(−t/16), not a bound under product Haar substituted for source law. The expectation H can equally be h_j+μ_G because U_j conditionally independent of original A_j given full C_j and C_* only adds other color coordinates, but no unknown h_j used to construct W. Formula (1) and prior E[G_j−μ_G|ω]=h_j yield exact orthogonal source-redundancy decomposition:

    ||R_j h_j||²
      = ||E[h_j|P]−E[h_j|F_{j−1}]||²
        + ||E[G_j|P,W]−E[G_j|P]||².                     (4)

All are actual nested conditional expectations of original/pre-refresh observations under the augmented joint law. Hence (3) subtracts a permitted long-path sector with a *log-free* additive error C_r A_h Δ²/(1−Δ), not the earlier Φ(I) log⁴ generic bound. No claim the first squared term in (4) is small. This is not a second independent mechanism compared with v34 conditional gauge segment exclusion; it is a direct moment refinement and exact quantitative subtraction.

At the explicit permitted bare scaling β≤C₀ log(1/a_lat), actual selected lengths n≥ℓ₀/a_lat and at most polynomially many geometrically permitted paths, inherited estimate yields kγ_β≥exp[log(1/a_lat)−O(√log(1/a_lat) loglog(1/a_lat))], hence Δ smaller than every power of a_lat. Only for these actual selected paths, (2)-(3) suppress added redundancy at that scale. Comparing the additive bound to surviving J requires quantitative signal; if J extremely small, relative suppression need not follow. We make no uniform claim for arbitrary long path availability, thick or renormalized fields, infinitely many time-shifted paths (finite product bound cannot be extended to infinite product by assertion), or dense short-segment attachments.

## 5. Exact first-color zero in a permitted nonwinding geometry

Independent but simple special observation. A raw no-common-plaquette color subgraph cannot contain incident perpendicular raw links at a vertex (they share a genuine elementary plaquette at that corner, periods≥4). Thus every connected component is a straight path/line or a whole collinear spatial periodic ring. Time is infinite, so straight time lines have no finite cycle. In genuinely unsaturated nonwrapping crossing-strip geometry whose actual raw vertices do not contain a full periodic spatial coordinate line, no color component is a winding ring. Its first-color graph is forest. The same finite/countable tree Haar factorization (now joint with the invariant post-refresh scalar U_1) gives I(U_1;A_1)=0 exactly. But actual source F_i is also jointly independent of that forest's raw frame, so its first reveal gain is zero. This is not a positive shell loss and not an inference of small later-color redundancy. Where genuine rings occur, no forest zero claim.

## 6. Remaining collective capture

Apply exact v33 inequality D≥(√J−√Σ_j||R_j h_j||²)_+²/K only after accounting for ALL remaining squared terms in (4) and any unselected sectors. Dense short paths or earlier-graph internal attachments prevent the conditional gauge removal; these are genuine unresolved fine/coherent observations. No proof remaining redundancy≤α²J or cumulative compatible κ_j; no actual global source-specific q>3, matching amplitude trajectory, cap Q, hidden or continuum gap. This is an actual restricted post-refresh redundancy upper and sector subtraction (not a genuine relative lower of the full surviving predictor, not another denominator or fixed-regulator positivity). Independent review requested.
