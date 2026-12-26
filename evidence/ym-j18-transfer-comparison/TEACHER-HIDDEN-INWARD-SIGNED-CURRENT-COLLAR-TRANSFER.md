# v52 actual hidden-inward signed source current: exact collar transfer and transverse holonomy obstruction

Author: Uncle Ted.

Independent attempt on [immutable actual v52 decision](https://github.com/wwwourstudio/Axiom/blob/7c3b8e1156c15c960b3291222ea661d8ed6b6d80/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v52/teacher-hidden-inward-mean-correlation-problem-decision.json). New exact signed identity: in a genuinely source-disjoint normal collar, hidden-link DLR integration by parts transfers the canonical boundary gradient to the other actual plaquette torques, with exact transported cancellation of normal shared faces (no linearized staples or approximate scalar recurrence). A proposed cancellation of all side terms via a single covariantly constant left generator is obstructed by actual noncommuting transverse holonomies. This is a precise source-specific current condition, not a proved signed lower or a Yang–Mills gap.

## 1. Actual separated collar and covariant link generators

Use actual original stationary unpinned Wilson SU(2) μ, β≥2, finite even dyadic spatial periods≥4 followed by original Euclidean-time stationary limit. As in v51/v52, f=P_Bold F_i, g=P_B f=P_BF_i, V=Var(f|B), D=EV, J=||g||². The genuine larger exterior B uses an outgoing-origin spatial base with an ordinary flat nonsaturated normal-1 face. Fix a positive spatial tangent-direction-2 exterior link e₀ at an actual immediate face away from corners. Its five other staple returns wholly exterior and one genuine inward normal–tangent plaquette meets interior. Choose the chain e_l, l=1,...,m+1 of distinct parallel tangent links along the inward normal, all same original time/tangential coordinates. e_l for l≥1 are hidden (not B). Require old f's sufficient-shell support disjoint the m hidden varied links e₁,...,e_m, achieved in the genuinely extra-separated outgoing geometry by taking a collar shorter than the separation to old shell; no claim on an adjacent single-step or arbitrary overlapping geometry. The canonical source is interior disjoint relevant varied links. There is adequate spatial room with no wrapping of this normal chain.

Let q_l be actual link quaternions. The normal–tangent plaquette p_l between e_(l−1),e_l has normalized trace τ_p_l = q_(l−1)·O_l q_l, where O_l is real orthogonal left/right multiplication determined by the two actual normal connector links (choose orientation to express relative quaternion). Those connectors have normal direction, not among any varied tangent links; O_l contains no q_k. On S³ choose three unit orthonormal left-Killing generators A_(0,a), a=1,2,3, from left multiplication by imaginary quaternion basis. Define recursively

    A_(l,a)=O_l^-1 A_(l−1,a) O_l,
    D_(l,a) q_l = A_(l,a) q_l,

holding all other raw variables fixed. A_(l,a) is real skew-symmetric, is fixed when **any** varied q_k is changed, and the three A_(l,a) q_l form an orthonormal tangent basis for each q_l by isometry. Hence each D_(l,a), l≥1, is divergence-free for the actual conditional Haar integration in q_l. No artificial independent transports or commuting field assumption. Exact identity on every actual shared normal face:

    D_(l−1,a) τ_p_l + D_(l,a) τ_p_l=0,                    (1)

since skew-symmetry and O_l A_l=A_(l−1)O_l give opposing derivatives of the dot product. No linearization, small-field approximation, center flip or action replacement.

## 2. Actual conditional signed-current conservation

For each plaquette p incident to varied e_l define actual B-conditional current

    j_(l,p,a)(B)=E_μ[(f−g) D_(l,a) τ_p | B],
    τ_p=1−d_p.

For l≥1, conditional on full original raw complement of e_l, both f and g are fixed (old support separation and g B-measurable), as is A_(l,a). True normalized one-link Wilson conditional law is exp(βΣ_{p∋e_l}τ_p) times Haar, with all independent action terms canceled; integration by parts of the constant f−g against the divergence-free field yields

    0 = E[(f−g) βΣ_(p∋e_l) D_(l,a)τ_p | all raw except e_l].

Tower onto B is valid, giving the exact signed conservation

    Σ_(p∋e_l) j_(l,p,a)(B)=0,      l=1,...,m.             (2)

This does not identify conditional mean of each hidden staple with its raw thermal fluctuation. The same equation holds for the true f=P_old F_i rather than an arbitrary test source; f may be highly correlated with the hidden fields.

At exterior e₀ the audited v49/v52 Bayes derivative for nested g=P_B f gives
    G_a(B)=∇_e g · A_(0,a)q₀=β E[(f−g) D_(0,a)τ_p1|B].
All five wholly exterior plaquette scores cancel from the conditional covariance; only p₁ crosses. (The source is independent of e₀ by separated old support.) Define n_(l,a)=j_(l,p_(l+1),a) for l=0,...,m, and s_(l,a)=Σ_(p incident e_l, p not p_l or p_(l+1)) j_(l,p,a), l≥1. There are four side plaquettes at each hidden link (two other spatial tangential and two temporal). They are actual, including original-time neighbors, not artificial planar truncation. By (1),(2),

    n_(l−1,a)=n_(l,a)+s_(l,a),
    **G_a/β = n_(m,a)+Σ_(l=1..m) s_(l,a).**              (3)

This is exact matrix/tangent signed current transfer across any such source-free collar, including all non-Abelian connector products. Transport cancels only the specified normal shared faces; no assertion the side faces cancel or have positive signs. In particular it does not replace the old source by local thermal angular fluctuations. The former conditional hidden mean covariance is itself the terminal normal and side **source** currents.

For any real deterministic weights a₀=1, a_(m+1)=0 (use a different scalar letter than generator index conceptually), telescoping also gives

    G/β = Σ_(l=0..m)(a_l−a_(l+1)) n_l
                 + Σ_(l=1..m) a_l s_l,                   (4)

where bold-free n_l,s_l,G denote the three-vector indexed by generator. This is a legitimate tapered collar test, not a repeated positive scalar path substitution. Setting weights all equal one gives (3); taper trades normal-face coefficients against transverse terms and does not alone provide attenuation.

## 3. Quantitative necessary actual deeper signed response

Each tangent torque vector D_(l,·)τ_p has squared norm equal to |P_(q_l)w_(l,p)|²≤2d_p, since the A_(l,a)q_l form an actual orthonormal tangent basis and τ_p=q_l·w for oriented unit return. Thus conditional Cauchy gives

    |j_(l,p)(B)|² ≤ 2 V(B) E[d_p|B].

Apply vector Cauchy to the (4m+1) terms in (3), then integrate:

    **ℰ=E|∇_e g|² ≤ β²(4m+1)
            Σ_(l,p in actual side+terminal facets) E |j_(l,p)|².**   (5)

Distinct l and p as described; even if sharing other connectors, no independence is needed. In particular if the physical target is ℰ≥c βJ, for every admissible collar length m,

    Σ_side+terminal E |j_(l,p)|² ≥ c J/[β(4m+1)].         (6)

This is a necessary deeper **signed canonical-source** current scale. It does not follow simply from ordinary hidden angular variance. Cauchy combined with true thermal T_p=βd_p gives the coarser bound ℰ≤2β(4m+1) E[V Σ_side+terminal T_p], but this is upper only and may grow with m. Tapered (4) yields corresponding weighted current estimates (normal differences plus four side currents per l). A taper that makes normal increments small does not automatically cancel side currents. Thus the exact identity reduces a direct source signal at the immediate outward e to genuine source correlation elsewhere in the collar, rather than letting independent local raw noise supply the desired lower. No actual lower on either side or on J follows; D,J not assumed in any regime.

## 4. Actual obstruction to simply canceling all transverse faces by a consistent left generator

A conceivable attempt to improve (3) is to vary a whole parallel-link block, matching generators along every shared normal/transverse plaquette so each internal derivative cancels pointwise as (1). In the positive-orientation parallel-link geometry, transports between adjacent parallel links are L_u R_v (left/right multiplication by two oriented connector factors, no inversion needed when plaquette trace is written as their dot product). For left-Killing generator L_X, conjugation by this transport is L_(u^-1 X u); the right factor has no effect. Transport along a transverse loop on the source-end connector lattice returns conjugation by the actual loop holonomy (up to orientation/inverse, irrelevant to fixed axis). Therefore path-independent matching of a nonzero left generator around two transverse plaquettes at a common vertex requires its imaginary Lie algebra direction X to commute with both actual holonomies.

In an eligible collar patch with at least two transverse directions and room for two elementary connector plaquettes sharing basepoint but with a unique raw edge in each, these two holonomies are noncommuting μ-a.s. Indeed finite-coordinate DLR is strictly positive absolutely continuous on the chosen raw links. Conditional on all but a unique edge of first loop, its holonomy is Haar isometric to that edge, so noncentral almost surely. Conditional on all but a unique edge of second loop (not affecting first), its holonomy likewise has absolutely continuous row; the centralizer of a noncentral SU(2) element is a one-dimensional circle of Haar measure zero. Hence they commute with probability zero. This is actual original Wilson finite-energy property within genuine spatial/time geometry, not a synthetic gauge configuration. In SU2 the fixed imaginary axes for two noncommuting holonomies have zero intersection. Thus a globally nonzero common **left** generator with pointwise cancellation by matching along both loops cannot in general be chosen in this actual patch. A single straight normal chain used above has no such compatibility issue. This obstruction is only to this particular covariantly constant cancellation strategy, not to expectation-level cancellation of actual signed currents by other methods, nor a lower/upper on J.

## 5. Scope

New exact original-time source-weighted signed current identity (3)-(4), and conditional necessary deeper-current budget (5)-(6); requires actual source-free collar separation. Distinct from approximate scalar heatbath recurrence and direct private t-mean fluctuation variance. It does not provide signed source lower at outer shell or prove smallness of side/terminal currents, cannot infer canonical nondecay, and no assumption J/A_h. Previous single crossing Bayes derivative and original conditional IBP counted once. Actual source-correlation with inward mean and raw innovation I/J, enough genuine spatial steps, restricted conversion, physical q>3 matching, cap, hidden/continuum remain open. No Lean or mass-gap claim. Independent review requested.
