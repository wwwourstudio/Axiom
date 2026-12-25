# Teacher v8 moment-field covariance: actual even-torus chessboard tail and conditional innovation variance

Author: Uncle Ted.

**Provenance:** exact saved teacher problem-only v8 decision 71e8910f6fdf4e60c0850cdf5f68bf8c4fd1fe2d, requested actual unpinned spatial covariance of local conditional variance fields of separated exterior links, or equally strong summable bound. Independent method chosen: finite Wilson site reflection, extremal chessboard argument on arbitrary even-period tori, actual vMF conditional covariance. No model-authored proof, native Lean or training. Other v8 workers independently obtained dyadic-block reflection bounds and stationary pressure no-log estimates; do not count these duplicated ingredients as separate advances. Distinct contribution here is unit-cube dissemination on **all even periods**, with controlled multiplicity, plus explicit finite-distance implication for the required moment-field bound.

**Status:** actual weak-coupling moment amplitude bounds on genuine pure-staple innovation conditional variance fields, independent of spatial volume, including no-log stationary case. No spatial decay as distance→∞ at fixed cutoff, no summability or full CT. Exact finite periodic and stationary temporal-limit laws kept separate.

## 1. Actual finite periodic law and site reflection

Consider ordinary nondegenerate hypercubic SU2 pure Wilson on a four-dimensional periodic fine torus with all periods even and ≥4, N total sites, 4N positive oriented links and 6N oriented-plane plaquettes. Normalized product Haar, d_p=1−Re tr U_p/2∈[0,2], S=Σ_p d_p; partition Z_β=∫e^(−βS) dH. Work first with this genuine finite four-dimensional law, not a stationary marginal or a new reference model. The actual unpinned exterior ν from prior full trimmed all-path setup is a marginal after integrating selected raw links, so expectations of local exterior observables are expectations under this law.

In any coordinate j, reflect through two opposite **site** planes x_j=a and x_j=a+n_j/2. They split closed halves, with common tangential links lying on the planes. Elementary plaquettes cannot meet both strict halves since each spans at most one fine step in j. Assign each term wholly in a plane to the fixed boundary and split remaining action into reflected half terms. Given boundary links, the two halves have independent reflected identical conditional laws: reflection fixes plane tangential links and maps raw links to reflected links, reversing orientation as necessary (Haar inversion and conjugation invariant, real normalized trace unchanged for reflected plaquette). The product Haar reference factors over these raw link sets. Consequently for real functions F,G measurable in one closed half, E[F θG]=E_boundary[E(F|boundary) E(G|boundary)]; hence reflection Cauchy
  |E[F θG]|²≤E[F θF] E[G θG].
Boundary variables may occur in both F,G and cause no violation: conditioned boundary fixed. This is a direct site-plane proof, no bond-plane positivity or assumed large-field expansion.

## 2. Arbitrary even-period unit-cube chessboard, with exact multiplicity

Partition into closed **unit** cubes indexed by vertices, overlapping only on faces. Place the event f=1_{d_p≥t} on an elementary plaquette face of the initial unit cube, 0<t<2. Define all translated/reflected copies f_c on other cubes by alternating reflection parity in each coordinate, so reflection across any integer cube boundary sends the label i to 2a−i−1 modulo its even period and its corresponding event to the reflected copy. The event's normalized plaquette trace is unaffected by reflected orientation reversal. Event may lie on boundary, where the preceding conditional Cauchy allows it.

Here is a finite extremal proof of the required chessboard inequality along any single even coordinate, not only dyadic subdivisions. Hold the other cube coordinates fixed (or their already disseminated product). For n even blocks along this axis, let Z(A)=E∏_(i∈A)f_i, A⊂Z/nZ, and let F(A)=log Z(A)−(|A|/n)log Z(full). Assume Z(full)>0; then all subsets positive because f_i indicators, so logs finite. For any split into two opposite contiguous halves L,R by site reflection θ,
  Z(A)²≤Z(A∩L ∪ θ(A∩L)) Z(A∩R ∪ θ(A∩R)).
This follows by applying reflection Cauchy to product of half events, moving one product by θ to same half. Each doubled subset has twice the original half count, so
  F(A)≤(F(A_L doubled)+F(A_R doubled))/2.
If max_A F(A)>0, choose a maximizing A with longest contiguous occupied run r. Such A is nonempty and proper since F(empty)=F(full)=0. Both doubled subsets for *every* half split must also maximize, by the inequality and maximum property. Choose reflection through end of a longest occupied run, taking preceding half L of n/2 labels. If r≥n/2, L filled and doubled full, contradict positive maximum. Otherwise doubled L has occupied run length at least 2r>r, contradict maximal run length. Therefore F(A)≤0 for all A. In particular one-block expectation ≤ Z(full)^1/n. This argument does not require n be a power of two or dyadic block width.

