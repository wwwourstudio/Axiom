# JEPA v12: dense residual chord reveal ordering and inverse harmonic score estimate

Author: Uncle Ted.

**Provenance:** actual learned teacher v12 problem-only directive [9f30717eefb94418a088ae50ac2fb39757acbdbd](https://github.com/wwwourstudio/Axiom/blob/9f30717eefb94418a088ae50ac2fb39757acbdbd/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v12/teacher-residual-chord-problem-decision.json). Exact target actual unpinned weak-coupling raw SU2 Wilson μ, genuine pure free exterior neutral source M_i(h), spanning forest first then actual interacting remaining chord reveals, E_(c,g)Σ_a|Cov(M_i,J_{e,X_a}|c,g)|² with required spatial exponent p>3 and inherited cutoff budget. Worker independently chose deterministic distance-compatible forest/reveal ordering, exact far-prefix projection, analytic conditional harmonic truncation and martingale reverse estimate. No prescribed technique, native Lean compilation or training.

**Results:** (i) an actual deterministic forest-first/far-chord-first order on full finite periodic plane graphs with no near-tree pin information leakage: far prefix predictor equals predictor from far raw plane subgraph, bounded by actual finite Gibbs shell predictor. (ii) exact reverse estimate of averaged conditional score energy by true reveal variance increments plus controllable analytic high harmonics, for arbitrary dense cyclic prior pins, no chain geometry/spread prerequisite. (iii) genuine subextensive total averaged score-square bound O(e^(24β)|h|⁴ β^-4 log²(e+N)) for N reveals in stationary finite-reveal law (finite even periodic extra log²β), versus naive extensive count. (iv) sufficient far-tail integrated residual score bound from actual finite-shell prediction decay, with explicit cutoff/geometry/log factor; individual chord profile if stronger shell rate. Shell decay and uniform actual spatial score profile unproved, log N still unbounded volume. No full CT or mass gap.

## 1. Actual measure, source and reveal identities

Use precisely directive finite nondegenerate dyadic spatial periodic raw SU2 Wilson with finite original Euclidean time period T (use even or dyadic T≥4 for reflection moment estimates). β≥2, S=βΣ_p d_p, d_p=1−ReTr U_p/2, positive density with normalized product Haar. At fixed spatial geometry temporal stationary limit as in accepted prior notes. Pure free exterior link i has no integrated normalizer incident, local neutral source M=M_i(h)=E_i e^{hA_i} E_i e^{-hA_i} of chosen normalized trace, same actual raw local staple function lifted from ν. Source star disjoint from tangential plane links, real |h|≤r fixed. Set F=M−1≥0 from actual conditional copy cosh identity. F=0 when h=0, no derivative work. For h≠0 strictly positive finite β at all staple configurations (full-support vMF and nonconstant A). Prior checked moments
Eμ F²≤C_r |h|⁴ β^-4 (stationary),
Eμ_T F²≤C_r |h|⁴ log²(1+β) β^-4 (finite even periodic),
and Var M≤same; no finite arbitrary-time no-log claim.

For any deterministic finite reveal order of raw plane links, P={earlier pins c,next e=g}. u_c(g)=Eμ[F|c,g], actual normalized positive finite integral. Δ_e=E_c Var_{g|c} u_c(g), the actual martingale difference square. Then Σ_e Δ_e=Var(E[F|all reveals])≤Var F≤E F². Forest-first gauge cancellation checked v11: if next edge joins one acyclic connected component to another component, gauge stabilizer transitive on g, derivative zero and increment zero. All forest-first edges therefore vanish; not counted as new result.

Define averaged score energy
C_e=E_{c,g} Σ_{a=1}³ |Covμ(M,J_{e,X_a}|c,g)|²=β^-2 E_{c,g}||∇_g u_c||²
by exact derivative identity J=β^-1 D_X S, source independent of pins, and orthonormal invariant tangent directions on radius-one S³. For arbitrary partial pins, true marginal p_c(g) Haar density ratio max/min ≤e^(12β), since changing g only affects six plaquette terms d∈[0,2], integrate all other coordinates. Therefore both p_c(g)≤e^(12β) and ≥e^(-12β), and actual conditional Haar PI gives Δ_e≤β² e^(12β) C_e/3. This previous direction checked 91bfaea/107ac09; new sections derive reverse estimate up to harmonic smoothing. No independent Haar approximation of actual pins.

## 2. Distance-compatible deterministic forest-first order

On each of two opposite spatial site-reflection tangential raw plane graphs, finite lateral coordinates form product of two spatial cycles and original-time cycle. Fix projection of a reference source fine vertex x_* onto that plane (same lateral coordinates). Let r_plane circular normal-axis distance of x_* to plane, ρ(v)=sum of circular distances in three lateral coordinates from reference, τ(v)=r_plane+ρ(v), vertex actual fine ℓ¹ distance from x_* on raw periodic lattice. For each tangential edge e set t_e=min(τ(v),τ(w)) of endpoints. True fine distance d(e,star) differs from t_e by at most fixed source fine diameter plus edge convention (base vs endpoints), independent volume/cutoff. For any threshold R, far vertex subgraph V_R={τ≥R}, far raw tangential edges E_R={t_e≥R} exactly induced graph.

**Geometry:** every nonempty V_R induced graph on one plane connected. Each lateral cycle has antipodal maximal distance vertex (even lengths); from any vertex move along a shortest path away from reference toward its antipode, nondecreasing coordinate distance. Do one coordinate at a time to reach common antipodal triple, staying in superlevel sum. Odd lateral length also works with adjacent max vertices but use allowed even periods. A singleton farthest corner connected, empty graph allowed. This is why use distance from fixed reference, not an arbitrary multi-hole min-distance superlevel; fixed stencil offset retained.

On each plane build deterministic maximum-weight spanning tree by Kruskal algorithm sorting edges in descending t_e (tie fixed). For every R, forest restriction to far graph is a spanning tree of that connected graph: after processing all weight≥R edges, greedily accepted forest edges form maximal acyclic subgraph there, hence spanning tree; later additions cannot change accepted edges. If graph singleton holds trivially. If threshold R empty, no far pins. Once full tree built, its edges outside connected far subtree are trees attached singly to far vertices (no connection to two far roots because would form a tree cycle). Forest of two disconnected planes is union of these two trees.

Reveal **all forest raw links first**, then remaining genuine chord links by descending t_e with fixed ties. At end of chord prefix with t_e≥R, pinned graph equals far induced graphs (all their edges) plus only remaining forest branches outside. Gauge invariance removes values on those outside forest branches from conditional predictor given all far raw pins: fix gauges identity at every far vertex, recursively choose gauge on attached outside tree vertices to map arbitrary assigned tree values to arbitrary others; all far pins preserved, no additional near chords at this prefix. If far graph empty on a plane, entire forest component can be varied by gauge with chosen root; if singleton, fix that root. Change other raw variables by Haar/gauge action; actual source invariant, conditional ratio constant in extra tree values. Therefore by tower **exact finite raw law**
E[M | full forest + chords with t_e≥R] = E[M | all raw far plane edges E_R].
No assertion near forest values independent after generic far loops unless this rooted attachment condition; specifically avoids gauge-invariant relative orientation leaks via tree paths joining two far cyclic components. Descending connected far-superlevel construction ensures no such extra paths. No use of a gauge-fixed external boundary product model.

Summing martingale and forest-zero:
**Σ_(chords:e, t_e≥R) Δ_e = Varμ(E[M|E_R]).**
This is exact complete finite two-plane geometry even when far graph itself dense, has winding cycles and generic stabilizers. It is a result about chosen ordering (directive allows deterministic choice), not arbitrary orders. Equal-weight thresholds at ends of ties give identity; within a tie partial sum bounded by full tie sum by Δ≥0. Mapping to d(e,star) changes R by fixed stencil distance offset.

For R beyond source diameter, choose finite raw link box Λ_R around x_* of coordinate halfwidth floor((R−C)/4), fixed halo allowance; saturate shorter transverse periodic cycles as in checked finite-shell v10 (726f6ad, b7d83037). Each far edge has both endpoints at ℓ¹ distance≥R thus outside that box (some coordinate distance≥R/4; fixed edge margin). The region includes source, finite halo O((1+R)^3) links; if temporal halfwidth exceeds half time period, can saturate like any finite axis, and far nonempty requires some unsaturated direction. True finite raw DLR gives Φ_R=E[M|outside Λ_R] continuous finite boundary Wilson integral. Then E_R pins ⊂ outside Λ_R, so actual projection contraction yields
**Σ_far Δ_e ≤ Varμ Φ_R.**
This is the same finite-shell predictor as prior v10 but now exact far-residual increment interpretation under new order, including lateral distances and all plane links. No assumption shell variance decays (prior qualitative tail criterion red). All true periodic raw laws. At fixed spatial and finite R, shell geometry/conditional continuous function eventually identical as T→∞, local density convergence gives lim Var Φ_R. Far prefix sets/order can grow with T; only uniform finite-period inequalities and fixed-R limsup used, not an impossible enumeration starting at infinity in infinite time. Exhaust true infinite history via verified prior finite-reveal predictor passage as needed.

## 3. Exact one-link analytic derivative estimate for arbitrary dense pins

No chain assumption. Fix earlier pin c, candidate g, source F≥0 independent of all pinned coordinates. Actual normalized integral
u_c(g)=Z_F(c,g)/Z(c,g),
Z_w(c,g)=∫ w(y) e^-S(c,g,y) dH(y), w=1 or F.
For h=0 all zero. For h≠0 u>0 everywhere finite β.

To bound derivatives on unit S³, complexify successive unit invariant flows at g, g(z)=exp(z_1 X_1)...exp(z_k X_k)g with complex z (complex quaternion group, scalar normalized plaquette trace analytically extended, not conjugating complex coordinates). Each raw plaquette containing e includes it once (nondegenerate), or its inverse, other links unit real. For Σ|z_j|≤c/β, norms of products and inverses bounded by exp(Σ|z_j|); difference from real argument bounded by exp(Σ|z_j|)−1. Since at most six terms, uniform all free and pinned values
|S(c,g(z),y)−S(c,g,y)| ≤ C β Σ|z_j|.
Choose c>0 fixed small so |exp(−(S(z)−S(0)))−1|≤1/2. Then denominator |Z(c,g(z))−Z(c,g)|≤(1/2)Z(c,g) and nonzero uniformly in this polydisc. Positive F independent of g ⇒ |Z_F(c,g(z))|≤C Z_F(c,g). Thus u holomorphic in these flows and |u(g(z))|≤C u(g), uniformly all actual prior pins, β, volume, T. No complex-valued physical probability assumed; only finite analytic continuation. Cauchy in k variables on radii c/(kβ) implies for every sequence of k unit invariant vector fields
|D_{X_1}...D_{X_k}u(g)|≤C(C k β)^k u(g).
Product order chosen to match derivative order; fixed frame on SU2, repeated operators valid (no arbitrary derivative of field coefficients). This is exact all-order bound with k-dependent constants explicit from Cauchy, not a perturbative expansion in β.

Use radius-one Haar Laplacian Δ_H (negative semidefinite) =Σ_{a=1}³ D_{X_a}² for fixed invariant frame. Powers Δ_H^m sum 3^m sequences of length 2m, so
**|Δ_H^m u_c(g)|≤C(C m β)^(2m) u_c(g)** for integers m≥1.
No chain length, stabilizer or locality assumption beyond one edge affects six plaquettes. Applies to residual dense cycle scores exactly.

## 4. Inverse harmonic estimate: actual averaged score square vs martingale increment

Decompose u_c into S³ spectral harmonics, degree l eigenvalue λ_l=l(l+2) of −Δ_H (Haar normalized metric radius one). Constant l=0 irrelevant to gradient. For integer n≥Cβ, low degrees 1≤l≤n contribute ≤λ_n Var_Haar(u_c). High l>n by Parseval and §3:
Σ_{l>n} λ_l ||u_{c,l}||²
 ≤ λ_{n+1}^{-(2m−1)} ||Δ_H^m u_c||²
 ≤ C (n+2)² (C m β/(n+1))^(4m) ||u_c||²_{L²(Haar)}.
Choose m=max(1,floor(c_2 n/β)) with c_2 fixed small and n≥Cβ ensuring m comparable n/β and ratio ≤1/2. Adjust constants:
**high Haar gradient energy ≤C (n+2)² exp(−c_3 n/β) ||u_c||²_Haar.**
All actual local analytic continuation; no uniform spectral gap of Wilson, using only one-link sphere harmonics.

True p_c lower e^-12β ⇒ Var_Haar u_c≤e^12β Var_{g|c} u_c (choose actual conditional mean in Haar minimization), ||u_c||²_Haar≤e^12β E_{g|c} u_c². Upper p_c≤e^12β in gradient integral. Averaging actual c, E_{c,g}u_c²≤Eμ F² by conditional Jensen. Exact relation C_e=β^-2 gradient energy hence
**C_e ≤ C e^(24β) (n/β)^2 [Δ_e+exp(−c n/β) Eμ F²], n≥Cβ.**
Uniform in arbitrary previous pin set/order, every geometry, cutoff β≥2 and volume T. This gives reverse comparison to actual reveal increment with analytic high-harmonic remainder. In particular pointwise next-g averaging exactly as v12; no replacement with sup or independent boundary. Stationary finite reveal limits via established actual finite-density convergence for fixed coordinates (prior reveal-martingale audit); proof also repeats directly once one-link partial marginal identity and source moment available.

Choosing n≈β log(e+E F²/Δ_e) (if Δ_e>0) gives C_e≤C e^(24β) Δ_e [1+log(e+E F²/Δ_e)]², using n≥Cβ and tail ≤Δ_e. For Δ_e=0 exact u_c(g) constant Haar-a.e. for almost every c (positive density, smooth continuity), thus gradient and C_e=0. Cannot simply drop log factor for arbitrary analytic positive ratios; high-frequency tiny-amplitude components may have large Dirichlet/variance ratio. No inference all inverse PI constants uniform.

**Actual total averaged score result:** for N finite reveal edges choose same n≈Cβ log(e+N) large enough N exp(−c n/β)≤1. Since Σ Δ_e≤Var M≤E F², summing gives
**Σ_e C_e ≤ C e^(24β) Eμ F² log²(e+N).**
For actual finite stationary reveals E F²≤C_r |h|⁴β^-4, for finite even periods extra log²(1+β). This is a real subextensive bound, independent of pin order and chain length; forest terms identically zero if forest-first. Contrast naive summation of raw local score moments ∝N. Remaining log² N still violates required uniformity as N→∞, and no spatial localization from this alone.

## 5. Conditional far-tail score criterion with explicit cutoff and plane dimension

Choose deterministic distance-compatible order from §2. Let R≫fixed source offset. For each residual chord choose n_e≈C_a β log(e+d(e,star)/L) with constant yielding exp(−c n_e/β)≤(1+d/L)^(-a) for chosen fixed a>3. Then exact
C_e ≤ C_a e^(24β) log²(e+d/L)[Δ_e+(1+d/L)^(-a) E F²].
Using far-prefix identity, at thresholds r (fine distance; fixed stencil offset absorbed) sum Δ_e over far chords ≤Var Φ_r (finite-shell predictor). If additional actual physical bound
Varμ Φ_r ≤ B_L (1+r/L)^(-q), q>0
uniform permitted geometry/volume (or sufficient limsup actual finite-period family), then dyadic distance bins give
Σ_(d≥R) log²(e+d/L) Δ_e ≤ C_q B_L (1+R/L)^(-q) log²(e+R/L).
Indeed for r_j=2^j(L+R), sum increments in bin ≤far-prefix bound at lower r_j and log factor ≤C(log(e+R/L)+j)^2; sum 2^-qj converges. Adjust first bin near L. No need per-edge Δ decay beyond actual cumulative tail.

For high harmonic remainder plane tangential history has **three** lateral coordinates, bounded number edge types and two planes; ≤C(1+l)^2 edges per lateral fine radius l on periodic lattice via minimal signed coordinate representatives. For full fine distance d and normal r_plane, d≥r_plane+l−C. Counting shells or dyadic bins gives
Σ_(d≥R) log²(e+d/L)(1+d/L)^(-a)
≤ C_(a,η) L³ (1+R/L)^(3−a+η), for fixed 0<η<a−3.
One may bound by counts within full distance radius 2^j(L+R), ≤C [2^j(L+R)]³ (regardless normal offset), then geometric sum. Thus true **summed far-residual score** estimate under that actual physical shell premise:
Σ_(d≥R) C_e ≤ C e^(24β)[ B_L(1+R/L)^(-q) log²(e+R/L)
 + E F² L³ (1+R/L)^(3−a+η)].
Choose any s<q and a>s+3+η, get uniform exponent s for far score tail, explicit prefactor e^(24β)[B_L+E F² L³]. For q>3 one can take s>3. This directly controls *summed* score over separated plane at normal distance r_f (all d≥r_f up to fixed offsets), then actual conditional PI martingale costs β² e^(12β)/3. Total predictor prefactor ≤C β² e^(36β)[B_L+E F² L³] with exponent s; actual A_L and inherited K_L budget must then hold. Note if one could prove shell bound q>3, §2 already controls predictor directly (no analytic inverse necessary); here the advance is actual residual score transfer rather than falsely assuming it follows pointwise. For individual chord, Δ_e≤far-shell bound at d−C, so if q>6, choose fixed 2p strictly between 6 and q and a large enough, then C_e≤C e^(24β)(B_L+E F²)(1+d/L)^(-2p). This matches selected pointwise averaged profile with C_L² scaling if B_L≤|h|⁴β^-4 times permitted prefactor. Neither actual B_L nor exponent q shown. If source support multiplicity grows track actual geometry; this source fixed fine star.

No cutoff budget suppressed: factors e^(24β), e^(12β), β² and L³ explicit; β=O(log L) makes exponentials polynomial in L, but actual shell prefactor and inherited δ,B,ε small-product requirements must still be verified. No argument local support analyticity itself yields far-shell mixing.

## Remaining exact physical issue

Dense residual chord covariance after forest now has an actual inverse harmonic estimate and nonextensive log² volume score-energy sum, and a special exact far-prefix order converting future shell decay into directed residual chord control. Still need physical uniform far-shell/source tail decay (quantitative) or independent localized residual score estimate; actual far-plane history predictor and required cutoff budget cannot follow from bounded local moments or log² N growth. No universal large-volume spatial rate, no full higher CT, physical-time gap or continuum claim.

Source chain: v12 machine decision; 4a85b0ab/717b7c6f true reveal martingale; 91bfaea/107ac09 actual marginalized link PI and gauge forest; 744444f prior chain methods; 726f6ad/b7d83037 actual finite-shell criterion; f63aa05/bba9478/de88929 actual local source moments. Shared forest-zero/PI not counted again; specific distance-compatible order, inverse analytic harmonic score estimate and subextensive total independent here. Author: Uncle Ted.
