# Wilson interaction / coherence study notes, Dec 25 2026

Author: Uncle Ted.

## Verified atomic result

Native Lean 4.37.0-rc2 against the locally loaded actual PlaquetteAction
and UnitaryCharacter formalization compiled all twelve linked declarations
in NeoWilsonMixedInfluence.lean without warnings, sorryAx, or custom axioms.
Four declarations extend the previously committed eight:
* trace_agree_on_path (actual holonomy under link equality);
* mixed_link_action_difference (actual four-corner action);
* normalized_cross_floor (integration and normalization);
* wilson_neighbor_conditional_comparison (actual nearest-interaction density).

The last theorem writes the exact bare Wilson action S with normalized
character, compares g,g' on link i and h,h' on link j, and derives
absolute four-corner mixed action difference <= 4 beta |D_i intersect D_j|,
where D_i is the set of actual paths containing that link. All other
plaquettes cancel exactly. For fixed exterior and common probability
reference m on link i, the normalized conditional density after changing
the exterior link j dominates the old density multiplied by
exp(-4 beta |D_i intersect D_j|). Compactness and continuity give finite
positive normalizers. This proves a quantitative one-neighbor conditional
comparison, not the uniform Wilson physical transfer gap.

Analytic consequences, not yet formalized in Lean:
- Probability densities p and q with q >= c p, 0<=c<=1, have TV distance
  <=1-c. Thus C_ij <=1-exp(-4 beta |D_i intersect D_j|) <=4 beta |D_i intersect D_j|.
- The sharper cross-ratio oscillation bound gives
  C_ij <= tanh(beta |D_i intersect D_j|). To see sharpness of the general
  likelihood-ratio inequality, let r=dq/dp, a<=r<=b, E_p r=1. Convexity
  of |r-1| gives TV<= (b-1)(1-a)/(b-a). Under b/a<=e^D, its maximum is
  (e^(D/2)-1)/(e^(D/2)+1)=tanh(D/4) by the scalar optimization at
  a=e^(-D/2). Here D=4 beta |D_i intersect D_j|.
- On ordinary nondegenerate 4D hypercubic lattice each positive link
  meets six elementary undirected square plaquettes, each has at most
  three other links, so total overlap multiplicity <=18 over neighbors.
  This incidence argument is analytic, not yet formalized. It yields
  conservative sufficient strong-coupling coefficient q<=72 beta, or with
  sharp TV q<=18 beta. If time separation of adjacent links is <=1,
  weighted q_alpha <=exp(alpha) times those bounds. These thresholds refer
  to beta multiplying 1-ReTr/dimension; do not mix normalization conventions.
  They are not weak-coupling estimates or matching-scale conclusions.

Correlated pushed-forward reference: comparing base conditional laws
nu0,nu1 with TV delta, write common submeasure kappa of mass 1-delta
and each remaining submeasure mass delta. Reweight with same positive w
bounded m<=w<=M. The new two probability measures share a normalized
component of mass at least m(1-delta)/(m(1-delta)+M delta).
Thus TV <= R delta/(1-delta+R delta), R=M/m. Split a change of
reference and change of Gibbs action by triangle inequality; add the
appropriate action oscillation estimate. A correlated reference cannot be
replaced by product Haar. Actual H.13 pushed-forward reference delta
and its actual effective action R remain unproved; H.19 summability alone
does not bound their weighted influence norm.

## Source-linked curriculum

1. Rebeschini–van Handel, *Comparison Theorems for Gibbs Measures*,
   https://arxiv.org/abs/1308.4117, PDF Corollary 2.8(6), proof.
   Generalized block comparison uses appropriate local updates, coupling and
   influence-matrix summability. A weighted influence norm below one yields
   exponential spatial decay, with matrix-series representation. Use for
   finite/blocked conditional comparison, weighted matrix path bounds,
   block influence verification, and time-slice mismatch coupling. The
   exact blocked Wilson Gibbs specification, coupling estimates and
   strictly subunit norm are **not** consequences of the theorem.

