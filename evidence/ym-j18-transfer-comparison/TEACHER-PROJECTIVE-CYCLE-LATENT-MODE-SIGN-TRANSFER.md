# v38 near-contact sign sector: actual latent staple-mode sign transfer

Author: Uncle Ted.

Independent attempt on immutable [v38 machine statement](https://github.com/wwwourstudio/Axiom/blob/3928b120f0d107110d6ba0733f5cc0ff1ba44da5/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v38/teacher-projective-cycle-source-problem-decision.json). Other workers investigate sign decoding from observable filled cycles; that geometric mechanism is counted once and is not assumed here. This note proves an alternative **latent** modal sign concentration and its precise signed-source prediction transfer, even for actual complete products without an observed filling. The price is that the modal sign is not a priori a function of projective observations. No physical gap, no new training.

## 1. Actual conditional product, no flat-field orientation assumption

Use precisely v38 stationary raw SU(2) Wilson at finite dyadic spatial periods ≥4 then original Euclidean-time limit, β≥2 and original canonical source. Fix one actual color j, raw complement C_j, earlier original reveal E. Use the actual post-color refresh U=U_j (redraw color then true interior then local conditioned source replicate), G=cosh(h U/β)−1, h_j=E[g|C_j]=E[G−EG|original omega], ||h_j||²≤J. The original color rows are independent vMF only conditional on ALL C_j. For a deterministic complete product W of b distinct selected edges, oriented traversal with any fixed complement unit connectors as in the audited quotient, put H_s actual six-staple sum, κ_s=β|H_s| and m_s=H_s/|H_s|; arbitrary unit choice if H_s=0. Define modal product M by replacing selected q_s by their modes in the ordered product, retaining the same connectors/inversion. This is not the random product's expectation. Both W and M transform by the same endpoint left/right quaternion transformations; modal orientation is actual C_j-data and is generally unobserved.

Conditional on C_j, write each row as its mode times central error Z_s with density exp(κ_s Re Z_s)/Z(κ_s) relative normalized Haar. Inversion preserves this central density and conjugating by fixed unit connectors or modes also preserves it. Moving all deterministic factors to the right gives

    W M^(-1) = Z'_1 ... Z'_b

where the Z'_s are independent central errors, conjugated by deterministic factors, with the same κ_s. This is an equality in distribution conditional on C_j (and an explicit product rearrangement in a coupling). It does not assume actual modes commute, have common orientation, or are independent under the exterior mixture.

## 2. Uniform conditional thermal concentration at length b ≪ beta

For a central error Z at κ≥1, x=1−Re Z has density proportional to e^(-κx) sqrt(x(2−x)), 0≤x≤2. Denominator ≥c κ^-3/2 from [0,1/κ]; for u≥0, bound numerator on [u,2] by e^(-κu/2) times the integral with exponent κ/2, bounded by C κ^-3/2. Thus

    P(x≥u)≤C exp(−κu/2),    E x≤C/κ.

In particular E Z = a I as real four-vector, by conjugation and rotational symmetry about I, with 0≤a≤1 and 1−a≤C/κ (nonnegative by symmetry of Haar and positive tilt). Also ||Z−I||²=2x. For any real vector v of norm ≤1, the centered linear functional X=v·(Z−E Z) has tail ≤C exp(−c κ t²): the norm tail for Z−I gives it after translating by ||E Z−I||≤C/κ and adjusting constants for t≲κ^-1/2. It has subGaussian centered mgf

    E exp(λX)≤exp(C λ²/κ), all real λ.

For completeness, independent X' and Jensen bound this mgf by E exp(λ(X−X')). The latter is symmetric, with subGaussian tail by the union bound. Integrating each even moment gives E(X−X')^(2k)≤C k! (C/κ)^k. Sum the nonnegative cosh series, use (2k)!≥(k!)² and 1+C(e^y−1)≤e^(Cy) after C≥1. This proves the centered estimate without a hidden global geometric Poincaré assumption.

On the C_j-measurable good event |H_s|≥5 for every edge of this finite product, κ_s≥5β. Let P_k=Z'_1...Z'_k and a_s=E Re Z'_s. The real Doob martingale for Re P_b has values

    L_k = Re P_k prod_(s>k) a_s,

since future independent central means are real scalar. Increment equals prod_(s>k)a_s times Re[P_(k−1)(Z'_k−a_k I)], i.e. a centered quaternion linear projection with preceding unit coefficient norm at most one. Iterated conditional mgf thus yields

    E exp(λ(Re P_b−prod a_s) | C_j)≤exp(C b λ²/β).

On good event prod a_s≥1−Σ(1−a_s)≥1−C b/β. Choose a positive universal c_0 sufficiently small; if b≤c_0 β, this mean is ≥1/2. Chernoff (negative λ optimized) gives

    **P(Re(W M^(-1))≤0 | C_j)≤exp(−c β/b)**
    on the specified good event, b≤c_0 β.                       (1)

The scalar Re is invariant under conjugation. In contrast to a triangle bound requiring every local angle ≤O(1/b), independent central fluctuations here give exponent β/b instead of β/b². The b≤c_0β condition is essential; the estimate is not a claim about arbitrary large products. No estimate of actual M in the earlier reveal is used.

For the actual unconditional bad event, use the verified [v8 stationary dyadic Wilson plaquette defect tail](https://github.com/wwwourstudio/Axiom/blob/f63aa051af1ded8abfe7b0431d18fed72c76d0e2/evidence/ym-j18-transfer-comparison/TEACHER-MOMENT-FIELD-NOLOG-CHESSBOARD-NEUTRAL-SOURCE.md), P(d_p>u)≤C_* exp(−βu/8). At any raw full configuration and any free color edge, 6−q_s·H_s=Σ_(p incident s) d_p. If |H_s|<5 then this sum >1, so some d_p>1/6. Therefore actual P(|H_s|<5)≤6C_*exp(−β/48). This is unconditional probability in precisely the specified unpinned stationary measure; not a pointwise assertion conditional on earlier history. By union bound, the overall error is

    **P(Re(W M^(-1))≤0)≤exp(−c β/b)+6b C_*exp(−β/48)**
    for eligible b≤c_0β.                                         (2)

Constants independent of volume, cutoff, location and actual endpoint orientations. The bound can exceed one for some finite parameters, then cap it at one. No simultaneous all-good event on an infinite color asserted.

## 3. True projective/cycle signs and signed-source gain transfer

For a deterministic finite complete prefix of actual color products, use the v37 audited Borel lift s of SO(3) to SU(2). For each product edge W_e, write W_e=z_e s(bar W_e), z_e∈{±1}. Define the **latent** modal sign

    z_e^* = sign Re(s(bar W_e) M_e^(-1)).

Any zero tie convention is harmless: the true finite product has conditional positive density and the equatorial set has Haar measure zero for each fixed M_e. On the event Re(W_e M_e^-1)>0 these signs agree exactly. Under an endpoint gauge transformation, both W_e and M_e transform by the same left/right maps; the Borel section can introduce a common sign change in z_e and z_e^* only. Thus the same forest-path products defining actual retained invariant cycle signs c_e from z_e can define modal signs c_e^* from z_e^*. Their agreement is guaranteed if the constituent signs all agree. More generally replace z_e by z_e^* only for a deterministic subfamily S of eligible products, retaining actual z_e on other products; the same cycle-sign map defines a mixed modal vector c^*. The probability that this vector differs from c is at most

    p_S=min(1, sum_(e in S)[exp(−c β/b_e)+6 b_e C_*exp(−β/48)]).  (3)

This uses only union bound on actual probability, no independence between product modes or any sign fields. For finite prefixes E and all projective bar W are kept exactly, and we use the same gauge forest and cycle-sign map; not treating unobserved individual forest signs as independent of the physical complement.

Now let Z be actual earlier history plus all projective observations of this finite prefix, with any other actual disjoint observations that are retained identically. The modal cycle vector c^* is a random variable on the **same actual augmented law** (it can use full hidden C_j, in addition to genuine projective observations). It is not assumed Z-measurable. For deterministic t≥1 let G_t=cosh(h min(U,t)/β)−1, 0≤G_t≤L_t=C_r H_h t², H_h=|h|² β^-2, and the audited original-source ||G−G_t||²≤C'_r A_h exp(−c' t).

For any bounded label X∈[0,L], define squared information gain

    V(X;C|Z)=||E[X|Z,C]−E[X|Z]||²
            = E(X−E[X|Z])² − E(X−E[X|Z,C])².

If two discrete vectors C,C' on the same probability space agree except probability p, then

    |V(X;C|Z)−V(X;C'|Z)|≤L² p.                               (4)

Proof: the Bayes predictor f(Z,C)=E[X|Z,C] can be chosen [0,L]-valued everywhere (standard Borel; extend arbitrarily on null input states). Evaluate the same function at (Z,C'). On C=C' the squared loss is identical; on disagreement each squared loss lies in [0,L²]. Thus optimum risk using C'≤risk using C+L²p. Swap C,C' for the reverse. Subtract common base risk. No density lower bound, rare conditional sign denominator or assumption of random independent error required.

Consequently, writing V_t^*=V(G_t;c^*|Z), we obtain the direct exact conditional signed-source prediction transfer

    **sqrt(V(G;c|Z)) ≤ sqrt(V_t^*+L_t² p_S)
                            + sqrt(C'_r A_h exp(−c' t)).**     (5)

Use (4) then norm triangle for difference of the two nested orthogonal projections (operator norm at most one). This is the actual sign sector of the actual source; since c,Z original-input observations, its prediction increments coincide with h_j by original-input conditional tower. Importantly c^* is also original-input measurable (depends on C_j and original products); its gain similarly tests the actual h_j, not a synthetic independent source. A corresponding reverse estimate for clipped gains follows from (4). In the clipped comparison the error has no triangular/density conversion logarithm or divide by the possibly tiny conditional sign variance. A bound on genuine modal gain would suffice together with the one explicit clipping term. If a particular modal sign is determined by Z then that modal sign adds zero gain conditionally; we have **not** proved such determination in this note. Observable filled-cycle decoders of other workers are a separate way to reduce sign gain, not automatically combined or counted twice.

## 4. Actual limitation and relative J interface

For eligible short products b≪β, (2) is strong even though the fundamental Fourier multiplier is near one. For a finite selected set with M products of lengths ≤b, (3)≤M exp(−cβ/b)+6M b C_*exp(−β/48). This is useful only where actual count/radius/cutoff and source amplitude make L_t² p_S small relative J. For instance given a target p0∈(0,1), b≤cβ/log(2M/p0) and 6M b C_*exp(−β/48)≤p0/2 with c decreased imply p_S≤p0. This is a genuine uniform conditional angular-error inequality, not a statement actual W_sign is predictable from the observed projective data: unknown modal M is the issue. With t chosen for clip error ≪J/K, one would still need actual V_t^* and L_t² p_S in (5) compatible with J/K. The projective SO(3) gain is not bounded here at all and adds orthogonally before the sign gain. All modes/eligible geometry and true all-original-time coherence must be retained.

For a countable all-time set, finite-prefix comparisons persist with a uniform summable error budget (sup of (3)), and nested actual gains converge in L². At fixed β, infinitely repeated bounded-length products need not furnish such a budget, and no independent tail/truncation of the real time history is justified. Thus the main unresolved actual estimate remains the source-relative projective and latent modal cycle response, or a different actual signed low-degree bound. The canonical J_R decay q>3, matching-scale source amplitude, cap/hidden/continuum and mass gap are unproved. This is conditional law concentration plus an exact source-sensitive transfer, not a complete physical attenuation claim.
