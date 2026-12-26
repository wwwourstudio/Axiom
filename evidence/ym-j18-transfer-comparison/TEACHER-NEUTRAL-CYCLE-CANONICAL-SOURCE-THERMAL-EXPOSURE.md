# JEPA v64 — actual neutral Wilson cycle exposure with thermal and deformation weights

Author: Uncle Ted.

Independent attempt on [actual frozen v64 choice](https://github.com/wwwourstudio/Axiom/commit/38fafa5a5348ff75d9f13fd250917e35c6f77b61), inheriting [v63 exact neutral leaf-pair deletion](https://github.com/wwwourstudio/Axiom/commit/b1a2f04a0305ab9011f8f9bcea0001490297efc1), audit 41889b50, and actual v59 matched coverage. New quantitative neutral-cycle test: actual canonical conditional covariance with genuine Wilson loops pays local matched-class innovation, with explicit thermal scale depending only on selected cycle traversals or actual contractible filling. Distinct loops can retain arbitrary common fixed-complement edges but must have disjoint varied supports. This is an actual source-specific sufficient exposure criterion, not a proof that the canonical covariances carry a fraction of J.

## 1. Actual neutral reduced exterior and matched class after exact deletion

Original stationary Wilson SU(2) μ, β≥2, finite even dyadic spatial periods≥4, all original Euclidean times. Use actual outgoing B_old, crossing shell S_R, one-halo B, reduced E=B∨S_R; exact canonical F_i centered, f=P_Bold F_i=P_E F_i, g=P_B F_i, J=||g||², D=||f−g||². W=B_old\S_R, g_W=P_W F_i, D_*=||f−g_W||², d0=||g_W||²−J, D=D_*+d0 from v61. All invariant under the original local gauge action. Choose one actual class c after the independently checked deletion of entire pairs whose old selected q is a degree-one entering gauge leaf. Write Q_c for remaining old selected raw variables, W_c private mates, y_c full raw complement of these remaining pairs. Keep the original denominator K incl empty deleted classes when discussing total dissipation. The inherited exact neutral operator preservation says the old canonical f and neutral cycle tests have unchanged conditional projection under this deletion. Actual y_c contains W and B. Conditional on y_c, the retained matched pairs factor into true finite two-quaternion rows (countably many by original DLR and cylinder uniqueness); hence their old q marginals also form a product. No exterior independence or class-to-class factorization.

Let Γ be a finite actual oriented closed lattice walk entirely in E, with normalized real Wilson trace

    L_Γ=Re U_Γ,  U_Γ=ordered product of actual raw links or inverses.

It is gauge invariant by endpoint covariance, including winding loops. Require that Γ has at least one occurrence of a remaining selected old q. Let S_Γ⊂Q_c be its distinct varied old-link support; k_Γ≥1 counts selected traversals with multiplicity. All other Γ edges lie in y_c (because E excludes private mates). A gauge leaf traversal that merely backtracks does not give a genuine independent neutral observable; its constant or zero variance contribution below is interpreted as zero. Do not assert that the proposed finite cycle families span all canonical neutral dependence. Elementary tangent plaquettes at an ordinary first exterior flat face provide actual examples entirely in S_R: at most one selected q per such plaquette in a matched class, as two would share an incident plaquette. Corner relative products and winding loops may be tested only when their actual closed paths lie in E.

## 2. Actual projection via neutral conditional cycle covariance

At fixed y_c define

    ℓ_Γ=L_Γ−E[L_Γ|y_c],
    v_Γ(y_c)=E[ℓ_Γ²|y_c],
    C_Γ(y_c)=E[(f−E[f|y_c])ℓ_Γ|y_c]=Cov(f,L_Γ|y_c).

These are actual conditional neutral source covariances, not unconditional local loop amplitudes. Because f,g_W gauge invariant and g_W y_c-measurable, the pairing with f−g_W has the same C_Γ. Let a finite family of such loops have pairwise disjoint S_Γ (their **retained** raw edges may overlap arbitrarily). Given y_c, each L_Γ depends only on its S_Γ selected q's and fixed y_c coefficients. True product of the selected q marginals then implies centered ℓ_Γ conditionally orthogonal, even for actual f with nonlinear mixed dependence. Conditional Bessel gives

    E Var(f|y_c) ≥ Σ_Γ E[ |C_Γ|²/v_Γ ],                       (1)

zero terms on v_Γ=0 where C_Γ=0 by covariance Cauchy. Equality with that test projection follows by coefficients C_Γ/v_Γ measurable in full complement y_c, approximate by bounded truncations in actual conditional weighted L², as in earlier audited score projection. No claim that the test space equals all conditional innovations. Actual Cauchy over y_c, with zero variance conventions, also gives

    E[|C_Γ|²/v_Γ] ≥ (E|C_Γ|)² / E v_Γ.                        (2)

The conditional absolute value is before expectation; no signed cancellation across actual y_c histories assumed harmless. These tests may see genuine multi-link cycle dependence rather than only singleton first scores; the shared conditional orthogonal-projection mechanism is counted once with prior v55/v56. The genuinely different ingredient below is actual Wilson-cycle thermal weighting.

## 3. True fixed-complement cycle deformation bound (even winding)

For each selected q in Γ, it has exactly one private mate in this matched class, sharing precisely one actual plaquette (adjacent/opposite v59). Select any other incident plaquette among the five, by deterministic raw ordering. Its normalized trace is q·a_q for a unit transported return a_q made of its other three actual raw links. Because the chosen plaquette does not contain the private mate and no plaquette is incident to variables of distinct same-class pairs, these other three raw links are all in the actual y_c. Thus a_q is y_c-measurable. It transforms as q under local gauge; replacing q by a_q is actual three-link staple detour with matching endpoints, not an unrelated independent sample. All conditional q references can be fixed simultaneously; they need not be in E.

Make U_Γ^ref by replacing **every** occurrence of each selected q by that a_q (inverse occurrences by a_q^-1), preserving original order and other fixed Γ variables. It is a y_c-measurable unit quaternion loop product (actual detoured closed walk); if detour crosses other fixed edges there is no issue, no requirement of distinct plaquettes across the loop. Telescoping products of unit quaternions with bi-invariant chord norm gives

    |L_Γ−Re U_Γ^ref| ≤ |U_Γ−U_Γ^ref|
                     ≤ Σ_(selected traversals q) |q−a_q|.

The actual |q−a_q|²=2(1−q·a_q) is twice a true incident Wilson plaquette defect. Chord norm for inverses equal. True conditional variance minimizes squared prediction error over y_c, so unconditional Cauchy over k_Γ traversals and the inherited actual E d_p≤C/β yield

    **E v_Γ ≤ E|L_Γ−Re U_Γ^ref|² ≤ C k_Γ²/β.**              (3)

No assumption independent defects, aligned staples, or contractible loop; winding permitted because this compares to a real detour with the same closed endpoint, not a reference identity. No factor of the full loop length beyond selected traversals. No claim reference predicts the canonical source.

## 4. Stronger thermal trace scale for genuinely filled contractible loops

If Γ has an explicit ordered filling by m_Γ elementary actual plaquette holonomies (e.g. a nonwrapped rectangular disk), use the genuine quaternion loop product representation as product of conjugated plaquettes or their inverses; this is verified by successively attaching plaquette cells along their boundary paths. Require such an actual ordered disk filling, not arbitrary 2-chain cancellation in a nonabelian group. Then

    |U_Γ−1|≤Σ_(p in fill) |U_p−1|,
    1−L_Γ=½|U_Γ−1|².

Inversion/conjugation preserves chord norm, so the inherited true thermal ||d_p||₂≤C/β gives Minkowski in L⁴,

    ||1−L_Γ||₂ ≤ ½ (Σ_p ||sqrt(2d_p)||₄)^2
                  ≤ C m_Γ²/β.

There is no independence of different plaquettes. Actual variance prediction by the constant one therefore gives

    **E v_Γ ≤ C m_Γ^4/β².**                                   (4)

This uses the genuine trace thermal scale, rather than treating gauge-invariant scalar traces as raw quaternion coordinate perturbations. Do not extend (4) to unfilled winding loops.

Combining (1)-(4), for each eligible disjoint-support family,

    **E Var(f|y_c) ≥ Σ_Γ w_Γ (E|Cov(f,L_Γ|y_c)|)^2,**
    w_Γ = c β/k_Γ² for an arbitrary cycle,
    w_Γ = c max(β/k_Γ², β²/m_Γ^4) if genuinely filled.          (5)

Each denominator is a separate upper on the same variance; use the larger reciprocal weight, not a serial gain. Constants universal from actual original thermal moment bounds; no rare-field subtraction, no J/A_h floor. For countable loop families use increasing finite subsets and monotone sum with actual conditional product law. If selected supports overlap, the diagonal Gram formula is invalid; use actual joint Gram or choose disjoint families. No multiplicative count factor in (5).

## 5. Source-relative interpretation and precise remaining scope

Z_out=W is contained in y_c; hence actual D_* =||f−g_W||²≥E Var(f|y_c). Define L_c to be the right side of (5) for its genuine chosen family, zero for empty class. The same neutral leaf deletion and paid class count K give

    **D = d0+D_* ≥ d0 + max_c L_c ≥ d0 + (1/K) Σ_c L_c.**      (6)

This is not a new addition to earlier class energies: L_c lower bounds exactly the already present class conditional variation, and d0 is the genuine separate nested exterior decrement. No cross-class orthogonality is assumed. A genuine actual family whose weighted source-cycle covariance sum is ≥κ K J at physical radius would imply direct D≥d0+κ J. Alternatively a single class with L_c≥κ J suffices. Neither source exposure lower is proved. At a filled elementary plaquette the appropriate scalar exposure threshold is of order √J/β in E|C_Γ|, not an uncovered raw quaternion score; for another cycle the exact length/filling weights in (5) must be paid. Absolute thermal smallness of L_Γ alone cannot establish its source correlation. In particular scaling an unfilled winding trace by a contractible plaquette's β normalization without (4) would be unsupported.

The actual neutral source after leaf deletion may remain in mixed or coherent long-cycle degrees not witnessed by these tests, or exhibit cancellation/conditional redundancy. Need a genuine lower on weighted conditional source exposure or another source-specific information transfer bound at actual matched physical steps. No asserted cycle completeness, J floor, generic AT/gap, independent exterior, no repeating charged/kernel/resolvent upper as physical proof. True original histories and actual matching/cap/hidden/continuum, q>3 physical decay and mass gap remain open. No training or Lean. Independent audit requested.
