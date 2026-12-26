# v65 actual conditional tangent inverse via row distances and redundant returns

Author: Uncle Ted.

Independent attack on [actual frozen v65 decision](https://github.com/wwwourstudio/Axiom/commit/43a0a6d65327fc22d517a2e503db5d6b16ccb74c), [canonical v64 ledger](https://github.com/wwwourstudio/Axiom/commit/be753e21). Distinct from the parallel eight-return determinant improvement [fc93448e](https://github.com/wwwourstudio/Axiom/commit/fc93448e0ed31cff20a5f8a5dc27152b29d99a05), with genuine redundancy idea counted once: use exact inverse **row distances**, not determinant divided by random frame norm. Three independent conditional four-return frames give uniform *conditional* thermal tangent inverse moments above two, even at arbitrary pinned row fields. This yields actual surviving-source-weighted inverse-square cost relative J, and a recent-shell rather than full hidden variance budget for canonical innovation. No canonical exposure lower.

## 1. Uniform conditional inverse-row bound for actual four-return frame

Keep original stationary unpinned SU(2) Wilson μ, β≥2, finite even dyadic spatial periods≥4, all original integer Euclidean times. As in audited v64 [bf1e8deb](https://github.com/wwwourstudio/Axiom/commit/bf1e8deb955335bc850a9147ab58208f3784d58a), let four true old tangential return quaternions w_1,...,w_4 have genuine independent conditional one-link vMF rows given their full raw complement Y, strength κ_j≤6β arbitrary directions. In w_1^⊥ set tangent columns v_j=√β (I−w_1w_1^T)w_j for j=2,3,4 and V=[v_2,v_3,v_4] in any orthonormal tangent basis. Full rank a.s. by continuous positive conditional rows.

For any j=2,3,4, the corresponding row of V^-1 annihilates the other two columns and equals one on v_j. Its Euclidean norm is exactly

    ||row_j(V^-1)|| = 1/dist(v_j,span(v_k:k≠j, k≥2))
                     = [√β dist(w_j,span(w_1,w_k:k≠j,k≥2))]^-1.   (1)

First equality by the unit normal to the other two columns and linear functional normalization; second by orthogonal projection along w_1 and scaling. The other three w have full span dimension three a.s. Conditional on Y and these three actual selected rows, w_j still has its original conditional vMF row. The audited v64 uniform tube estimate codimension one gives E[(√β dist(w_j,L))^-p | Y, other w]≤C_p for every 0<p<1, uniformly in actual pinned row strength ≤6β and span L. Consequently

    **E[||V^-1||_op^p | Y] ≤ E[(Σ_j ||row_j||²)^(p/2)|Y]
                          ≤ Σ_j E[||row_j||^p|Y] ≤ C_p.**         (2)

No determinant-volume division by a random matrix norm, no conditional bound on positive thermal norms or true defect moments needed. This is stronger than v64 unconditional tangent inverse p<1 (where ||V|| moments were used); still only p<1 for four singleton returns. All norms and spans invariant under simultaneous orthogonal endpoint gauge isometries.

## 2. Twelve returns in three independent conditional frame groups

Use a genuine nonwrapping flat old exterior layer outside a nonsaturated spatial face, with a spatial old q tangential to that face and its two spatial endpoints in the inward counterpart's tangential footprint. At any original Euclidean time t, take twelve parallel selected old spatial edges with same spatial endpoints at original times t+2,t+4,...,t+24. Return w_j follows temporal side links from the original tail to selected tail, the selected spatial edge, then inverse temporal side links to original head. These are actual finite rectangular paths, length ≤49 (and loop with q length≤50). Every edge lies in outer layer and has an inward parallel edge in a mixed normal plaquette; hence belongs to true S_R⊂E, no entering leaf. The private selected edges are τ-parallel spatial links at original time differences ≥2, so no elementary plaquette contains two. Temporal connector paths may overlap, but contain none of the selected spatial edges. Original time unbounded, no artificial time wrap. If q is temporal instead, use a genuine nonwrapping tangential spatial direction with at least 24 available steps inside face footprint and no shorter periodic adjacency; temporal-q example then needs this extra width. No arbitrary corner or small saturated-face coverage.

Fix Y as the entire original raw complement of all 12 selected edges, including q and all connectors. The actual finite DLR gives product of twelve selected one-link rows under Y; orientation and connector multiplications are fixed Haar isometries, so the w rows are true independent vMF under this same Y. Separate the twelve into three predetermined groups of four. Each independently yields its tangent V_i as in §1, with exactly the same conditional p moment (2). Define C=min_i ||V_i^-1||, choosing smallest index in a tie and ignoring singular groups (a.s. none). Given Y these three costs are independent; true conditional Markov bound and their independence give for L>0

    Pr(C>L|Y)≤min(1,(C_p L^-p)^3).

Thus for every a<3 choose p∈(a/3,1), integrate tail to obtain

    **E[C^a |Y] ≤ C_a,   0<a<3.**                              (3)

In particular **conditional inverse-square cost is uniformly bounded**. This holds even with arbitrarily nonaligned or weak true pinned staple directions; no unconditioned frame norm or source-tilt logarithm enters. For larger fixed numbers k of groups and genuine longer original-time/spatial return strips separated by two, same proof gives a<k, with geometric cost O(k) offsets, no assertion a fixed-size frame covers arbitrary sites. Conditional product remains only given the full original raw complement Y. Related eight-return adaptive-pivot determinant improvement uses shorter geometry and is not an additional serial gain.

Chosen frame and cost depend only on its actual returns, not q; all known given E minus q. Selection and C invariant under actual endpoint gauge rotations. The exact v64 scalar trace coordinates a_j=q·w_j, b_j=β(a_j−a_1(w_1·w_j)) reconstruct √βP_1q via (V_i^T)^−1b, q=a_1w_1+β^-1/2(V_i^T)^−1 b. Thus at fixed frame and radial coordinate a_1, true invariant trace coordinate perturbation has thermal tangent inverse cost C. Actual bounded (≤50-link) cycles, not arbitrary synthetic frame.

## 3. Actual source-weighted inverse-square and recent-shell refinement

Use actual outgoing old exterior B_old, enlarged B with S_R∩B empty, E=B∨S_R. F centered canonical neutral source, f=P_EF=P_BoldF, g=P_BF, r=f−g, D=||r||², J=||g||². Frame cost C is E-measurable; g∈L²(Y) because B retained, and original F∈L²(Y) by source halo. In particular (3) implies **actual surviving source tilt**

    **E[g² C^a]≤C_a J**, for all a<3.                            (4)

When J>0 this is uniform under the actual density g²/J, not an arbitrary tilted law. If J=0 left vanishes. It does not assert that the actual local innovation is substantial.

For canonical r, conditional Jensen P_E(F−g)=r and nonnegative E-measurable C^a yield E[r² C^a]≤C_a ||F−g||²=C_a(D+H) as expected. There is a local strengthening when actual earlier shell is separated: choose actual outgoing smaller cube at R−2, retaining old B_old in its exterior B_-, with full source halo and genuine geometry. Let f_-=P_{B_-}F. By established actual fixed spatial cross-section conditional Markov blanket (v60/v61; no physical mixing estimate), f_- is measurable on its entire earlier crossing shell at R−2, not arbitrary exterior B_- labels. Choose current flat return strip so all selected edges are in the exterior layer beyond this earlier crossing shell: in the nonsaturated normal direction the layer is at R+1 or its negative-side counterpart, whereas earlier shell is at most one outside R−2. This is true for the stated nonwrapping, inset face strip and earlier cube, not a general all-corner assertion. Thus f_- is Y-measurable. Set H_loc=||f_-−f||²=J_{R−2}−J_R≤H. P_E f_-=f by nesting E⊂B_old⊂B_-. For G either B or E with q and all 12 frame selected edges removed (retains B), f_G=P_G F is Y-measurable and D_G=||f−f_G||²≤D. Then P_E(f_-−f_G)=f−f_G, ||f_-−f_G||²=H_loc+D_G by actual nested conditional projection orthogonality. From (3) and conditional Jensen,

    **E[(f−f_G)² C^a] ≤ C_a (D_G+H_loc)**, a<3.                (5)

No division by D_G or J. Truncate positive weights first if necessary. For D_G>0 the actual probability tilt (f−f_G)²/D_G has tail of C bounded by min(1,C_a(1+H_loc/D_G)L^-a). Integrating at transition scale L≈(1+H_loc/D_G)^(1/a) gives, for 2<a<3,

    **E[(f−f_G)² C²] ≤ C_a D_G(1+H_loc/D_G)^(2/a).**          (6)

For D_G=0 left zero. This uses the conditional inverse moment itself, no additional thermal norm/logarithm factor. If earlier-shell geometry does not hold, replace H_loc by true H using F directly, not the smaller unverified budget. Actual one-coordinate innovation V_q=Var(f|E minus q)≤E[(f−f_G)² |E minus q], since G⊂E minus q; C measurable there. Hence (5) and (6) apply to E[V_q C^a] and E[V_q C²] respectively. This is an actual local source-weighted cost upper. It remains not a lower of V_q/J.

## 4. Countable normalized frame selection without a size blow-up

For any finite or countable family of eligible frames, individual Y_i may overlap (NO cross-frame independence asserted). If weights θ_i are nonnegative B-measurable and Σ_i θ_i≤1, then θ_i is measurable in both E and each Y_i. Direct summation/monotone convergence of (4) gives

    E[g² Σ_i θ_i C_i²]≤C J,
    E[g² Σ_i θ_i 1_{C_i>L}]≤C_a L^-a J.

For all frames with the verified same earlier-shell separation and common G=B, the conditional Jensen proof also yields

    E[r² Σ_i θ_i C_i^a]≤C_a(D+H_loc),
    E[r² Σ_i θ_i 1_{C_i>L}]≤C_a L^-a(D+H_loc).

This includes B-adaptive choice of one frame among many and normalized external weights, without volume factor. It does not justify actual source-selected weights depending on the frame itself (apart from local independent groups in §2), counting every frame with unit weight, summing overlapping local innovations or asserting a source mass fraction. No independent exterior.

## Scope

Genuine actual uniform conditional thermal inverse moment above two with longer constant-size return paths, actual normalized surviving source tilt relative J and recent-shell refinement under true separated Markov support, no new law or assumed gap. Shared redundancy/vMF tube and v64 reconstruction mechanism counted once; this is an alternate conditional row-distance route and explicit weighted budget. Short/corner/degree-three/anchored/winding or temporal links with insufficient spatial strip not covered. Bounds are upper costs, not quantitative canonical exposure/variance lower, neutral low-positive or physical cumulative D/J and q>3 remain unresolved. No J/A_h floor, cap/hidden/continuum or mass-gap claim, no training or Lean. Independent review requested.
