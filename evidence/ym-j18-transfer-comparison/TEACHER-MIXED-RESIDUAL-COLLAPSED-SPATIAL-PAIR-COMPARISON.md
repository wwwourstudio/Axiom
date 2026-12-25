# JEPA v22: collapsed spatial pair comparison and true mixed finite-layer sweep

Author: Uncle Ted.

Provenance: exact actual learned v22 problem-only directive 7689e8c40e3d3b6fd549502f6b2042f9b7722402, evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v22/teacher-mixed-residual-problem-decision.json; independent exact replay ec11073949b067de3e7574a90217e2cd8e723bba. Independently chosen method: integrate only the actual conditional temporal slabs, compare the resulting spatial marginal update to raw spatial conditional dissipation via exact two-sample Hellinger affinity, then construct a deterministic mixed sweep with actual full energy loss and controlled time-sheet/volume dependence. No training/native Lean. Independent chip/logical/compute workers also derived the conditional finite-slab Haar and full mixed sweep machinery; compute's exact parallel writeup 51762f004ed0f42054e2a5ce5eb1c24919d4f56b is one such sibling. Count this shared finite-volume mixed contraction only once. The distinct contribution here is the exact collapsed spatial posterior pair kernel and distance-sensitive Hellinger factor in (1)–(4), which compares true spatial loss to a local marginal pair energy before any global Haar comparison. These are alternative proofs, not serial gains. This is the finite spatial torus time-directed specialization permitted by v22; it is not a solution on physical growing spatial scales.

