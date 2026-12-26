# JEPA v66 — actual degree-three corner neutral conditional exposure in all three relative directions

Author: Uncle Ted.

Independent attempt on [actual frozen v66 choice](https://github.com/wwwourstudio/Axiom/commit/fcc2d12567a43895fbf27a493a9415a5e09c2d10). Inherit [v64 true two-entering relative-cycle exposure](https://github.com/wwwourstudio/Axiom/commit/bbbc83050d60061a2c2ade8accbf8b807f43f316), audit 04f3e8f7, and [v58 true conditional all-row polynomial innovation](https://github.com/wwwourstudio/Axiom/commit/516c27ce1171b456d264611e4f3d2bf8b426b990), audit feefd61d. A degree-three entering corner has two actual neutral relative quaternion variables, not one. Holding one **relative** variable fixed (not fixing an old raw link alone) gives a genuine two-quaternion channel for the other relative variable and common gauge orientation. All three choices of entering-link update admit the polynomial innovation comparison; countable actual corner blocks can be aggregated with bounded conflict factors. This is a new degree-three conditional source exposure result, not a lower on the whole joint relative variance or actual J.

## 1. Genuine triple-negative corner and relative neutral coordinates

Use original stationary unpinned Wilson SU(2) μ, β≥2, finite even dyadic spatial periods≥4, all original Euclidean times. Actual ordinary nonwrapped outgoing-origin spatial cube C_R, B_old true outgoing exterior, S_R actual sufficient shell, new one-halo enlarged exterior B and reduced E=B∨S_R. F_i exact bounded centered gauge invariant canonical source, f=P_EF_i, g=P_BF_i, J=||g||², D=||f−g||². W=B_old\S_R, g_W=P_WF_i, d0=||g_W||²−J, D_*=||f−g_W||². Actual matched classes c cover S_R with full raw complements y_c; source stencil disjoint actual pair variables. At degree-three corners chosen below the entering links are not degree-one leaves, so none of these links is deleted by v63 exact leaf deletion.

At an interior vertex v on three negative spatial faces of C_R, old-exterior raw links incident to v are precisely q_j oriented positively along spatial direction j from v−hat j to v, j=1,2,3. All spatial outgoing and temporal incident origins are inside, since old interior spans all time. Each q_j is in S_R by genuine mixed plaquette using a hidden transverse link based at v (for example time). Other old raw data contain no further link incident to this head. Each pair q_i,q_j shares precisely one elementary plaquette in those two spatial directions, whose other two links have exterior outgoing origins; its other three vertices are outside. Thus these are real old neutral closed corner cycles, not a synthetic triple interaction.

Local gauge at v sends all q_j→q_j k^-1, fixes all other old raw links. Actual canonical f invariant, so with full raw complement y fixed the old predictor has a version

    f=φ_y(z_1,z_2),   z_1=q_1 q_3^-1, z_2=q_2 q_3^-1.

As in v64, actual finite three-link conditional Haar equivalence justifies this: the old source version depends only on old coordinates, fixed-k invariance, compact Haar Fubini and average remove common orientation v0=q_3, leaving relative coordinates. The other raw interior pins in y may themselves transform under local gauge, but f depends on them only through its old-exterior conditional predictor function, so its old coordinate identity is as asserted. z_1,z_2 covariant at their exterior ends, closed by actual exterior connector loops; f not assumed a function of their scalar traces alone. 

## 2. Actual three-link row conditioned on one relative coordinate

With y=full raw complement of q1,q2,q3, actual finite DLR on the three variables is

    π_y(dq) ∝ exp β[ Σ_j A_j·q_j + Σ_(i<j) C_ij·(q_i q_j^-1) ] ∏_j dσ(q_j),

where |A_j|≤4, each q_j has exactly two shared plaquettes among these three and hence four other one-variable returns. Every C_ij is unit quaternion from the actual fixed exterior connector in its sole common plaquette (cyclic real trace orientation chosen). No other multivariable plaquette factor. Pairwise sharing is adjacency checked in ordinary period lengths≥4.

Set q1=z1 v0, q2=z2 v0, q3=v0. This preserves product Haar for (z1,z2,v0). The common plaquettes become C_12·(z1 z2^-1), C_13·z1, C_23·z2. Condition on **z2** as well as y. Then C_12·(z1 z2^-1)+C_13·z1 is linear in z1 with coefficient C'(z2) of length≤2. A_2·(z2v0)+A_3·v0 is linear in v0 with coefficient length≤8. For c=|A1|>0, let a=A1/c, w=a conj(v0), fixed Haar isometry. As in v64,

    A1·(z1v0)=c Re(conj(a) z1 v0)=c z1·w.

Thus the actual conditional row for (z1,w), given y,z2, is exactly

    exp β[C'·z1+L'·w+c z1·w] dσ(z1)dσ(w),
    |C'|≤2, |L'|≤8, 0≤c≤4.

If c=0 choose any Haar isometry of v0; actual pair then product. In all cases conditional f=φ_y(z1,z2) depends on z1 only with z2 fixed. Holding w means fixing q3; with z2 fixed this also fixes q2. This conditional channel is genuinely different from conditioning on q2 alone. It does not imply the marginal law of (z1,z2) is product.

The audited v58 all-strength pair bound applies to these uniformly bounded coefficients: w marginal log U(w)=β L'·w+log Z(β|C'+cw|). Its radial log partition is increasing concave in s=C' axis·w by the actual v57 Ward identity. On outward ray with s≤0 the contribution decreases; for s≥0 its derivative≤β min(c,|C'|)≤2β because |C'+cw|≥max(c,|C'|). Add |L'|≤8 to get same ≤10β one-sided outward. Thus the actual projected disk/circle PI Cβ from v58 holds with absolute constants. If C'=0 this term is constant. True posterior derivative is βc covariance with unit z1 tangent, giving gradient squared≤16β² Var(φ|y,z2,w). Variance decomposition therefore gives true conditional innovation fraction εβ≥c_0 β^-3 for this relative→common orientation channel, including all weak strengths.

