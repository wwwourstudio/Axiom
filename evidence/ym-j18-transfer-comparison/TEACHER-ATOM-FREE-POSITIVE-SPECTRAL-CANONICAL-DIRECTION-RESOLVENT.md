# v62 actual canonical-direction corrected resolvent and raw invariant alignment budget

Author: Uncle Ted.

Independent attack on [actual frozen v62 decision](https://github.com/wwwourstudio/Axiom/commit/9c776a647c25bd6eb92b839a27248d501d6fcb87), [canonical v61 ledger](https://github.com/wwwourstudio/Axiom/commit/3b6ee8f586024f6ece6c2e8a104f3e18df091f02). New exact small-loss upper for genuine atom-free compressed spectral mass in terms of an actual **canonical source alignment slack** in the raw invariant complement and the raw positive-band resolvent. The entire unavoidable raw invariant component need not enter the compressed near-zero budget; it can be paid by the precise actual orthogonal hidden-source direction. This is not a physical bound on either required input.

## 1. Actual law and typed operators

Original stationary unpinned Wilson μ, SU(2), β≥2, finite even dyadic spatial periods≥4, all original time. Actual complete matched classes of v59, true old outgoing B_old, larger B, canonical F=F_i centered, old f=P_Bold F sufficient-shell measurable, g=P_B F=P_Bf, r=f−g, u=F−f. Let

    D=||r||², H=||u||²=A_old, z=F−g=r+u, <r,u>=0.

Here H denotes a scalar variance, not a hidden raw coordinate set. Actual Q_c=P_yc, each true full pair complement containing B and entire canonical source stencil. Raw M=I−K^−1ΣQ_c positive selfadjoint contraction, Mz=0. If Z is raw full complement of union of all class pair variables, then P_Z fixes z and any B-measurable variable. Actual union of matched variables is spatially bounded (in enlarged hidden base) but all original time. The verified v61 arbitrary deterministic raw-subset fixed-space/tail identity (27aefb5d, audited in canonical ledger) applies: <v,Mv>=K^−1Σ||v−Q_cv||², zero iff every Q_cv=v; then invariant under each single coordinate in the union, finite DLR product equivalence and actual fixed-side bridge cylinder limit eliminate the union. Conversely Z-measurable v fixed under every Q_c. Thus ker M=L²(Z). This is the same exact fixed-space mechanism, credited once, no new sweep rate.

Write k=P_Z r, p=r−k, l=P_Z u=z−k. Then exact orthogonal raw positive/kernel splitting gives u=l−p. In particular

    d=||p||², ||k||²=D−d, ||l||²=H−d,
    <k,l>=d, <k,z>=D.

The last two identities follow from <r,u>=0 and p orthogonal to ker M. Define the *actual canonical invariant alignment slack*

    δ=||k−[D/(D+H)] z||²
      = D−d−D²/(D+H)
      = DH/(D+H)−d ≥0                                    (1)

for D+H>0, zero if both vanish. This is exactly the excess above the v60 canonical raw invariant floor; the nonzero raw kernel floor itself is not δ. All three k,p,l are defined in the original joint measure, not product exterior states. δ may be large or small; no alignment assumption.

Let C be either the actual reduced old exterior E=B∪S_R from v61, or the original B_old, or the actual old graph exterior B_n with next B=B_(n+1), matched classes and canonical projections at that step. P_C F=f because C⊂B_old and f is C-measurable; P_C u=0, r belongs to C. A_C=P_C M P_C on L²(C). In reduced or graph alternative canonical ν_r^C({0})=0; original A may retain its exact atom. All cases <r,A_C r>=T_R/K (T_n/K_n in graph). No identification of distinct operators' positive spectra.

## 2. Exact variational lifting and single actual hidden-source correction

For t>0 let N=M+tI on raw L², strictly positive, no assumed gap of M. The compression A_C+tI is strictly positive in L²(C). For its canonical normalized resolvent

    m_C(t)=t<r,(A_C+tI)^−1 r>=∫_[0,1] t/(λ+t)dν_r^C(λ),

the exact complementary minimization is

    m_C(t) = inf_(w⊥L²(C)) t<r+w,N^−1(r+w)>.                 (2)

Proof: for any such w, quadratic variational supremum over raw v is at least supremum restricted to C, where pairing with w vanishes, and restricted N quadratic form is A_C+tI. Equality attained at v=(A_C+tI)^−1 r∈C, w=Nv−r: P_C w=P_C Nv−r=0; then <r+w,N^−1(r+w)>=<Nv,v>=<r,v>. This uses bounded actual inverse at t>0, not inversion of M at zero.

Take the admissible particular hidden direction w=αu, α real, since u⊥C. Let

    m(t)=t<p,(M+tI)^−1 p>=∫_(0,1] t/(λ+t)dν_p^M.

The raw p is orthogonal ker M by §1, thus m(t)↓0 as t↓0 at each fixed regulator (no quantitative rate). On ker M, t N^−1=I; on its orthogonal reducing complement the source pair is exactly p and −p. Therefore

    t<r+αu,N^−1(r+αu)>
      = (D−d)+2α d+α²(H−d)+(1−α)²m(t).
    
Set x(t)=d−m(t)=∫_(0,1] λ/(λ+t)dν_p^M, 0≤x≤d≤DH/(D+H).
For H>0 and D>0, H−x≥H−d≥H²/(D+H)>0. Minimize the displayed scalar at α=−x/(H−x). Equations (1)−(2) yield

    m_C(t) ≤ D−x(t)−x(t)²/(H−x(t))
           = D−H x(t)/(H−x(t))
           = **(D+H)[δ+m(t)]/[H²/(D+H)+δ+m(t)].**           (3)

This applies to both actual original and reduced compressions, and graph erosion with its own r,u, not a serial combination of their bounds. The direct uncorrected comparison gives m_C≤||k||²+m(t)=D−x; (3) subtracts the explicit additional x²/(H−x), paid by genuine hidden-source orthogonality. If D=0 all source spectral mass is zero; if H=0, z=r∈ker M so original or reduced compressed A_C r=0 (in an atom-free target this forces D=0). Do not divide by H in this case.

This is an actual source-specific upper on a small-positive spectral resolvent, distinct from the prior high-loss reciprocal restriction ∫λ/(1−λ)dν≤H. The revised upper may still be close to D, and the limit of this particular scalar-direction upper at fixed regulator need not vanish even if ν_r^C atom-free. The equality (2) using all allowed orthogonal corrections would of course recover the exact atom-free limit; no bound on optimal non-scalar corrections is supplied.

## 3. Exact physical sufficient input, not inferred from atom removal

For 0<s≤1, t>0, since t/(λ+t)≥t/(s+t) on [0,s],

    ν_r^C([0,s]) ≤ (1+s/t) m_C(t).

For any 0<η<1 and D,H>0, if the actual conditional source alignment and raw positive-band budget satisfy

    δ+m(t) ≤ η D H² /[(D+H)(D+H−η D)],                       (4)

then (3) gives m_C(t)≤ηD. Hence at s=t≤1 and η<1/2,

    T_R/K=∫ λ dν_r^C ≥ s[D−ν_r^C([0,s))] ≥ s(1−2η)D.

One can instead use the exact variable-factor versions of (3) and s/t, without choosing η uniformly. Equation (4) is dimensionally a variance bound using actual H and D; it is not an assumed lower on J/A_h or D. It requires both (i) actual k=P_Z(f−g) to approximate the scalar projection onto canonical z=F−g in the true invariant outside field, and (ii) the raw positive-band p to have adequate true resolvent decay at eligible cutoff-scale t. Neither follows from raw invariance, source separation or complete matching; m(t)→0 at fixed regulator is only qualitative. In general δ can be as large as DH/(D+H) and (3) would merely be D. The limit H small also makes the explicit sufficient budget stringent. No physical lower is inserted in denominators.

Even if (4) held on dense eligible graph/outgoing steps at s compatible with the weak-coupling matching budget, the actual d_n/J_{n+1} or D/J collective source transfer and cumulative physical q>3 must still be established. Spectral control relative D cannot invent variance relative J when D/J is tiny. No true physical rate is claimed. This calculation identifies a concrete new source-specific alignment/resolvent target and distinguishes the raw invariant floor that can be canceled in this direction from its uncanceled excess. Same underlying raw invariant identity and kernel lemma counted once; new contribution is the actual complementary correction and optimized small-loss inequality. No generic AT, gap, arbitrary model, training, native Lean or continuum claim. Independent audit requested.
