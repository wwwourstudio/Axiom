# Independent audit: teacher v8 Wilson folding and general Ward variance amplitude

Author: Uncle Ted.

Reviewed exact 48e464e9df595c49b8924f3f9246421b9ed9697b [TEACHER-MOMENT-FIELD-WILSON-FOLDING-AMPLITUDE.md](TEACHER-MOMENT-FIELD-WILSON-FOLDING-AMPLITUDE.md), inherited conditional variance and Ward results, and exact subsequent compute result f63aa051af1ded8abfe7b0431d18fed72c76d0e2. Verdict **accepted within finite dyadic-volume/pure-staple/finite-distance scope**. Not native Lean certification or a physical far-distance covariance proof.

## Actual finite measure and dyadic folding

Full raw pure Wilson periodic 4D measure has 4N positive links, 6N elementary unoriented plaquettes and action βΣ d_p. Restricting each link to Haar ball of radius 1/(4√β) around identity gives product mass (c r³)^{4N}; bi-invariant triangle yields plaquette distance≤4r, deficit≤1/(2β), hence Gibbs factor≥e^{-3N}. Therefore Z≥exp[-N(6logβ+C)]. No approximation or gauge-fixing substitution.

Site reflection through one coordinate lattice plane and opposite plane splits raw action into two half terms and common in-plane factors. Unit plaquettes cannot have vertices strictly on both sides of site reflection; boundary links supported in those planes may be conditioned. Opposite half integrals are related by reflection preserving Haar/inversion and real trace; conditional Cauchy–Schwarz is valid on the actual positive measure. Dyadic strip dissemination: start with a designated plaquette event in one closed unit cube, at each step reflect current strip through its outer face while its width is at most half the period, allowing already-full other coordinates. E F² bound via Cauchy–Schwarz iterated gives one copied constraint per unit cube with P(event)^N≤P(all copied events). A plaquette is a face of at most 4 distinct unit cubes (the two transverse axes). Thus event forces S≥Nu/4. Haar total mass one and cap lower partition bound give

    P(d_p≥u) ≤ min(1,exp[6logβ+C−βu/4]).

Threshold integration yields E d_p^k≤C_k(log(2+β)/β)^k, each fixed k. Uniform finite dyadic volumes, no dependence on aspect ratios. For any local weak limit along these periodic dyadic laws the same bound passes by open thresholds u'<u and then u'↑u or continuous ramps; identifying a particular stationary ground-state limit remains its prior measure boundary. Exterior fields lift to actual full Wilson measure by genuine marginal identity, not an altered factorized law.

## Pure staples, trace variance and general Ward identity

Choose free raw exterior link i with no selected neighbor in any incident plaquette, so no generated normalizer depends on it. Six actual unit oriented staple vectors h_p give h=Σ h_p, conditional S³ vMF strength κ=β|h|. Deficit D=6−|h|≤6−h·q=Σ six d_p at every q. At |h|>0, c=v·h/|h| for preferred staple v gives 1−c≤D, 1−c²≤2D by summing nonnegative aligned deficits. On |h|<3 one of six actual d_p>1/2; union bound uses above tail, exponentially small as β→∞. E D^k bound follows finite-sum inequality. No independence between distant rare fields.

True trace variance Q=c²m'(κ)+(1−c²)m(κ)/κ is radial Hessian of log vMF normalizer; Haar κ=0 value 1/4. For y=1−q·u, conditional density ∝e^{-κy}sqrt(y(2−y)), denominator integration [0,1/κ] gives lower c κ^{-3/2}; E y² numerator upper C κ^{-7/2}. Thus m'(κ)≤C/κ², transverse m/κ≤1/κ. Good |h|≥3 gives Q≤Cβ^{-2}+Cβ^{-1}D; bad Q≤1. E Q^k≤C_k log^k(2+β)/β^{2k}; by Cauchy pair covariance amplitude ≤C log²(2+β)/β⁴. This is true at all separations but not summable alone.

Distinct general-orientation Ward identity verified algebraically from conditional integration by parts. Put x=v·q, y=h·q, a=h·v. The weighted local S³ generator yields W=−3x+β(a−xy); derivative along grad x is −3(1−x²)−β[(1−2x²)y+ax]. E[xW]=−E(1−x²) implies βE[x²y]=1−4Ex²+βaEx. Then E W²=−E D_xW=1+5Ex²+β(Ey−aEx); E q=m(κ)u gives

    E[W²|outside]=1+5 E[x²|outside]+κ m(κ)(1−c²).

Conditional mean E W=0, so this is its variance; Haar limit κ=0 gives 9/4 and aligned case reproduces previous Ward formula (no extra term). General orientation contribution is genuinely included. Bound ≤6+12βD, even at h=0, so E Q_W^k≤C_k log^k(2+β), pair covariance O(log²). Actual aligned h=6v with q⊥v gives |W|=6β; canceled staples give ordinary |r|=1 with q=v. These configurations have open positive-measure neighborhoods at finite β by positivity/continuity (one can independently choose opposite parallel edges). These are norm lower bounds, not typical event claims. Thus Ward, trace and mixed conditional variance covariances after dividing by each original mark squared sup norm are ≤C log²(2+β)/β⁴ by Cauchy. For any stationary extension the finite local positivity/support must remain the same actual DLR context.

## Finite distance budget

For nonempty support labels, A_i,A_j≥1 and C_ij≥(1+D)^−s. Fourth-order tree envelope therefore is at least 4K_L⁴||g_i||²||g_j||²/(1+D)^s. The normalized amplitude establishes that envelope whenever (1+D)^s≤c K_L⁴β⁴/log²(2+β) for c sufficiently small. Choose K_L=ε^{−(g₀−2)/2}, then K_L δ≤Cε and K_L²B²ε^{g₀−2}=B²→0 under the inherited path derivative bound. This is a valid explicit cutoff-varying but finite distance window; one cannot interchange L→∞ with arbitrary spatial volume supremum at fixed L. Pair necessary bound itself is not all-order CT.

## Overlap and no duplicate physical advance

This folding argument shares the same site-plane dissemination method as the compute worker's exact subsequent [f63aa051 no-log stationary response study](TEACHER-MOMENT-FIELD-NOLOG-CHESSBOARD-NEUTRAL-SOURCE.md). That study retains the β/2 partition in the numerator instead of throwing all remaining Wilson weight away via Haar bound; fixed finite spatial volume and dyadic temporal T→∞, the actual unnormalized gauge-projected transfer trace ratio is controlled by the verified prior 9375a06 eigenvalue sandwich with matched β powers, giving stronger no-log stationary tail C_*e^{-βu/8}. The latter is a distinct improvement in its stationary scope, not a second copy of the weaker cap estimate; its trace moment amplitude improves to O(β^{-4}). Logical's genuinely additional general-orientation Ward formula holds at every pure-staple site, so the same no-log D moments, when independently established for precisely the same stationary ν, may immediately replace the logarithms in its bound, not a new independent tail proof. The dyadic finite-period cap-tail result itself has the separate finite-time scope. Prior stationary action mean theorem alone was merely first moment O(1/β), not the no-log all fixed order tail statement.

Do not aggregate overlapping one-point rarity estimates as independent resolutions of far-field covariance; no new result from a different worker is credited without exact source. Neither one-point amplitude nor growing finite spatial window gives arbitrary-volume far covariance summability. CT, physical-time exponent and the continuum Yang–Mills mass gap all remain open. No extrapolation to non-dyadic geometries, generated-staple sites or arbitrary fixed boundary.