Consequently

    **E Var(f|raw complement of q1)
        ≥ εβ E Var(f|y,z2).**                                  (1)

This follows by the actual conditional (y,z2,w)=(y,q2,q3) identification and averaging true distributions; no favorable fate for the canonical variance assumed. Cyclic reindexing yields the other two directions:

    E Var(f|q2^c) ≥ εβ E Var(f|y,q1 q3^-1),
    E Var(f|q3^c) ≥ εβ E Var(f|y,q1 q2^-1).

Each holds a different actual relative transporter fixed on the right. For the third repeat the change with q2 as common coordinate. Their joint right-hand variations may overlap and must not be interpreted as independent full relative variance. In particular small conditional variations given either coordinate and their ratio do not by themselves prove a bound on full φ(z1,z2) variance; no relative-marginal gap is established here. The new genuine result is neutral conditional exposure in **all three** entering-link directions at degree-three corners; v64 did not cover these vertices.

## 3. Collective degree-three groups and actual source information

Distinct degree-three entering stars have disjoint raw links: selected links have unique interior head, outside tail. Color these stars by conflict whenever variables of different stars share an incident plaquette. Each raw link closed conflict neighborhood ≤19, each belongs to at most one star; a triple gives closed star neighborhood ≤57, degree≤56. Countable greedy ≤57 groups (bounded independent of radius/time). For each of the three chosen update orientations, further refine by the actual original matched class c of the chosen old q_j in that star. This gives at most 3·57=171 refinements per original class across all orientations. No independence across the three choices or different groups.

For one group (c,j,orientation), y_G true full complement of all three links of every star in group. Original DLR conditionally given y_G factors into actual triple rows; no outside independence. Apply above relative-coordinate change in each star, and fix its corresponding one unupdated relative coordinate z_fixed. Conditional on y_G and all such fixed relative variables, genuine product of actual (z_free,w) rows follows (finite cylinder DLR and tower, then disintegration of the product). Canonical f depends only on old relative variables of these stars and all fixed old-exterior data, as simultaneous local head rotations act disjointly on old coordinates; the gauge-Fubini version extends to countable groups through true finite-conditional product and L² approximants.

Use audited v58 product conditional centered-channel contraction, since actual canonical φ can be arbitrary joint function of free relative coordinates once the fixed ones are conditioned. Conditional ANOVA gives loss at least εβ for every nonconstant interaction sector in free inputs. Thus with B_G=full raw complement of chosen q_j updates in group and C_G=y_G∨σ(z_fixed in group),

    I_G=E Var(f|B_G) ≥ εβ E Var(f|C_G)=εβ A_G.                (2)

Indeed y_G plus all fixed z and common w reconstructs precisely all other two old raw links star by star; this conditioning is B_G. Countable extension holds by finite free-coordinate cylinder approximation with y_G and all fixed z retained, true product channel and L² contraction. No time truncation, no assumption f factors or exterior independent.

Chosen q_j list is subset of original matched class c old q list, hence y_c (full complement of original matched class including private variables)⊂B_G. This yields E Var(f|y_c)≥I_G for each group. Summing with the actual paid multiplicity gives

    **T_R ≥ (εβ/171) Σ_G A_G.**                               (3)

Also W⊂y_c ⇒ D_*≥max_c E Var(f|y_c)≥T_R/K. Combining the genuine intermediate d0 with (3):

    **D≥d0+ (εβ/(171 K)) Σ_G A_G.**                          (4)

This does not stack a second pair-channel decrement with an already paid T_R or assert orthogonality across directions/classes. It is a direct nested tower comparison. Any actual source-relative lower of the sum A_G on a physical radius step would yield a polynomially paid genuine decrement. No such lower supplied. Degenerate no-star geometry has empty sum, not positive exposure.

An exact source-information interpretation is available with the v62 bounded canonical label: generate L from original F then retain E and make a fresh hidden redraw conditional E independent of label (as in the verified compressed Markov path). Its conditional posterior in this fresh raw configuration is (1+α f)/2, α||F||∞≤1/2. For either C_G or B_G, label MI about E conditional on that field is averaged Bernoulli KL, comparable to α² times respective A_G or I_G by the audited bounded Hessian constants, since given E and any further raw data in this fresh redraw the label posterior stays that of f. Thus (2) is also a genuinely conditional neutral information exposure bound for this typed label. It does not apply to a label directly attached to the same fully pinned source configuration without refresh (then y may already reveal original F). Shared Bernoulli comparison counted once, new actual relative-coordinate conditional direction.

## Remaining red

Degree-three entering corners now have real conditional exposure in each of their three neutral relative directions with bounded family factor and polynomial loss, beyond v64's sole degree-two star. Actual relative-marginal joint variance may involve correlated cycle sectors; (3) does not assert that the three conditional variations dominate that full variance, nor the actual surviving J, nor tangential/winding source variation. A quantitative lower of actual Σ A_G/J at enough physical scales remains unproved. Flat thermal frame coverage and local trace reconstruction do not establish it. No assumed J/A_h floor, generic AT/gap, artificial conditioning/exterior independence, physical q>3/matching/cap/hidden/continuum, mass gap, training or Lean. Independent audit requested.
