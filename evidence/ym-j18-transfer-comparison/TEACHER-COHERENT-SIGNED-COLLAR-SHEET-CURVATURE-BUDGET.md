# v53 actual coherent collar currents: thermal curvature budget for transverse sheet cancellation

Author: Uncle Ted.

Independent attempt on [immutable actual v53 machine choice](https://github.com/wwwourstudio/Axiom/blob/2c3c6e6aae0bf0cb764cfec3b68c9fe6afa6a337/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v53/teacher-coherent-signed-side-terminal-current-problem-decision.json). New rigorous finite-strip estimate: approximate cancellation of interior side currents of two or more genuine parallel collar chains, where non-Abelian transport mismatch is controlled by actual transverse connector ribbon curvature and its product with the actual varied plaquette's own chord. In canonical source conditional covariance this yields a source-weighted error of order √Dℓ per unit ribbon depth in **gradient** scale (no explicit √β), distinct from either exact one-chain identity or individual path replacement. No source-relative lower or macroscopic strip decay proved.

## 1. Actual extra-separated strip geometry and coherent boundary direction

Keep original unpinned stationary finite dyadic spatial Wilson μ, β≥2, original Euclidean-time limit. Actual separated outgoing bases, old centered source predictor f=P_Bold F_i, new g=P_B f, J=||g||², D=E V, V=Var(f|B). Choose ordinary noncorner nonsaturated flat face normal spatial direction 1, tangent-link direction 2. At one fixed original time choose w≥2 neighboring parallel immediate exterior tangent links e_(0,k), k=0,...,w−1, contiguous along other spatial tangent direction 3. Take m≥1 hidden normal inward layers e_(l,k), 1≤l≤m, with the next terminal links e_(m+1,k) defined. Sufficient nonwrapping tangential/normal space and old/new separation: every hidden varied link e_(l,k), 1≤l≤m, outside actual old f support, and e_(0,k) outside it as in prior. No requirement that connector plaquettes avoid old support (their links not varied); no claim for arbitrary periodic seams or overlap. Normal and transverse connector links have directions 1 and 3, never among varied direction-2 links. Final time-neighbor side plaquettes are retained as perimeter terms; no time truncation.

For neighboring parallel tangent links e_i,e_j with chosen oriented connecting start-link U and end-link V, their plaquette normalized trace can be written τ=q_i·O_ij q_j with O_ij=L_U R_(V^-1) real orthogonal. Choice of orientation may reverse both trace products equivalently. A left generator L_X transports as O_ij^-1 L_X O_ij=L_(U^-1 X U), depending only on the start connector U. Use three orthonormal imaginary unit generators at exterior e_(0,0), transport along the exterior transverse row to e_(0,k) (actual exterior connectors, B-measurable), then down each normal column independently through actual normal connectors. Call the resulting skew matrices A_(l,k,a), a=1,2,3. They are left generators, fixed under variation of every selected parallel link, and give orthonormal tangent frames at those links. Exterior frames B-measurable, hidden frames may depend on actual hidden connectors, but still fixed in each corresponding raw conditional row. No gauge choice or guessed common covariant direction throughout a curved sheet.

For each exterior link define three actual signed gradient components G_(k,a)=∇_(e0,k)g · A_(0,k,a)q_(0,k). The coherent boundary vector in common transported frame is
    𝒢_a=Σ_(k=0..w−1) G_(k,a).
We study this genuine coherent sum, not assume its norm equals or dominates sum of individual squared gradient norms. It may cancel. Actual v52 conditional Ward one-chain identity [5540bf96](https://github.com/wwwourstudio/Axiom/commit/5540bf962091bbf5b25257fe7cabb2520fcce941) applies on every column because old f source support avoids all varied hidden links. It transfers each G_k/β to terminal normal and four side signed currents per hidden link. Shared identity counted once.

## 2. Interior transverse face mismatch is an actual connector ribbon curvature

For a transverse shared plaquette p_(l,k) between hidden e_(l,k), e_(l,k+1), 1≤l≤m, 0≤k≤w−2, let O=O_(l,k)^trans. For fixed generator a define actual raw coupled torque

    R_(l,k,a) = D_(l,k,a) τ_p + D_(l,k+1,a) τ_p
              = q_(l,k) · M_(l,k,a) O q_(l,k+1),
    M_(l,k,a)= O A_(l,k+1,a) O^-1 − A_(l,k,a).

M is skew; if the generators were perfectly transverse transported, M=0. It is determined entirely by actual start connectors of directions 1,3. In this strip, compared routes to the right hidden generator are: from exterior start root along top to column k+1 then down normal column, versus along top to k then down and across at depth l. Their common top path up to k cancels; difference is the actual width-one depth-l rectangle of start connectors. It is filled by l genuine elementary connector plaquettes in the normal-transverse (1,3) plane. Let their true defects be d^c_(r,k), r=1,...,l. None uses a varied direction-2 link. No wrap or duplicate face in this eligible strip.

For unit quaternion parallel transporter products along these two actual routes, path replacement through each elementary connector plaquette changes chord by sqrt(2d^c_(r,k)); surrounding products isometries, so total route chord difference ≤Σ sqrt(2d^c). Conjugating a unit imaginary generator changes it by at most twice the chord difference. Consequently operator norm of M≤C Σ_(r≤l) sqrt(d^c_(r,k)), without commuting holonomies. As M skew, (O q_(l,k+1))·M(O q_(l,k+1))=0. Thus the coupled torque has the stronger product bound

    **|R_(l,k,a)| ≤ C sqrt(d_(p(l,k))) Σ_(r=1..l) sqrt(d^c_(r,k)).**  (1)

The extra actual varied-face chord comes from the skew mismatch and q_i·Oq_j=1−d_p; it would be lost if one only used a norm of mismatch. This addresses the prior noncommuting-holonomy pointwise obstruction: exact transverse cancellation generally fails, but its thermal defect is quantitatively controlled. No assumption of a common axis, no linearized connection or independent plaquette law.

## 3. Actual source-weighted curvature error in gradient units

Write scaled marks T_p=β d_p and ̅T^c_(l,k)=l^-1 Σ_(r≤l) β d^c_(r,k). From (1) and finite-sum CS,

    R_(l,k,a)^2 ≤ C l² T_p ̅T^c_(l,k) / β².

Thus actual B-conditional signed error ε_(l,k,a)=β E[(f−g)R_(l,k,a)|B] obeys

    ||ε_(l,k,a)||²_(2,μ) ≤ C l² E_μ[V T_p ̅T^c_(l,k)].

This uses conditional CS on true source residual V, not an unweighted curvature amplitude. Prior actual original-time defect moments give uniform E exp(a T_p)≤C and, by Jensen over the finite visited connector faces, E exp(a ̅T^c)≤C, regardless l (no independence needed). Holder with smaller a gives uniform exponential moment of T_p+̅T^c. With the actual canonical V moment bound ||V||_s≤C_r s⁴A_h and EV=D, the inherited source-weighted tail argument gives E[V(T_p+̅T^c)^2]≤C_r Dℓ², ℓ=1+log_+(A_h/D), D>0. Zero D all currents zero. In detail for a nonnegative mark K with uniform exponential moment use Holder at p comparable to 1+threshold to obtain E[V1_K>t]≤C_r A_h(1+t)^4 e^-ct, and integrate normalized min(1,RHS/D) at split Cℓ; this gives fixed-order weighted moment. Hence

    **||ε_(l,k)||₂ ≤ C_r l √D ℓ**,                       (2)

where three-vector includes all generator a. No explicit √β; the two actual thermal chord factors canceled β. This only bounds the internal transverse-pair residual, not an individual side current. Compare ordinary single torque β E[(f−g) D_e τ_p|B], whose norm is at most C√(βDℓ) by one chord. The relative size of the new bound depends on l, actual D/J, ℓ.

## 4. Exact sheet identity and aggregate conditional cost

Sum the actual v52 column current identities in the specified transported frames. Internal side faces in direction 3 are shared by two neighboring varied links. Group their two derivatives into R_(l,k) exactly above. Remaining side terms are the two outer width-edge transverse facets at each layer and **all** forward/backward temporal side facets for every column; terminal normal faces at depth m also remain. Denote sum of their actual conditional signed currents (before β) by 𝒥_perim (includes terminals). Thus the true coherent boundary gradient satisfies

    𝒢 = β 𝒥_perim + Σ_(l=1..m,k=0..w−2) ε_(l,k),

and by (2)

    **||𝒢−β𝒥_perim||₂
         ≤ C_r (w−1) m(m+1)/2 √D ℓ.**                    (3)

This is finite deterministic strip, no exponential branch count, exact source and original time; shared faces counted as paired currents, external temporal faces not omitted. For normalized coherent sum 𝒢/√w, divide right side by √w. If independently the actual coherent boundary norm≥c√(β J) (or same target for normalized sum) and this error fits half that norm, coherent perimeter+terminal signed norm must be at least c√(βJ)/2. Conversely a genuine coherent perimeter-source lower with paid curvature error supplies boundary norm. Neither lower nor actual budget is established. At m or w growing on physical scale, (3)'s triangle sum may be far too severe; no cancellation of these curvature remainders has been proved.

A further exact caution for attempts to sum arbitrary signs across columns: let bounded B-measurable weights a_k be constant down the columns, so hidden conditional IBP remains valid. The internal shared face now contributes
    a_k R_(l,k) + (a_(k+1)−a_k) D_(l,k+1)τ_p
instead of only curvature residual. Since a_k and difference B-measurable, corresponding signed source error norms are bounded by
    C_r ||a_k||∞ l√Dℓ + C_r ||a_(k+1)−a_k||∞ √(βDℓ).
The second term uses the actual one-face tangent norm ≤sqrt(2d_p) and weighted first moment. This exposes why arbitrary adapted per-column signs do not get interior cancellation for free: exact extra jump terms are present, and available upper has ordinary √β scale. This is not lower on those jump terms; expectation cancellations possible. Smooth deterministic spatial taper may lower jumps, but its genuine source-weighted coherent signal and side/time estimates remain unknown. No assertion coherent sum controls full Σ||G_k||².

## Scope

Actual new thermal curvature cancellation estimate for genuine finite coherent strip of source-disjoint hidden links, building on prior exact one-column currents but not repeating them as serial gain. Noncommuting connector holonomies need not yield large actual mean torque: their effect is controlled by the true product of connector and varied-face defects in (1). The resulting source-weighted residual cost (2)-(3) gives a legitimate finite-strip approximation and precise limitations, not a lower of canonical boundary/terminal current or physically cumulative attenuation. No assumed J/A_h, D/J or uniform ℓ, no generic model substituted for Wilson. Genuine matched physical q>3, temporal/perimeter overlap, all required restricted response conversion, continuum/hidden/cap remain red. No Lean merge, training, or mass-gap claim. Independent review requested.
