# Bottom-up Yang–Mills transfer gap obligation ledger
Author: Uncle Ted.

**Scope and status.** This is a finite-lattice conditional proof program, not a proof of the continuum mass gap. N = native finite Lean verification (source cited); F = finite mathematical derivation, no native claim; L = established literature cited; R = missing model-specific rigorous bound/identification. Uniform means over lattice spacing, volume, blocking scale and admissible exterior sectors where required, not per individual finite model. J.18 remains conditional.

## A. Exact reflected restriction and projected chain assembly

| Atom | Statement and hypotheses | Dependencies/status |
|---|---|---|
| A0 | Actual calibrated P = J* T^b J after ground-state transformation is a Markov kernel with reversible stationary μ, valid on precise quotient and common physical slice. | R; source law, positivity, symmetry and scale must match actual Wilson archive, not a heat bath substituted for P. |
| A1 | Exhaustive measurable disjoint cells X_i, p_i=μ(X_i)>0, μ_i=μ(·∩X_i)/p_i, including every admissible good and large-field cell. | R model-specific construction/coverage; F finite definition. |
| A2 | Reflected K_i(x,dy)=P(x,dy)1_{X_i}(y)+P(x,X_iᶜ)δ_x(dy), stationary and reversible μ_i; p_i E_{K_i}=intracell energy exactly. | A0,A1; F, measured primitives independently native by gluing worker. |
| A3 | Reference conditional full-cell sweep S_i has stationary μ_i and Var_{μ_i}≤E_{S_i}/r₀ for uniform r₀>0. | R; actual conditional action and sweep normalization. Wu spectral-radius influence or Caputo–Menz–Tetali factorization requires explicit high-temperature weak-dependence assumptions; isolated random link normally loses O(1/N). |
| A4 | Compare reference finite stationary edge flow q_i to K_i physical stationary edge flow M_i: two-step mediator γ_i≥0, ∑_zγ(x,z,y)=q_i(x,y), first/second edge loading ≤M_i/α₀. | R physical overlap/mediator loading uniform in **all** cells; pointwise overlap sufficient, not necessary. No direct density domination of singular single-link heat bath. |
| A5 | E_{q_i}≤4E_{M_i}/α₀ (two-edge path and squared triangle); sufficient mediator γ=q·min(row x,row y)/overlap, provided overlap≥α₀ and stationary q row/column marginals. | A4; N TwoHopComparison.lean, OverlapConstruction.lean. |
| A6 | λ_r≥α₀r₀/4 for reflected cells, weighted sum λ_r W≤E_in where W=∑p_i Var_{μ_i}f. | A2,A3,A5; F; uniform inputs R. |
| A7 | Projected chain ̄P_ij=M(X_i,X_j)/p_i; stationary p_i, reversible, stochastic; E_c=Dirichlet form applied to cell means. | A0,A1; exact source CoarseProjection, F/N in source. |
| A8a | Good G mass≥1−δ, 0≤δ<1/2. | R stationary tail mass caused by actual Wilson law, cannot use arbitrary simulation. |
| A8b | For each bad cell i∉G, ∑_{j∈G}̄P_ij≥ε>0 uniform. | R actual bad→good escape; conditional route via cell-averaged relative Doob edge ratio, native conditional gluing worker. |
| A8c | For every S⊆G, actual restricted good cut flow≥h min(p(S),p(G\S)), h>0 uniform. | R actual good internal cut estimate; path comparison A5 can help only with matching reference and restricted energy/cut normalization. |
| A8d | Set α=h(1−2δ)≤1 (weaken h), c=min(ε,αε/(1+ε−α))>0 uniform actual ̄P conductance. | A8a-c; N NeoWilsonMixedCuts.uniform_sharp_exact_projected_conductance (0fdae7e...). |
| A9 | λ_c≥c²/2 by reversible Markov Cheeger inequality with stationary p, half-mass-normalized flow. | A7,A8d; L, constants must match native source convention. |
| A10 | Outside exit bound ∑_{y outside X_i}M(x,y)≤γ μ(x), γ≤1 for Markov P; E_c≤3E_out+3γW from squared three-segment path and symmetry. | A0,A1; N finite ReflectedPartitionGap.partition_coarse_bridge. General measure lifted by independent gluing worker. |
| A11 | Var= W+B with B=∑p_i(m_i−μf)²; E_P=E_in+E_out (offdiag reflected holding contributes zero). | A1,A2; F exact, source conditional variance identity. |
| A12 | G=min(λ_c/3,λ_rλ_c/(3γ+λ_c)); E_P≥G Var. | A6,A9,A10,A11; N decomposition_gap (scalar); no need assume separate abstract bridge defect when using genuine reflected physical restrictions. From α₀,r₀,c, γ≤1 gives G≥min(c²/6, α₀r₀c²/[4(6+c²)]). |
| A13 | If P positive selfadjoint, compressed contraction ≤1−G; physical exponent ≥−log(1−G)/τ where τ=b·a or precise calibration, 0<τ≤τmax. | A0,A12; F conditional; quotient/complement and continuum reconstruction remain R. |

