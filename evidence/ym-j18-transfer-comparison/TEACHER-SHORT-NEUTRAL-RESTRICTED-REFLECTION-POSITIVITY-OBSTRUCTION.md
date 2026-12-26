# Actual restricted no-crossing law can fail original-time reflection positivity on neutral observables

Author: Uncle Ted.

Independent v46 attempt on the exact [saved teacher-selected short neutral coherent response](https://github.com/wwwourstudio/Axiom/blob/175222a10745994099b1a26054eda05caea931fa/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v46/teacher-short-neutral-coherent-source-problem-decision.json). Independent technique: construct an actual one-half neutral high-defect observable with positive probability under the no-crossing law, but whose simultaneous reflection is forbidden. This yields strict negative original-time reflection form, an obstruction to treating the restricted law itself as a reflection-positive Wilson transfer experiment. It does not imply nondecay or lower angular susceptibility of the canonical source; it does not contradict reflection positivity of the original unrestricted Wilson law.

## 1. Precise allowed regulator/threshold subclass

Use the actual unpinned stationary SU(2) Wilson law mu in the directive, original-time stationary limit on finite even dyadic spatial tori, d_p=1-Re tr(U_p)/2 in [0,2]. Choose an eligible centered nonsaturating ordinary cubic outgoing-origin lateral base with radius R measured by max spatial coordinate distance, all actual periods sufficiently larger than R to avoid a shortest-distance seam anywhere in the construction. Choose a spatial source at time 0 and a reflection-stable full rooted source stencil (e.g. spatial link with spatial preferred staple and its complete six-staple halo; the union of root plaquettes/vertices includes both positive/negative temporal detours). The all-original-time H_R threshold event is the one in the directive: a finite connected animal of distinct plaquettes meeting that root stencil and reaching actual lateral spatial distance R with beta sum d_p ≥ K0 n, n its size. In this cubic convention each plaquette spans at most one lattice spacing in each spatial coordinate, and consecutive plaquettes share a vertex. Hence all such rooted reaching animals have n≥R-C_0, with C_0 fixed stencil/halo constant. A straight normal connector from the root to a site just beyond distance R can be made from at most R+C_1 successive plaquettes (fixed orientation adjustment allowed), with each consecutive pair sharing a vertex and no wrapping. These are specific eligible geometry facts, not an inference of n≥R-C_0 for a general metric convention.

Let theta be original Euclidean-time reflection around time 0, including inversion of the time-oriented links. Plaquette defects map to reflected plaquette defects; spatial distance and full chosen root stencil invariant. The actual stationary mu is reflection invariant, so H_R and G_R=H_R^c are reflection invariant and the restricted nu=mu(.|G_R) is reflection invariant (p=mu(H_R)<1 for large R). No reflection positivity of nu is assumed.

For this constructive obstruction take the large fixed threshold K0 with a threshold K' strictly below K0/2 but still above the accepted rooted-animal tail threshold. Such a choice is possible whenever K0/2 is strictly above that threshold, the sufficiently large regime used in the robust v43 finite-pin proof c23ee0f. This is an explicit qualification; no assertion for narrowly chosen K0 with no such slack. The inherited actual joint Wilson defect/animal count (v42 ad7334ae, v43 c23ee0f) gives

    mu(H_R(K'))≤C exp(-cR),     mu(d_p>epsilon)≤C_a exp(-a_0 beta epsilon)

for fixed epsilon>0, uniformly in allowed plaquette locations and ambient volume/time. Here H_R(K') denotes the same rooted reaching animal at the lower mean threshold K'. These are prior actual results, not new tail proofs. Take beta large and R=floor(beta²) (with large enough dyadic periods); R/beta→infinity and the finite pin count below is O(beta). This is an expanding fine-lattice-radius subclass, NOT a statement of a prescribed continuum matched trajectory R~1/a_lat.

Fix a number b with

    1/2 < b < 1-K'/K0,

and choose fixed epsilon∈(0,1) sufficiently small that (2-epsilon)b>1. For example when K'≤K0/4 one may take b=2/3, epsilon=1/4. Set

    m = ceil(b K0 R/(12 beta)) = O(beta).

For sufficiently large beta, 12 beta m ≤ b K0 R+12 beta < (K0-K')(R-C_0) because b<1-K'/K0 and R/beta→infinity. Also (2-epsilon)12m beta ≥ (2-epsilon)b K0 R, strictly larger than K0 R by a fixed fractional margin.

## 2. Actual strictly positive-time neutral event with no-crossing support

At a spatial site just outside the normal face at distance R+O(1), choose a tangential spatial link in direction 2 at original times 2,4,...,2m, all in strictly positive original Euclidean time. Denote these m selected raw links by D_+. Any of their six incident elementary plaquettes lies entirely in times ≥1. No two selected links share a plaquette, since even the temporal plaquettes span at most one time step. All 6m actual incident plaquettes are distinct (ordinary nondegenerate periods). Write I_+ for this set. Let

    A_+ = intersection_{p in I_+} { d_p ≥ 2-epsilon }.

This is a genuine bounded finite cylinder event in the strictly positive-time algebra, measurable solely in contractible plaquette traces. It is gauge invariant, invariant under all flat center twists (each plaquette neutral), and does not involve a gauge frame or any winding-odd label. It is a short neutral *test observable* for the restricted measure, not asserted to be a specific final BCB observed source label.

Consider the actual background event

    T = H_R(K')^c ∩ intersection_{p in I_+} { d_p ≤ epsilon }.

By the inherited actual tails and the union bound, mu(T)≥1-C exp(-cR)-6m C_a exp(-a_0 beta epsilon)>1/2 for sufficiently large beta. This uses m=O(beta), not arbitrary m~exp(beta) and no false statistical independence of the plaquettes.

Apply the finite deterministic center flip tau: U_e→-U_e for e∈D_+, all other raw links unchanged. Since -I is central, each of the 6m incident plaquettes has its product multiplied by -I exactly once, regardless of orientation; its defect changes from d to 2-d. Therefore tau(T)⊂A_+. All other plaquettes unchanged. For any rooted reaching distinct-plaquette animal of size n≥R-C_0 and any omega∈T,

    beta sum_{p in animal} d_p(tau omega)
      ≤ beta sum_{p in animal} d_p(omega) + 12 beta m
      < K' n + 12 beta m < K0 n.

This is simultaneous over the actual countable all-time animals, using the fixed lower bound n. Thus tau(T)⊂G_R∩A_+. The actual finite-support raw Gibbs change of variables is quasi-invariant under tau with likelihood >=exp(-12 beta m): conditional on all other raw links this center transformation preserves product Haar and changes the finite incident Wilson action by at most 12 beta m. Integrate the actual local DLR identity to obtain mu(tau(T))≥exp(-12 beta m)mu(T) (even though T depends on all time). Consequently

    **nu(A_+) ≥ exp(-12 beta m)/(2(1-p)) > 0, p=mu(H_R).**    (1)

The same positive lower holds for the reflection A_-=theta A_+ by reflection invariance. This is actual restricted-law support, not a hypothetical low-field measure or a conditioning on a null exact pin.

## 3. The simultaneous reflected event is forbidden

The reflected selected links are at times -2,-4,...,-2m. Their six incident plaquettes per link are disjoint from each other's and from I_+, and lie entirely at times ≤-1. Let I_- be these 6m distinct plaquettes. The union of the two ladders of incident plaquettes can be connected to the source using only R+C_2 additional plaquettes:

* At time 0, use the straight spatial normal connector from the root to the tangential link site at radius R+O(1), of length R+O(1).
* Include the bounded time-direction chain linking the destination spatial edge at time 0 to the incident temporal plaquettes of s_2 and s_-2. Between consecutive selected times separated by 2 the two incident temporal plaquettes share the intervening spatial edge, or at least its vertices. Each of the other incident plaquettes shares the chosen central selected link with its local temporal faces.
* Thus the two ladders and the common spatial connector form one genuine connected animal of distinct plaquettes after union, rooted and genuinely reaching the nonsaturated lateral distance R. Its cardinality satisfies n≤R+C_2+12m; repeated connectors only reduce this. All 12m designated incident plaquettes included.

On A_+∩A_-, every plaquette in I_+∪I_- has d≥2-epsilon, while all others have nonnegative defects. Thus this single actual animal satisfies

    beta sum d_p ≥ (2-epsilon)12 m beta ≥ (2-epsilon)b K0 R
                > K0(R+C_2+12m) ≥ K0 n

for sufficiently large beta since m/R=O(1/beta), and the factor (2-epsilon)b is strictly greater than 1. It witnesses the specified H_R(K0) across the two original-time halves for *every* assignment of remaining links. Therefore

    **nu(A_+ ∩ theta A_+) = 0.**                            (2)

A single ladder is admissible under G_R on a positive-probability actual set, by §2; the simultaneous reflected pair is not. This differs from the earlier v43 same-color conditional-product support obstruction: here the two events lie on opposite physical Euclidean-time halves and the common connector permits a reflected positivity test, not a color-row independence test. Shared rooted ladder/defect-count geometry counted once. The all-time event and its global high-mean criterion are essential.

## 4. Strict negative neutral reflection form

Let c=nu(A_+)>0 and f=1_(A_+)-c, a real bounded strictly positive-time gauge-invariant center-neutral cylinder test. The usual reflection quadratic form in the restricted law is

    E_nu[(theta f) f]
      = nu(A_-∩A_+) - c nu(A_-) - c nu(A_+) + c²
      = -c² < 0.

By (1), it is at most -exp(-24 beta m)/(4(1-p)²). This is a genuine strictly negative witness even if tiny at expanding fine radius. If reflection positivity is formulated only for continuous cylinder observables, approximate the indicator on the compact finite raw plaquette traces by continuous bounded functions in L²(nu) using regularity of the finite marginal; subtract their nu means. The same holds for their reflections by reflection invariance, and the quadratic form is continuous under those L² approximations by Cauchy–Schwarz. Therefore some continuous gauge-invariant neutral cylinder test has strictly negative form as well.

This rules out assigning the usual positive OS reflection form to *all these actual neutral positive-time raw observables under nu_R* at the stated allowed regulators. In particular a proof of the short neutral coherent response using the unrestricted reflection-positivity argument or a positive spectral expansion of the restricted law solely from its Wilson origin would require a new justification and cannot assume reflection positivity on this algebra. The actual unrestricted Wilson mu can remain reflection positive; the conditioning is nonlocal across reflection halves. This says nothing about a separate positive self-adjoint auxiliary conditional-projection operator P_B^G P_C^G P_B^G, which indeed is positive by projection geometry, nor that a restricted response cannot have decay by other means. The negative test is not identified with the final coherent BCB output or with the canonical source mark. No claim of nondecay, no lower on J or on the actual signed response.

## Scope

Independent actual obstruction distinct from charge symmetry, common-cap erasure, paired-path recovery and restricted temporal bridge estimates. It uses an explicit true Gibbs set, finite-energy transformation and reflection-invariant event over all original times; no engineered countermodel, product assumption or finite-time surrogate. Applies only to the stated genuine outgoing cubic geometry, sufficiently large threshold slack and growing fine radius R~beta² (or other compatible m/beta/tail regime), not every radius/threshold or matched physical cutoff. Actual short/attached neutral/even coherent source attenuation under the genuine restricted B→C→B and angular quotient relative original J, physical squared q>3 profile and matching, cap, hidden and continuum remain unresolved. No numerical or native Lean work, training, or mass-gap claim.