**Result:** derive a new local volume-independent spatial comparison: for any spatial-measurable observable g, the true full-raw single spatial update energy dominates the marginal spatial conditional pair energy with explicit factor sech^4(beta |s-s'|/2) on each pair; consequently at least sech^4(beta) times collapsed spatial conditional variance, and order-one factor on chord distances O(beta^-1). In the allowed time-directed canonical r5, and more generally any actual finite-layer mixed residual, combine this genuine collective spatial dissipation with finite exact temporal relaxation to prove a deterministic actual mixed round decreases total squared residual by an explicit fraction depending on beta, finite spatial volume V and number of involved spatial links m. The ledger includes the conditional-centered cross term, even after new spatial updates, without transporting an approximate closed path family. The constants are exponentially weak and the actual support uses complete finite spatial layers; no uniform physical q>3 result.

## 1. Actual stationary temporal-layer factorization

Use true unpinned stationary SU(2) Wilson raw mu_beta, fixed finite even dyadic spatial torus periods>=4, followed by original Euclidean-time stationary limit. Source i positive Euclidean-time direction; genuine F=M_i(h)−E_mu M_i(h), fixed real 0<|h|<=r, h=0 trivial. Exact initial r5=E_f0 E_g E_f E_i E_e F on its canonical all-temporal-link branch with the three spatial axes nu,rho,sigma; none of the alternative sixth/clean eighth sequences serialized. Let G-sigma algebra 𝒢 be all spatial-direction links on all time sheets. Write ℘ r=E_mu[r|𝒢], only as analysis comparator, not an unknown whole-shell corrector.

Given all spatial links, mixed plaquettes couple two raw temporal links in the same time layer through actual left/right quaternion transports. Different temporal layers share no temporal coordinate in a Wilson plaquette. Thus the conditional law of finitely many temporal layers is exactly a product of the normalized finite-layer laws pi_T, conditional on the spatial sheets, by raw finite DLR; unaffected layers are independent in this conditional sense. Each layer has V temporal link variables (one per spatial vertex). No unconditional independence assumption. For initial canonical r5 the conditional mean is exactly G=℘ F, the actual collective field previously proved nonconstant in the time-directed specialization (ea3dde27634e7089fbda180e0eef372876d3c509). That field depends on both full spatial sheets bounding the source slab; it need not be spatially local. The same finite temporal product rule permits exact conditional means of any later finite-layer residual that depends on finitely many temporal layers and spatial sheets. We never construct the unknown full-shell projection or invert an auxiliary global operator.

## 2. Exact collapsed spatial pair kernel, including actual adjacent slab dependence

Fix one raw positive spatial link s (on time sheet t), and condition on all spatial variables except s, with conditional marginal law nu(ds) of its unit quaternion under the true stationary spatial marginal. At this fixed spatial exterior the conditional law of temporal coordinates given s changes only on the two slabs immediately adjacent to its time sheet, t−1 and t. Each of those slabs has exactly one mixed plaquette containing this spatial link. All other temporal-layer distributions are independent of s given this exterior and cancel in the formulas below. Denote the **actual** conditional density of those two finite slabs relative their product Haar by p_s(T), and bar p(T)=integral nu(ds) p_s(T). The two slabs factor in p_s(T), not in bar p(T). Every density is normalized and positive. The actual raw conditional law of s given T and this spatial exterior is the Bayesian posterior nu_T(ds)=nu(ds) p_s(T)/bar p(T). This is disintegration of the exact Wilson law; other temporal coordinates yield no additional s dependence.

For any square-integrable spatial-only g, fix spatial exterior and regard g(s) as a scalar. Two-sample variance identity, conditional law of T (bar p), and nonnegative Fubini yield exactly

E_{T|spatial exterior} Var_{s|T,spatial exterior} g
 = (1/2) integral nu(ds) nu(ds') |g(s)-g(s')|² K(s,s'),
K(s,s')=integral p_s(T)p_s'(T)/bar p(T) dHaar(T).            (1)

This kernel is the posterior pair overlap, not a guessed proposal independent of actual temporal variables. Cauchy–Schwarz against normalized bar p gives

K(s,s') >= (integral sqrt(p_s p_s') dHaar)^2.               (2)

Now use the genuine Wilson action on the two affected slabs. Let d=|s-s'| (unit quaternion chord, <=2). For a single affected slab the log unnormalized density difference when switching s to s' is beta times difference of one normalized plaquette trace. For fixed other raw variables a plaquette trace is a linear functional of s (or s^-1, an orthogonal quaternion transformation), with coefficient vector of unit norm; thus magnitude difference<=d and log-tilt oscillation <=2 beta d across all slab configurations. The actual normalizer may vary greatly with volume but is handled exactly by the following elementary likelihood-affinity inequality.

For any probability base law P and real tilt f with oscillation L<infinity, let p=e^f/E_P e^f. Hellinger affinity E_P sqrt(p) = E X/(E X²)^(1/2), X=e^(f/2). Writing m<=X<=M, M/m<=e^(L/2), the deterministic inequality X²<=(m+M)X-mM gives E X/(E X²)^(1/2)>=2 sqrt(mM)/(m+M). To verify, square both sides, substitute the upper E X² and reduce to ((m+M) E X−2mM)^2>=0. Thus affinity >=sech(L/4), valid also constant tilt by continuity. Apply to p_s vs p_s' in each of the two actual normalized finite slabs with L<=2 beta d. Their conditional product affinity multiplies:

integral sqrt(p_s p_s') >= sech²(beta d/2).

Combining (1),(2) therefore proves the local true comparison

**E Var_{s|all other raw} g >=
 E_{spatial exterior} (1/2) integral nu(ds)nu(ds') sech^4(beta |s-s'|/2) |g(s)-g(s')|².**          (3)

The LHS here is fully averaged under the true stationary law. In particular, since d<=2,

**||Q_s g||₂² >= sech^4(beta) E Var_{nu}g >= e^(-4 beta) E Var_{nu}g,**                        (4)

Q_s=I−E_s true raw projection; upper ||Q_s g||²<=E Var_nu g follows from variance decomposition. The distance-sensitive (3) has constant factor bounded below independently of beta for d<=c/beta; not all marginal variance is necessarily supported there, so one cannot discard (4)'s exponential cost for arbitrary g. No spatial-volume factor in this local comparison. It is valid for any spatial exterior, no flatness, independent environment or assumed marginal mixing. It explicitly treats spatial updates that change temporal conditional means and their normalizers. It gives a concrete short-chord pair-energy route for further improvement, but does not establish marginal spatial spectral gap.

Equivalently define the exact collapsed posterior operator K_s=℘ E_s ℘ on spatial-only functions, self-adjoint positive contraction with fixed spatial complement. For spatial g, <g,(I-K_s)g>=||Q_s g||². If Ĩ_s is spatial marginal conditional expectation omitting s, (4) is the quadratic-form inequality

sech^4(beta)(I−Ĩ_s) <= I−K_s <= I−Ĩ_s

on the spatial L² subspace. This is an analysis comparison, not a newly available local raw action: K_s integrates temporal layer(s), and actual corrections below use only true raw E_s.

## 3. Explicit collective spatial energy bound on finite active sheets

For any actual centered finite-layer residual r, set g=℘ r, u=r−g; orthogonal ℘ u=0. Because the finite-layer raw temporal conditional laws depend only on bounding spatial sheets, g depends on a finite known set A of spatial links: include all full sheets bounding all involved temporal layers and all spatial sheets on which r depends. Let m=|A|>=1 (if g≡0 any nonempty superset suffices). This m may be large, of order 3V times number of sheets. The following comparison is deliberately explicit rather than assuming collective spatial mixing.

For a finite set of b spatial links, each lies in at most six raw plaquettes. Changing these b links while the rest of raw variables are fixed changes the incident Wilson action by at most 12 beta b (normalized plaquette defect in [0,2]). Therefore the exact normalized conditional law on this spatial set relative product Haar has density between exp(−12 beta b) and exp(12 beta b), uniformly in the remaining raw variables. The same bounds hold conditional only on its spatial complement: tower averages these raw conditional laws over temporal outside variables, and the constants are uniform. The unconditional marginal also has these bounds. This uses finite local DLR within the stationary law, not a joint infinite-volume density.

For each s∈A, conditional marginal nu(ds) given other spatial variables has density >=exp(−12 beta) relative Haar. For any g(s), variance as infimum of squared deviation from constants gives Var_nu g >= exp(−12 beta) Var_Haar(s)g. Integrate the remaining m−1 spatial variables on which g depends; their marginal density lower bound exp(−12 beta(m−1)) gives

E Var_nu g >= exp(−12 beta m) E_{Haar^{m−1}} Var_Haar(s) g.

Sum over s∈A, use product Haar variance tensorization (by conditional martingale decomposition for independent coordinates), then convert Haar variance back to actual spatial marginal via upper density <=exp(12 beta m), choosing Haar mean as trial constant. Therefore

sum_{s∈A} E Var_nu g >= exp(−24 beta m)||g||₂².

Combine the stronger volume-independent local comparison (4) to obtain

**sum_{s∈A} ||Q_s g||₂² >= b_m ||g||₂², b_m=sech^4(beta) exp(−24 beta m).**                     (5)

Thus some s has ||Q_s g||² >= d_m ||g||², d_m=b_m/m. This is actual collective transverse energy, and in initial canonical time-directed case g=G nonconstant by previously checked explicit helix/neighborhood argument. No need to assume G is a local function of one plaquette or discard its coupling to the total residual. Constants exponential in full finite spatial sheet count, so not asserted useful in physical volume limit.

## 4. Actual temporal product sweep and true mixed round

For a fixed spatial exterior, one systematic sweep over all V temporal sites in one time layer has conditional Markov kernel P_T with minorization alpha pi_T, alpha=exp(−18 beta V), verified in the v21 true temporal-layer result. For clarity, each raw one-link conditional density >=exp(−12 beta) relative unit Haar, product of V sequential densities gives >=exp(−12 beta V), while normalized pi_T density <=exp(6 beta V) from the 3V mixed plaquette defects in [0,2]. Thus alpha as above. P_T preserves pi_T and constants, so its centered L² contraction <=q=1−alpha by subtracting stationary averaging and Jensen.

If r depends on n time layers, perform a complete sweep on **each** of these n layers, with fixed deterministic order, using only genuine raw temporal E_l. Conditional on spatial exterior these operators are tensor product of the n layer sweeps (distinct temporal layers interact only through fixed spatial links). Product decomposition into constants/mean-zero subspaces for each conditional probability gives norm <=q on the whole centered product subspace: each nonempty centered coordinate subset has factor norm <=q^{#subset}<=q, the subspaces orthogonal and preserved. Integrating the spatial exterior proves for actual r=g+u, the operator of L such complete multi-layer sweeps gives r'=g+u' with

||u'||₂ <= q^L ||u||₂,   ||r||²−||r'||² >= (1−q^(2L))||u||².                                (6)

No additional exponential n factor in this contraction parameter (actual work grows by nV sweeps). The support after a complete sweep is within those full temporal layers and their bounding spatial sheets; other time layers are not integrated. This is a finite explicit actual procedure, not using ℘ as a correction operator.

Choose integer L>=alpha^-1 log(4/sqrt(d_m)) so q^L<=sqrt(d_m)/4. It is fixed by beta,V,m, not the unknown g. Next run a deterministic full spatial sweep updating each of the m raw spatial links of A once in a fixed order, keeping all previous actual conditional factors in the residual. We prove full mixed round energy decrease without selecting an unknown maximizer or assuming cross terms vanish.

Let N=||r||₂. If ||u||>=N/2, (6) already gives drop at least (1−d_m/16)N²/4 >=15N²/64. Later true projections cannot increase norm. Otherwise ||g||>=sqrt(3)N/2. By (5) some s of the known A has ||Q_s g||>=sqrt(d_m)||g||. At the start r'=g+u' of the spatial sweep, reverse triangle and ||u'||<=sqrt(d_m)N/8 imply

||Q_s r'||>=sqrt(d_m)(sqrt(3)/2−1/8)N>=sqrt(d_m/2) N.

This controls actual conditional-centered cancellation in the full residual, without requiring g to be exactly reached.

For the actual deterministic spatial order s_1,...,s_m, put r'_0=r', r'_j=E_sj r'_(j−1), energy loss L_j=||Q_sj r'_(j−1)||². Pythagoras sums the L_j. For the identified s=s_j, contraction of Q and triangle give

||Q_s r'|| <= ||Q_s r'_(j−1)|| + sum_{ell<j}||r'_(ell−1)−r'_ell||
 <= sum_{ell<=j} sqrt(L_ell)
 <= sqrt(m sum_{ell=1}^m L_ell).

Thus the full spatial sweep, in any fixed deterministic order, consumes at least d_m N²/(2m) in this second case, despite prior spatial updates changing all actual conditional kernels/noise. In both cases the entire round true final residual r_next obeys

**||r_next||₂² <= (1−b_m/(8 m²)) ||r||₂².**                                                       (7)

The deliberately conservative factor covers both cases and no knowledge of qualifying s is needed. Every step uses true normalized raw single-link conditional expectation, so every local correction is the explicit preceding true bounded composition of M_i−1 acted on by I−E_l; conditional expectation preserves boundedness and gauge invariance. No approximate transported path closure is invoked; if this composition changes transverse path matrices/noise, we simply do the actual conditional action. Equations (1)–(7) are quantitative true mixed loss relative to the **full** current residual including collective g and u; in particular starting canonical r5 with nonconstant G and sufficient finite temporal sweeps, spatial part consumes genuine G signal after explicitly bounding the coupling cross term (unless temporal drop already suffices). The exact collapsed kernel and distance window (3) are stronger local reductions than a finite Doeblin constant alone.

## 5. Actual support, volume/cutoff limits, and remaining red

At initial canonical time-directed source, r5 lives within one temporal layer, its two surrounding spatial sheets and fixed raw halo; one full temporal sweep enlarges to the complete finite spatial layer. More generally choose finite interval of original-time sheets and temporal slabs containing current r. Each temporal sweep in its involved slabs adds only their bounding full spatial sheets. Spatial update at time t adds spatial staples on sheet t and neighboring sheets t±1 and temporal coordinates only in slabs t−1,t, because those are its six incident plaquettes. Therefore one mixed round enlarges this enclosing finite interval by at most one sheet/slab at either end (take a larger fixed constant if counting raw endpoint coordinates separately), independent of L and m spatial sweep length. Spatial support spans the finite full torus throughout, not a compact physical ball when volume grows. For next round choose known enclosing interval and corresponding A, so m increases at most linearly with round number (at most order 3V times initial sheet count plus two per round). All true correction operators are supported in this enlarging finite slab union with its incident halo; tower annihilation against outside-shell observables holds for shells containing these supports. Nothing pretends that integrating an entire spatial layer is a local finite-radius corrector on large spatial tori.

The factor b_m/(8m²)=sech^4(beta) exp(−24 beta m)/(8m²) decays exponentially with cutoff/volume and possibly round count, and L is correspondingly large. The lower bound is not shown to have divergent sum as supports grow. Temporal q^L uses an exponentially weak finite-layer Doeblin constant. These are actual finite-volume mixed estimates and a rigorous local comparison bridge, not the required cutoff-compatible spatial rate. The important new gap is replacing the global-sheet Haar comparison by an actual spatial marginal local/block energy estimate using (3) or another mechanism, together with physical support control. For a spatial-directed source the transverse conditional layer includes infinite Euclidean time; the complete-layer finite protocol here does not apply. No asserted invariant nondecay against full mixed updates, no global auxiliary gap, unknown full-shell predictor, continuum construction, q>3, or Yang–Mills mass gap.

Sources: v22 exact directive/replay; true v21 temporal-layer invariant and finite sweep ea3dde2; prior true raw Wilson normalized vMF conditional and no-log material. New derivations here: exact collapsed two-sample kernel, local Hellinger distance comparison (3) across two actual time slabs, volume-dependent collective spatial estimate and deterministic actual mixed full residual energy bound with conditional-centered coupling accounted for. Author: Uncle Ted.