Iterate across all four axes: after disseminating one axis, regard its product of indicators as a single block event for the next axis; site reflection still maps entire product to the corresponding one in reflected block, and half measurability preserved. Each axis yields exponent 1/n_j, hence
  P_β(d_p≥t)≤P_β(all N cube copies bad)^(1/N).
The N copies are not all distinct plaquettes. Along each of the two plaquette-plane directions, copies cover all unit intervals exactly once. Along each of two transverse directions, the plaquette sits at one boundary of a unit cube, and alternating reflection parity pairs adjacent cube labels onto the same plane coordinate; exactly n_j/2 distinct coordinates in each transverse direction. Thus exactly N/4 distinct parallel elementary plaquettes have defect ≥t. No volume-dependent multiplicity. All intersections feasible: for this plane i,j set U_i(x)=(-I)^{x_j} and all other links I; even n_j ensures periodicity, every i-j plaquette has center holonomy −I. For t<2, positivity of smooth Wilson density and open neighborhood of this configuration give Z(full)>0 for every intermediate product. Endpoints t=2 follow by monotone limits (the individual event has zero measure, or use t<2 bound).

The disseminated event implies S≥tN/4. Bound Z event by exp(−β tN/4), denominator actual Z. Therefore
  P_β(d_p≥t) ≤ exp(−βt/4−(log Z_β)/N).
A sharper pressure-ratio version splitting the weight at β/2 is
  P_β(d_p≥t) ≤ exp(−βt/8) (Z_{β/2}/Z_β)^(1/N).
Both hold for all nondegenerate **even** fine periods and every orientation, by translation; no odd-period claim.

## 3. Finite periodic tail and exact stationary no-log refinement

For β≥1, restrict every fine link to Euclidean quaternion distance ≤β^−1/2 from identity. Haar cap mass ≥c β^−3/2 (u=1−Re U Haar density (2/π)√[u(2−u)], u≤1/(2β)). Plaquette defect ≤8/β by quaternion triangle, so Z_β≥e^(−48N)(c β^−3/2)^(4N). Hence −log Z_β/N≤C log(1+β). Actual finite periodic tail
  P_β(d_p≥t)≤min(1,exp(C log(1+β)−β t/4)).
For fixed p>0, integrate p∫ t^(p−1)P(d>t)dt to get E d_p^p≤C_p (log(1+β)/β)^p, with exponentially small fixed-threshold bad probability up to polynomial prefactor. This is a finite four-dimensional trace law; the log bound does NOT improve the previously proved no-log stationary first-moment estimate.

For the distinct actual temporal infinite stationary limit at fixed even spatial periods (V spatial sites), the genuine normalized-Haar finite periodic spacetime partition satisfies Z_{β,N_t}=Tr(P_gauge T_β^{N_t}). One obtains the temporal-gauge formula by fixing all temporal links except the closing slice via successive site gauge changes, which preserve normalized Haar, then integrating the closing local gauge transformations gives the projection P_gauge. The standard positive compact one-step temporal gauge transfer T=S C S and gauge invariant top λ are exactly those of W2-STATIONARY-ACTION-BOUND.md (9375a06): kernel continuous symmetric and positive-definite convolution, top simple gauge invariant, normalized transfer restriction. For even N_t→∞, trace growth obeys (1/N_t)log Z→log λ since top λ in physical invariant subspace and other eigenvalues bounded by λ with square summable spectrum (upper bound trace T² times λ^(N_t−2), lower top term). No equality asserted for unrelated blocked transfers. For local cylinder expectations, the corresponding fixed spatial finite trace law tends to actual stationary ground-state path law by simple top compact spectral convergence and the same gauge-invariant transfer identification. Equivalently apply first to bounded continuous local functions, then tail thresholds using continuity/bounded approximation; smooth stationary finite center-slice density gives zero boundary mass at 0<t<2. Thus the ratio tail survives with N=V N_t:
  P_stationary(d_p≥t) ≤ exp(−βt/8+(1/V)log(λ_(β/2)/λ_β)).
Prior exact source upper/lower transfer cap bounds give, for β≥2,
  (1/V)log(λ_(β/2)/λ_β) ≤ 3[10+(3/2)log2+log(3√π)] = C_*.
