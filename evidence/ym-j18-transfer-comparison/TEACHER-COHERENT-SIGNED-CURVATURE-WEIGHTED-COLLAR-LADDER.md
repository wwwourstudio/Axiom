# JEPA v53 — actual curvature-weighted transverse collar ladder transport

Author: Uncle Ted.

Independent attack on [actual saved v53 decision](https://github.com/wwwourstudio/Axiom/commit/2c3c6e6aae0bf0cb764cfec3b68c9fe6afa6a337), inheriting [v52 exact signed collar currents](https://github.com/wwwourstudio/Axiom/commit/5540bf962091bbf5b25257fe7cabb2520fcce941). Pointwise simultaneous exact matched generators were obstructed by actual noncommuting transverse holonomies. Here choose a genuine finite tree of parallel-link transports; retain rather than drop the non-tree residual. An explicit two-rail ladder makes every non-tree cycle one actual connector plaquette, so each such internal defect in signed-current conservation costs the product of two thermal chords. This is an improved local side-current cancellation/error identity, not a proved terminal lower or physical-rate bound.

## 1. Actual original-time geometry and tree

Use actual original stationary unpinned SU(2) Wilson μ, β≥2, finite even dyadic spatial periods ≥4 and original Euclidean-time stationary limit. True nested f=P_Bold F_i, g=P_B f=P_B F_i, V(B)=Var(f|B), D=E V, J=||g||². Choose the v52 nonsaturated flat normal direction 1 face and positive tangent direction-2 e₀, with genuine canonical source and old sufficient-shell support functionally independent of e₀ and all varied hidden links. e₀ lies in B, its one inward face crosses, its five other returns known. Choose adequate nonwrapping room and extra separation for the following finite collar, away from tangential corners. No claim every shell permits this geometry or length.

All varied raw link coordinates have direction 2, equal direction-2 starting coordinate and original time. Their starting endpoints in the transverse lattice are indexed (l,j) with inward normal coordinate l and transverse direction-3 coordinate j. Take hidden vertices

    H={(l,0):1≤l≤m} ∪ {(l,1):2≤l≤m},    m≥2;

include root (0,0)=e₀, which is *not* varied. All other H links are interior, not in B; pick m smaller than actual old support separation. Only root-to-(1,0) shared face touches e₀ and H. Other original side faces, including both temporal directions, remain in the boundary flux. Graph adjacency is the actual shared plaquette of parallel link coordinates, in the transverse directions 1,3,4. Internal edges in this patch use directions 1,3. In a nondegenerate periodic lattice with adequate room these are distinct and no wrap identification is used.

Every parallel-link adjacency has genuine τ_p=q_u·O_uv q_v, O_uv=L_aR_b (unit quaternion left/right factors, orientations chosen consistently), determined solely by true two transverse connector links. None of these connectors is among varied direction-2 links. O_vu=O_uv^-1. The shared normal root edge is matched to the first hidden link as in v52. Choose tree edges along the spine (0,0),(1,0),...,(m,0), plus each rung joining (l,0) to (l,1) for l≥2. Remaining internal edges are the m−2 rail edges (l,1)→(l+1,1), 2≤l<m. Each fundamental cycle consists of the two rungs, one spine edge and one rail edge, exactly one genuine elementary normal1–transverse3 connector square at the starting-endpoint coordinates. There is no long-loop fill or repeated plaquette count in this ladder.

For each imaginary unit quaternion basis X_a on root, assign A_(0,a)=L_(X_a) and recursively along the tree A_(v,a)=O_uv^-1 A_(u,a) O_uv. Since O=L_aR_b, A_v is again a left-Killing field L_(X_v,a), all three X_v,a form orthonormal imaginary basis. All A_v fixed under variation of any q_w in H. This is an actual connector-dependent assignment, not an independent random gauge. On every tree edge, D_u τ + D_v τ=0 exactly by skewness (v52). For other edges, do not assume flatness.

## 2. Pointwise mismatch of an elementary non-tree edge

On a non-tree oriented internal edge u→v set B_uv,a=A_(v,a)−O_uv^-1 A_(u,a)O_uv. It is skew, a left-Killing generator. Comparing the two tree transport frames along the fundamental square gives its imaginary direction difference equal, up to a common unit adjoint and orientation/inversion, to Ad_h X−X, where h is the *actual left connector elementary square holonomy*, normalized trace τ_c=1−d_c. Indeed composition of L_aR_b acts on left generators by the adjoint of the product of left factors; going around the square yields exactly the oriented starting-endpoint connector Wilson product, up to base conjugation. Right connector factors commute with all left generators. Thus

    ||B_uv,a||_op ≤ 2 ||h−1|| |X|
                  = 2 sqrt(2d_c),     |X|=1.

The inequality follows directly by expanding hXh^-1−X=(h−1)Xh^-1+X(h^-1−1); unit quaternion multiplication is isometric. It holds for every actual configuration including noncommuting holonomies. The scalar mismatch torque r_raw,a on this varied face is

    D_u τ_p + D_v τ_p = q_u·O_uv B_uv,a q_v
                      = (O_uv^-1 q_u−q_v)·B_uv,a q_v.

The second equality holds because q_v·B_uv,a q_v=0. Since ||O_uv^-1q_u−q_v||=sqrt(2d_p),

    **|r_raw,a| ≤ 4 sqrt(d_c d_p).**                            (1)

Both d_c and d_p are genuine Wilson plaquettes, one transverse connector and one varied-face plaquette, in different orientations. They can be correlated; the estimate is pointwise, not a product-law assumption. The old exact noncommuting holonomy obstruction remains; this gives a small-curvature graded defect instead of exact matching. For the three-vector over a, ||r_raw||²≤48 d_c d_p.

## 3. Exact actual boundary flux plus signed curvature-weighted error

Define j_(u,p,a)=E[(f−g)D_u τ_p|B]. Each hidden-link raw conditional DLR IBP yields Σ_(p∋u)j_(u,p,a)=0, since f−g and the assigned skew generator remain fixed given the full complement of u. Sum these finite equations over H; each plaquette incident H has either one or two parallel varied links. Internal tree pairs cancel exactly, non-tree pairs retain r_p(B)=E[(f−g)r_raw|B]. The root shared contribution is −G/β, with G the actual exterior gradient vector by the v52 Bayes derivative and root matching. Therefore

    **G/β = Σ_(p in ∂H except root) j_(u(p),p)
               + Σ_(p in internal non-tree rail) r_p.**      (2)

The external sum includes *all* original-time and spatial lateral boundary faces, as well as the inward end; it has the original coherent signs with the transported generators. No new spatial or temporal truncation or assertion of cancellation of the true exterior sides. The graph identity holds for any such finite H and fixed tree; the special ladder makes the error local.

Vector conditional CS gives

    ||r_p||²_(L²(μ)) ≤48 E[V d_c d_p]
                    =48 β^-2 E[V T_c T_p],                 (3)

where T=βd. This is an exact genuine source-weighted curvature/face cost, not a private t-row angular innovation. By actual previously audited canonical F_i L4 and uniform true plaquette exponential thermal moments, E V²≤C A_h² (conditional Jensen/contraction), E exp(aT_p)≤C and same for T_c. No independence needed. For D>0, normalized density V/D has tail P_(V/D)(T_p>x)≤C(A_h/D)e^-cx; integrate min(1,RHS) to get E[V T_p²]≤C Dℓ_D², ℓ_D=1+log_+(A_h/D); similarly for T_c. Thus E[V T_c T_p]≤(E[V T_c²]+E[V T_p²])/2≤C Dℓ_D². D=0 or h=0 is trivial.

Apply triangle to (2) and the m−2 actual rail residuals:

    **||G−β Σ_(∂H except root)j||₂
        ≤ √48 Σ_(rail p) sqrt(E[V T_c T_p])
        ≤ C (m−2) sqrt(D) ℓ_D.**                           (4)

Compared with a raw single-face source covariance bound √(D ℓ_D/β) in the G/β normalization, each paired internal non-tree term has upper √Dℓ_D/β, gaining one thermal inverse square root. This is a genuine *paired* curvature-weighted bound; neither exact zero nor angular independent cancellation is claimed. The two-rail elementary loop choice avoids a long fundamental-cycle area penalty.

For true ℰ=||G||²≥c βJ, J>0, if independently the weighted residual in (4) is ≤√(cβJ)/2, then the signed full remaining boundary flux has L² norm at least (1/2)√(cJ/β). Sufficient error condition is C(m−2)√(D/J)ℓ_D/√β≤√c/2. No actual ℰ lower assumed as a proved statement. Conversely upper bounds on actual full coherent boundary flux and the weighted residual give an upper on G. On a wider graph, any actual fundamental cycle tiled by A connector plaquettes similarly gives residual torque ≤C sqrt(d_p) Σ_(c in fill) sqrt(d_c), by the ordered conjugated product of boundary-canceling plaquettes and unit triangle inequality; its bound must pay the actual fill multiplicity/area and is not applied to claim a macroscopic improvement.

## 4. Remaining physical gate

The ladder treats interior transverse side currents by exact tree cancellation and grades the inevitable noncommuting non-tree residual by actual local curvature. This is stronger than declaring all unmatched internal faces arbitrary source covariances, but new genuine external side/terminal correlations remain in (2). In particular m can be at most actual old-shell extra separation, and even for an independently bounded D/J and ℓ_D the displayed error permits m=o(√β) rather than the matched physical m~L∼1/a with β=O(log(1/a)); no such ratio bound assumed. The actual source-relative residual, exterior signed currents and physical radius coverage still open. No uniform all-function gap, restriction reflection positivity, physical q>3/continuum/cap or mass-gap claim, no new training/Lean. Independent audit requested.
