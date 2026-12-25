# Teacher v14: actual all-patch energy envelope and isolated-defect obstruction inside the no-crossing residual

Author: Uncle Ted.

**Provenance:** actual saved teacher problem-only [v14 decision](https://github.com/wwwourstudio/Axiom/blob/5c3e5e2704436b3f2e490307e4f7a2ee3356c1ea/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v14/teacher-no-crossing-residual-problem-decision.json). Exact target actual residual shell predictor of F_i(h)1_{A_R^c} under stationary unpinned Wilson; A_R is the accepted high mean-energy crossing event. Independent method: strengthen actual good-region exclusion using joint stationary action moments for every connected patch, and exhibit an exact Wilson configuration inside the no-crossing residual with negative physical curvature. No prescribed tactic, new training or native Lean proof.

**Result:** (i) one can replace the requested residual by a considerably stronger actual finite good event enforcing an affine energy envelope on **every connected plaquette patch** in the whole box halo, at an arbitrarily summable source-predictor error with the true β^-4 amplitude; (ii) no-crossing alone demonstrably does not imply pointwise small field or uniform Hessian convexity, even on genuine raw Wilson configurations of positive neighborhood probability. Neither proves spatial decay of the restricted source prediction. The low-curvature constant/soft-mode obstruction at identity is independently handled by the v14 verify worker; not duplicated here. The negative isolated-defect Hessian below is distinct.

## 1. Actual stationary law and accepted joint action input

Use exact v14 raw SU2 Wilson stationary μ_β, β≥2, at fixed finite nondegenerate dyadic spatial periods, original Euclidean-time periodic limit, normalized Haar, d_p=1−ReTr U_p/2∈[0,2], actual S=βΣ_p d_p. Source F=F_i(h)=M_i(h)−1≥0, M from true pure free exterior trace conditional mgfs and lifted unchanged to raw law; star disjoint from shell. |h|≤r fixed. The actual no-log bound is ||F||_4²≤C_r |h|⁴ β^-4. Use accepted [a1027e9](TEACHER-FINITE-SHELL-JOINT-DEFECT-NETWORK-CROSSING.md) joint exponential defect moment, audited [838c548](AUDIT-TEACHER-FINITE-SHELL-JOINT-DEFECT-NETWORK-CROSSING.md):

E_μ exp(a β Σ_{p∈P} d_p) ≤ C_a^{|P|}

for every finite set P of distinct actual raw elementary plaquettes, a=1/16, C_a fixed by actual matched stationary pressure ratio. No conditional analogue or independence claimed. Plaquette adjacency (sharing a vertex) bounded degree D_0; number of connected n-plaquette animals containing one fixed root ≤D_0^(2n). The actual finite box Λ_R around whole source star and fixed halo includes outgoing raw links based inside, short spatial axes saturated, other periodic axes consecutive intervals, original time finite interval. Let H_R be its actual inside-plus-Markov-shell plaquette halo used by v13/v14, a finite set of plaquettes each with raw links inside or on finite shell. Its cardinality ≤C(R+1)^4 uniformly allowed saturations and total spatial volume. Every crossing animal in H_R connecting root-star set to Γ_R has size n≥c_g R−C_g by the verified geometry. The accepted A_R crossing uses threshold βΣ d_p≥K n where K large fixed and D_0² C_a exp(−a K)<exp(−1). All measures below are the genuine unconditioned raw law; indicators do not renormalize it.

## 2. Stronger actual good-region envelope at summable prediction cost

Select K' strictly below K but above the animal entropy threshold, with D_0² C_a exp(−a K')<1. For example choose K'=K−1/(2a), since the original strict margin then gives factor <exp(−1/2). For any desired fixed exponent q>0 choose B_q>0 large enough that a B_q≥4+2q+1. Define the finite **bad affine-envelope event**