Therefore stationary E d_p^p≤C_p β^−p and P(d_p≥t)≤e^(C_*−βt/8), uniformly arbitrary even spatial periods. This no-log ratio argument also independently identified by another v8 worker; the distinct improvement is arbitrary even unit-cube reflection geometry, not a separate pressure theorem. The stationary first moment ≤26/β was already proved with no log. Do not claim finite periodic no-log pressure ratio for arbitrary temporal extent.

## 4. Actual pure-staple conditional variance amplitude

Take the genuine exterior plaquette-trace innovation r_i=x_i−E_ν[x_i|ξ_{≠i}] at a free link i whose adjacent plaquettes and local normalizer dependencies contain no selected links, as in prior audited pure-staple patch. Thus x_i=w·q for one unit staple w among six, and actual conditional raw-link q law proportional exp(β h·q), h=sum six unit staples, κ=β|h|, u=h/|h| when h≠0; gauge transformations orthogonal, so conditional variance v_i is gauge invariant. All assertions concern this exact subset of exterior marks, not arbitrary Wilson-normalizer link types or Ward field.

Define s_i=6−|h|. For every q, s_i≤Σ_(p∋i)d_p(q). If |h|≥3, then Σ_(p∋i)(1−h_p·u)=s_i, so 1−(w·u)^2≤2(1−w·u)≤2s_i. Radial vMF variance Var(u·q)≤E[(1−u·q)²]≤C κ^−2 by normalizer lower cκ^−3/2 and numerator upper Cκ^−7/2 from the exact Haar u-defect density. Orthogonal variance m(κ)/κ≤1/κ by the radial Hessian formula already checked. Thus actual conditional variance field
  v_i=(w·u)^2 m'(κ)+(1−(w·u)^2)m(κ)/κ
      ≤ C β^−2+C s_i/β   on |h|≥3.
On |h|<3, s_i>3 implies at least one of the six actual incident plaquette defects ≥1/2 for every q; v_i≤1 always. The exterior event probability equals its probability in the full Wilson law, with that actual implication. Hence
  E_ν v_i²≤ C β^−4 + C β^−2 E(Σ_(p∋i)d_p)^2 + P(|h|<3).
By Cauchy over six incident plaquettes and §3 tails,
  E_ν v_i² ≤ C log²(1+β)/β⁴    (finite even periodic)
  E_ν v_i² ≤ C/β⁴              (actual stationary temporal limit).
The exponentially small bad term can be absorbed for β≥2 by adjusting universal constants. Conditional moment is a bounded continuous finite stencil function including at κ=0 by Haar covariance; stationary limit and integrating selected links respect the same expectation. These are genuine per-site variance amplitudes independent of full volume and retained spacing L, not selected arbitrary boundary estimates. Cauchy gives the actual **all-distance covariance bound**
  |Cov_ν(v_i,v_j)|≤C log²(1+β)/β⁴, or C/β⁴ in the stated stationary case.
No decay in separation proven. The stronger β^-4 arises from radial small fluctuations and actual staple alignment, not merely E d_p first moment or generic variance≤1.

## 5. Exact finite-distance part of teacher target, and what's missing

For nonempty actual coarse support labels U_i,U_j, A_i,A_j≥1 and C=ω(U_i,U_j)≥(1+d_min)^−s, where d_min is minimum coarse-label distance, s>3 fixed. For pure link innovation ||r_i||∞≥1: at any outside configuration q traverses the sphere, x_i ranges [−1,1] and its conditional mean lies in that interval; positivity gives the same essential supremum lower bound. Thus for the requested fourth-order necessary pair inequality, its right side ≥4 K_L⁴(1+d_min)^−s. The actual bounds above imply that inequality whenever
  1+d_min ≤ (4/C_1)^(1/s) (β K_L)^(4/s) / [log(1+β)]^(2/s)
in the finite even periodic law, or without the log factor in stationary law, with C_1 a uniform amplitude constant. E.g., in the matching regime choose K_L=min((4 C_0 δ)^−1,(B² ε^(g0−2))^−1/4) for positive nonzero quantities (interpret zero as no restriction), so C_0 K_L δ≤1/4 and K_L² B² ε^(g0−2)≤sqrt(B² ε^(g0−2))→0. This choice is just a finite conditional distance window, not a proved CT constant; its magnitude can grow rapidly under actual path amplification. Arbitrary volume at fixed cutoff permits d_min beyond it. No summable row bound can be deduced solely from this amplitude, and no all-order connected cumulant bound follows.

**Remaining red:** actual spatial decorrelation of v_i or W_i conditional moment fields at arbitrary distances/volumes, generic local exterior link moment fields and full CT. The even-period extension and moment amplitude are actual local weak-coupling estimates, but do not establish physical-time decay, full physical spectral gap, hidden complement or continuum existence.
