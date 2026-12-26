# JEPA v54 — actual old-source derivative in extended collar and conditional score energy

Author: Uncle Ted.

Immutable [actual v54 decision 5730c512](https://github.com/wwwourstudio/Axiom/commit/5730c5120e9efa056c612431844867d33542f0a1). Independent direction: where a true normal collar reaches the **old sufficient shell**, keep the actual derivative of the canonical old predictor in the hidden DLR integration rather than incorrectly declare the collar source-free there. A separate proper-shell score projection detects the resulting conditional old-gradient energy by source-aligned coefficients without coherent cancellation or logarithmic thermal penalty. This is a genuinely source-specific direct decrement criterion, not a proof the required projected old-gradient fraction is nonzero uniformly. Distinct from source-free adaptive graph taper/Fisher projections, and shared prior skew-current identity counted once.

## 1. Actual extended geometry, old posterior regularity

Use original stationary unpinned Wilson SU(2) μ, β≥2, actual finite even dyadic spatial periods≥4, ordinary nonwrapping flat nonsaturated face and all original Euclidean times. True nested outgoing-origin exteriors B⊂B_old, exact centered canonical F_i, f=P_Bold F_i, g=P_B f, D=E V=||f−g||², V(B)=Var(f|B), J=||g||². The new exterior root e₀ is genuine flat tangent direction2, with one inward crossing normal1 plaquette, other five fully B exterior. Old f has no coordinate dependence on e₀ by actual separation. Start normal collar e_1,...,e_m of genuine hidden parallel links, all outside B, normal connectors not varied. In contrast to §1 of the [v52 source-free collar](https://github.com/wwwourstudio/Axiom/commit/5540bf962091bbf5b25257fe7cabb2520fcce941), one can now extend to an actual old exterior crossing link e_l∈B_old\B where f can depend on its coordinate. Do not assert every geometry permits a long collar or that its old sufficient shell support has just one layer. The selected derivative terms are retained at **all** such varied old-shell links, zero only where coordinate disjointness is actually known (e_l∉B_old is sufficient). No varying the actual canonical F_i local stencil in this construction; require these old exterior links disjoint it. As in earlier true one-coordinate Bayes lemma, f=P_Bold F_i then has a smooth version in each such old exterior link holding the remaining old exterior fixed, from the genuine uniformly positive finite DLR row at fixed β and bounded F_i; differentiate its positive posterior quotient (including full countable actual hidden history), bounded derivatives at fixed β. On a truly f-disjoint link f is constant in the corresponding row. Hence IBP in every selected hidden link is legitimate, even though at old-shell links f need not be constant.

For actual shared face between two consecutive parallel links write τ_p=q_(l−1)·O_l q_l, actual orthogonal left/right connector transform (normal connectors not any varied tangent links). Starting with three unit orthonormal imaginary left generators A_(0,a), transport A_(l,a)=O_l^-1 A_(l−1,a)O_l. These are held fixed under any varied q_l (depend only actual nonvaried connectors, and may depend on B). D_l denotes the three left-Killing derivatives. Exact opposing face derivatives hold under matched transport, as in v52. If desired one may root-align pointwise using B-measurable x=G_0/|G_0| (zero at zero) in generator labels; all hidden variations still hold x fixed. This is tangent pairing at root, not integrating by parts or differentiating an adaptive exterior coefficient.

## 2. Exact extended collar with actual old-source derivative term

For genuine p incident to e_l, define actual B-conditional signed currents j_(l,p)=E[(f−g) D_l τ_p|B]. Write s_l sum of four side face currents, n_l=j_(l,p_(l+1)) for normal inward face, n_0 root outward gradient/β as prior Bayes derivative. At each hidden link l≥1, condition on its full raw complement Y_l. The actual normalized row density exp(β Σ_{p∋e_l} τ_p) and divergence-free held-fixed Killing generator give

    0 = E[D_l f + β(f−g) Σ_(p∋e_l) D_l τ_p | Y_l].

Here g is B-measurable and fixed in the varied row. The D_l f term genuinely appears; it is not dropped just because f is a predictor of an old source. Tower to B, define r_l(B)=E[D_l f|B]. Then

    Σ_(p∋e_l) j_(l,p) = −r_l/β.

Normal shared p_l gives opposite derivatives pointwise, hence

    **n_(l−1)=n_l+s_l+r_l/β,**
    **G_0=β n_m+βΣ_(l=1..m)s_l + Σ_(l=1..m)r_l.**          (1)

For deterministic taper λ_0=1, λ_(m+1)=0,

    **G_0=βΣ_(l=0..m)(λ_l−λ_(l+1))n_l
              +βΣ_(l=1..m)λ_l s_l +Σ_(l=1..m)λ_l r_l.**  (2)

This is exact signed source-current transfer including the *actual old gradient*; if all links source-free then r_l=0 and it reduces to the shared previous identity. It does not manufacture a source term at a hidden link outside f's support. Every temporal face along the normal chain retained; no physical-time iteration or artificial conditional independence.

The coherent old derivative R_old=Σ λ_l r_l is a new actual candidate source signal if the extended collar hits old sufficient-shell coordinates. If a selected old exterior frame uses only connectors in B_old (e.g. normal path from new outward face down to ordinary old outward face, with origins still exterior to old base), then R_old terms are genuine conditional projections of old boundary gradients in actual transported frames. For arbitrary deeper paths with connectors outside B_old, they remain the exact projected directional derivatives defined above, not assumed an old B_old-fixed frame. Aligning root G with R_old pointwise using B-known coefficient is legitimate because coefficients have no hidden derivative. From (2), with all actual fluxes retained as Φ_col, exact G_0=R_old+βΦ_col. A lower on ||R_old|| with paid signed flux error gives root lower, or a root lower with paid error forces coherent old derivative lower. Neither actual lower nor paid flux budget is proved here.

## 3. Proper old-shell score projection: exact source-aligned energy without ℓ

There is a different way to use these old derivative terms, not requiring averaging root gradients or paying arbitrary transverse coefficient jumps. Choose finite or countable genuine set E of old exterior shell raw links in B_old\B (hidden relative new B), all disjoint original source stencil as above and **proper color** (no shared elementary plaquette). Old f can vary in these; no assumption f is Y-measurable where Y=full raw outside E. At each e choose an orthonormal imaginary left generator frame A_(e,a), a=1,2,3, measurable in Y. For example the actual normal-connector transported frames of the collar when chosen tangent2 links satisfy proper geometry; all connector links have other directions. The B-field is contained in Y, so adaptive B-known root/weight coefficients also fixed under each varied link. Define true full row scores

    S_(e,a)=β D_(e,a)(Σ_(p∋e)τ_p)
           = β H_e · A_(e,a) q_e,

H_e actual sum of six oriented true returns, |H_e|≤6. With full complement of e fixed, H_e, A_e fixed, genuine normalized vMF law. Conditional Haar IBP gives E[S_(e,a)|Y_e]=0. In the same row, using actual orthonormal imaginary left basis,

    E[S_(e,a) S_(e,b)|Y_e]
       = −β E[H_e · A_(e,b) A_(e,a) q_e |Y_e]
       = δ_ab β E[H_e·q_e|Y_e].

For equal indices A_a²=−I. For different indices the quaternion product is imaginary unit multiplication, i.e. another Killing generator up to sign, so the row expectation of H_e dotted with it applied to q_e is zero by actual score mean. The coefficient is nonnegative by squared score and ≤6β. For distinct selected e,f proper color ensures S_f depends only its q_f and complement Y, so S_f∈Y_e; therefore E[S_e S_f|Y]=0 by conditional score centering and tower, including countable E without requiring an infinite joint density. Tower to B establishes actual conditional score Gram diagonal by e and a, with

    c_e(B)=β E[H_e·q_e|B], 0≤c_e(B)≤6β.

Old f is variable in these rows, g fixed; IBP at e gives pairings

    E[(f−g) S_(e,a)|B] = −E[D_(e,a) f|B] = −p_(e,a)(B).

Crucially this is **not zero** as for the genuinely source-free score addition in WB's independent v54 result; these are true old-source coordinates. For any finite subset E_0, conditional Hilbert Bessel or simply expand the square E[(f−g+Σ t_(e,a) S_(e,a))²|B], use Gram diagonal and choose t=p/c (truncate if needed). Zero c forces p=0 by conditional CS. Thus

    **Σ_(e∈E_0) |p_e(B)|²/c_e(B) ≤ V(B),**
    **Σ_(e∈E) E|E[D_e f|B]|² ≤ 6β D.**                   (3)

For countable E take monotone finite subsets; all coefficients held fixed in full Y, no countable product density, no source-response independence. This is an actual raw thermal cost bounded by β, **not** βℓ or any density inverse. Moreover the noncancelling source-tested score is explicit. For finite E_0 with P(B)=√Σ_e|p_e|², choose x_(e,a)(B)=p_(e,a)/P, zero when P=0; pointwise Σ x²≤1. Then

    E[(f−g)(−Σ x_(e,a)S_(e,a))|B]=P(B),
    E[(Σ x_(e,a)S_(e,a))²|B]≤6β.

Weights are actual B-measurable, bounded in squared aggregate, fixed under every hidden varied row, no derivative/jump term from these independent proper-row score tests. This preserves conditional **projected canonical old-gradient energy** rather than averaging potentially opposite root gradients. It requires no cost to make unrelated left generators match across every plaquette, and does not propose such transport. It also does not assert a source-free score can supply these pairings.

Consequently a genuine actual proper old-shell projected derivative fraction

    Σ_(e∈E) E|E[D_e f|B]|² ≥ κ β J

would directly force **D≥κ J/6**, with no source-amplitude lower, logarithmic weakening, or assumed raw shell I/J. For a finite justified proper-color partition of old-shell varied links, repeat separately, sum bound K·6βD (no cross-color orthogonality asserted). The conditional directional derivative in this criterion may use actual transported frame, and since only p_e is averaged before norm, no false positivity or swapped conditional absolute.

## 4. Relation to signed extended transport and exact remaining gate

In (2), if an actual admissible collar has r_l supported in a finite proper old-shell subfamily (or partition K), by Cauchy in the deterministic λ weights,

    ||Σ_l λ_l r_l||₂²
       ≤ (Σ_(source-hit l) λ_l²) Σ_(source-hit l)||r_l||₂²
       ≤ 6Kβ D Σ_(source-hit l)λ_l².

A root lower ||G_0||₂≥c√(βJ) with independently paid signed remaining flux β||Φ_col||≤c√(βJ)/2 would therefore force D≥c² J/[24 K Σ_(source-hit l)λ_l²]. This is conditional and meaningful if a bounded number of true old-shell layers contributes; do not assert that from arbitrary geometry. Conversely if the actual projected derivative energy in (3) is large, no root or collar flux estimate is needed. The test targets a true old-source covariance with actual hidden DLR scores, not private-row variance alone. The derivative projection may be small after averaging hidden transport frames even if unprojected old gradient energy is large; ordinary source energy at old slice, pure gauge directions or generic positivity do not establish the new required lower.

Thus a **new actual source-relative leaf** is conditional survival of the true canonical old gradient in an eligible hidden-to-B old proper shell. Score cost/transport is resolved exactly here, the survival lower remains red. No claim actual source signal is uniformly nonzero, no arbitrary non-Wilson test substituted, no J/A_h floor. Real physical matched shell coverage, q>3 cumulative rate, original-time cap comparison, restricted ν, hidden and continuum remain separate. No native training, full Lean merge or mass-gap proof. Independent audit requested.
