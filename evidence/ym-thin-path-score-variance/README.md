# Pointwise bounded-path Wilson force variance and the relative Schur criterion

**Author: Uncle Ted.**

Extends the exact raw straight-path results in [local coercivity](../ym-thin-path-exact-local-coercivity/README.md) and [physical channel](../ym-thin-path-physical-channel/README.md). Analytic deductions, not native Lean or proof of the full-volume covariance K, W3, or mass gap.

## Actual deterministic conditional variance

Fix one observed coarse path of length L in the actual SU(2) Wilson law, β=β_W. Use the exact prefix Haar twist of the linked note while every other observed coarse coordinate is fixed. Each of ≤6L affected plaquettes contains one rotated link with generator norm 1/L. Thus pointwise |S'|≤6β, |S''|≤R=6β/L, |S'''|≤6β/L². The positive integral Z is the exact Haar-fiber marginal density, and f=log Z is 2π-periodic (intermediate prefixes are Haar-translated at a full rotation). Differentiating under the compact finite-volume integral,

    f' = −E S'
    f'' = −E S'' + Var(S')
    f''' = −E S''' + 3 Cov(S',S'') − E[(S'−E S')³].

Expectations are the actual conditional Wilson law. Hence f''≥−R, and integrating this inequality forward/backward over a period shows |f'|≤πR. The third derivative is bounded by J=6β/L²+432β²/L+1728β³, using |Cov(A,B)|≤4 sup|A| sup|B| and |A−EA|≤2 sup|A|. If f''(θ)=A>0 and J>0, Lipschitz continuity gives f'(θ+t)−f'(θ)≥At−Jt²/2. Put t=A/J; the difference is ≤2πR. Thus f''≤2√(πRJ) (β=0 trivial), and

    Var(S' | coarse configuration) ≤ R + 2√(πRJ) = O(β² / √L)

for β≥1 and L large. This is pointwise uniform in every exterior retained configuration and volume for a **single** path score, and tends to zero at β=O(log L). No convexity or rarity assumption. Stationary time-zero limits pass via bounded local fiber insertions and conditional densities as in the linked thin-path note.

For a fixed product direction X supported on M distinct paths with Σ||X_c||op²=1, simultaneous independent prefix twists give |S'|≤6β√M, |S''|≤24β/L and |S'''|≤96β/L². The last two follow because for each plaquette the sum A_p of retained generator norms has ΣA_p²≤24/L and max A_p≤4/L. The scalar single-coordinate bound on f' now implies globally bounded collective directional derivative |f'|≤π(6β/L)√M, even though a collective curve need not be periodic. The same third derivative formula gives

    J_M = 96β/L² + 1728β²√M/L + 1728β³M^(3/2)
    Var(S'_X | V) ≤ 24β/L + 2√(π(6β/L)√M · J_M).

Thus covariance operator restricted to M supported paths is O(β² M/√L), vanishing for M fixed (or M=o(√L/β²)). Does not bound arbitrary-volume K, nor imply spatial decay.

## Actual volume-independent cross-gradient

Conditional prefix Haar variables P_i for i<L, total P_L=V. Choose fine fiber generator directions Y_i with Y_0=Y_L=0. A combined coarse/fiber variation P_i(θ,t)=exp((i/L)θX_c) exp(tY_i)P_i gives

    U_i(θ,t)=P_(i−1)^−1 exp(−tY_(i−1)) exp(θX_c/L) exp(tY_i)P_i.

Here i is integer index. Nonpath links are ordinary left exponential variations. Inverse oriented actions reverse signs/order, preserving norms. Each plaquette has at most eight fiber generator occurrences; each prefix variable affects ≤2 fine links and thus occurs in ≤12 plaquettes. If B_p sums fiber norms on plaquette, ΣB_p²≤96||Y||². The retained norm sums satisfy ΣA_p²≤24||X||²/L. A mixed product trace derivative has magnitude ≤2A_p B_p, so exact action derivative bound is

    |D_X D_Y S|≤48β/√L ||X||||Y||.

Hence the round product-group conditional fiber gradient squared of force F_X is ≤2304β²/L ||X||², **pointwise with no total-volume factor**. A true conditional gradient Poincaré estimate for this force class with C_fib=o(L/β²) would imply full K→0. That remains unproved.

## Conditional Brascamp–Lieb / relative Schur alternative, no uniform fiber eigenvalue required

On an actual fixed convex fiber coordinate domain with density exp(−U(V,ξ))/Z, include all coordinate/gauge/Haar/coarea/counterterm factors in U. The differentiated score must use the same U. Let H_ξξ>0 be the fiber Hessian, H_ξV the mixed Hessian. A relative estimate H_Vξ H_ξξ^−1 H_ξV≤k_0 I gives, by Brascamp–Lieb variance,

    Var(∂_V U·X|V)≤E[X^T H_Vξ H_ξξ^−1 H_ξV X]≤k_0||X||².

If the joint Hessian is positive semidefinite and H_VV≤rI, Schur complement gives k_0≤r by testing the joint quadratic on (X,−H_ξξ^−1 H_ξV X). This does not require H_ξξ to have a cutoff-uniform lower eigenvalue. On a bounded convex fiber with semidefinite joint Hessian one may add σI to the fiber Hessian (density times exp(−σ||ξ||²/2)), keep positive joint form, apply BL and let σ↓0 by dominated convergence. This is exact for a joint positive quadratic Gaussian even with arbitrarily soft eliminated modes. It is not the actual nonlinear Wilson conditional law unless the fixed domain, derivatives/boundary, relative Hessian and density identifications are proved. Primary sources: [Brascamp–Lieb](https://doi.org/10.1016/0022-1236(76)90004-5), [Kolesnikov–Milman weighted boundary variants](https://arxiv.org/abs/1310.2526).

## Actual convexity obstruction and the rarity error

In ordinary L≥3 independent straight path blocking there are free links outside observed paths; choose a link at transverse interior grid coordinates. Set that link U_e=−I and all others I, preserving coarse identity holonomies. Vary it along exp(tX)(−I) with unit-op X. The six incident plaquettes contribute β(1+cos t) each, giving conditional action geodesic Hessian −6β. Product round S³ Haar Ricci is 2, so weighted curvature 2−6β is negative for β>1/3. Exact compact fiber density is positive on a neighborhood; global convexity/Bakry–Émery shortcut is false. All plaquettes central ±I imply full dS=0; differentiating gauge invariance shows pure gauge tangent in Hessian kernel at this critical configuration, so projection off internal gauge directions preserves a negative direction.

More generally in actual prefix fiber variations each plaquette contains at most eight Lie generators. The oriented Hessian calculation in the earlier high-mode note bounds the negative commutator loss by 7 ε times summed squared Frobenius norms per plaquette for ε=max||U_p−I||op. At most 12 occurrences per prefix and Frobenius²=2 operator-norm² give Hess_ξ S≥−84βε I in round metric. On a genuine geodesically convex region with ε≤1/(84β), Ricci+Hess≥1; a valid weighted-boundary BL inequality plus cross-gradient bound would yield restricted K≤2304β²/L. But the established exact stationary Wilson one-link cap bound makes even ONE raw plaquette meeting this threshold have probability O(β^-3/2)→0. It cannot be a high-probability good region, nor can the complement be called rare. Smoothed backgrounds and actual conditional nonlinear fluctuation estimates are necessary.

Partitioning the conditional law into charts creates exact Var(F|V)=E Var(F|V,chart)+Var(E[F|V,chart]|V); localized BL does not bound the second term or unverified bad chart contributions. Worst-case |F|≤6βΣ||X_c|| costs volume. Earlier actual E Cov(F|V)≤R I for fixed directions also does not control pointwise norm: PSD matrices NR e_i e_i^T with i random uniform among N axes have expectation R I but norm NR everywhere and a variable test direction aligns with them. This is a logical countermodel, not actual Wilson scores.

Exact local/bounded-path leaves and the Schur criterion meet the backward K target only conditionally. Full conditional force covariance, nonconvex mixing, physical complementary sectors and continuum construction remain open.
