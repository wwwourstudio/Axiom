# Thin-path Wilson blocking: exact local Haar comparison, averaged score bound, and flat-fiber obstruction

**Author: Uncle Ted.**

This note concerns the actual ordinary SU(2) Wilson law and **independent straight-path holonomy blocking** of [Shabir–Gunara–Faizal v1](https://arxiv.org/html/2612.30552v1), G.5–G.8, S7.45, G.43–G.45. It does not change the block map of the conditional reference or silently replace its measure. It supplies exact analytic estimates and a counterexample to one proposed flat high-mode argument. The global W3 approximate-tensorization inequality on the complete stationary cell, the bridge to the physical compression, and continuum construction remain open. This is not a native Lean proof, a numerical result, or a Clay mass-gap solution.

## A. Exact one-path change of variables

Fix a finite rectangular ordinary four-dimensional Wilson lattice, sides and blocked sides large enough to have ordinary nondegenerate plaquettes, with Haar link law and action

`S(U)=β_W Σ_p (1−Re tr(U_p)/2)`.

Coarse positively oriented edges are independent straight paths of L fine links, with distinct unoriented fine edges; they may share endpoints. For one chosen coarse path write its fine positively oriented links `U_1,…,U_L`, prefixes `P_i=U_1…U_i` and `P_0=I`, so its coarse value is `V=P_L`. Recursively using left Haar invariance, the change of variables from the U_i to P_i preserves product Haar. It is smooth with inverse `U_i=P_(i−1)^(-1)P_i`; fixing V leaves independent Haar fiber coordinates P_1,…,P_(L−1) for the reference measure exactly. This is the path disintegration in the cited reference, in prefix rather than last-link coordinates.

Choose X∈su(2) with operator norm one; exp(2πX)=I. For θ∈R set

`P_i(θ)=exp(i θ X/L) P_i,quad U_i(θ)=P_(i−1)^(-1) exp(θX/L) P_i.`

Here i is the **integer index**, not the imaginary unit. Hence `V(θ)=exp(θX)V`. The unchanged fiber coordinates after this transformation have exactly the Haar fiber law at V(θ). All other coarse paths remain untouched since they do not share fine edges. Each link curve is an exact exponential left variation with Lie generator Ad_(P_(i−1)^−1)(X/L); its operator norm is 1/L. Traversing an inverse link changes generator to the negative adjoint-transported one, same norm.

A plaquette meets the chosen straight path in at most one edge. There are at most six incident plaquettes per link in dimension four, hence at most 6L affected plaquettes. The second derivative of the real trace of each such plaquette is bounded in absolute value by 2/L² (unitary factors around a traceless anti-Hermitian generator squared). Thus

`|S''(θ)|≤6β_W/L`

uniformly in all fine configurations and θ. It does not assert first derivatives cancel pointwise.

Write Z(V) for the unnormalized exact retained marginal density relative to coarse Haar, with all other observed coarse coordinates held fixed. It may include integration over **all unobserved links and time variables**. By the Haar fiber bijection just proved, along V(θ) it equals the integral of exp(−S(U(θ))) against the same reference fiber Haar measure. Its positive smooth finite-volume logarithm f(θ) obeys

`f''(θ)=−E_θ[S''(θ)]+Var_θ(S'(θ)) ≥−6β_W/L.`

The expectation here is the true conditioned Wilson law; no Gaussian or effective local-action assumption. Because V(θ+2π)=V(θ), the marginal integral is periodic even though the intermediate prefixes shift to different points: their shifts are Haar-preserving reparametrizations of the same fiber at that coarse value. Thus f is 2π-periodic. At a maximum f'=0. Integrating its lower second derivative along a shortest arc of length at most π gives

`osc f ≤ (6β_W/L)π²/2 = 3π²β_W/L = δ_L.`

Any two SU(2) values lie on an orbit of such a unit-speed one-parameter left multiplication, including antipodal values. Consequently the **exact one-coarse-link conditional log-density oscillation** is at most δ_L for every exterior assignment. This argument applies if only a subset of coarse links is observed: other links are integrated over in Z, and the same path changes preserve their reference law. For a bounded block of M selected retained links, telescope one coordinate at a time to get log-density oscillation ≤Mδ_L relative to normalized product Haar given the rest.

Along a logarithmic bare trajectory β_W=O(log L) and fixed physical ℓ=La, δ_L→0. This is a true statement about the **raw straight-path holonomy marginal**, not about a renormalized thick field coordinate, an arbitrary block map, or a gauge-fixed stationary Hamiltonian. Thin bare path holonomies may lose physical information, as the exact tangent obstruction below demonstrates.

## B. Stationary time-zero conditional reference form

The estimate in A is uniform in finite temporal period, including arbitrarily many time slices that are integrated out. At a fixed spatial volume and a fixed nonzero cutoff, take the stationary infinite-time limit defined by the ordinary positive compact Wilson transfer and unique vacuum. The retained variables can be a finite set of spatial coarse paths on the time-zero slice (more finite slices may be included), and all other links are integrated when defining their marginal. For any fixed set of M observed paths, absolute derivatives of the action along these finite prefix transformations up to each fixed finite order are bounded independently of temporal period: only finitely many affected plaquette terms occur, and all group factors are unitary. Consequently the retained density and its derivatives through order two have compactness in the corresponding finite-dimensional smooth topology (bounds up to the next derivative give equicontinuity). The A oscillation estimate gives positive lower and finite upper bounds for the normalized density at fixed M. The physical weak stationary limit from the transfer identifies the unique limiting density, so the finite-period inequalities pass without changing the state. Alternatively integrate inequalities against nonnegative continuous probes of the exterior's coarse coordinates and use stationary weak convergence, then disintegrate; the one-coordinate ratio inequality is retained almost everywhere and, with the continuous positive densities just described, on every fixed exterior value.

For a **bounded local coarse macroblock** at this path scale with M free links, fix all exterior coarse links. To remove internal gauge freedoms without a volume-growing gauge selector, choose a spanning forest of the local graph rooted at its boundary vertices (one root per component/tree); gauge transformations are identity on the boundary. Transform along the forest to make its edges identities. This preserves Haar: in leaf order the tree variables are replaced by the internal-rooted vertex group elements, and every remaining chord is independently left/right transformed by those group elements. The Jacobian relative to Haar is exactly one. The exterior law is unchanged, and gauge invariance of the actual retained density makes it independent of those internal gauge coordinates. The law on remaining chord coordinates is therefore the retained density evaluated at tree links I relative to product Haar. There is no Faddeev–Popov determinant in this anchored discrete construction. If a component has no exterior boundary, choose one root with residual simultaneous conjugation; restricting a Poincaré inequality to invariant functions does not weaken its constant.

The oscillation bound on these free chord variables is still ≤Mδ_L: changing each with the tree fixed changes just that one original coarse link coordinate. With the unit-sphere metric SU(2)≅S³, Haar has first nonzero Laplace eigenvalue 3. Product Poincaré (by the law of total variance or tensorization) and bounded-density comparison give

`Var_m(f) ≤ (e^(Mδ_L)/3) ∫|∇f|² dm`

for this actual **unrestricted block law** or its invariant subspace. To see the comparison constant exactly, write each variance as the infimum over constants and compare the density maximum to minimum, ratio ≤e^(Mδ_L). For the chosen conservative local reference form `(κ_*/τ)∫|∇f|²dm` on the product group, the centered generator has spectral lower edge ≥3κ_*e^(−Mδ_L)/τ and its own time-τ kernel has bounded form coefficient ≥1−exp(−3κ_*e^(−Mδ_L)). This is uniform for M bounded and δ_L bounded. It provides a concrete local reference density/Poincaré leaf in the spirit of J.10/J.11, through a compact product group rather than a Euclidean convex block.

Important limits: the actual W3 problem concerns a full stationary cell law and a sum of conditional block variances. Arbitrary gauge-invariant cell restriction can change the block support, disconnect it, or impose nonproduct constraints. A cell-specific support Poincaré or appropriate exact block partition must be established separately. Nor is the chosen reference contraction the actual physical transfer compression; J.18 (1255–1260) still imposes its bounded comparison, approximate tensorization, and bridge. This calculation does not turn one local generator bound into a full-space gap.

## C. A volume-independent averaged score covariance and Fisher bound

Now vary any finite collection of disjoint observed coarse paths simultaneously with fixed X_c∈su(2), not necessarily unit norm. The prefix changes remain Haar-preserving. Write D for the corresponding product left-invariant vector field on the observed coarse group coordinates. Its norm components are fixed constants; D is divergence-free with respect to coarse product Haar. A plaquette can meet at most four changed edges (one per any one straight path). By the product derivative rule, its Wilson action second derivative in absolute value is at most

`β_W (Σ_{e∈p changed} ||X_c(e)||op/L)² ≤ 4β_W Σ_{e∈p changed}||X_c(e)||op²/L².`

Each path contains L fine edges, and each such edge belongs to at most six plaquettes, so

`|D²S|≤(24β_W/L) Σ_c ||X_c||op² = K_X.`

Let μ be the original stationary fine Wilson law, ν its exact observed marginal, and f=log Z the log of the positive marginal density up to a normalization. In this formula DS and D²S mean the derivatives of S along the lifted simultaneous prefix transformations with original fiber coordinates held fixed in the comparison. They are linear (respectively quadratic) in the fixed directions X. At finite temporal period,

`Df=−E[DS|V],quad D²f=−E[D²S|V]+Var(DS|V).`

Since the left-invariant vector field is Haar divergence-free and there is no boundary in the full group product,

`∫ D²f,dν = −∫(Df)² dν.`

It follows that

`E_ν Var(DS|V)+E_ν (Df)² = E_μ D²S ≤ K_X.`

In particular the matrix of transported path-score covariance averaged over the **actual marginal law** has a uniform operator-form bound `24β_W/L` in fixed directions, with no total-volume factor beyond the squared direction norm. The directional Fisher information has the same bound and the sum of the two quantities satisfies it. This identity also holds for a finite conditional subset of observed links with a fixed exterior, provided D acts only in that subset; the whole product group is integrated with its conditional density. In stationary time zero, take the finite-period limit as in B. DS and D²S are bounded continuous local insertions for fixed finite selected support/directions at fixed a,V, with bounds independent of temporal extent. Mixed integrals with observed-coordinate probes converge by the actual positive-transfer stationary limit. The C² density/conditional mean identity identifies Df, and the variance insertion identity can be passed either by these mixed integrals or by the same stationary density differentiation. No assumption that the compressed operators form a semigroup is used.

For smooth real g on the full observed group product, weighted integration by parts yields an additional fixed-direction quadratic-form estimate:

`∫ g²D²f dν = −∫g²(Df)²dν −2∫g(Dg)Df dν ≤ ∫(Dg)²dν`

by completing a square. Hence

`∫g² Var(DS|V)dν ≤ K_X ||g||²_{L²(ν)} + ||Dg||²_{L²(ν)}.`

This is useful but is **not** a pointwise conditional Hessian estimate, a variable-gradient matrix form bound, or an influence row-sum bound. On an arbitrary cell there may be boundary terms; compactly supported smooth tests in its interior avoid them, but full-cell extension is another matter. The new result avoids a volume factor in averaged force control, not in complete W3.

The precise remaining coupling estimate can be localized via the mixed derivative formula `D_cD_d f=−E[D_cD_d S|V]+Cov(D_c S,D_d S|V)`. The explicit S mixed derivative vanishes unless the two paths meet a common plaquette; otherwise the covariance of the conditional transported forces is the only term. Establishing a spatially summable bound on this covariance (in a norm sufficient for the W3 conditional projections), or a valid variable-gradient inequality with a small relative constant, is an actual unresolved target. A pointwise or variable-gradient bound cannot be read off from the averaged fixed-direction formula.

Why the distinction is necessary: let h(q) be a centered, nonzero bounded real class function on SU(2) with |h|≤1 and Haar second moment σ²>0. The probability on N group variables

`ν_N = 1/2 ∏_i (1+ε h(q_i)) dH_i + 1/2 ∏_i(1−ε h(q_i)) dH_i,quad 0<ε<1`

has each one-site conditional density in [1−ε,1+ε] relative to Haar, regardless of N or exterior (posterior mixture weight). Yet for F=Σ h(q_i), its variance is Nσ²+N(N−1)ε²σ⁴, while the sum of individual conditional variances is ≤N. No uniform approximate tensorization of those one-site conditional variances follows from uniform near-Haar conditional densities alone, even as ε is arbitrarily small but fixed while N grows. This is a mathematical countermodel, not the actual Wilson law. It prevents promoting A/B to full W3 without a quantitative spatial dependence mechanism.

## D. Actual thin-path tangent obstruction, in 4D and 3D

At the identity configuration all path holonomies are I and DQ along a coarse edge is the sum of the infinitesimal link generators on its straight path. It is **not** a volume block average. Work on a periodic four-dimensional lattice of side multiple L in each direction; take L≥3 and enough coarse periods to avoid degenerate plaquettes. Let T be a fixed nonzero anti-Hermitian traceless matrix. Set X₁(x)=T if the three transverse coordinates x₂,x₃,x₄ are not all ≡0 modulo L, and X₁(x)=0 otherwise. Set all other components X_μ=0. This periodic field is constant in the first direction. Thus flat d*X=0 and the tangent is orthogonal to ordinary infinitesimal gauge variations (with the natural link inner product). Every path along direction one starts on a transverse grid point and has zero variation; all other paths are unchanged. The **exact** nonlinear curve U_e(t)=exp(tX_e) stays in the coarse identity fiber, all path products I. The curl is nonzero, so this is not a gauge tangent.

On each transverse L³ period, exactly 6 nearest-neighbor transverse edges join the hole to its neighbors, each contributing ||T||F². Direction-one repetition cancels between numerator and denominator. Therefore the flat discrete curl Rayleigh quotient is exactly

`||dX||²/||X||² = 6/(L³−1).`

At physical spacing a=ℓ/L, divide by a²; the quotient tends to zero at fixed ℓ. The canonical free quadratic fluctuation stiffness in the exact straight-path eliminated tangent therefore has no uniform ℓ⁻² lower bound. This disproves the use of the block-average Neumann gap for this particular exact fiber even at flat background. It is not a theorem that the interacting Wilson conditional measure is gapless, nor a claim about H.33 physical-time transfer energies.

For a spatial **three-dimensional** slice, use transverse 2D torus of side L (L≥8). Set R=⌊L/4⌋, r=max of the two transverse toroidal coordinate distances to the grid point, and

`h(r)=min(1, log(r+1)/log(R+1)).`

Put X₁=h(r)T, independent of x₁, other components zero. Again the exact curve satisfies every coarse path constraint and is divergence-free/non-pure-gauge. Adjacent sites have r differing by at most one. The number of nearest-neighbor edges crossing from r to r+1 (each unoriented once) is at most 32(r+1); this follows from at most 8(r+1) sites on the outer square ring and four incident edges per site. For r<R, |h(r+1)−h(r)|≤1/((r+1)log(R+1)). Hence transverse energy ≤32H_R/log²(R+1)≤64/log(R+1), with H_R≤2log(R+1) for R≥2. The set r≥R has at least L²−(2R−1)²≥3L²/4 sites, where h=1. Thus

`||dX||²/||X||² ≤ (256/3)/(L² log(R+1)).`

Repetition along the first coordinate and over coarse periods again cancels. Physical division by a² tends to zero at ℓ fixed, with logarithmic loss. This is the 2D transverse capacity version of the same obstruction.

## E. Alternative thick-map differential criterion (conditional)

An actual replacement map is not supplied. A sufficient quantitative *geometry* condition is clear, however. Let P be the orthogonal projection on componentwise volume block means on disjoint L-site-side cubes. Let B_U be a normalized, lifted derivative of a proposed thick block map, in the same fine tangent inner product, such that B_U X=0 on the eliminated fiber direction and, on physical horizontal directions,

`||P X−B_U X||≤η||X||,quad η≤1/2`

uniformly. Then `||P X||≤η||X||` in its kernel. A direct volume average in a fixed linear gauge chart has exactly this property there; the actual straight path map fails it. A group-valued average of translated paths with connector transports has gauge-covariant endpoints where defined but may have singular/zero averaged matrices, additional connector derivative terms and nonlocal/overlapping Haar reference. The criterion has to be proved for the chosen map on its actual gauge quotient, with an exact measurable gauge/reflection/time-support-preserving block definition, exact pushed reference and controlled Jacobian and boundary strata; a chosen coordinate average does not establish those claims.

For clarity, even the change from flat to genuine horizontal constraints can be quantified in a small smooth background chart. If α=max||U_e−I||op, the gauge tangent is `(d_U Y)_e=Y_s−Ad_{U_e}Y_t`. Its adjoint differs from flat divergence only in incoming adjoint transports, each difference ≤2α||X_e||F. In dimension four the sum over four incoming edges and Cauchy–Schwarz yield

`||d^*X−d_U^*X||²≤16α²||X||².`

If d_U*X=0, the exact flat lattice identity and cube Neumann Poincaré give

`||dX||²≥[4(1−η²)/L²−16α²]||X||²`

for the proposed fiber directions. Using the exact oriented Wilson Hessian from [the prior high-mode note](../ym-conditional-high-mode-gap/README.md), with ε=max||U_p−I||op, gives

`S''≥β_W/2[(1−ε)(2(1−η²)/L²−1544α²)−18ε]||X||².`

In particular η≤1/2, α≤1/(100L), ε≤1/(144L²) imply `S''≥β_W/(4L²)||X||²`: 1544/10000<1/6, 2(1−η²)≥3/2, 1−ε≥1/2, 18εL²≤1/8, so bracket≥(2/3−1/8)/L²>1/(2L²). This is a concrete conditional thick-map differential target. It still is a Wilson action geodesic Hessian on tangent directions, not the actual conditional density Hessian on the nonlinear constrained submanifold. The latter has fiber acceleration and volume terms unless another exact representation removes them. The earlier microscopic cap obstruction shows these absolute tiny curvature thresholds cannot define the typical **raw fine** good region; smoother coarse backgrounds and exact large-field accounting are required.

## F. What to do next, and what not to claim

1. A/B/C give genuine controlled finite-cutoff reference-law leaves for the actual independent straight-path retained variables. Use them to sharpen a real local conditional support/geometry proof and investigate the explicit transported-force covariance localization.
2. D rules out the naive ℓ⁻² flat conditioned-Hessian step for that map. Use E as a test for a separately justified thick map, or seek a nonquadratic conditional mechanism on its actual thin-path fibers. No change of map is licensed by this note.
3. Uniform near-Haar local oscillation, spectral positivity and the averaged score bound do not control collective W3 in arbitrary volume. Derive an actual weighted force influence/locality or conditional projection contraction. Account for large-field cells, topology/winding, exact physical bridge and complementary modes. The complete continuum construction is independent.

These analytic identities and conditional inequalities reduce the target estimates but do not prove the required full-cell variance inequality of the actual four-dimensional renormalized physical transfer problem.