A3 and A4 are separate; a bare Haar local conditional floor does not prove either uniform sweep gap or physical comparison. A8b and A8c do not follow from small stationary bad mass alone. If recursively refining cells, track depth; multiplying fixed factors at unbounded depth can erase all uniform gain. Reference sources: Jerrum et al. math/0503537, Diaconis–Saloff-Coste path comparison, Wu math/0611635, Caputo–Menz–Tetali 1405.0608. See RELATED-MATH.md.

## B. Spatial block influence alternative (not a different statement assumed as gap)

| Atom | Statement and hypotheses | Dependencies/status |
|---|---|---|
| B0 | Construct actual compatible joint Euclidean slab law on blocks A (physical target slice) and B (all other variables incl physical source Z); (Z,A) edge marginal equals μ(dz)P(z,da). Common coordinate conditional product reference/support and exact gauge quotient. | R actual matching, not bare spatial Gibbs or product proxy. |
| B1 | Actual conditional p_i(u|x) proportional to exp(−S_eff(u,x)) on common support; D_ij = sup over x,y differing only j of osc_u(S_eff(u,x)−S_eff(u,y)). | R model-specific mixed effective action, includes blocked/ground-state terms. |
| B2 | For common-support likelihood ratio r=p/q∈[l,h], E_qr=1, h/l≤e^D: TV=E_q(r−1)+≤(1−l)(h−1)/(h−l)≤tanh(D/4); equal constant ratio gives TV=0. | B1; F expectation algebra and scalar N InfluenceAtoms inequality. If supports differ, ratio bound invalid; use coupling on actual strata. |
| B3 | Upper influence matrix C_ij=tanh(D_ij/4), weighted ℓ1 column norms a_A=||C_AA||_{w,1}<1, a_B analogous, b_AB=||C_AB||_{w,1}, b_BA analogous. Uniform positive weights and η=(b_AB/(1−a_A))(b_BA/(1−a_B))≤η₀<1. | B1,B2; R actual entries and block norm. Global q<1/2 sufficient, not demanded. Bare Wilson shared plaquettes give only D≤4β·#shared, useless to show decay with β→∞. |
| B4 | Telescoping conditional TV over unequal coordinates gives ≤∑ C_ij 1{x_j≠y_j}; maximal coupling realizes mismatch probability TV. | B2; F finite product/full support; conditional supports/strata need model-specific proof. |
| B5 | Stationary maximal coupling random scan within A for two fixed B boundaries yields p_A≤C_AA p_A+C_AB δ_B after canceling unchanged coordinates. | B4; F finite full support irreducible conditional chains and finite joint stationary coupling; not assumed general continuous. |
| B6 | Weight-sum p≤a_A p+b_AB D ⇒ p≤κ_AB D, κ_AB=b_AB/(1−a_A). | B3,B5; N scalar block_weighted_elimination. |
| B7 | Conditional distributions of A Lipschitz in B boundary for weighted Hamming W1 with factor κ_AB; reverse κ_BA. | B6; F coupling estimate; general measurable extension required if actual model continuous. |
| B8 | Alternating conditional expectation A→B→A: positive selfadjoint finite operator with eigenmode Lipschitz contraction η=κ_AB κ_BA. Nonconstant eigenmodes have positive Lipschitz seminorm, hence centered spectrum≤η and max correlation ρ≤√η. | B7; F finite; actual continuous spectral contraction/density extension R. |
| B9 | For centered F, U=E[F|A],V=E[F|B]; S=||U||²+||V||²=<F,U+V>, ||U+V||²≤(1+ρ)S; gives (1−ρ)||F||²≤2||F||²−||U||²−||V||² (two-block variance factorization). | B8; N scalar two_projection_variance, F conditional expectation algebra. |
| B10 | Since Z measurable in B and A,Z have same μ, covariance bound <f,Pf>≤ρ Var gives E_P≥(1−√η)Var directly. Independently P² edge law via source and Var(f(A)|Z)≥Var conditional on B in expectation yields E_{P²}≥(1−√η)Var; E_{P²}≤2E_P. | B0,B8,B9; F; never identify compressed P² with P_{2b}. |
| B11 | Uniform physical exponent and complement/continuum gates as A13. | B0,B3,B8,B10; R final Wilson proof. |

B9 for a source-target-only pair is essentially equivalent to controlling maximal correlation. Thus deriving actual spatial influence B1–B3 from the matching action is the real advance required, not assuming B9. See BLOCK-CONDITIONAL-ROUTE.md. Finite positive counterexample: synchronous independent bit kernel with per-site gap 2ε has extreme row overlap exponentially small in N, yet uniform full gap. Tiny reflected cell of mass p can have gap p under full refresh (global gap 1). These refute necessity of uniform full-row overlap or arbitrary tiny-cell gap, not Yang–Mills.

**Remaining gates in both pathways:** precise actual Wilson source and ground-state law, uniform fixed physical scale control, discarded/complementary sector and off-block defect, continuum construction and OS reconstruction. No finite numerical experiment resolves these.