2. Shen–Zhu–Zhu, *A stochastic analysis approach to lattice Yang–Mills
   at strong coupling*, https://arxiv.org/abs/2204.12737, PDF
   Assumption 1.1, Theorems 1.2/1.4 and Corollary 1.6.
   On fixed unit-spacing periodic lattice with group SU(N) or SO(N), the
   interaction in (1.2) is N beta ReTr (sum over plaquettes).
   Assumption 1.1 requires K_S>0: SU(N), N/2-8N|beta|(d-1);
   SO(N), (N-2)/4-8N|beta|(d-1). For SU(N) this is |beta|<1/[16(d-1)].
   Their beta corresponds to our normalized-character beta divided by N².
   They exploit positive Ricci curvature on group/product and upper bounds
   on action Hessians, with stochastic Langevin coupling; prove uniqueness
   and exponential Wasserstein ergodicity, LSI with factor 2/K_S and
   Poincare with 1/K_S on smooth cylinders, exponential disjoint-support
   covariance bound common exponent c_N(K_S,N,d) with support/norm
   prefactors. Use exact compact Lie algebra Hessians, Ricci margin,
   finite product tensorization, covariance estimates, distance weighting.
   Their stochastic Langevin time is not physical transfer time. Their
   covariance theorem can feed an OS spectral argument only for actual
   matching physical-time observables with dense span. Strong-coupling
   hypotheses do not imply continuum all-scale mass gap.

3. Piazza–Shen, *Log-Sobolev inequality for 2D SU(N) lattice gauge
   theory at all couplings*, https://arxiv.org/abs/2610.35286,
   PDF Theorem 1.1 and §7. On 2D periodic torus at fixed N>=2 and any fixed
   beta, entropy of F² bounded by 2C_{N,beta} times integrated edge gradient
   energy, uniform lattice side length. Two-scale disintegration and
   convolution of positive one-plaquette density approach Haar; suitable
   training atoms are convolution identity, entropy chain rule,
   conditional LSI, coarse potential Hessian, refined spectral transfer.
   The stated constant diverges as beta grows. Dimension is 2, not 4;
   the 2D disintegration identity must not be assumed in 4D.

4. Caputo–Menz–Tetali, *Approximate tensorization of entropy at high
   temperature*, https://arxiv.org/abs/1405.0608, PDF Theorem 2.1
   and Corollary 2.3. Under heat bath ergodicity and their quantitative
   conditional likelihood-ratio coefficients satisfying gamma+kappa<1,
   approximate tensorization has constant 1/(1-gamma-kappa).
   Their bounded pair-interaction/product-reference corollary uses
   q=max_i sum_j exp(epsilon_ij)(exp(2epsilon_ij)-1)<2/3.
   Lesson targets: normalization invariance, exact entropy chain rule,
   conditional entropy local-to-global, entropy dissipation and
   Poincare via small perturbation, Herbst concentration via gradient
   control. Their specific pairwise/product-reference corollary does not
   directly give a Wilson plaquette or correlated blocked reference result.
   Auxiliary heat bath/continuous gradient gaps do not equal physical
   transfer gaps without a verified relation.

5. van Enter–Fernández–Sokal, *Regularity Properties and Pathologies of
   Position-Space Renormalization-Group Transformations*,
   https://arxiv.org/abs/hep-lat/9210032. Exact blocking can destroy
   Gibbsian locality in some Ising/Potts systems; this is not a theorem
   that Yang–Mills blocking fails. Lesson targets: finite-dimensional
   conditional density, quasilocal continuity, thermodynamic limit,
   exact marginal vs local approximate Gibbs description; never presume
   product reference, locality or weak interactions merely from pushforward.

6. Chatterjee, *A probabilistic mechanism for quark confinement*,
   https://arxiv.org/abs/2006.16229, PDF Theorem 2.4. Exponential
   correlation decay under arbitrary boundary conditions implies unbroken
   center symmetry (and under the stated representation conditions area
   decay). The assumption is strong correlation decay, not a proof of
   weak-coupling mass gap. Lesson: center character, arbitrary boundary
   estimates, exact field/observable matching. Do not confuse confinement
   criterion with continuum existence.

7. Actual conditional mass-gap archive, Shabir–Gunara–Faizal
   https://arxiv.org/abs/2612.30552, appendix J.18/J.33, H.13/H.19,
   I.26. Earlier detailed PHYSICAL-COUPLING-FRONTIER.md records the direct
   P_b conditional criterion and failure of pointwise all-row bounds.
   Lesson: weighted cut crossing, same physical time convention, spectral
   support from dense decay, local full-cell variance vs frozen exterior,
   independent complementary sector and reverse-transfer conditions.
   No current source supplies all exact physical inputs.

## Next physical gates

Prove actual H.13 effective log-interaction / reference conditional
coefficient; aggregate weighted neighbor influence with strict q_alpha<1
uniformly at calibrated matching scale, including large fields; establish
conditional comparison in actual stationary law and transfer P_b; verify
matching complement/cross, earlier eliminated sectors and continuum
physical reconstruction. The verified local coefficient here cannot close
those gates by itself.

