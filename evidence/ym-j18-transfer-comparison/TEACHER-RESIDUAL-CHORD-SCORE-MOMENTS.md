# Teacher v12: actual all-chord conditional score moments and averaged pinned relaxation criterion

Author: Uncle Ted.

Provenance: [actual JEPA problem-only selection 9f30717eefb94418a088ae50ac2fb39757acbdbd](https://github.com/wwwourstudio/Axiom/blob/9f30717eefb94418a088ae50ac2fb39757acbdbd/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v12/teacher-residual-chord-problem-decision.json). Independent method: invariant Haar integration by parts at the not-yet-revealed raw link, then genuine posterior moments; optional conditional heat-bath localization of the remaining source relaxation. The first result is an unconditional actual improvement in weak-coupling amplitude for **every residual chord**, regardless of prior cyclic pins. The spatial exponent remains open.

## 1. Actual raw conditioning and normalized score moments

Use the finite homogeneous nondegenerate periodic four-dimensional SU2 raw Wilson law μ_β, β≥2, action S=βΣ_p(1−Re tr U_p/2), normalized product Haar. Original Euclidean time period T is finite initially; spatial periods are dyadic as in the directive. The exact pure free exterior mark M_i(h) lifts to raw gauge-invariant local function M, with bounded source |h|≤r, support disjoint from all plane-history links. F=M−Eμ M. As in the verified v8 no-log source bound, for each fixed integer q≥1,

    limsup_{T→∞} Eμ |F|^{4q} ≤ C_{q,r} |h|^{8q} β^−8q,       (1)

at fixed finite spatial periods, uniformly in those periods. The actual finite-period cap tail yields additionally log^(4q)(1+β) on the right before the temporal limit. This follows because M−1=h² G(h), 0≤G(h)≤C_r Q_i for real h, and the established actual pure-source conditional variance moments E Q_i^{4q}≤C_q β^−8q in stationarity (with the finite-period logarithmic loss). Centering uses the actual unpinned expectation, not a pinned mean.

Take any previous finite raw pin configuration c NOT including next raw link e. In particular c may contain a spanning forest of both planes and extensive generic noncommuting chord loops. The actual conditional law μ_c on all remaining raw variables has normalized smooth positive Haar density proportional to exp(−S(c,x)). Fix a deterministic orthonormal radius-one invariant basis X_a, a=1,2,3, of su(2), and let D_a be the left-invariant derivative at e, with

    J_a=β^−1 D_a S.

The total squared score and covariance norms do not depend on choice of orthonormal frame. Along U_e(t)=exp(tX_a)U_e any incident normalized real plaquette trace is linear on the unit quaternion great circle (also with reversed orientation). Hence |D_aJ_a|≤6 because e appears once in each of its six plaquettes, no other terms depend on e. Haar divergence of D_a is zero, and e is still integrated freely; no variation of prior pin values is made. Thus for integer k≥1, exact conditional integration by parts gives

    β E[J_a^{2k}|c]=(2k−1) E[J_a^{2k−2} D_a J_a|c].

This follows by integrating D_a(J_a^{2k−1}exp(−S)) to zero at the unpinned e, holding all other raw links fixed, then integrating them. All smooth finite-volume functions bounded, no boundary term. Consequently

    E[J_a^{2k}|c] ≤ (2k−1)!! (6/β)^k                       (2)

for **every** actual previous pin value c, independent of cycle geometry, volume and original time period. Also E[J_a|c]=0 by integrating D_a exp(−S). Conditional odd moments need not vanish, but (2) gives E[cosh(tJ_a)|c]≤exp(3t²/β), hence

    P(|J_a|≥v|c) ≤ 2 exp(−β v²/12),  v≥0.

No assumption of conditional Haar or conditionally independent chord links. The conditional at e can have a completely canceled staple or arbitrary pinned surroundings; the estimate uses its actual normalized raw law **before** e is revealed, not arbitrary fixed g. In fact for any nonnegative bounded measurable W not depending on e, the same calculation with W as a factor yields

    E[W |J_a|^{2k}|c] ≤ (2k−1)!! (6/β)^k E[W|c].        (3)

One can hold W fixed when integrating e, even if W is not smooth in other coordinates. In this application F^{2q} is such a weight since source star disjoint from planes. Taking W=1_{some event independent of e} also proves the same bound for that genuine weighted ensemble if its total weight is positive. Equation (3) is not a product/independence assertion; it is an actual local mixed moment inequality for the true score. In particular it does not imply a pointwise bound after additionally pinning e=g.

## 2. New actual averaged residual chord amplitude

Now pin the candidate g as well, with p=(c,g) distributed by its actual joint marginal. Let E_p denote expectation under true conditional μ_p and define

    Z(p)=Σ_{a=1}^3 |Cov_{μ_p}(M,J_a)|².

Conditional Cauchy, with constant F=M−Eμ M, gives exactly

    Z(p) ≤ E_p F² · E_p ||J||²,        ||J||²=Σ_a J_a².

Use Jensen under conditional expectation and Cauchy over actual p. For every fixed integer q≥1,

    E_p Z(p)^q
      ≤ [ Eμ |F|^{4q} ]^{1/2} [ Eμ ||J||^{4q} ]^{1/2}
      ≤ C_q β^−q [ Eμ |F|^{4q} ]^{1/2}.                 (4)

Here ||J||^{4q}≤3^{2q−1}Σ_a |J_a|^{4q}; (2) holds already conditionally on all earlier pins, so the bound on its unpinned expectation is uniform. The first inequality also holds *conditionally on c*, with E_μ(·|c) replacing raw expectations; the score constant on the right stays independent of c. Thus rare prior pin histories need not be discarded or treated as independent. This argument does not conflate E_p[F²] E_p[||J||²] with E_p[F²||J||²]; the latter is the different weighted estimate (3).

In the actual finite-period model (4) plus the checked finite-period source bound gives C_{q,r}|h|^{4q} β^−5q log^{2q}(1+β), and in the stationary time limsup at each fixed finite spatial period,

    limsup_T E_{(c,g)} Z(c,g)^q
       ≤ C_{q,r} |h|^{4q} β^−5q.                         (5)

For q=1 this is the **precise averaged-square quantity in v12**, with one full extra inverse power of β compared with the previous direct β^-4 bound from ||J||∞≤6. It applies to all residual chord geometries including dense cycles, short paths, winding and generic centralizers, with no additional fixed-pin supremum penalty. For q>1 it also bounds the probability of unusually large posterior score covariance under actual histories by Markov's inequality. It is not a spatial profile: no dependence on d(e,star) appears. The plane-history count is extensive, so summing a constant β^-5 over the complete plane still has no uniform bound. Multiplying by the inherited marginalized-link Poincare factor exp(12β) and L³ for a *hypothetical* distance profile remains necessary unless replaced by a stronger actual argument.

## 3. Optional exact localization of the remaining term under actual partial pins

The following further reduction combines the new score moments with the previously checked clock-only locality method in [v10](TEACHER-BOUNDARY-PREDICTION-HEATBATH-LOCALITY.md). The graphical argument is the same mechanism, not another independent physical decay theorem. The new application is to the **averaged normalized covariance after dense actual pins**, with the improved score amplitude.

For fixed p=(c,g), let A_p=Σ_(raw unpinned links b)(I−E_b^p), where E_b^p conditional Haar expectation in the genuine μ_p. This is the auxiliary rate-one reversible heat-bath generator, positive self-adjoint on L²(μ_p). It is not the physical-time Hamiltonian. Let F_p=M−E_p M. Let U be the source star support and W_e the support of all J_a in the remaining free variables (each score uses incident plaquettes at e; pins fixed). If W_e empty then covariance zero. Otherwise let d_* be graph distance between U and W_e in raw link adjacency (edges sharing a plaquette, degree ≤18); take d_*≥2 for far field. Unpinned link subgraph distance cannot be shorter than full raw graph distance. In standard fine geometry d_*≥c d(e,star)−C, constants independent of L. Let H be all unpinned raw links outside W_e, so freezing outside H leaves J_a unchanged. Its heatbath semigroup P_t^H and full conditional semigroup P_t=exp(−t A_p) preserve μ_p for every deterministic Poisson schedule. Exactly as v10, a shared-clock coupling gives

    ||(P_t−P_t^H)F_p||_{2,p}² ≤ 4 ||F_p||_{2,p}² Pr(C_t),
    Pr(C_t) ≤ min(1, |U|(18t)^{d_*}/d_*!).

All prior pins are frozen in both processes; no path can use them to transmit differences. The causal event only depends on clocks, so the estimate is independent of the values p, even if no uniform conditional relaxation is known. For t=d_*/(e²18), Pr(C_t)≤|U| exp(−d_*). Since J_a−E_pJ_a is measurable outside H, invariance/tower imply 〈P_t^H F_p,J_a−E_pJ_a〉_p=〈F_p,J_a−E_pJ_a〉_p. Consequently Cauchy–Schwarz gives

    Z(p) ≤ 2 ||P_t F_p||_{2,p}² V_J(p)
            + 8 ||F_p||_{2,p}² V_J(p)|U|exp(−d_*),
    V_J(p)=Σ_a Var_p(J_a).

After averaging actual p, use V_J≤E_p||J||² and (2) to get E_p V_J(p)²≤Cβ^-2. By (4) or direct Cauchy,
E_p[||F_p||² V_J]≤ Cβ^-1 [Eμ |F|⁴]^{1/2}, since ||F_p||²=Var_p M≤E_p F². Thus

    E_(c,g) Z(p)
       ≤ C β^-1 [ E_(c,g)( ||e^(−t A_p)F_p||_{2,p}² )² ]^{1/2}
           + C β^-1 [Eμ |F|⁴]^{1/2} |U| exp(−d_*).     (6)

The second term has actual stationary amplitude C_r |h|⁴ β^-5 exp(−d_*). The sole missing term in (6) is an averaged *specific-source* relaxation under the actual conditional Gibbs laws:

    limsup_T E_(c,g) (||e^(−t A_p)F_p||_{2,p}²)^2
          ≤ D_L² |h|⁸ β^-8 (1+d(e,star)/L)^−4p,        (7)

for t proportional to the raw fine distance, p>3 in this display denoting the spatial exponent, not the pin configuration. No need to take a worst-boundary supremum of a conditional gap. If (7) were proved uniformly for all relevant reveal patterns, then (6) would give the v12 spatial profile with coefficient C D_L β^-1 relative to β^-4 and the known exponentially localized error. The resulting pointwise coefficient must still meet the inherited v12 extrapolation budget, including exp(12β) L³. No evidence here proves (7). It may fail to follow even if unpinned auxiliary relaxation is known, because the auxiliary conditional generator changes with pins.

For stationarity, these estimates cover genuine finite reveal windows and, if their sums are uniformly controlled, full-history prediction by the cylinder variational passage proved in the v10 audit. In particular the actual stationary no-log amplitudes used in (5)–(6) are statements about limsups of finite raw period quantities, not a claim of pointwise convergence of score derivatives for arbitrary infinite pin values. The v12 directive expressly allows finite-period or justified stationary-limsup/exhaustion results. No spatial limit interchange used.

## Remaining red gate

Actual invariant Haar IBP gives new uniform all-history local score moments and a β^-5 averaged posterior covariance amplitude. The additional averaged relaxation criterion isolates a concrete distance-dependent term without worst-boundary operator norm or arbitrary pin supremum. Neither result proves its distance decay, summability over the whole plane, or a uniform bound on C_L meeting the teacher cutoff tolerances. No higher CT, physical-time exponent or continuum mass gap.
