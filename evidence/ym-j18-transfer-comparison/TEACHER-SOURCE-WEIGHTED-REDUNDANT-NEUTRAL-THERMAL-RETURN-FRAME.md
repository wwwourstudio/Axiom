# v65 actual redundant neutral return frame with source-weighted inverse-square cost

Author: Uncle Ted.

Independent attack on [actual frozen v65 decision](https://github.com/wwwourstudio/Axiom/commit/43a0a6d65327fc22d517a2e503db5d6b16ccb74c), inheriting the v64 [four-return frame](https://github.com/wwwourstudio/Axiom/commit/bf1e8deb955335bc850a9147ab58208f3784d58a) (audit aa697e12). New result: genuine redundant short exterior return geometry permits actual inverse moments above 2 rather than below 1. Canonical source projection onto old exterior gives explicit source-weighted inverse-square cost via true full-complement conditional tails, without uniformity under an unspecified tilted law. This is a local quantitative exposure-cost bound, not an actual source variation lower or all-shell aggregation.

## 1. Eight actual bounded-length return paths and true conditional product

Use original stationary unpinned SU(2) Wilson μ, β≥2, finite even dyadic spatial periods≥4, all original Euclidean times. Actual outgoing old region with source halo, enlarged one-halo exterior B, reduced E=B∪S_R and canonical neutral centered F, f=P_EF=P_BoldF, g=P_B F, r=f−g, u=F−f, D=||r||², H=||u||², J=||g||². Restrict to a genuine flat nonsaturated old exterior face, tangential old q=(x,τ) at one outside layer, normal n≠τ. Choose the two coordinate directions a,b distinct from n,τ. Assume each spatial one among a,b has genuine lifted nonwrapping transverse extent with sufficient inset for ±3 steps (and periods≥8); original time unbounded if either is temporal. All tangent origins/path endpoints stay within the old inward counterpart's tangential footprint. These are real available eligible sites for growing nonwrapping flat patches, not a claim at arbitrary small or corner patches.

For offsets v∈{+a,−a,+b,−b,+3a,−3a,+3b,−3b}, take return path w_v from q's tail x to head x+τ: traverse transverse straight segment to x+v, then the positive τ-parallel link at x+v, then inverse transverse segment to x+τ. Unit quaternion w_v transforms like q. Path lengths 3 or 7, and all path links lie in the same true outer tangential layer. Each tangent link along these paths has an inside parallel counterpart in a mixed normal plaquette, so lies in old S_R and in E. No crossing of the normal direction or reliance on omitted old links beyond E. The eight selected τ-parallel links at x+v have pairwise displacements not a unit perpendicular step: along one transverse axis differences are even and periods≥8 keep them distinct/nonadjacent, across axes two components differ. Original time has no periodic identifications. Thus no elementary plaquette contains two selected parallel links. Side connector segments use directions a,b only and hence no selected τ-link. These facts hold even when actual return paths share fixed side connectors.

Let Y be the entire original raw complement of the eight selected τ edges, including q and all connectors. True finite DLR conditional Y is product of eight genuine unit S³ vMF rows, after Haar-isometric connector multiplication to w_v, κ_v≤6β arbitrary actual strength/direction. This is only independence of the selected rows conditional their **full raw complement**, not independence of E, of the actual source or of any overlapping frames. Each selected edge is separated from canonical source stencil and outside B.

For positive moment control, let q_j be the raw τ-parallel links along the transverse straight segment from x to x+v (length m_v≤3), and orient/transport their adjacent elementary τ-a or τ-b plaquette returns into common endpoints x,x+τ. Actual bi-invariant metric and multiplication imply |q−w_v|≤Σ_{l=1}^{m_v}√(2 d_{p_l}), where d_{p_l} are genuine normalized elementary plaquette defects along that strip. Explicitly transport each q_j back along the side segments so the two adjacent transported quaternions differ by multiplication of that plaquette holonomy; chord norm is unchanged under left/right unit factors, and telescope by triangle. Thus |q−w_v|²≤6 Σ_{p∈strip v}d_p. At most 24 original plaquettes in union of eight strips, multiplicity at most fixed 24; denote Q=1+βΣ_{p∈union} d_p. The established true local joint-defect exponential bound implies E exp(θ Q)≤C and all fixed Q moments uniform β and total volume (choose smaller absolute θ for bounded cardinality). No conditional exponential moment on arbitrary Y asserted.

## 2. Adaptive ordered pivot selection, conditional determinant exponent above 2

Use the v64 genuine vMF tube bound, already audited:

    Pr(dist(w,L)≤ε/√β | row fields)≤C ε^{4−m}

for dimension m∈{1,2,3}, 0<ε≤1/4, any real L and κ≤6β. This is the prior angular integration estimate, not a new independent local small-ball law.

Fix deterministic ordered groups of the eight returns: anchor w_1 first singleton; second w_2 next singleton; third pivot selected from next two candidates to maximize perpendicular distance to span(w_1,w_2); fourth pivot selected from remaining four candidates to maximize perpendicular distance to span(w_1,w_2,w_3). Resolve ties by deterministic order. These are measurable choices from the actual eight return quaternions, all known given E minus q. Use absolute Euclidean span distances, invariant under the common orthogonal endpoint gauge transform. Given Y and all rows used in earlier groups, unused row groups remain genuinely conditionally independent vMF. Previous chosen span has full expected dimension a.s. by positive row density or (small ball).

Let δ_2=dist(w_2,span(w_1)), δ_3=max of the two candidates' distance to previous two-plane, δ_4=max of the four candidates' distance to previous three-plane. The true conditional small-ball exponents are respectively 3, 2·2=4, 4·1=4, with thresholds ε/√β. For each adaptive stage, conditional on previous groups and Y, tail integration yields E[(√β δ_j)^(-α) | previous,Y]≤C_α whenever 0<α<3 (minimum of these exponents). Multiplying by previous factors and iterating gives for selected four-column W=[w_1,w_2,w_3,w_4]

    **Δ=β^(3/2)|det W|,    E[Δ^(-α)|Y]≤C_α,   0<α<3.**     (1)

Indeed determinant magnitude is exactly δ_2δ_3δ_4 by Gram-Schmidt, anchor unit. This is a genuine redundant frame tail, not an independence assertion between the three adaptively chosen distances; the conditioning uses separate predetermined row pools and actual product DLR. The strict α<3 bound improves the four-singleton α<1 at the additional fixed geometric inset cost. No α≥3 or exact full lower spectral bound claimed.

Let P_1=I−w_1w_1^T, tangent V=[√β P_1 w_j]_{j=2}^4 in an orthonormal basis on w_1^⊥. Then |det V|=Δ, ||V||²≤C Q (from §1, differences to w_1 controlled by differences to q). Since ||V^-1||≤C ||V||²/Δ by singular-value algebra, for any p<3 Hölder with p<α<3 and true positive moments of Q supplies

    E||V^-1||^p ≤ C_p.

In particular actual unweighted inverse-square moment is now uniformly bounded, unlike the nonredundant prior guarantee p<1. This is not asserted conditionally under arbitrary Y: Q's upper moments are unconditioned.

## 3. Canonical source-tilted determinant tail via hidden source measurability

For global canonical weight r²/D if D>0, z=F−g∈L²(Y): source F away from all eight selected edges, B retained away, g B-measurable. Since P_E z=r and Δ determined by eight returns (E-measurable),

    E[r² Δ^(-α)]≤E[z² Δ^(-α)]
                 =E[z² E(Δ^(-α)|Y)]
                 ≤ C_α (D+H),  0<α<3.                    (2)

Use conditional Jensen on E, positive weight Δ^(-α), first truncate weight if necessary. Last equality ||z||²=D+H by actual orthogonality f−g ⊥ F−f. This is a source-specific actual conditional tail bound; no generic transfer of a row inverse moment to source-tilted law. Under probability ν_r with density r²/D relative μ, (2) gives

    ν_r(Δ^-1 ≥ L)≤min(1,C_α(1+H/D)L^-α),

so tail integration at transition L∼(1+H/D)^(1/α) proves

    E_{ν_r} Δ^-s ≤ C_(s,α) (1+H/D)^(s/α), 0<s<α<3.       (3)

This sublinear power tradeoff is explicit, not a uniform tilt assumption. It can still be large for D tiny.

For the norm numerator, actual canonical thermal envelope ||F||_4≤C_r√A_h, A_h=|h|⁴β^-4 (the source amplitude parameter already in v41/v42), and conditional L⁴ contraction give ||r||_4≤2C_r√A_h. Cauchy and actual exponential moment of Q give E_{ν_r} exp(θ Q/2)≤C_r A_h/D. Thus for ℓ_D=1+log_+(A_h/D), direct split of tail at C_r ℓ_D proves E_{ν_r} Q^m≤C_(r,m) ℓ_D^m for fixed m>0. No independence of Q and r, no J or A_h floor.

For any 2<α<3 choose 2<s<α. Hölder with exponents s/2 and s/(s−2) for Q²Δ^-2, using (3) and the previous Q moment, yields

    **E[r² ||V^-1||²]
       ≤ C_(r,α) D ℓ_D² (1+H/D)^(2/α).**               (4)

If D=0 left zero, no divide. For H fixed and D→0, the right tends to zero up to logarithm (since 2/α<1); it does not remain bounded relative D. Since actual ||F||²≤C_r A_h by the known thermal L⁴ envelope, H,D≤C_r A_h. For A_h>0 the right of (4), divided by A_h, is at most C_(r,α) (D/A_h)^(1−2/α) [1+log_+(A_h/D)]². In particular it is bounded uniformly by a constant and tends to zero as D/A_h→0, or bounded by C_(r,α,ε) (D/A_h)^(1−2/α−ε) for any 0<ε<1−2/α. If A_h=0 the canonical source is zero. The same absolute consequence holds for D_G in (5). This is a genuine cutoff-independent source-weighted inverse-square cost relative the known thermal envelope A_h, using exact canonical source and actual conditional rows. It is **not** a uniform bound relative D or J, and no physical claim it is small enough at an eligible scale.

## 4. Local condition innovation and exact invariant coordinate use

Let G be either B or the actual reduced old exterior E minus q and the eight chosen frame edges (a raw-index field retaining B), hence G⊂E∖{q} and G⊂Y. Put f_G=P_G F, r_G=f−f_G, D_G=||r_G||²≤D (by nested projection), z_G=F−f_G∈L²(Y). Then P_E z_G=r_G, ||z_G||²=D_G+H, ||r_G||₄≤2C_r√A_h. Every proof (2)−(4) works with D_G replacing D, yielding possibly smaller exact local budget. In particular the full actual one-coordinate source innovation V_q=Var(f|E∖{q}) obeys V_q≤E[r_G² | E∖{q}], because f_G measurable there. Frame V and Δ are determined by E∖{q} (only opposite parallel edges, fixed side connectors and pivot choices; q excluded). Hence

    **E[V_q ||V^-1||²]
       ≤ C_(r,α) D_G ℓ_{D_G}² (1+H/D_G)^(2/α)**         (5)

with zero convention D_G=0. Weight is arbitrary selected canonical actual local variance, not an imposed oracle or source-independent moment bound. No additivity of D_G over distinct overlapping frames proved.

For the selected four adaptive returns define a_j=q·w_j, b_j=β(a_j−a_1(w_1·w_j)) for j=2,3,4. Four actual elementary-or-bounded-strip loop traces (length 4 or 8, determined by the above real paths) and other return-product traces are globally gauge invariant, and pivot distances also gauge invariant. Exact v64 algebra gives V^T(√β P_1 q)=b and q=a_1w_1+β^-1/2(V^T)^−1b. Consequently the four selected neutral traces expose the whole q conditional on E∖{q} (pivot choice known there) and (5) pays the local thermal angular inverse-square cost weighted by true q-source variation. No assumption that canonical f is linear in these trace coordinates or that approximate scalar reconstruction implies uniform information attenuation.

## Scope and red

Genuine redundant local flat exterior geometry with fixed extra inset and transverse path length at most 3, actual conditional arbitrary-strength product rows, above-second fractional determinant inverse and inverse-square thermal tangent, quantified canonical source-tilted cost and true conditional variance weighting. Shared v64 row small-ball and thermal frame algebra counted once; new redundancy and source measurability bound. Actual local variance V_q may be tiny relative surviving J; (4)−(5) do not supply D_G/J, collective source exposure, simultaneous-frame overlap or bounds on cumulative D/J. Degree-three/corner/winding/anchored sectors outside flat geometry remain, no fake tilts or product exterior. Physical q>3 and matching/cap/hidden/continuum remain open. No mass-gap proof, training or native Lean. Independent audit requested.
