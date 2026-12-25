# JEPA v24: actual gauge-fixed replica swap comparison for a whole local Wilson cube

Author: Uncle Ted.

**Exact machine-selected problem:** [v24 6e5deb42](https://github.com/wwwourstudio/Axiom/blob/6e5deb421537f9041e0bfa963fc629469c010478/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v24/teacher-collective-outside-block-problem-decision.json). Independent method: true finite conditional interior-tree gauge fixing, boundary-anchored Wilson-loop comparison for two conditional replicas, and canonical coordinate swaps with an annealed density-ratio/one-link variance comparison. Analytic proof only, no fabricated experiment, training or native Lean. Inherited actual no-log plaquette tails and source moments. Not assuming conditional exterior independence, flat transport, global auxiliary gap or uniform physical decay.

**Result (scope).** For a nonwrapping raw 4D cube of side R≥3, use all links incident to strictly interior vertices as finite update region Ω. Let n=|Ω|, m the number of its non-tree links. For any actual centered gauge-invariant evolving source residual r, the true collective conditional variance J_Ω=||r−E_Ω r||² is controlled by a sum of true elementary raw non-tree site losses with a nonlinear lower independent of β and total volume (constants explicitly deteriorate with R). A deterministic sweep of these actual one-link projections therefore yields genuine collective conditional decay for a whole local cube, not just v23's special fixed B∪T blocks. In particular, for A_h=|h|⁴β^-4 and constants c,C_r,C positive independent R,β,volume (except explicit R,n,m),
    
    ||r||²−||S_Ω r||²
       ≥ J_Ω/[2 m²(m+1)] (J_Ω/(C_r A_h))^(C n R⁴).       (A)

Take zero case trivially. Repetition controls conditional-centered norm to the same actual outside-Ω mean at explicit polynomial auxiliary sweep rate, with exponent deteriorating as O(nR⁴). No E_Ω applied as correction, no exact high-dimensional block integral needed. This removes the crude whole-region exp(−Cβ n) penalty in this conditional variance comparison at fixed R and normalized signal, but **does not show the outside-cube mean decays as R grows**, overlapping-radius losses are nonsummable, or physical q>3.

## 1. Geometry, actual conditional gauge fixing

Use stationary actual unpinned SU(2) Wilson raw μ_β, β≥2, finite even dyadic spatial periods≥4, original Euclidean-time stationary limit. Exact canonical r₅ and original neutral source F_i from v24; no serialization of alternative sixth/clean eighth branches. All r considered obtained by genuine finite conditional compositions, preserving gauge invariance, centering, ||r||₄≤C_r |h|²β^-2 from actual source moments. h=0 trivial. Geometry below is local, valid when each finite periodic axis involved is sufficiently long to contain a nonwrapping [0,R]^4 fine-lattice cube (e.g. N_min>2R+4); time axis may be infinite in stationary limit. This restriction matters.

Translate an integer cube Λ=[0,R]^4 in an unwrapped lift. Strictly interior vertices I={1,…,R−1}^4. Define Ω of all raw positive links with at least one endpoint in I, hence both endpoints in Λ. Pure boundary links (both endpoints boundary) belong to the exterior C. Every plaquette containing an Ω link is entirely within Λ: an interior endpoint has every coordinate strictly interior, and any perpendicular unit shift of that edge reaches at most the boundary, never beyond. Incident plaquette collection ℘_Ω has cardinality ≤6n.

Choose boundary root b=(0,1,1,1), first interior vertex v₀=(1,1,1,1). Choose tree D consisting of b→v₀ plus a rooted tree of the interior lattice vertices (e.g. predecessor decreases first coordinate above 1 until v₀). Each root path has length≤1+4(R−2), and b is the *only* boundary vertex in this tree. There are |I| tree links (positive raw orientation understood; inverse if traversed backward). Let M=Ω\D, m=|M|≥1. All bounds allow n,m explicitly, n=O(R⁴).

For fixed exterior c, the actual finite conditional law of Ω is normalized density exp(−βΣ_{p∈℘_Ω} d_p) relative product normalized Haar, d_p=1−ReTr U_p/2. No flat or independent exterior. Let t be the raw tree coordinates and x non-tree raw coordinates. Define the unique interior gauge transformation g_v equal to the ordered product of tree links along b→v (g_b=1), and g=1 at all vertices outside I. Gauge action U_xy→g_x U_xy g_y^−1 sends all tree links to identity. For each non-tree link e=(x,y), denote its transformed coordinate by z_e=g_x U_e g_y^−1. For fixed tree t, these are separate left/right Haar-preserving transforms of non-tree variables. Thus raw coordinate change (t,x)→(t,z) preserves product Haar (triangular measure-preserving map; no Faddeev-Popov density). The action and r invariant under interior gauge, exterior c unchanged. Consequently conditional law given c factors into product independent Haar tree t and a **gauge-fixed conditional measure** π_c(dz) ∝ exp(−A_c(z)) dz on all m non-tree variables, A_c(z)=βΣ_{p∈℘_Ω} d_p(c,D=1,z). The function r(c,t,x)=f_c(z) is independent of original tree coordinates after this map, with same conditional moments and variance. This is only a finite gauge-coordinate reformulation of actual law.

For any e in M, tree gauge transform is independent of e. The actual raw one-link conditional law given other raw variables, with tree and exterior fixed, is mapped by this same Haar isometry to the one-coordinate conditional π_c(dz_e|z_{-e}). The exponent agrees by exact gauge invariance. In particular
    J_Ω(r)=E_c Var_{π_c} f_c,
    ||Q_e r||²=E_c E_{π_c} Var_{π_c,e} f_c      (e∈M),     (1)
where Q_e=I−E_e actual raw single-link normalized projection. The equality does not extend by the same argument to a tree-edge update, which is why we use non-tree links only. This does not require executing gauge fixing as an actual corrective operation. Exact raw conditional projections remain the only operations below.

## 2. Boundary-anchored pair chord cost from actual Wilson plaquette tails

For each boundary vertex v of Λ pick a path on boundary edges (all exterior) from b to v of length O(R). Such a path exists by going from b to a corner on the face x₁=0, then to v along a face containing it (if that face is coordinate R, first traverse that coordinate on a boundary edge). Let H_v(c) be that exterior path transport, and define H_v=1 for interior vertices (tree path identity after gauge fixing). For each non-tree link e=(x,y), choose closed root path ℓ_e: b→x along its interior tree or chosen exterior boundary path, then e, then reverse path y→b. In gauge-fixed coordinates its holonomy is H_x z_e H_y^−1. Therefore the boundary-dependent reference z_e^*(c)=H_x^−1 H_y satisfies
    ||z_e−z_e^*(c)|| = ||U_(ℓ_e)−1||                        (2)
(quaternion Euclidean chord, left/right invariant; at b gauge identity so raw loop same holonomy). This reference need not simultaneously minimize all plaquettes; it is only a comparison frame.

ℓ_e lies in Λ, length O(R), and has an elementary square filling in this cube with at most C R² squares, counting multiplicity. One explicit lattice homotopy projects one coordinate to zero at a time: for each loop edge perpendicular to that axis, sweeping it to the face crosses ≤R elementary squares; edges parallel to axis collapse to a point and their corresponding connecting segments cancel. The loop lies in closed cube throughout. Repeat four axes; each projected edge count no larger than original, so ≤4R·length(ℓ_e) squares. Elementary plaquette replacement changes ordered path transport by a conjugated plaquette holonomy; inserting/deleting immediate inverses does not change it. Telescoping through this filling and unitarity bounds ||U_(ℓ_e)−1|| by sum of actual plaquette chords ||U_p−1||, even arbitrary curvature, not treating matrices as identical. Consequently with a fixed multiset ℱ_e of at most C R² plaquettes (some boundary-only) in cube,
    ||z_e−z_e^*||² ≤ |ℱ_e| Σ_(p∈ℱ_e) ||U_p−1||²
                    = 2|ℱ_e| Σ_(p∈ℱ_e) d_p.              (3)
If filling empty, loop trivial and chord zero. All plaquette deficits gauge invariant; under actual conditional raw law and its gauge-fixed version they are exactly original values.

Draw two independent *conditional* gauge-fixed replicas X,Y from π_c, with c sampled from genuine actual raw exterior law. Their one-copy plaquette deficit marginals are actual stationary Wilson, because (t,z) conditional factorization and gauge invariance; no independence across exterior or different plaquettes. Both replicas have same reference z_e^*(c). Thus d_e=||X_e−Y_e|| satisfies
    β d_e² ≤4|ℱ_e| Σ_(p∈ℱ_e) β[d_p(X)+d_p(Y)].
Using accepted actual no-log plaquette tail f63aa05, E exp(a0 β d_p)≤C0 for fixed a0<1/8; choose a0=1/16. Coefficient total of bound per edge ≤C R⁴. Generalized Hölder with normalized coefficient weights yields
    E_pair exp(β d_e²/(C R⁴)) ≤ C_0                         (4)
(fixed constant C enlarged by 1/a0). This is a true annealed bound for gauge-fixed conditional replicas. It is not a pointwise claim about arbitrary fixed boundary, nor about closeness of raw unequivalently gauged links, nor does it erase winding outside the allowed cube. Gauge fixing is needed so two replicas can be compared to the same boundary frame; simple raw coordinate hybrids without it could differ O(1) just by independent interior gauge.

## 3. Simultaneous canonical replica swaps: annealed action-cost bound

Choose deterministic order e₁,…,e_m of all non-tree Ω raw coordinates in gauge-fixed representation. For X,Y independently π_c, let (X^j,Y^j) be the pair obtained by swapping the first j coordinates, j=0,…,m; start (X,Y), end (Y,X). Tree stays identity. Each map (X,Y)→(X^j,Y^j) is an exact permutation of product Haar coordinates (measure preserving involution), even though **not** invariant under π_c×π_c. Both configurations are legitimate gauge-fixed non-tree configurations with the same actual exterior; no artificial new physical distribution is presumed.

For any hybrid X^j, each plaquette holonomy is a product of at most four unit link matrices, differences from original X bounded by the sum of replaced coordinate chords around that plaque (inverse preserves chord). Thus ||U_p(X^j)−1||≤||U_p(X)−1||+Σ_(e∈p∩M) d_e, and
    d_p(X^j) ≤ 2d_p(X)+4 Σ_(e∈p∩M) d_e².
Same comparing Y^j to Y. Sum over incident ℘_Ω (each e lies in at most six) yields for every j,
    A_c(X^j)+A_c(Y^j)−A_c(X)−A_c(Y)
       ≤ W(X,Y;c)
       := βΣ_(p∈℘_Ω)[d_p(X)+d_p(Y)]+48βΣ_(e∈M)d_e².      (5)
All terms nonnegative. Using the explicit bound from (3) on each d_e², W upper is a weighted sum of actual one-copy defect variables βd_p(X), βd_p(Y), with total weight ≤C n R⁴ (multiplicities allowed). All these variables individually have exponential moment ≤C0 at exponent a0. A single generalized Hölder weighted by coefficient proportions therefore proves
    E_pair exp(W/(C n R⁴)) ≤ C_0; 
    P_pair(W>H) ≤ C_0 exp(−H/(C n R⁴)), H≥0.              (6)
This is cutoff-volume-independent at fixed actual local cube geometry, not a claim W small uniformly in R.

Write π_c density w.r.t. product Haar. Exact normalized product density ratio between original and j-th hybrid is exp[A_c(X^j)+A_c(Y^j)−A_c(X)−A_c(Y)] (normalizers cancel). On W≤H, original density is therefore bounded by e^H times **each** hybrid density, and hence by e^H times the minimum of consecutive hybrid densities. This particular minimum is crucial for correct comparison to actual single-link conditional variance; naive comparison to independent marginal replacements would not suffice.

## 4. One-coordinate reversible swap energy bounded by genuine raw site variance

At j-th canonical swap, integrate first over fixed exterior c, then product Haar on gauge-fixed pair coordinates. Let z,z′ denote the preceding hybrid pair (X^{j−1},Y^{j−1}); following pair σ_e(z,z′) swaps coordinate e=e_j only. Denote product density D_c(z,z′)=π_c(z)π_c(z′). By above, on original good pair event W≤H and product-Haar change of variables, 
    E_(π_c×π_c) [1_(W≤H) |f_c(X^j)−f_c(X^(j−1))|²]
      ≤ e^H ∫ min(D_c(z,z′), D_c(σ_e(z,z′)))
               |f_c(z^swap)−f_c(z)|² dz dz′.                (7)
Here z^swap is first configuration after swap. Dropping transformed event is valid because integrand nonnegative; inequality not replacing physical law by hybrid law. The RHS is a standard reversible swap flux, used only as analytic comparison. We do not perform such swaps as actual corrections.

To bound integral, fix both non-e coordinate sets z_-e,z′_-e. Their π_c marginal densities factor and unchanged by swap. Let p(a),q(b) be their respective actual normalized one-coordinate conditional densities; integrate over a=z_e,b=z′_e. Swap weight k(a,b)=min(p(a)q(b),p(b)q(a)). Its first marginal ∫k(a,b) db≤p(a); its second ∫k(a,b) da≤p(b) (use the *swapped* density for second). Let v(a)=f_c(z_-e,a) and vbar=∫p(a)v(a)da. Then
    ∫ k(a,b)|v(a)−v(b)|² da db
       ≤2∫k(a,b)(|v(a)−vbar|²+|v(b)−vbar|²)
       ≤4 Var_p v.
This uses neither uniform p/q comparison nor independence of distinct spatial links; only exact conditional densities and swap minimum. Integrate both complement marginals: RHS 4E_{π_c} Var_{π_c,e} f_c. By (1), final actual c average gives 4||Q_e r||². All integrals finite since inherited L⁴, or by nonnegative approximation. This is the genuine one-link raw conditional energy. No frozen gauge tree used in physical update; chosen e non-tree ensures coordinate law and actual raw Q_e coincide under gauge change.

## 5. Whole localized conditional variance and actual nonlinear elementary sweep

Since X^m=Y, telescoping m successive swap differences and Cauchy give |f_c(X)−f_c(Y)|²≤m Σ_j |f_c(X^j)−f_c(X^{j−1})|². Actual collective conditional variance J_Ω is one half expected left difference squared. Restrict to W≤H, use (7) and the preceding true site comparison; then
    E_pair [½|f_c(X)−f_c(Y)|² 1_(W≤H)]
        ≤ 2m e^H Σ_(e∈M)||Q_e r||².
For excluded pair part, both endpoints actual gauge-fixed marginal of r, so Cauchy and true source L⁴ amplitude give
    E_pair [½|f_c(X)−f_c(Y)|² 1_(W>H)]
        ≤ C ||r||₄² exp(−H/(C′ n R⁴))
        ≤ C_r A_h exp(−H/(C′ n R⁴)).
Here C′ absorbs factor2 from square-root tail (6), A_h=h⁴β^-4. Thus for all H≥0,
    Σ_(e∈M)||Q_e r||² ≥ e^−H/(2m)
           [J_Ω(r)−C_r A_h exp(−H/(C′ n R⁴))]_+.           (8)
This is the new actual collective outside-Ω conditional variance comparison for a whole raw cube, not a collapsed-site sum assumption, not whole-region Haar comparison costing exp(Cβn). It includes both temporal and spatial non-tree raw links simultaneously. J_Ω controls any actual gauge-invariant evolved residual r via its conditional variance, not a frozen source or leading quadratic. If J_Ω=0 nothing is inferred about E_Ω r. The measure comparison uses annealed moment of actual replica cost; not a uniform fixed-exterior gap.

For J_Ω>0 choose A*=C′_r A_h with C′_r large enough that J_Ω≤||r||²≤A* and constant tail coefficient≤A*/2. Choose H=C′ n R⁴ log(A*/J_Ω), then excluded term≤J_Ω/2. This gives
    Σ_(e∈M)||Q_e r||² ≥ J_Ω/(4m) (J_Ω/A*)^(C′ n R⁴).   (9)
Constants independent β, total volume and R except shown factors. May retain maximum with any older finite local bound; if J_Ω/A* tiny this is extremely weak.

Now perform **actual** deterministic one-link sweep S_Ω=E_(e_m)…E_(e_1) on the evolving gauge-invariant r, without touching tree links in this sweep. All are genuine normalized raw conditional projections. For r_j actual successive changed residual, true squared norm loss L=Σ_j||Q_(e_j) r_(j−1)||². For each original initial innovation ||Q_(e_j) r||≤Σ_{k≤j}||Q_(e_k) r_(k−1)|| by projection contraction and telescoping. Square and sum to get Σ||Q_e r||²≤m(m+1)L/2 (exact ordered loss algebra checked v22, not independence of overlaps). Combine (9) to prove (A) with exponent p=C′ n R⁴. This is exact nonlinearly controlled collective loss across **overlapping incident stencils** of elementary raw updates (distinct raw variables but shared plaquettes allowed). It bypasses previous B plaquette-independent/partial-collapse size restriction, and truly controls full conditional J_Ω including tree coordinates because gauge-invariant r depends only on non-tree quotient variables. No approximate transformed residual matrices or ignored covariance fields.

## 6. Repetition, support, and why physical target remains red

Each actual update is on a link of Ω, so E_Ω S_Ω=E_Ω by tower. True centering/gauge invariance preserved; r_n after n_s sweeps obeys exact source L⁴ upper uniformly, and J_n=||r_n−E_Ωr₀||². Since all updated Ω-link incident plaquettes stay in Λ, support remains prior finite support union this coordinate halo, not growing with repeated sweep count. No E_Ω applied as update. Conditional contraction (A), p=C′nR⁴, η=1/[2m²(m+1)], x_n=J_n/A*≤1, gives x_(n+1)≤x_n(1−η x_n^p). Zero stays zero; else (1−η x_n^p)^−p≥1+pη x_n^p, so x_(n+1)^−p≥x_n^−p+pη. Therefore
    J_n≤A*(1+pη n_s)^(-1/p).
This is genuine whole local cube conditional convergence under elementary true mixed-direction updates, uniform β and total volume for fixed cube size (iteration count now elementary sweeps, not high-dimensional exact block integrations). Distinct scope from fixed v23 B∪T, which had joint posterior m-dependent bound; here gauge quotient, actual replica swaps and no-log plaquette fills handle arbitrary neighboring links in a whole cube. Actual overlapping incident plaquettes explicitly accounted in W and ordered sweep.

For expanding cubes, outside mean E_Ω r₀ still may carry all collective low residual. The exponent p=O(n R⁴)=O(R⁸) for 4D cube, small fraction η=O(m^-3) even before source ratio, so this is not a physical-scale rate or practicably small sweep count when R~a^-1 and β logarithmic. No argument that outside means decrease at q>3, that a covering of overlapping cubes gives sufficient aggregate conditional variance, that winding across saturated periods is controlled, or that normalized ratio is bounded below. Need stronger spatial localization/collective actual mean estimate with cutoff-compatible cumulative rate. This is not a proof of physical nondecay, uniform Yang–Mills gap, higher CT or continuum construction.

Inputs: actual stationary no-log plaquette tails and source L⁴ moments f63aa05/03518e2; exact ordered true projection losses v22 bbd0b0af and fixed-local conditional renewal v23 b53aa18. Gauge-coordinate change, plaquette-fill pair-cost estimate and swap-flux-to-raw conditional comparison are the new proof. No serial addition of independent prior branches. Author: Uncle Ted.
