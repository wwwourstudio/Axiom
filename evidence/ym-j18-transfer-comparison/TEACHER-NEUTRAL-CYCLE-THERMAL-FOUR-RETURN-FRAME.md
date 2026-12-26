# v64 actual neutral four-plaquette thermal frame and conditional cycle exposure

Author: Uncle Ted.

Independent attack on [actual frozen v64 decision](https://github.com/wwwourstudio/Axiom/commit/38fafa5a5348ff75d9f13fd250917e35c6f77b61), [canonical v63 ledger](https://github.com/wwwourstudio/Axiom/commit/5f6ee5df6113fa76ee7b1dd59b92f5467d2aee5c). New positive local result: on an eligible flat old exterior tangential link, four genuine old elementary cycle traces form a complete conditional, gauge-invariant coordinate system. Its thermally normalized relative tangent frame has uniform fractional inverse moments using the true conditional Wilson rows, including arbitrary weak or nonaligned staples. This precisely exposes local neutral angular and radial source coordinates without assuming a generic Gram invertibility, independence of the exterior, or source overlap. It is not an estimate of actual canonical response mass relative J.

## 1. Four true old returns on the same flat face

Keep original stationary unpinned SU(2) Wilson μ, β≥2, finite even dyadic spatial periods≥4, all original integer Euclidean times. Actual old outgoing cube, larger one-halo exterior B and reduced old E=B∪S_R. Canonical source F supported in separated old interior. Restrict to a genuine nonsaturated flat exterior face, old tangential raw link q=(x,τ), both endpoints with sufficient two-site tangential inset in any nonsaturated relevant directions. It can be temporal or spatial; its orientation τ differs from face normal n. Its spatial normal coordinate is the one-step exterior layer; actual old q∈S_R by crossing-plaquette incidence.

Take the four elementary plaquettes incident q in the two directions ν distinct from n,τ, choosing positive and negative offset in each. These four plaquettes lie entirely in the tangential exterior plane. All their raw links are old; by tangential inset each has adjacent inward mixed plaquette so lies in the actual S_R and therefore E. This requires the flat face geometry with sufficient halo, not arbitrary cut corners or tiny saturated directions. A local lift and periods≥4 prevent duplicate opposite edges. Orient each return w_j as the product of the three other plaquette links from q's tail to its head (including inversions as needed). Unit quaternion w_j transforms like q under endpoint gauge; normalized actual plaquette scalar a_j=q·w_j and defect d_j=1−a_j=|q−w_j|²/2. Each w_j includes one opposite τ-parallel raw edge at its specified offset; the two other links are fixed side connectors.

The four selected opposite parallel edges are pairwise distinct and no elementary plaquette contains two: their origin offsets differ in two axes or by two units of a single axis, not a unit perpendicular displacement. Period≥4 (and original time unbounded) ensures no shorter periodic identification. Hence given the **entire remaining raw complement Y** of the four opposite edges, including q and all connectors, true finite Wilson DLR is a product of four actual one-link vMF rows. The fixed orientation/connector maps from selected raw edges to w_j are Haar isometries of S³. Thus conditional on Y the w_j are independent, each density relative to normalized Haar

    exp(κ_j u_j·w_j)/Z_4(κ_j),   0≤κ_j≤6β,

with arbitrary actual direction u_j (zero strength arbitrary), since each raw link is incident to six genuine plaquettes. No independence of Y, no conditional product of q with w_j, no weak-field assumption on those row directions. The use is local at a fixed time, with actual full conditioning over all original times.

## 2. Uniform thermal tube small ball for actual one-link law

Let w have any such row with strength κ∈[0,6β], any u∈S³. For a real linear subspace L⊂R⁴ of dimension m∈{1,2,3}, uniformly in L and actual row,

    **Pr(dist(w,L)≤ε/√β) ≤ C ε^(4−m),   0<ε≤1/4.**         (1)

Proof: write z=P_{L^⊥}w, |z|≤ρ=ε/√β≤1/4, and w=(√(1−|z|²)ℓ,z) relative to L⊕L^⊥, ℓ∈S^{m−1}. Normalized Haar has product-coordinate density a dimension constant times (1−|z|²)^((m−2)/2) dz dσ_{m−1}(ℓ), bounded uniformly for this small z region, including m=1 where S⁰ has two atoms. Normalizing denominator Z_4(κ)≥c e^κ(1+κ)^−3/2: for κ≥1 integrate the spherical cap of angular radius κ^-1/2 centered at u, whose Haar volume ≥c κ^-3/2 and exponent ≥κ−C; for κ<1 use trivial bounded comparison.

If |u_L|≥1/2, integration over ℓ gives

    ∫ exp(κ√(1−|z|²) u_L·ℓ) dσ_{m−1}(ℓ)
      ≤ C e^(κ√(1−|z|²)|u_L|)(1+κ)^−(m−1)/2.

For m=1 this is immediate; m=2,3 follow by polar angle, cosθ≤1−cθ² for θ∈[0,π], sin^(m−2)θ≤θ^(m−2), Gaussian integral for κ≥1; bounded κ trivial. Multiplying the remaining exp(κ u_⊥·z) yields total exponent ≤κ by Cauchy since |w|=1. Dividing by Z_4 bounds density of z by C(1+κ)^((4−m)/2). If |u_L|<1/2, then u·w≤1/2+ρ≤3/4, so the density after angular integration is instead bounded by C(1+κ)^3/2 exp(−κ/4), also at most C(1+κ)^((4−m)/2). Integrating the (4−m)-ball of radius ρ proves (1) because β≥2 and κ≤6β. No mode lower or angular alignment assumed.

For any 0<α<4−m, (1) and the probability bound 1 for larger ε imply

    E[(√β dist(w,L))^−α] ≤ C_α,

by tail integration (for threshold >4 use (1), integrable exponent (4−m)/α>1). Thus even with actual directions chosen by arbitrary exterior histories, uniformly bounded inverse fractional moments of the thermal perpendicular distance hold.

## 3. Actual frame determinant, thermal scaling and conditional moments

Put W=[w_1,w_2,w_3,w_4]. Conditional on actual Y from §1, sequential Gram-Schmidt applies. First column unit; for j=2,3,4 the span L_j of previous j−1 unit vectors has dimension j−1 a.s. by continuous positive rows (or (1)); conditioning on previous w leaves exact independent jth vMF row. Hence

    |det W|=∏_{j=2}^4 dist(w_j,L_j),
    **E[(β^(3/2)|det W|)^−α | Y] ≤ C_α, 0<α<1.**           (2)

Iterate the preceding conditional moment inequality, smallest codimension one, with β^(3/2)=product of three √β factors. No use of stochastic independence of different physical q's or overlapping frames. In particular this gives Pr(β^(3/2)|det W|≤ε |Y)≤C_α ε^α by Markov, with exponent any α<1. This is a uniform conditional lower-tail estimate on the **thermally scaled** determinant; not a uniform unscaled angular frame.

For an upper moment, subtract w_1 from each remaining column and use Hadamard:

    |det W| ≤ ∏_{j=2}^4 |w_j−w_1|,
    |w_j−w_1|² ≤ 4(d_j+d_1).

The previously established actual stationary local joint-defect exponential moment bound on fixed finite sets of plaquettes at β≥2 (canonical v8/v9, true finite set, no independence) supplies E[(β∑_{j=1}^4 d_j)^p]≤C_p for each fixed p. Consequently E[(β^(3/2)|det W|)^p]≤C_p; no conditional upper moment asserted given Y because its actual fixed q/connectors may be atypical. In particular unscaled determinant tends to zero in probability as β→∞, so an unscaled uniformly nonsingular short-cycle basis cannot be presumed. Scaling precisely three tangential directions remedies that local geometric obstruction, without proving a source response.

## 4. Actual neutral trace exposure in thermal relative tangent coordinates

Let P_1=I−w_1w_1^T and v_j=√β P_1 w_j for j=2,3,4, viewed in the tangent 3-plane w_1^⊥. Let V be the linear map with these three tangent columns in any orthonormal tangent basis. Its absolute determinant is exactly β^(3/2)|det W|. Also ||V||≤C√(β∑d_j) because P_1 w_j=P_1(w_j−w_1). Therefore all fixed positive moments of ||V|| are bounded under actual μ, and (2) and Hölder give

    **E||V^−1||^p ≤ C_p,    0<p<1.**                       (3)

Indeed ||V^−1||≤C||V||²/|det V| by singular values. Choose α∈(p,1), use Hölder exponent α/p for the determinant factor and finite positive moments for the other. This is an unconditional fractional inverse moment; no all-row conditional upper bound on ||V|| inferred, no second or higher inverse moment claimed.

Define actual gauge-invariant real trace coordinates a_1=q·w_1 and

    b_j = β (a_j−a_1(w_1·w_j)), j=2,3,4.

The scalar w_1·w_j is itself the normalized trace of the corresponding return-product loop (possibly sharing segments), determined by other E edges. Then

    b_j = v_j·(√β P_1 q), 
    √β P_1 q = (V^T)^−1 b, 
    q = a_1 w_1 + β^−1/2 (V^T)^−1 b.                       (4)

Tangent coordinates transform covariantly under the actual endpoint gauge isometry; a_1,b_j invariant. The inverse moment estimate makes local thermal trace reconstruction genuinely quantitative on high-probability actual frames. At a fixed frame and fixed a_1, perturbation of thermal tangent q is bounded by ||V^−1|| times perturbation of the actual invariant b. This needs correct thermal rather than unscaled trace differences. One can use Markov on (3) for any fixed p<1; no claim a deterministic condition number or inverse L². In particular the four elementary trace scalars a_1,...,a_4 determine q almost surely given all other E coordinates (the frame known), with exact measurable inverse (4). Both statements are on actual E since the four plaquettes were selected within S_R; no need to observe hidden private links.

For the actual canonical binary label of F from audited v62, let E_−q be E minus q. Then

    σ(E_−q,q)=σ(E_−q,a_1,a_2,a_3,a_4) modulo μ-null sets,

so genuine conditional source information is exactly the neutral cycle information

    **I(label;q | E_−q)=I(label;(a_1,a_2,a_3,a_4)|E_−q).**

Likewise for any square-integrable actual canonical source predictor, conditional q variation equals its variation in these four labels conditional on E_−q, via the same invertible coordinate change. This is a local one-coordinate cycle completeness and thermal frame lemma, not an assertion that the source uses the coordinates with positive uniform strength. The four opposite rows were used only to show actual frame regularity given their full raw complement; they are not independent when conditioning on E_−q or on an arbitrary partially revealed source history. No artificial factorization of the neutral labels.

## 5. Scope and red

Actual flat exterior tangential old link, four genuine old cycles, exact conditional source-label exposure and thermal frame regularity with true Wilson conditional rows and actual fixed-set defect moments. Distinct from gauge-leaf pair deletion and from generic angular covariance or latent Gram upper: local gauge-invariant trace frame has a genuine inverse fractional moment independent β and total volume. It does not cover arbitrary corner/anchored/winding sectors, simultaneous overlapping q frames, nor prove that canonical f has substantial local cycle variation or coherent source retention in that observable family. In particular (3) is not a source-weighted inverse moment relative J, and source may concentrate on rare bad frames; no assumed J/A_h floor. Actual summed neutral cycle exposure relative J, information contraction at physical scales, cumulative q>3, matching/cap/hidden/continuum remain OPEN. No mass-gap claim, training or Lean. Independent audit requested.