𝔅_R = {there exists a nonempty connected P⊆H_R with β Σ_{p∈P} d_p ≥ K'|P| + B_q log(2+R)}.

This event differs from A_R: all roots in the whole finite halo are allowed, all connected sizes tested, no crossing requirement. Markov applied to accepted joint moment on each actual set P of size n gives

P_μ(βΣ d_p≥K'n+B_q log(2+R)) ≤ (C_a e^(−aK'))^n (2+R)^(-aB_q).

Union bound over all ≤C(R+1)^4 possible roots and D_0^(2n) animals per root, then geometric sum over n≥1 yields

**P_μ(𝔅_R) ≤ C_q (1+R)^(-2q).**

No volume/history factor beyond actual halo count; constants independent β and allowed periods. This is an actual stationary result using the genuine joint orientation-feasible chessboard estimate, not a model of separate defects. For all sufficiently large R (depending only K−K', B_q, fixed stencil, q), every crossing animal in A_R has n≥c_gR−C_g and hence

(K−K')n ≥ B_q log(2+R).

Therefore A_R⊂𝔅_R at those R. Even without that inclusion at small R, use near-field source amplitude and adjust constants depending q. Define good event 𝔊_R=𝔅_R^c, with strict affine constraint on **every** connected nonempty P⊆H_R:

**β Σ_{p∈P} d_p < K' |P| + B_q log(2+R).**

This yields precise deterministic consequences on 𝔊_R:

- every individual plaquette in halo satisfies βd_p < K'+B_q log(2+R);
- every connected animal of mean scaled energy ≥K has size < B_q log(2+R)/(K−K');
- every connected cluster of individually K-bad plaquettes has that size and hence at most that order of fine graph diameter;
- for any larger threshold K_b>K', every connected P has number of K_b-bad plaquettes ≤(K' |P|+B_q log(2+R))/K_b, giving a genuine simultaneous density envelope on all patches.

These facts are consequences of the exact affine energy bound, not of assuming independent plaquettes. For |P|≫log R the mean total scaled field cost is controlled near K'; short patches can still have large local energy O(logR). At fixed β, increasing R may make the pointwise bound exceed the entire plaquette range, so it is **not** an absolute uniform small-field constraint. It does not prove conditional mixing or prevent coherent low-energy fluctuations.

Let P_R=E_μ[·|outside Λ_R] be true conditional projection. With A_R⊂𝔅_R, the difference between F1_{A_R^c} and F1_{𝔊_R} is F1_{𝔅_R\A_R}. Projection contraction and actual L⁴ source bound give

**||centered P_R(F1_{A_R^c}) − centered P_R(F1_{𝔊_R})||²₂
  ≤ E_μ[F² 1_{𝔅_R}]
  ≤ C_q |h|⁴ β^-4 (1+R)^(-q).**

Likewise compare full F to F1_𝔊. For small R choose larger fixed C_q using actual source variance bound and bounded radius, to retain the form (1+R/L)^(-q) since L≥1. Thus a genuine decay estimate for the source projected on this stronger good event suffices for the exact v14 residual with identical polynomial exponent/cutoff tolerances up to fixed factors and the favorable contact amplitude. Conversely if one already had the v14 residual estimate, the same triangle bounds this stronger restriction. This equivalence up to a controlled additive error concerns actual **unnormalized** source times indicator under original μ; nowhere replace it by E under a normalized good law.

The improvement is a uniform-in-halo energy envelope at arbitrary required polynomial prediction precision, not just root-to-shell rare crossings. It may assist a method based on logarithmic connected clusters, but no such method's conditional covariance estimate is claimed here. By Markov the conditional probability of 𝔅_R under genuine shell marginal is small on most shell values, not every arbitrary b. No unproven conditional version of the joint moment bound used.

## 3. Concrete isolated large defect in the no-crossing residual, with negative non-gauge Hessian

The accepted event A_R tests *scaled mean energy across a connected crossing animal*, not pointwise goodness. Construct an actual configuration of the relevant **finite** raw inside-plus-shell coordinates (choose R with nonsingular source geometry and one interior raw link e whose adjacent plaquettes all lie in the halo). Set all links there to I except e=−I. This is an admissible raw assignment on any allowed torus with such interior link; no issue with temporal stationarity as only a finite window assigned. All six plaquettes incident to e are −I (orientation reversal does not change central element); all other halo plaquettes are I. Therefore total scaled action in the halo is 12β, and for every crossing animal P its energy ≤12β. If

c_g R−C_g > 12β/K,

then every crossing animal has mean scaled energy <K, so this exact configuration is in A_R^c despite six maximally defective plaquettes. This is not an artificial independent-variable model; it is a point of the actual raw Wilson configuration space, with shell links all identity if the isolated link is sufficiently interior.

The obstruction persists on an **open finite-coordinate neighborhood**: keep other plaquettes' scaled deficits <K/2 by taking their links sufficiently close to the indicated central values, and note incident plaquette deficits always ≤2. For any crossing size n≥c_g R−C_g, mean scaled energy ≤K/2+12β/n <K for the slightly stronger R threshold 24β/K. Finite halo continuity ensures such neighborhood exists, with actual positive probability under μ: by the true finite Gibbs specification on a finite region containing those coordinates, normalized positive density gives positive conditional Haar mass to each product neighborhood; integrate the actual outside law. No uniform lower probability in R or β claimed. For the stronger affine good event from §2, exact isolated defect also belongs whenever K'+B_q log(2+R)>12β (then every nonempty patch has threshold >total), and by strict inequality an open neighborhood remains. Thus neither exact residual nor its stronger good replacement is a pointwise small-field set for all allowed large R.

Now vary only e along the actual unit invariant geodesic U_e(t)=−exp(tX) at the central configuration, all remaining links fixed. The six incident normalized plaquette traces are exactly −cos t (including inverse orientation). Their action deficits are 1+cos t, all other terms unchanged, hence

**(d²/dt²) S(U_e(t))|_{t=0}=−6β.**

This is a genuine negative Hessian direction of the fixed-shell raw Wilson action **inside** A_R^c, not an artificial model. The center configuration is stationary (all local first derivatives of real plaquette trace vanish there). The direction is not infinitesimal gauge: varying e changes each incident plaquette holonomy to first order at a central holonomy; a vertex gauge action conjugates that central holonomy and gives zero derivative. Thus this raw negative direction also demonstrates that a blanket positive-curvature assertion on physical/gauge-quotient directions throughout A_R^c cannot be true. Equivalently a cycle containing e has a nonzero first-order holonomy variation, impossible for a pure infinitesimal gauge tangent at central pins. Hessian continuity preserves its raw negative sign on some of the open actual neighborhoods above; no global smooth quotient at singular central stabilizer assumed.

This explicitly refutes the deterministic inference “absence of a high-energy crossing animal implies small-field or uniformly convex conditional action everywhere.” It is **not** a lower bound on conditional predictor variance or failure of actual decay: rare isolated defects may be statistically negligible, and the relevant conditioned good contribution is averaged in the actual law. This is distinct from the flat-configuration low-mode curvature obstruction (independently studied by verify); here the conditional action has a truly negative nongauge direction within the no-crossing event at arbitrary large R compared with fixed β. The remedy would need control of actual distributions or a quantitative decomposition treating small high-field islands, not invoke uniform convexity solely from the event.

## 4. Remaining exact physical estimate

The stronger affine energy envelope eliminates many more high-defect patterns at negligible and controlled actual source-prediction cost, but still allows coherent small-energy networks and localized large defects. It furnishes a concrete improved event for a future actual good-region covariance method; no unproved conditional decorrelation or independent spin approximation is introduced. Need a genuine uniform shell estimate for E[F1_𝔊|outside Λ_R], or directly for the original residual, with spatial exponent q>3 and cutoff tolerances. No physical-time gap, CT, hidden spectral sector or continuum existence proved. No new training/native Lean.
