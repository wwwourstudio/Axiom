# JEPA v66 — actual degree-three neutral conditional redundancy obstruction

Author: Uncle Ted.

Companion to the [actual v66 selected problem](https://github.com/wwwourstudio/Axiom/commit/fcc2d12567a43895fbf27a493a9415a5e09c2d10). The degree-three relative-coordinate exposure comparison was independently obtained in bf128a64 and logical sibling (count it once). A sharper obstruction to upgrading that comparison to joint neutral variance with an order-one constant under arbitrary actual pins: a realizable finite Wilson corner pin makes three relative descriptions redundantly encode a single neutral direction at weak coupling. A genuine gauge-invariant reduced-exterior loop test has order-one variance but all three exposed conditional relative variances O(1/β). This is explicitly **not the canonical source F_i**, not a counterexample to a polynomial comparison or canonical physical decay. It is an actual Wilson conditional counterexample to an all-neutral, all-pin constant joint-variance criterion—not a synthetic field.

## 1. Realizing the frustrated corner by actual surrounding raw links

Original Wilson SU(2), β≥2 finite even spatial periods with ordinary nonwrapped cube C_R and sufficient outer margin (at least three layers), all original time; use outgoing convention. At a genuine triple-negative-face interior vertex v choose three old incoming links q_j from x_j=v−hat j to v. Actual old shell includes them. All three share pairwise their unique common plaquettes. Their exterior connectors are from the three distinct square corners v−hat i−hat j to x_i,x_j; for each unordered pair these two connector raw links are distinct from the other pairs' connector raw links. Set the normalized common connector coefficient C_ij=−1 (central quaternion −I) for each pair by assigning one of its two exterior raw connector links −I and the other +I. This simultaneously changes no other common connector.

Each q_j's four remaining incident plaquettes are those on the positive side in the other two spatial axes, and both temporal sides. Their opposite parallel raw links have origins v−hat j+hat k for other spatial k, or v−hat j±hat t. These twelve opposite links (four per j) are distinct by directions or origins; no one is q_i, or a common connector. Each can tune exactly the corresponding return sign independently of all other q_i-incident plaquette terms. To check the latter, for i≠j to have a direction-j side connector in an i-j plaquette with q_i, its origin must be v−hat i, v, v−hat i−hat j, or v−hat j. None is v−hat j+hat k for a positive spatial k≠j or ±time. It also cannot be an opposite of q_i since directions differ. For fixed j its four opposites distinct, and periods/no wrapping as assumed prevent identifications. All other local pins set to central unit signs; choosing each unique opposite sign can set its entire transported return ±I. For each j select two plus and two minus, making the exact fixed five/six incidence decomposition here **four-other-return** sum A_j=0 (two common plaquettes removed).

Thus at these pinned data y, full raw complement of q1,q2,q3,

    π_y(dq) ∝ exp[−β(q1·q2+q1·q3+q2·q3)] ∏_j dσ(q_j)
            ∝ exp[−(β/2)|q1+q2+q3|²] ∏_j dσ(q_j).           (1)

No arbitrary coupling signs inserted outside actual Wilson plaquettes. All specified pins are finite in number at the chosen time; remaining outside histories irrelevant to this finite conditional row by DLR. The precise central pin itself has measure zero; below uses actual positive-probability neighborhoods, not an assertion of typicality.

## 2. A genuine neutral reduced-exterior loop test measuring the relative direction

In coordinates z1=q1q3^-1,z2=q2q3^-1, the common right orientation is a gauge coordinate at v. Need an actual neutral function, not its raw imaginary quaternion component with external bases forgotten. Choose a fixed exterior return path U from x3 to x1 using only B links: from x3 go outward in direction −3 through inverse of the raw link based at v−2hat3 (that positive-origin raw link is outside the one-halo enlarged base, so belongs B); connect around the exterior outside the enlarged cube to v−2hat1; then follow positive direction-1 link to x1. The outer margin allows such a finite old B path avoiding source. Thus z1U is an actual closed loop entirely in reduced E=B∨S_R. Choose a second based loop T at x1: outward as above, path to a remote elementary plaquette entirely in B, traverse it and return by inverse path. Choose its far plaquette edge distinct from the first path. None of these B links occurs in the q_j-incident plaquettes (their origins lie within the one-halo enlarged base). Therefore the pins along U,T can be set so U=I and T=−i, where i a chosen unit imaginary quaternion, without changing (1): set path links I and one far plaquette edge to the appropriate unit value. Exact gauge-invariant trace test is

    h(q,y)=Re(z1 U T).

It is genuine reduced E-measurable and invariant under every local gauge action (based product transforms by conjugation at x1). On the specified pins it equals the i-component of Im z1. This is an eligible actual neutral loop observable, not the canonical conditional predictor f=P_Bold F_i. The exterior loop T acts as the physical orientation reference; no fixed gauge-noninvariant axis used in the observable itself.

## 3. Actual weak-coupling concentration and redundant relative predictors

The probability (1) is invariant under simultaneous left/right unit quaternion multiplication of the three variables, so z1,z2 joint conjugation-invariant. Set common q3 orientation to identity by Haar change of coordinates, write E_rel=1+z1+z2. Then conditional density relative product Haar for z1,z2 is exp(−β|E_rel|²/2). Ground configurations E_rel=0 are nonempty; compact concentration forces E_rel→0 in probability as β→∞: for any δ>0 use positive Haar volume of a neighborhood |E_rel|≤δ/2 versus |E_rel|≥δ. On ground,

    z2=−1−z1=conj(z1),   Re z1=−1/2,   |Im z1|²=3/4,
    z12=z1 z2^-1=z1²=z2.

In fact the error second moment has quantitative **O(1/β)** from actual product Haar geometry and density (1). For independent Haar z1,z2, dot product x has density proportional to sqrt(1−x²), and r=|z1+z2|=sqrt(2+2x) has density proportional to r² sqrt(1−r²/4), 0<r<2. The direction of z1+z2 is uniform S³ by simultaneous O(4) invariance. Its Lebesgue density in R⁴ is therefore proportional to sqrt(1−r²/4)/r, bounded above and below by positive constants near r=1. For E_rel near0 (z1+z2 near −1), actual Haar density is bounded above and below uniformly. Thus partition denominator ≥c β^-2 by integrating |E_rel|≤β^-1/2; numerator second moment over a fixed neighborhood ≤C β^-3 (four-dimensional Gaussian moment), complement ≤C exp(−cβ) because |E_rel| bounded and product Haar probability≤1. Dividing gives E_π |E_rel|²≤C/β for β sufficiently large. No asymptotic approximation of original unpinned measure; this is exact conditional pinned-row estimate.

Under (1), conjugation invariance gives E h=0 and E h²=E|Im z1|²/3→1/4 by ground concentration. Now each possible one-relative-coordinate predictor sees h asymptotically:

* given z1, h is itself a known scalar, conditional variance zero;
* given z2, use predictor −(Im z2)_i. Squared error ≤|z1+z2+1|²=|E_rel|²;
* given z12, use predictor −(Im z12)_i. To check: let e=E_rel, z1=−1−z2+e. From |z1|=1 and |z2|=1 obtain |1+2 Re z2|=||1+z2||²−1 absolute ≤C|e| (expand square using e, bounded |e|≤3). Cayley quaternion identity z2²−2 Re(z2)z2+1=0 gives
      z1−z2²=e−(1+2 Re z2)z2,
  hence |z12−z2|≤C|e|. Therefore |(Im z1+Im z12)_i|²≤C|e|².

By conditional squared-error infimum this proves, at these actual pins,

    **Var(h|y)→1/4,**
    **Σ_(z=z1,z2,z12) E[Var(h|y,z)|y] ≤ C/β.**                (2)

This is the full relative variance versus the three direction variances exposed in v66; note z1,z2,z12 all exactly retained relative labels, not independent source test modes. The label test h is fully neutral; its redundant information is real, not gauge-charged common orientation.

## 4. Actual positive-probability pin neighborhoods and exact limitation

For each fixed sufficiently large β, actual row expectations of the bounded continuous h, h² and the two explicit predictor error squares in section 3 depend continuously on the finite surrounding pin variables (continuous positive normalized DLR integrals on compact product Haar). The h and predictors on nearby pins may use the *fixed component* of z2 or z12 in this conditional calculation; these are measurable relative-coordinate functions at fixed y and are valid competitors for conditional variance even if not themselves globally invariant. The actual test h remains globally gauge invariant through U,T. Thus choose a nonempty open neighborhood of the specified finite pins, at each β perhaps shrinking, preserving Var(h|y)≥1/8 and sum of the three direction variances≤C'/β by these continuous bounds. Genuine finite DLR Haar lower (number of pin links finite; all plaquette defects bounded) implies this cylinder event has strictly positive actual stationary probability. No β-uniform probability is claimed, nor source concentration on it. Therefore a pin-uniform **order-one** joint neutral variance comparison by the three relative conditional direction variances is impossible on the actual Wilson measure in this geometry; any universal constant would have to grow at least cβ along these real allowable pins. This does not rule out a polynomial loss comparison, source-weighted typical-pin improvement, or actual canonical source-specific bounds. It rules out using algebraic complete relative coordinate coverage alone to obtain uniform conditional AT from the v66 single-direction exposures.

The canonical old predictor f need not behave like h, and the true source support may give negligible weight to these frustrated pins. The actual v66 source information/V_q/J problem remains red. No arbitrary observable substituted for F_i in a physical estimate, no inference of physical persistence or mass-gap failure, no new training or Lean. Independent audit requested.
