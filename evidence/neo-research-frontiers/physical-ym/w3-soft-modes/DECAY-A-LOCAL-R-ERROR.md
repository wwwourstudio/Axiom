# DECAY-A follow-up: exact one-step source locality and conditional exterior R-error
Author: Uncle Ted.

Scope: a bounded physical D4 attack following DECAY-A-MARKED-RG.md. This establishes an actual positive one-step Wilson source identity and a conditional localized replacement criterion. It is NOT an assertion that the true Bałaban R operation satisfies the criterion, nor a weak-coupling temporal decay proof.

## 1. Actual one-step source transport in the fine Wilson law

Take the genuine finite Wilson Gibbs law, including the exact partial-tree pinned conditional law if coarse paths fixed. Select any set E of free links for elimination, retaining R all other free links and all pinned link values. Form an interaction graph on E: two distinct links adjacent if one plaquette contains both. Let C_j be its connected components. Because every plaquette is local and all its eliminated links belong to a single component, the action decomposes exactly
S(U)=S_R(U_R)+Σ_j S_j(U_{C_j},U_{N_j}),
where N_j is the retained boundary collar consisting of retained variables in plaquettes touching C_j. Pinned link values act as fixed parameters. Product Haar reference factorizes. Consequently, conditional on U_R, the eliminated component law is precisely a product
μ(dU_E|U_R)=∏_j K_j(U_{N_j},dU_{C_j}),
K_j ∝ exp(−S_j) product Haar_{C_j}.
This is valid at all real β, arbitrary fixed pin values and all retained exteriors. No decay, perturbation or independence of retained variables is assumed.

In the special case E is an independent set (no plaquette contains two eliminated links), each C_j is a singleton. For SU(2), conditional single-link law is the exact normalized Haar quaternion density proportional to exp(b·q) from the local staples (unit S³ vMF). The resulting unmarked retained density is exp(−S_R) ∏_j ∫exp(−S_j)dHaar, so its effective action is S_R−Σ_j log Z_j(U_{N_j}) plus normalization. This is an exact **local** one-step elimination, no error in mass or observable transport.

For bounded gauge-invariant finite-source observables f,g with original supports S_f,S_g (after exact partial tree gauge they evaluate on the same link indices), define I_f={j:C_j meets S_f}, I_g similarly. If I_f and I_g are disjoint, then for each retained configuration, f and g are functions of disjoint sets of independent eliminated components, with retained parameters held fixed. Hence
E[e^{u f+v g}|U_R]=E[e^{u f}|U_R] E[e^{v g}|U_R].
Near zero the normalized log is analytic on the explicit source ball in DECAY-TEN-ATOMS. Its mixed derivative in u,v is exactly zero in this *conditional elimination*, even if f,g share some retained variables. If I_f∩I_g≠∅, possible new connected mixed mark is supported in
(S_f∪S_g)∩R together with ⋃_{j∈I_f∪I_g} N_j.
A single-source transported mark E[e^{u f}|U_R] has precisely the analogous support (S_f∩R)∪⋃_{j∈I_f}N_j. For independent eliminated links this is only a fixed local collar enlargement. The multiplier remains analytic and norm bounded (bounded f), uniformly all β.

This is a rigorous actual D4 source-locality step, not full RG closure. After integrating U_R the transported marks may correlate through retained Gibbs law; conditional factorization does not imply unconditional covariance zero. Repeated exact elimination generates interactions on the neighbors (“fill-in”), which can connect many future eliminated components and enlarge collars. Thin time-zero coarse path pins leave all free links in other time layers; the free-link interaction graph contains spatially extensive connected components (even the full spatial layer at time a is connected by adjacent plaquettes). Integrating an entire physical matching fiber is not an independent path-component elimination. Exact locality of the first step cannot be iterated without quantitative connected interaction/mark control.

## 2. Local conditional replacement and exact exterior source error

