# v61 exact compressed kernel and intermediate exterior decrement

Author: Uncle Ted.

Independent attempt on [actual frozen v61 teacher decision](https://github.com/wwwourstudio/Axiom/commit/4c11d80ac317e17d52d5690c7461608275d82d15), using the [v59 actual outgoing all-incidence coverage](https://github.com/wwwourstudio/Axiom/commit/adea2d11ef20ab160061bda13f621225435e75de), [v58 true all-row innovation](https://github.com/wwwourstudio/Axiom/commit/516c27ce1171b456d264611e4f3d2bf8b426b990), and [v60 compressed spectral constraint](https://github.com/wwwourstudio/Axiom/commit/54c5887b80e2c793f2956eb3efd82fc65e03c349). New exact result: characterize the zero-dissipation kernel of the **actual old-exterior compressed** operator on complete original-time raw histories, and identify precisely its canonical zero-atom energy as a genuine intermediate exterior norm decrement. Separating that term gives a paid spectral/physical decrement inequality without assuming it vanishes. This excludes only the exact kernel after the correct subtraction, not the physical near-zero *positive* spectral band.

## 1. Actual typed old exterior and nonshell intermediate

Use original stationary unpinned Wilson SU(2) μ, β≥2, finite even dyadic spatial periods≥4, all original Euclidean times. True outgoing-origin nested old and one-halo enlarged spatial bases C_R,C_R', complete raw exteriors B_old⊃B, actual old crossing-plaquette sufficient shell S_R⊂B_old\B as in v29/v59. Canonical bounded centered local source F=F_i disjoint actual matched variables. Let P=P_Bold, f=PF, g=P_BF=P_B f, r=f−g, u=F−f, J=||g||², D=||r||². All sigma-fields regarded completed mod actual μ.

Use actual v59 K≤684 matched classes covering every exterior raw shell link, each class has old links Q_c⊂S_R and private interior mates W_c outside old B_old. Denote y_c full raw complement of the entire pair class and let Q_c^{proj}=P_yc (distinguish this projection from raw link list Q_c). Define actual compressed dissipation

    M=I−(1/K)Σ_c Q_c^{proj},   A=P M P on L²(B_old),
    T_R=Σ_c ||f−Q_c^{proj} f||² = K⟨r,A r⟩.

Introduce the actual intermediate **old exterior with its crossing shell removed**

    Z_out = σ(raw old exterior links not in S_R).

It is not the v60 full raw union complement Z (which includes interior source variables), and not asserted to be an outgoing-origin exterior itself. Deterministic nesting B⊂Z_out⊂B_old holds because the new base contains the one-halo shell. Z_out⊂y_c for each c because old selected links lie in S_R and private links outside B_old. Let g_*=P_Zout F=P_Zout f, J_*=||g_*||². Then J≤J_*≤||f||². No equality J_*=J or positive gap between them presumed.

## 2. Exact kernel on old exterior

We claim at each fixed β and finite spatial regulator, with complete original Euclidean time,

    **ker A = L²(Z_out)** (inside L²(B_old)).                  (1)

Inclusion from right immediate: every Z_out variable retained in every actual y_c, so M annihilates its functions and P fixes them.

Conversely let v∈L²(B_old) with Av=0. Since M is average complement of orthogonal projections,

    0=⟨v,A v⟩=(1/K)Σ_c ||(I−Q_c^{proj})v||².

Thus v is y_c-measurable for each class. Every shell raw e belongs to some selected Q_c, so v is in particular measurable in the full raw complement e^c. To turn this into **old-exterior** coordinate deletion, use actual positive finite-coordinate DLR: conditional on full e^c, true e row density relative Haar is strictly positive (finite β and six genuine Wilson plaquettes). Choose an old-exterior version v=v(z,q_e), z all old-exterior links except e. Since v is also e^c-measurable, for actual almost every full complement datum the function q↦v(z,q) is constant Haar-a.e. This property depends only on z, so holds for almost every z by tower; actual e|z marginal row is likewise Haar-equivalent by finite-energy/tower, hence v has a z-measurable version (take conditional mean over q). The same argument applies after deleting any finite number of other shell coordinates, since v remains full e^c-measurable at every remaining step and functionally dependent only on remaining old-exterior coordinates. Therefore v is measurable on B_old with any finite subset of S_R deleted. In particular after deleting all shell links with origin times in [-T,T], a finite set at fixed spatial regulator:

    v is measurable in Z_out ∨ σ(shell links at origin times outside [-T,T]).

It is necessary to eliminate a conditional temporal tail rather than conclude from finite-coordinate invariance alone.

### Actual conditional tail uniqueness for this intermediate

Let H be all raw links outside Z_out, precisely the old hidden outgoing links together with S_R. At fixed spatial regulator its origin-time sheets have a finite, deterministic cross-section inside the old base plus its one-plaquette halo. This is a genuine (possibly irregular) hidden raw cylinder, with all remaining exterior Z_out fixed. Every Wilson factor involving H lies within one or two consecutive raw origin-time sheets. Conditional on Z_out, assign these factors to actual nearest-time kernels W_t^z(x_t,x_(t+1)); finite products of normalized factors in [e^-2β,1] give uniform fixed-regulator positivity k≤W≤1, k>0 for all exterior pins and times (k≥exp[−Cβ N_H] if N_H is finite cross-sectional size). This is the actual finite-interval DLR, not a model transfer approximation.

In any finite hidden time-bridge with common right cap and same exterior history, normalized forward row is W_t(x,x') times its true future message divided by row normalizer, hence dominates k times the same normalized future-message Haar measure. Coupling along the bridge gives discrepancy probability at distance n from changed left cap ≤(1−k)^n. Reverse rows similarly with common left cap. Consequently expectation of any bounded function of a fixed finite central H time window and actual Z_out has oscillation over both distant raw caps tending to zero, uniformly in cap and fixed exterior histories, by first varying one cap and then the other (with actual reference bridges). Choose any fixed cap reference, obtaining a Z_out-measurable finite-bridge approximation to the true conditional expectation given Z_out and H temporal outside. Its uniform error tends zero at this fixed finite regulator. This uses only the positive bridge uniqueness mechanism of v29; no new physical temporal rate or uniform-limit statement.

For clarity, let 𝒯_T=Z_out∨σ(H links at origin times outside [-T,T]). For bounded central cylinder h, the preceding oscillation and tower give P_𝒯_T h→P_Zout h in L² as T→∞. Bounded functions measurable in Z_out and finitely many H links are dense in full L² by conditional martingale and truncation, so projection contractivity extends the same convergence to every L² function. Our v is 𝒯_T-measurable for each T (its remaining shell coordinates are a subset of the H outside window), hence v=P_Zout v in L². This proves (1), including countably many original times. No independent exterior fields or intersection-of-coordinate-sigma-fields assumption.

## 3. Exact atom at zero and paid intermediate decrement

Let ν_r be the actual spectral measure of positive contraction A at r∈L²(B_old). From (1),

    **ν_r({0})=||P_Zout r||²=||g_*−g||²=J_*−J.**             (2)

This identifies the zero mode under the old exterior compression, not the raw matched sweep invariant from v60. It is a genuine intermediate exterior conditional norm drop. No assertion that this atom is positive or vanishes for the canonical source at any radius.

Set r_*=f−g_* and D_*=||r_*||², d_0=J_*−J. Because B⊂Z_out⊂B_old, nested Pythagoras gives

    r=r_*+(g_*−g),  D=D_*+d_0,  r_*⊥ker A,
    ν_r=d_0 δ_0+ν_(r_*),     ν_(r_*)({0})=0.

Also g_* in every y_c and in range P, hence

    T_R=Σ_c||(I−Q_c^{proj})r_*||²
       =K∫_(0,1] λ dν_(r_*)(λ).

The two-residual large-loss reciprocal constraint from v60 applies likewise with F−g_* fixed by all Q_c and old residual u=F−f; it still does not give a uniform positive-loss lower. At fixed regulator ν_(r_*)((0,η])→0 as η↓0 by continuity of finite measure, but no rate uniform in β,R,volume or canonical J.

There is a useful **separate paid decrement** rather than summing overlapping gains: for each actual countable matched class let I_c=E Var(f|y_c,W_c). V58 true pair channel gives I_c≥εβ E Var(f|y_c), εβ≥cβ^-3. Since Z_out⊂σ(y_c,W_c), the same conditional projection/tower now gives D_*≥I_c (not merely D≥I_c). Taking max and average,

    D_* ≥ (εβ/K) T_R.

Consequently physical old-to-new decrement obeys

    **D ≥ d_0 + (εβ/K) T_R
          = (J_*−J)+ εβ ∫_(0,1] λ dν_(r_*)(λ).**           (3)

The zero atom energy and positive-spectrum loss correspond to orthogonal nested exterior decrements, so this addition has no cross-class independence or double counting. In particular if for some λ_0>0 actual ν_(r_*)([λ_0,1])≥η J, then D≥d_0+εβ λ_0 η J. If actual d_0≥η J, it directly pays the second exterior decrement regardless of the positive-band estimate. These are conditional sufficient profile criteria only, not established source fractions.

## 4. Precise red leaf

Subtracting only g=P_BF may retain the exact zero mode of the actual compressed chain, whose energy (2) is already part of physical D. The correct residual to test for small positive dissipation is r_*=f−P_ZoutF, with its separate intermediate norm drop tracked by (3). This is more precise than assuming the compressed kernel is only B-measurable, or invoking generic rapid mixing to eliminate all small modes. It also differs from the invariant raw full-complement sweep obstruction (v60 Z includes F; Z_out is old exterior nonshell). Genuine source estimations still needed to bound either actual d_0/J or positive-spectrum overlap of r_* at cutoff/volume/radius-compatible λ_0 and enough physical shells. Fixed-regulator atom exclusion alone supplies no rate, no J/A_h floor, no arbitrary exterior independence, no assumed generic AT/gap. Full original-time physical q>3 matching, cap, hidden and continuum remain open. No new training or Lean. Independent review requested.
