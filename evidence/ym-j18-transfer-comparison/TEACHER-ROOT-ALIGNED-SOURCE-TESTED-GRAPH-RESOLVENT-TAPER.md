# Root-aligned actual source-tested graph resolvent taper
Author: Uncle Ted.

Independent attempt on actual v54 [5730c512](https://github.com/wwwourstudio/Axiom/blob/5730c5120e9efa056c612431844867d33542f0a1/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v54/teacher-root-aligned-signed-source-current-problem-decision.json). New genuine **B-measurable source-tested vector weights** chosen by an outer spatial/time graph resolvent. They avoid coherent sign cancellation exactly while controlling coefficient jumps in deterministic square norm even though weights depend on actual source. This gives an explicit actual gradient spectral criterion and exact terminal-current test, not proof the source has the required spectral mass or physical residual.

## 1. Actual patch, source vectors, and no-cancellation weight

Use original stationary unpinned Wilson μ, finite even dyadic spatial periods, β≥2, all original Euclidean times. Exact centered canonical F_i, genuine nested separated B⊂B_old, f=P_Bold F_i, g=P_B f, J=||g||², V=Var(f|B), D=E V, ℓ=1+log_+(A_h/D) for D>0, A_h=h⁴β^-4. Use actual geometry of audited v53 space-time taper [c11914d1](https://github.com/wwwourstudio/Axiom/commit/c11914d1ca7c14d42300d07c8bfdbc09b1bfd402): ordinary flat nonsaturated normal1 face; direction2 parallel tangent links e_(l,z,τ), l=0 exterior, hidden layers l=1..m, actual terminal m+1; finite transverse z=0..w−1 and consecutive original times τ=0..s−1, w,s≥3. True old f support disjoint all varied links and layer0 links; finite patch does not truncate B or original time. Root common generator frame transported along exterior B connectors z-first then time, then down each column, all fixed under hidden direction2 variations. Define true exterior gradient coordinates G_i(B)∈R³ in these frames (i=(z,τ)), H_i=G_i/√β. These are actual **canonical source** vectors measurable in B, not chosen random modes.

Let I be interior transverse patch indices 1≤z≤w−2, 1≤τ≤s−2, N=|I|. Set vector weights zero at patch perimeter. On I use finite Dirichlet graph Laplacian L_graph with standard nearest-neighbor edges in z,time and zero exterior values. Its quadratic form Σ_(transverse edges)|c_i−c_j|² (edges with at least one interior) and eigenvalues in [0,8] use max degree4. Apply componentwise to 3-vector labels. This graph is deterministic actual coordinate graph, **not** physical diffusion or Haar angular spectrum.

At actual B, let H be concatenated interior vector. For λ>0 use Tλ=(I+λ L_graph)^−1 and choose
    c(B)=Tλ H(B)/(sqrt(N)||H(B)||),
with zero when H=0, extended zero at perimeter. This is B-measurable and constant down each hidden column. Both row-current and hidden DLR integration by parts permit such weights: B fixed under every varied hidden q, so no derivative of c in hidden rows; exterior gradient identity already valid pointwise B and is multiplied by c, no exterior integration by parts with c. True generators remain connector-only and fixed under varied hidden q. The test is a mathematical choice using unknown exact source gradients, not a computed estimator or a claim the gradient lower is available.

Its actual signed coherent signal in normalized gradient units is
    **Sλ(B)=Σ_i c_i·H_i = Hᵀ Tλ H/(sqrt(N)||H||)≥0.**       (1)
Thus there is **no sign cancellation** in this source-tested boundary pairing. For H≠0, Sλ≥||H||/[sqrt(N)(1+8λ)], nonzero precisely if at least one actual interior gradient is nonzero. This is an exact root-frame source test, not a deterministic average of arbitrary vectors. For λ large it may nevertheless shrink the source.

Genuine deterministic norm controls per B:
    ||c||²≤1/N,     Σ_edges ||c_i−c_j||² = cᵀL_graph c≤1/(4λ N),
since max_{x≥0} x/(1+λx)^2=1/(4λ). Thus Σ_i|c_i|≤1, and jump square cost uniform, despite random vector signs. No assumption coefficient jumps cancel.

## 2. True source-selected weighted current identity and paid errors

Let j_(v,p)(B)=E[(f−g)D_(v,·)τ_p|B] in true transported generator coordinates. Actual v52 hidden DLR Ward conservation and v53 matched normal cancellation apply with each column's vector c_i as coefficient (B-measurable and fixed for all varied links). Summing finite patch gives
    **Sλ = √β Σ_i c_i·n_(m,i)
          + √β Σ_(transverse interior faces p=(u,v)) (c_u−c_v)·j_(u,p)
          + √β Σ_(transverse interior faces p=(u,v)) c_v·r_p.**    (2)
Here n terminal same true inward normal current, r_p=E[(f−g)(D_u+D_v)τ_p|B] actual curvature mismatch vector in common labels. All unpaired spatial/time boundary faces have zero coefficient (perimeter weights zero), not removed by a physical time truncation. Pair algebra is exact: c_u·j_u+c_v·j_v=(c_u−c_v)·j_u+c_v·r_p. No independent sign changes of connector frames, no false free cancellation of arbitrary adaptive weights.

Use audited v53 actual estimates for each distinct oriented shared face:
    ||√β j_u||₂ ≤ C√(Dℓ),
    ||√β r_p||₂ ≤ C n_p/√β √Dℓ,
where n_p=l for time face, n_p=l+τ for spatial z neighbor in layer l, true rectangle comparisons and curvature×face defect mechanism counted once. The term estimates are true original source-weighted thermal moments, not conditional pointwise bounds on B.

Unlike deterministic taper, cannot pull |c_i(B)| outside expectations. Use its deterministic square-norm bound **inside** each sample's sum, then integrate. In any layer, at most C N graph edges have nonzero jumps (each interior vertex degree≤4). Pointwise Cauchy and integration give
    ||Σ_edges (c_u−c_v)·√β j_u||₂²
       ≤ (1/(4λ N)) Σ_(active edges) E β |j_u|²
       ≤ C λ^-1 Dℓ.
Similarly at most C N terms arrive at interior v with nonzero c_v and each v bounded number (two forward oriented edges suffice), so Σ_faces |c_v|²≤C/N. Thus
    ||Σ_faces c_v·√β r_p||₂²
       ≤ (C/N) Σ_(active edges) E β|r_p|²
       ≤ C (l+s−1)² D ℓ²/β.
No independence between weights and true source currents, or among edges, was used. Summing over m layers,
    **|| Sλ − √β Σ_i c_i·n_(m,i) ||₂
       ≤ C_r m/√λ ·√(Dℓ)
          + C_r [m(m+1)+m(s−1)]/√β ·√D ℓ.**           (3)
For D=0 exact true source current zero; h=0 trivial. This bound has no spatial width factor, pays ordinary source-tested coefficient jumps and worst actual time footprint. Larger λ smooths weights but attenuates graph high-frequency source. Actual signed terminal pairing uses the same c(B), not arbitrary post-selected hidden weights.

## 3. Exact actual graph-energy criterion for a sizable noncanceling signal

Define actual normalized boundary RMS source energy
    U(B)=||H(B)||/sqrt(N),    E_boundary=E_μ U²=Σ_i E|G_i|²/(Nβ).
No relation E_boundary to J assumed or proved. For graph spectral cutoff Λ≥0 define p_Λ(B)=||1_(L_graph≤Λ)H||²/||H||² when H≠0, otherwise zero. This is actual source-weighted **transverse spatial/original-time label graph** energy, not Haar angular/conditional one-link diffusion spectrum. Exact filter gives
    Sλ≥U p_Λ/(1+λΛ).
If actual weighted spectral mass satisfies E[U² p_Λ]≥η E_boundary, then by Jensen under actual source weight U²/E_boundary (zero if total zero),
    **||Sλ||₂ ≥ η/(1+λΛ) sqrt(E_boundary).**             (4)
For Λ=1/λ actual low graph mode source fraction η suffices for half η. Alternatively Jensen in the per-B spectral measure gives Sλ≥U/(1+λ〈H,L_graph H〉/||H||²). These are exact source-specific diagnostics, no assertion H lies in low graph band.

A complementary necessity for this actual source test: for any M>0, with Λ=M/λ, Sλ≤U[p_Λ+1/(1+M)] (upper filter ≤1 on low band, ≤1/(1+M) above). If actual ||Sλ||₂≥η sqrt(E_boundary), choose M≥2/η; then triangle yields E[U² p_Λ²]≥(η²/4) E_boundary and hence E[U² p_Λ]≥(η²/4) E_boundary. Thus an actual sizable smoothed signal at large λ necessarily has appreciable low transverse graph energy; not just unweighted source variance. No generic counterexample substituted for true canonical H.

If independently E_boundary≥cJ and η bounded below with λΛ≤1, then (4) gives a legitimate noncanceling actual signal ≥(η√c/2)√J; if true paid RHS(3) no larger than half that, exact terminal signed pairing lower follows. Even the unconditional Sλ nonzero iff H nonzero doesn't give desired scale, and large λ with no actual band control may drastically diminish it; choosing λ small yields nonzero signal but ordinary jump cost. This is a precise source-tested weighting alternative to averaging gradients with predetermined signs, not a new physical fraction.

## 4. Scope

All true original μ, genuine extra-separated original-time geometry, actual B-measurable source-tested weights and signed current pairings. Prior skew curvature×face mechanism and source thermal moments reused once. Novel source-dependent graph-resolvent noncancellation, legal adaptive coefficient square-cost bound and weighted spectral sufficient/necessary diagnostic. No actual E_boundary/J or low transverse graph energy proven, no actual λ,m,s physical coverage making (3) small, no uniform J/A_h or ℓ assumed. No inference from auxiliary graph spectrum to physical time transfer, no source nondecay, no physical squared q>3, cap/hidden/continuum or mass-gap proof. No native training or Lean claim.
