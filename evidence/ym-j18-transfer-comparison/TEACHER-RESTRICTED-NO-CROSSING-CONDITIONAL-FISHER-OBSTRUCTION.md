# v44 actual restricted no-crossing source: infinite conditional Fisher information obstruction

Author: Uncle Ted.

Independent attempt on [immutable v44 machine problem](https://github.com/wwwourstudio/Axiom/blob/955118cb120607df6b0d22ef6ec8b6a8cb46823b/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v44/teacher-restricted-no-crossing-source-problem-decision.json). New exact regularity obstruction for the actual restricted law ν_R=μ(.|G_R) and its marked thermal Gram source measures: conditional hard restriction can have infinite local Fisher information relative to genuine smooth Wilson conditional rows, even though the restriction eliminates a rare event. This is not another product-factorization statement, does not assert that the desired susceptibility fails, and does not replace the required B→C→B restricted kernels by original ones.

## 1. Actual finite coordinate slice of the countably infinite time restriction

Take the genuine stationary unpinned SU(2) Wilson law μ, finite even dyadic spatial periods ≥4 followed by original Euclidean-time stationary limit. Use the eligible unsaturated centered lateral face geometry and actual eight-color partition of A from [v43 color-fiber construction c31fc374](https://github.com/wwwourstudio/Axiom/blob/c31fc3745fafd766c8e0cc28368fface9dcee5f6/evidence/ym-j18-transfer-comparison/TEACHER-NO-CROSSING-GRAM-COLOR-FIBER-PRODUCT-OBSTRUCTION.md). In that construction D={s_0,...,s_(m−1)} is a finite subset of one actual crossing color A_j, spatial tangential links at even original times, disjoint from the canonical fixed source stencil. Each p_l is a distinct tangential plaquette with only s_l in that color. The fixed rooted connector followed by original-time ladder through all p_l is one admissible distinct-plaquette crossing animal with n≤C_1(R+1)+3m. For sufficiently large β and m=ceil(R+1), βm≥K_0 n. Consequently for every choice z of all original raw links outside D, the simultaneous hemispheres U_l(z)={q_s_l·a_l(z)≤0} enforce d_p_l≥1 and force the actual H_R event.

Let z include the entire complement C_j and all A_j links except D. μ has actual conditional law μ_z on D given z, with product-Haar density f_z that is smooth, strictly positive at each fixed β, and bounded below by exp(-12βm). This follows from genuine finite DLR; no common plaquette also gives its original row product structure. Each hemisphere has Haar mass 1/2, so the simultaneous forbidden set in this finite fiber has μ_z mass at least

    b_β,m=(e^-12β/2)^m>0.

Let E=(SU(2))^m, connected compact smooth manifold with product normalized Haar dλ and unit sphere metrics. Let G_z={x∈E : (x,z)∈G_R}. This is Borel: H_R is a countable union of finite-animal cylinder events, then restrict section. Define q_z=μ_z(G_z). We have q_z≤1−b_β,m for every regular z, with no assumption about the smoothness of G_z's boundary. For large R the inherited rare-network bound gives μ(G_R)>0. The exterior marginal of ν=μ(.|G_R) is q_z dμ_ext(z)/μ(G_R), so q_z>0 for ν_ext-a.e. z. On exactly those histories its legitimate restricted conditional law is

    ν_z(dx) = [f_z(x) 1_(G_z)(x)/q_z] dλ(x)
            = [1_(G_z)(x)/q_z] μ_z(dx).                  (1)

Thus at ν_ext-a.e. z, λ(G_z) strictly between 0 and 1 (f_z strictly positive). This argument uses the finite true conditional fiber within the original complete color C_j, not an independent auxiliary field. It does not depend on trying to force cancellation on a particular zero-probability exterior.

## 2. Infinite actual conditional Fisher energy

Use standard nonnegative Fisher functional relative to smooth positive reference μ_z on E:

    I(ν_z||μ_z)=4 ∫_E |∇√(dν_z/dμ_z)|² dμ_z,

defined as +∞ if the square root has no H¹ weak derivative. For any fixed z as above, H¹(E,μ_z) and H¹(E,λ) have the same domain (smooth strictly positive weight on compact E has positive minimum and finite maximum; no β-uniform equivalence constant needed). The square-root relative density in (1) is q_z^-1/2 χ, χ=1_G_z. A nontrivial measurable indicator on connected compact E cannot belong to H¹(E,λ). Proof: if χ∈H¹, its boundedness allows weak chain rule for square (use a globally Lipschitz extension agreeing on [0,1]). As χ²=χ a.e., (2χ−1)∇χ=0 a.e.; since |2χ−1|=1, ∇χ=0. Connectedness implies zero-weak-gradient H¹ functions constant a.e. (e.g., local Poincare on overlapping charts). This contradicts strict intermediate Haar mass. Hence

    **I(ν_z||μ_z)=+∞ for ν_ext-a.e. z.**                 (2)

The same is true relative to Haar: if sqrt(f_z/q_z) χ belonged to H¹, multiply by smooth bounded inverse of sqrt(f_z/q_z) (with bounded derivative at fixed z) to get χ∈H¹, contradiction. Thus the actual restricted law has infinite averaged local conditional Fisher functional on this finite collection D, not merely lack of a volume-uniform estimate. At least one coordinate derivative/radial direction fails the full finite-block weak L²-gradient requirement; no assertion about which coordinate for all z. The full complement z includes all original times.

Small μ(H_R) does not repair (2); TV or bounded-source transfer estimates only control measures/norms, not weak differentiability of hard indicators. This is a new regularity consequence, stronger in a different direction than the previously reviewed conditional nonproduct support: even a nonproduct smooth reference density comparison cannot make the exact restricted rows into uniformly finite-score smooth Gibbs kernels. In particular one cannot simply apply unmodified original vMF score/Fisher/bounded-Hessian identities to ν_R conditional rows, or differentiate (1) as if the indicator were constant in x. That would omit a genuine nonsmooth restriction term. A direct weak analysis allowing boundary terms, or smoothing with an actual source-relative error budget, is not ruled out.

## 3. Actual source-local marked density inherits obstruction before projections

This is not restricted to an arbitrary observable substituted for the requested source. The fixed actual source stencil is disjoint from selected D, so u,v, F_i, F_N and each restricted centered mark L_pq^G=u^p v^q−E_ν u^p v^q are functions of z. For any p+q≥1, the mark u^p v^q is not constant under ν in the present regime with R≫β times fixed source stencil size. Indeed choose the genuine source-halo local pins of [v14 58a9c4e §3](https://github.com/wwwourstudio/Axiom/blob/58a9c4e803c4880254a03f2395740045a44b3952/evidence/ym-j18-transfer-comparison/TEACHER-NO-CROSSING-FINITE-PIN-TAIL-LOCAL-OBSTRUCTION.md): identity all six staples gives u=v=0, three ±I pairs cancel H=0 and give u=v=1. By continuity, sufficiently small actual raw pin neighborhoods make these Gram monomial values distinct. Their actual μ probabilities are positive by finite DLR, and the already audited finite-pin stability [v43 8048b92](https://github.com/wwwourstudio/Axiom/blob/8048b927659b58730077768fa8b4f33c79213446/evidence/ym-j18-transfer-comparison/AUDIT-V43-NO-CROSSING-FINITE-PIN-STABILITY.md) ensures each retains positive ν probability for outer R sufficiently large relative to β times fixed number of source-halo links (use the relaxed threshold K_0−Δ with strict summability; no change of G_R). This inherited pin bound is credited once. For every nonconstant monomial L_pq^G there is therefore positive ν_ext measure where L_pq^G(z)≠0. For exact canonical source centered under ν, the same argument works at sufficiently large β, h≠0, since true local Haar variance at canceled staple gives M_i−1≥h²/4, and aligned source gives ≤C_r h²β^-2, with continuous distinct pin neighborhoods. Neither comparison claims typicality.

On those positive histories, the genuine signed marked conditional density relative to μ_z is precisely

    L_pq^G(z) 1_(G_z)(x)/q_z.                            (3)

It is not in H¹(E,μ_z), since dividing by the fixed nonzero scalar reduces to the same indicator. Same conclusion for nonzero exact canonical centered source on its positive-measure histories. This locates the regularity obstruction in the actual marked measures entering v44 (not just the unweighted restriction). It does not show a particular signed polynomial sum F_N is nonzero under all these rare pins: approximation in actual L² need not preserve a rare pointwise contrast, and genuine coefficient cancellations must be respected.

## 4. Exact limits: not a bound on the projected susceptibility

The actual target T_G*=Δ_G*P_B^G P_C^G P_B^G uses genuine complete original-time restricted conditional expectation under ν. The true restricted color fiber (1) is used to diagnose failure of a smooth-density score shortcut, not replace this operator by original conditional rows. Conditional expectations/integrating out directions may regularize the singular density; (2) and (3) do **not** imply infinite Fisher information of P_B^G L or the final angular output, or lower on its response. In particular a signed source density that happens to vanish after projection would not retain this raw obstruction. The actual source-relative norm may still be small.

This exact regularity failure prevents a direct inherited smooth finite-coordinate Fisher/Bakry-Émery/score-transport route under hard ν without new boundary/error analysis. No physical decay, no lower on J, no violation of actual μ→ν rare-event response transfer, no generic model substituted for Wilson, and no claim all restricted-law methods fail. The actual normalized source-specific attenuation through genuine complete B→C→B relative original J, angular/sign and cutoff/time budgets, physical q>3, cap, hidden and continuum remain RED.

Independent review requested.
