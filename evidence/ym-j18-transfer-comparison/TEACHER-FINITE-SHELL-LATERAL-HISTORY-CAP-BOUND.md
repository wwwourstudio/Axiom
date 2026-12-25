# Teacher v13: actual finite-box shell prediction versus lateral history, quantitative temporal cap bound

Author: Uncle Ted.

**Provenance:** exact saved teacher problem-only [v13 decision](https://github.com/wwwourstudio/Axiom/blob/42cb2314123edbfa848bca8e8e55dd2bcbe04c5c/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v13/teacher-finite-shell-problem-decision.json). The target is actual stationary unpinned SU2 Wilson prediction variance from a finite spacetime shell surrounding the true pure local neutral source, spatial exponent q>3 and cutoff budget. Independent method: split a finite Gibbs box into a lateral spatial-prism history and its two temporal caps, use actual conditional inhomogeneous time bridges and a two-endpoint TV-to-L² estimate weighted by the true source variance. No prescribed tactic, new training or native Lean proof.

**Result:** exact decomposition of the actual finite-box predictor variance and a quantitative cap-removal inequality with the true weak-coupling amplitude, uniform in total spatial volume for a specified finite spatial cross-section. It shows precisely that a long enough temporal extent in anisotropic finite boxes approximates the complete lateral spatial-history predictor at any requested power scale. This does **not** prove decay of that lateral predictor, or control the caps at isotropic growing-box aspect via the crude bridge constant. Fully saturated fixed-spatial-volume time contraction overlaps the independently obtained v13 audio/verify routes and prior fixed-volume conditional bridge argument; do not count it again. Distinct contribution here is the unsaturated lateral/cap decomposition, genuine source-amplitude-relative estimate, and explicit finite temporal extent sufficient for cap elimination.

## 1. Actual geometry and separate sigma-fields

Work with the stationary original Euclidean-time limit μ of raw periodic pure SU2 Wilson at each fixed finite nondegenerate dyadic spatial torus, β≥2. Source M=M_i(h), |h|≤r fixed, is the actual local pure free exterior paired source lifted unchanged to raw law, as in the checked finite-shell reduction [726f6ad](TEACHER-BOUNDARY-PREDICTION-FINITE-SHELL-TAIL-CRITERION.md). All expectations refer to μ and its exact Gibbs conditional distributions. In particular

Var_μ M ≤ C_r |h|⁴ β^-4

by checked actual stationary no-log moment estimate [f63aa05](TEACHER-MOMENT-FIELD-NOLOG-CHESSBOARD-NEUTRAL-SOURCE.md). No bound is asserted for arbitrary fixed boundary values of the source's conditional variance.

Choose spatial base set C a finite rectangular cyclic box containing the whole spatial source stencil plus fixed halo, saturating any short periodic coordinate by taking its entire periodic factor. Let V_C=|C|. Define x_t to comprise all **positive outgoing raw links** based at spatial sites in C and original Euclidean time t, both spatial and temporal, including spatial links crossing the C boundary from an inside base; this is precisely the coordinate convention of the problem. Every remaining link based outside C is in the lateral sigma-field

B_lat = σ(raw links based spatially outside C, at every original time).

Thus the entire interior spatial prism is the string of finite compact blocks (x_t)_{t∈Z}, not a gauge-fixed slice or coarse surrogate. At integer cap distance T≥w, where w is a fixed halfwidth containing all source time coordinates, let Λ_{C,T}=all outgoing links based at C×[-T,T], and define the outside sigma-field

B_{C,T}= B_lat ∨ σ(x_t : t<−T or t>T).

The finite-box Wilson predictor in the directive is Φ_{C,T}=E_μ[M|B_{C,T}], a true finite Markov-shell function by the checked finite DLR specification. The lateral-history predictor is m_C=E_μ[M|B_lat]. Since B_lat⊂B_{C,T}, exact nested conditional projection gives

**Var_μ Φ_{C,T} = Var_μ m_C + ||Φ_{C,T}−m_C||²_{L²(μ)}.**

The second term is exactly the prediction gain supplied by both temporal cap histories after already knowing the entire lateral spatial history. It is nonnegative. It is not covariance of independent cap variables, nor are the lateral histories assumed Haar or independent. For T=R plus fixed halo and C the R spatial box, this is exactly the isotropic shell predictor in v13. For varying T it is an anisotropic actual finite Gibbs box, with no change in law or source.

## 2. Real inhomogeneous conditional prism bridges, uniform lateral boundary values

Fix B_lat=b. We need not assume a conditional infinite-volume chain factorization from weak convergence. The already established actual **finite** DLR specification suffices: conditional on B_{C,T}, x_{−T},...,x_T have density given by exactly the Wilson plaquettes meeting these free coordinates. On-site spatial plaquettes involve only one x_t and fixed outside links, temporal plaquettes involve only x_t,x_{t+1} and outside links at those times. A factorization into adjacent kernels is therefore exact, omitting factors independent of free blocks:

K_t^b(x,y)=exp(−β Σ_{p assigned to step t, touching a free block} d_p(x,y,b)).

One may include each one-time factor at its own step, except in endpoint constants when appropriate; all adjacent factors assigned at the earlier time. Only x_{−T−1} and x_{T+1} among the outside prism blocks can enter the conditional density of the window. Endpoint configurations may be arbitrary and b the entire fixed history; the finite products depend on a finite lateral time stencil. No hidden external Gibbs interactions: ν exterior integration not used for the conditioning, the source lifts to raw μ.

Each free block has 4 V_C positive raw links. At each t, the number of nonconstant plaquette factors touching at least one of blocks x_t,x_{t+1} is at most 6·8 V_C=48 V_C, since each raw link belongs to six plaquettes; assigning a subset cannot increase this count. Every d_p∈[0,2]. Thus a convenient **uniform bound even at arbitrary b** is

a_C:=exp(−96 β V_C) ≤ K_t^b(x,y) ≤ 1.

No total spatial volume factor beyond V_C enters this crude positive kernel constant. The kernels may depend arbitrarily on b and t (no time homogeneity after conditioning). Factors consisting entirely of b cancel. Saturated spatial coordinates and wrapping do not change the incidence bound.

For two conditional window measures with the same right-endpoint block and arbitrary left endpoints, the forward bridge kernels have density with respect to normalized Haar block reference

P_t(x,dy)=K_t^b(x,y) H_{t+1}(y) dH(y) / ∫ K_t^b(x,z) H_{t+1}(z)dH(z),

where H_{t+1} is the future partition function with that right endpoint. It is strictly positive bounded at every integrated site, due positive bounded kernels; the terminal endpoint itself is fixed. Independently of x,

P_t(x,dy) ≥ a_C H_{t+1}(y)dH(y)/∫H_{t+1}dH.

Hence endpoint dependence contracts by factor at most 1−a_C per transition in total variation (Doeblin coupling). With the same right endpoint, the **joint central-cylinder** law of x_{−w},...,x_w differs by TV at most (1−a_C)^(T−w) between arbitrary left endpoints: couple once the first central block is reached, then use the same bridge transition kernels throughout the central cylinder. The one-step indexing may give an additional useful step, but we keep the weaker displayed exponent. Reversing the chain gives the symmetric bound for two right endpoints with common left endpoint. For arbitrary two endpoint pairs apply the triangle inequality through intermediate common-endpoint pair:

**TV(central law under caps b_−,b_+, compared with any other caps at same b)
 ≤ δ_{C,T}:=min(1, 2(1−a_C)^(T−w)).**

This is a finite Gibbs conditional-law bound with a genuine inhomogeneous environment. No source support outside central block interval; the chosen spatial C contains entire star. All equalities use versions defined by the explicit finite normalizer, so conditioning on probability-zero exact continuous values is legitimate through that normalized density. The source-dependent part uses only actual conditional laws almost surely; no claim of uniform actual source moments at fixed b.

## 3. New true-L² cap estimate by averaging actual endpoint distributions

Fix a lateral history b, using any regular conditional version under the actual μ. The complete outside-prism cap histories have their actual conditional law given b; the finite DLR integral for M depends on them only through the two adjacent endpoint blocks. Write c,c' for two independent draws from this true cap distribution given b (only an integration device, not a new independent physical boundary law), and P_c,P_c' for the corresponding central-cylinder laws. Define centered source for this b:

f_b=M−m_C(b).

It is a fixed bounded function of the central coordinates once b is fixed, even though its centering varies with b. The previous TV estimate gives TV(P_c,P_c')≤δ_{C,T}. For any bounded real f and probability laws P,Q with TV ≤δ, maximal coupling X~P,Y~Q has P(X≠Y)≤δ, so

|E_P f−E_Q f|² ≤ δ E|f(X)−f(Y)|² ≤ 2δ (E_P f²+E_Q f²).

This is the key L² improvement over multiplying TV by a worst-case source sup. It is an inequality between the two positive conditional laws at fixed b,c,c' and need not choose a measurable coupling across boundary values; the scalar inequality can be integrated directly. Apply it to f_b, then use the exact variance identity for two independent conditional cap draws. Since E_c Φ(b,c)=m_C(b) by tower,

Var_{c|b}(Φ_{C,T}(b,c))
 = (1/2)E_{c,c'|b}|E_{P_c} f_b−E_{P_c'} f_b|²
 ≤ 2δ_{C,T} E_{μ}[f_b²|B_lat=b].

The last equality is again tower, averaging the **true** cap distribution and central conditional laws, not uniform boundary data. Integrate b to obtain the new actual estimate

**||Φ_{C,T}−m_C||²₂ ≤ min(1, 2δ_{C,T}) [Var_μ M−Var_μ m_C].**

Here min(1,…) also uses ordinary orthogonal projection contraction. Equivalently, with η_{C,T}=min(1,4(1−a_C)^(T−w)),

**Var_μ m_C ≤ Var_μ Φ_{C,T} ≤ Var_μ m_C + η_{C,T}(Var_μ M−Var_μ m_C).**

The actual unexplained variance is the prefactor, not a uniform bound over b. In particular

0≤Var_μ Φ_{C,T}−Var_μ m_C ≤ C_r |h|⁴ β^-4 η_{C,T}.

This is an exact quantitative conditional-shell inequality, including arbitrary lateral histories and both caps, and uses the stationary no-log source amplitude under actual raw μ. It does not infer spatial decay from temporal contraction. At fixed spatial prism C, T→∞ yields explicit convergence in L² of the finite-box predictor to the true infinite lateral history predictor. This is stronger for that approximation than an unquantified reverse martingale limit.

For completeness this argument can also be applied before the stationary limit on finite original-time torus whenever the finite cap interval and one-step halo do not wrap into themselves, with the finite-period source moment version. In the actual stationary law above all finite conditional integrals already justified by the checked DLR passage; no interchange of growing temporal cap conditioning with an infinite-volume spatial limit needed.

## 4. Quantitative anisotropic cap choice and saturated axes

Take a spatial prism C=C_R with halfwidth R plus the required fixed source stencil/halo, saturating shorter periodic axes, so V_C≤C_1(R+1)^3 independently total spatial periods. Since (1−a)^t≤exp(−a t), for any fixed q>3 choose integer cap halfwidth

T_R ≥ w + exp(96 β V_C)[log 4+q log(1+R/L)].

Then η_{C,T_R}≤(1+R/L)^(-q), and

**Var_μ m_{C_R} ≤ Var_μ Φ_{C_R,T_R} ≤ Var_μ m_{C_R}+C_r |h|⁴ β^-4 (1+R/L)^(-q).**

Thus to this precision, the lateral-prism full history predictor can be represented by an actual finite conditional Gibbs integral with explicit (possibly huge) temporal extent. The cost appears in temporal aspect/size, not a new multiplier in variance prefactor. This is not an efficient algorithm guarantee, nor a statement uniform for the isotropic box T=R. The exponent e^(96β V_C) can be enormous, but at fixed finite spatial prism and stationary original time the finite box exists and the Markov comparison is exact. No physical temporal gap assumed.

For the **fully saturated** spatial case C equals the whole spatial torus, B_lat trivial. Then exact inequality gives Var Φ≤C |h|⁴ β^-4 min(1,4(1−e^(−96βV))^(T−w)), temporal cap decay for each fixed spatial volume. This is shared fixed-volume bridge mechanism already studied by v13 audio/verify; do not count as a new arbitrary-volume result. Its constants degrade with growing spatial volume. In an unsaturated spatial prism, m_C need not be constant; this is the exact surviving spatial prediction part.

For the original distant-plane goal, if the two planes lie completely outside C_R then B_planes⊂B_lat. Tower projection gives Var(E[M|B_planes])≤Var m_{C_R}. Thus a true spatial-prism variance bound Var m_C≤A_L(1+R/L)^(-q) with required q/cutoff would suffice directly, and the elongated finite-box predictor approximates it as above with the local no-log amplitude. Equivalently, a quantitative bound on these elongated finite Gibbs boxes would suffice via the same tower. The **isotropic** v13 shell predictor demands an additional temporal-cap estimate at T=R; the present crude a_C does not yield it for growing unsaturated C (a_C may be exponentially small in β R³). We do not silently claim that the two box shapes are interchangeable at that aspect or that saturation holds in the separation direction.

## 5. Remaining physics and novelty scope

The true finite-shell problem splits exactly into lateral spatial-prism history prediction and temporal cap prediction. We solved only a cap upper bound with explicit volume/time dependence and actual source amplitude. There is no actual decay estimate for m_C as R grows; it is not proved from conditional time-bridge uniqueness, actual local rare fields, or weak-coupling source moments. If one proves the lateral prediction bound meeting the supplied cutoff budget, elongated finite boxes and the plane route would follow. The isotropic finite-box q>3 bound remains red without an improved cap-rate or direct shell argument. In particular no higher CT, physical-time uniform gap, hidden recovery, continuum existence or Clay theorem.

Overlap accounting: the positive inhomogeneous bridge kernel and fixed-spatial-volume uniqueness mechanism are inherited from [de88929](TEACHER-NEUTRAL-SOURCE-PLAQUETTE-LOOP-BASIS-BOUNDARY.md); the novel part is conditioning on the entire **lateral prism history**, comparing two independent draws of actual temporal cap data to obtain the relative L² variance inequality and explicit finite anisotropic approximation. No separate credit for parallel saturated-volume bridge proofs.