Let C be a fixed region of variables in a finite compact configuration space, E its exterior, with genuine joint probability
μ(dx,dz)=ν(dz) K_z(dx)
where x∈C, z∈E. Suppose a replacement on C gives
tildeμ(dx,dz)=ν(dz) tildeK_z(dx),
with normalized tildeK_z. This is a stronger assumption than preserving total mass: it preserves the **entire exterior marginal ν**, or equivalently the integral over inside variables at every fixed exterior. We state it as an explicit mathematical premise, not a consequence of the known ultraviolet density R theorem.

For a bounded real f=f(x,z), write
Δ_f(z)=∫ f(x,z) (tildeK_z−K_z)(dx).
For g=g(z) exterior measurable,
tildeμ(g)=μ(g), tildeμ(f)−μ(f)=Eν Δ_f,
tildeμ(fg)−μ(fg)=Eν[g Δ_f].
Subtract disconnected terms:
Cov_{tildeμ}(f,g)−Cov_μ(f,g)=Cov_ν(Δ_f,g).
If f also exterior measurable, Δ_f=0, so both individual observations and connected covariance are unchanged exactly. If both f,g meet C, the general connected error is EνΔ_{fg}−μ(f)EνΔ_g−μ(g)EνΔ_f−(EνΔ_f)(EνΔ_g); no arbitrary factorization claimed.

Conditional total variation convention TV_z=sup_A|tildeK_z(A)−K_z(A)|. Signed mass zero gives
|Δ_f(z)|<=osc_x f(·,z) TV_z,
by subtracting infimum and layer-cake integration, or equivalently centered sup norm and total variation. This is the useful amplitude control for a real source; for complex f use 2||f||∞ TV_z. For source exponential e^{u f}, subtract the constant 1 and use |Δ_{exp(u f)}|<=2(exp(|u| ||f||∞)−1) TV_z. It is analytic in u for bounded f. These are exact finite probability facts.

### Collar support assumption and inference

Suppose K_z depends only on exterior collar z_{∂C} (actual Wilson finite-range conditional law in a fixed region satisfies this property by factorization of action), and replacement kernel tildeK_z also depends only on a specified collar z_{∂'C}. Suppose f uses variables S_f. Then Δ_f depends only on
(S_f\C)∪∂C∪∂'C.
Proof: two exterior assignments agreeing on this set give identical f(x,z), K_z and tildeK_z, hence identical integral. If TV_z has a localized support/norm bound, this produces an explicitly local propagated one-source mark. A connected error with remotely supported g is now exactly the outside-law covariance of this local Δ_f mark with g, not a blanket mass error or arbitrary support expansion. If actual outside law had a uniform suitable spatial/time marked correlation norm, this identity would feed the weighted R-error sum.

For random/dynamically selected large-field regions C, the above must be used after conditioning on the region label and its selection information; replacement must preserve the joint exterior/label law and have the claimed collar dependency within that conditional law. A field-dependent selection event may itself introduce nonlocal constraints. It cannot be ignored.

## 3. Precise new red conditional R localization lemma

In actual matching-scale Bałaban representation, prove for each large-field component operation (or an equivalent decomposition) that its propagated source error can be represented as the difference of inside conditional replacements with SAME exterior/label marginal, and with a controlled collar or localized tail:
- exact normalization for each conditioned exterior/label, not just total integrated density;
- actual conditional replacement law dependence and source supports localized to the component plus controlled collar (or a quantitative tail);
- uniform norm bound for local error source marks, sufficient after composition of fine-to-coarse pulls;
- weighted summability of exterior-law connected mark covariance for distant time sources and region counts, with physical exponent at scale b.
If true, region-by-region connected telescope replaces a crude unmarked normalization estimate by a sum of actual source covariance errors. The identity above does not itself prove this lemma. The original Bałaban R operation preserves integrated effective densities within its admissible construction; no literature result verified here guarantees the stronger conditional exterior marginal and source-locality properties needed. The exact one-step fine Wilson decimation is a valid local contrast/control, not a proof that these properties persist through full RG. The conditional source and physical-time weighted bound therefore remain open.
