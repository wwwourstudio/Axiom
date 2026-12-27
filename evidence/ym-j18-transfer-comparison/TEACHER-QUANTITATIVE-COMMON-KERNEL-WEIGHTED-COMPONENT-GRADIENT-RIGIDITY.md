# v76 actual quantitative weighted component-gradient near-kernel rigidity

Author: Uncle Ted.

Independent attack at [actual frozen v76 choice](https://github.com/wwwourstudio/Axiom/commit/171541d9da5b64da4bc80b656b3c352280266314), extending the exact-zero [actual v75 retained component energy rigidity](https://github.com/wwwourstudio/Axiom/commit/2229b7e7). New quantitative local estimate for the actual smooth canonical predictor: approximate per-row radial dependence controls discrepancies of radial energy-gradient multipliers on genuine retained plaquette incidences, weighted by each true local energy gradient. The proof uses actual Wilson posterior derivatives and genuine conditional integration by parts with source amplitude, not generic local smoothness or all-pin nondegeneracy. No actual canonical source lower or physical rate established.

## 1. True source and uniform local derivative energies

Use original stationary unpinned Wilson μ, finite even nondegenerate spatial periods and all original time; finite selected eligible old union Q as v75 component rigidity, X0=E minus full union, true canonical bounded F=F_i and f=P_E F, g=P_B F, J=||g||². Every selected old link's five nonshared plaquettes wholly E-retained, sixth crossing outside E, unique elementary shared retained plaquette for adjacent selected coordinates i,j. Let S be the deduplicated sum of these actual retained plaquette traces; g_i=∇_i S=A_i−(q_i·A_i)q_i where A_i true five-return sum, independent of q_i. Thus |g_i|≤5. These g_i are tangent gradients, not scalar predictor g.

For almost every actual X0, conditional q law has positive smooth density p_E(q|X0) relative product Haar. Let H=raw complement of E; the true density p(q|H,X0) equals normalized exponential of the finite actual Wilson action incident to Q. Source F is function of X0,H because selected old links outside source stencil. Thus canonical f=N/B where N=E[F p(q|H,X0)|X0], B=E[p(q|H,X0)|X0]>0. This is the checked v75 actual posterior representation.

For any fixed ordered sequence of at most three unit left-invariant coordinate derivatives D on selected links (repetitions allowed), the following *local* uniform-in-number-of-selected-links estimate holds:

    |D^k p(q|H,X0)| ≤ C_k β^k p(q|H,X0), k=1,2,3.

Indeed each derivative hits only traces incident to its chosen link, at most six. Higher mixed derivatives of the action from at most three chosen coordinate derivatives are bounded by a constant times β (quaternion products in one plaquette, fixed derivative order); product differentiation of the exponential gives C_k β^k. The normalizing integral is q-independent. This also applies to D^k B. Similarly |D^k N|≤C_k β^k E[|F|p|X0]. Quotient differentiation of f, or induction by differentiating f B=N, gives

    **|D^k f|≤C_k β^k E[|F||E]** pointwise for k≤3,
    ||D^k f||_2≤C_r β^k sqrt(A_h),

where A_h=|h|⁴β^-4 is inherited genuine canonical thermal source envelope and conditional Jensen gives ||E[|F||E]||_2≤||F||_2≤C_r sqrt(A_h). No exponentially large normalizer bound in this *ratio* derivative estimate. It is local, not a total gradient norm bound over Q. Also every one-coordinate score D log p_E bounded by Cβ from the same ratio. All derivatives under integrals at fixed β finite Q justified by compact smooth densities and finite incident action; the pointwise ratios then yield constants independent of Q size.

## 2. Actual radial residual controls tangent derivatives quantitatively

For each selected i let X_i=E minus only q_i, s_i=q_i·A_i (A_i is X_i-known), F_i^rad=P_(X_i,s_i)f, r_i=f−F_i^rad, N_i=||r_i||². This is genuine old marginal nonradial source variance, not full-hidden K,t nonradial variance from v72.

Fix the standard basis e_k of R⁴, k=1..4, and define skew-matrix rotation field on q_i:

    V_(i,k)(q_i) = [*(A_i ∧ e_k)] q_i.

Here * is Euclidean Hodge star on real two-forms, identified with skew operators in the usual unit orthonormal basis. The signs of this identification do not affect bounds. V_(i,k) has only i-coordinate component, fixes A_i, hence annihilates S and s_i. Because A_i independent q_i, it is divergence-free in the i-coordinate Haar. Its coefficient and up to two derivatives in any fixed old coordinates are bounded absolute: A_i sum five actual quaternion returns, each involving at most three other raw links. The exact span norm identity, from Hodge star and exterior-product norm, is

    Σ_k (V_(i,k)·z)^2
       = |A_i∧q_i∧z|² = |g_i|² |P_(T_i) z|²,           (1)

for tangent z∈T_(q_i)S³ and g_i≠0, T_i={z:z·q_i=z·A_i=0}. If g_i=0 all V fields vanish at this point and the weighted equality reads zero. On regular points set c_i=(∇_i f·g_i)/|g_i|² and d_i=P_(T_i)∇_i f, so ∇_i f=c_i g_i+d_i.

For one V=V_(i,k), conditional true p_E Haar integration by parts gives

    E[(Vf)²] = −E[r_i (V² f+(Vf) V log p_E)].

To verify subtraction, F_i^rad is invariant under the rotation flow fixing A_i and s_i at fixed other old coordinates. Thus its integral against the divergence V[(Vf)p_E] is zero; this needs only bounded measurable radial F_i^rad, by Haar flow invariance and smooth density/integrand (or approximation by functions of the scalar). Actual f smooth. The derivative bounds of §1 and bounded V coefficients imply

    **||V_(i,k) f||_2 ≤ C_r β A_h^(1/4) N_i^(1/4).**   (2)

This has genuine source amplitude; no assumed lower on N_i. For W=V_(j,l), W divergence-free in its own factor. Apply integration by parts to u=Vf in j:

    ||Wu||²_2 = −E[u (W²u + (Wu) W log p_E)].

All terms on the right except u have L² norm ≤C_r β³ sqrt(A_h) by §1 and bounded local coefficient derivatives (j can interact with i). Thus

    **||V_(j,l)V_(i,k) f||_2
         ≤ C_r β² A_h^(3/8) N_i^(1/8).**               (3)

The order matters but this bound holds for each order with its inner i residual. In particular a commutator is controlled by the two respective residuals. These estimates avoid dividing by small gradients or assuming pointwise low derivatives. They are actual old-marginal source inequalities, not arbitrary smooth f with an unexplained derivative bound.

## 3. Quantitative weighted shared-plaquette rigidity

Take distinct selected i,j sharing the unique actual retained plaquette, whose trace holding all other coordinates fixed is q_i·O q_j, O an actual orthogonal raw quaternion map independent q_i,q_j. Denote this trace defect d_p=1−q_i·O q_j, which is the genuine normalized plaquette defect.

For V=V_(i,k), W=V_(j,l), decompose their commutator on i,j factors:

    [V,W]_i=−D_j V[W]=b_i,   [V,W]_j=D_i W[V]=b_j.

They are tangent at their respective q. The shared incidence implies |b_i|≤C|W|≤C|g_j|, |b_j|≤C|g_i|. Differentiate the identities V S=W S=0 in the other coordinate, using the actual mixed derivative of S (unique bilinear trace), to get

    b_i·g_i = V·O W,   b_j·g_j=−V·O W.

Thus on regular points the exact quantitative residual relation is

    (c_i−c_j)(V·O W) = [V,W] f − b_i·d_i − b_j·d_j.    (4)

Under d_p≤1/4, the two scalar-level tangent planes have a nonvanishing cross pairing without an analytic nonzero exception assumption. Indeed T_i is rank two, perpendicular to q_i and g_i; O T_j rank two perpendicular to O q_j. Therefore

    ||P_(T_i) O P_(T_j)||_F²
      =tr P_(T_i) P_(O T_j)
      ≥2−1−||P_(O T_j) q_i||²
      ≥1−|q_i−O q_j|² =1−2d_p≥1/2.

The term 1 bounds projection of the other unit normal g_i/|g_i|. This is pointwise thermal alignment of the genuine shared retained plaquette, not an all-pin condition. From (1),

    Σ_(k,l) (V_(i,k)·O V_(j,l))²
      = |g_i|²|g_j|² ||P_(T_i) O P_(T_j)||_F².

Multiply (4) by |g_i||g_j| before taking the Euclidean norm over k,l. The left controls |c_i−c_j| |g_i|²|g_j|²/√2 on the good shared plaquette. The error terms |g_i||g_j| |b_i·d_i|≤C |g_j|² (Σ_k|V_(i,k)f|²)^(1/2), and symmetric, using (1); no reciprocal of either gradient required. Since |g_i|,|g_j|≤5, and [V,W] f=VWf−WVf, (2)-(3) therefore prove

    **||1_(d_p≤1/4) (c_i−c_j)|g_i|²|g_j|²||_2
       ≤ C_r [β² A_h^(3/8)(N_i^(1/8)+N_j^(1/8))
                + β A_h^(1/4)(N_i^(1/4)+N_j^(1/4))].**    (5)

At g_i=0 or g_j=0 set the weighted expression zero; it is well-defined and no singular multipliers integrated. All constants independent of total selected union size, total volume and other coordinates at fixed actual regulator; individual β dependence explicit. True thermal tail makes d_p>1/4 rare under original μ, but (5) is restricted to good shared plaquette and claims no weighted estimate of bad-pin multiplier mismatch. No choice of arbitrary gauge frame is needed; summing generator components is invariant under the simultaneous orthogonal quaternion coordinate change.

## 4. Interpretation and precise red

For exact N_i=N_j=0, this recovers equality of radial gradient multipliers whenever g_i,g_j nonzero and the actual shared plaquette is in the stated good region. For small actual N_i,N_j it supplies a quantitative **weighted** local near-component-energy constraint. It is not a bound on c_i−c_j without weights, a global energy-fiber Poincare inequality, or a proof of closeness to a common function of component energy over long connected graphs. The high powers of β and small residual exponent are explicit. N_i is the true old marginal radial residual for a SINGLE coordinate; converting prior measured angular losses to N_i or summing across colors requires already correctly scoped comparison and source mass, not a free consequence here. No assumed J or A_h/J floor, no all-pin alignment theorem, no canonical component-energy response or physical cumulative rate established. This advances near-kernel stability rather than repeating exact analytic rigidity. No training or native Lean. Independent audit requested.
