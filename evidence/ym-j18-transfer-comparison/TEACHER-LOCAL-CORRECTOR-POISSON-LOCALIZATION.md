# Local neutral-source corrector: finite-time Wilson heat-bath construction and explicit causal truncation

Author: Uncle Ted.

Provenance: exact v15 [saved teacher problem-only decision](https://github.com/wwwourstudio/Axiom/blob/e0a1ed648a39eeced7765a180df17add09178734/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v15/teacher-local-corrector-problem-decision.json), R-FORCE-AT, fixed native-curriculum proxy 0.2811744920025052; not probability of solving physics. Independent worker chose graphical finite-time heat-bath localization, not a teacher-written proof. Analytic proof, no native Lean claim.

**Result:** exactly construct finite local gauge-invariant conditional differences with a true finite-time residual, with a quantitative exponentially small L² spatial localization error independent of Wilson coupling and volume (retaining actual weak-coupling source amplitude). This reduces the remaining polynomial residual to the low spectral weight of the actual single-source vector for the auxiliary Wilson heat-bath semigroup. The required uniform low spectral weight is OPEN; no global auxiliary gap, shell-predictor assumption, or physical-time gap is used or proved.

## 1. Actual measure, source, and finite halo

Keep the actual unpinned stationary SU(2) fine Wilson law μ on finite nondegenerate dyadic spatial torus × infinite Euclidean time, β≥2, as in v13/14 and the machine directive. At each fixed finite spatial torus the stationary temporal limit is taken first. For any finite set of raw links its conditional kernel is the normalized finite Wilson action with its boundary links fixed (DLR, obtained from the finite torus cylinder law in the stationary limit). In particular, E_e=E_μ[·|all raw links except e] is the actual six-staple single-link projection. This is a self-adjoint idempotent positive contraction on L²(μ), preserving constants and μ. It commutes with raw vertex gauge transformations because conditional Wilson density and Haar do; gauge-invariant functions remain gauge invariant.

Use the exterior free link i, preferred trace A_i and M_i(h) from the machine directive; no generated normalizer incident on i. F=M_i(h)−E_μ M_i(h) is a true local gauge-invariant raw observable after lifting. Its support S consists of a bounded number of raw staple links (fixed halo), independent of spatial size. For real |h|≤r, previous no-log actual moments give
```
|M_i(h)−1| ≤ C h² Q_i,
||F||₂² ≤ C h⁴ β⁻⁴ ,
```
where Q_i is the actual local conditional variance. The first assertion follows from conditional independent replica and the bounded cosh series; the second from the true centered L² norm and E Q_i²≤C β⁻⁴ in TEACHER-MOMENT-FIELD-NOLOG-CHESSBOARD-NEUTRAL-SOURCE.md. These are stationary unpinned estimates, not uniform arbitrary pinned law estimates.

Let G be the dependency graph of positive raw links, adjacent when sharing a plaquette; each link has ≤D=18 other neighbors (6 plaquettes times 3 others, coincidences only lower degree). Let Λ_R be the exact v13 raw box around the full source star, with short periodic axes saturated and other axes using cyclic intervals; time is a finite original fine time interval. Choose interior update sites I⊂Λ_R with one-plaquette halo I∪N(I)⊂Λ_R, including S for nontrivial R. Let m=dist_G(S,I^c), m≥1. For large R, choose I by removing a fixed fine boundary layer from Λ_R; m≥c R−C with universal positive c and fixed C because each dependency step changes a link endpoint by a bounded fine lattice distance; saturated spatial axes have no boundary and cyclic distances on unsaturated axes are shortest-path distances. No graph-count estimate growing with total volume. If S not contained in I or m small, take zero corrector and the original amplitude. All statements below hold with exact m, even near a short saturated axis.

## 2. Exact finite-time corrector, no unknown predictor

Put H_I=Σ_{e∈I}(I−E_e), P_t^I=exp(−tH_I). This finite bounded generator is the continuous-time rate-one independent-clock heat-bath dynamics updating only I, holding exterior fixed. This is auxiliary sampler time t, NOT the Euclidean transfer time and not a physical Hamiltonian. Each factor preserves μ exactly; hence P_t^I is self-adjoint Markov and L² contractive under μ. If input depends only on I∪N(I), applying E_e with e∈I keeps support in I∪N(I); this follows by writing the genuine normalized six-staple conditional integral. As the finite exponential is a limit of these operations, P_t^I F has that same support, and is gauge invariant.

Construct for each e∈I the same explicit U_{e,R}=∫_0^t P_s^I F ds. This is a bona fide bounded local function, with ||U||₂≤t||F||₂ and support within Λ_R. One integral can be evaluated by the convergent Poisson series
```
P_s^I F = exp(−|I|s) Σ_{k≥0} (|I|s)^k/k! (|I|⁻¹ Σ_{e∈I} E_e)^k F .
```
No unknown outside expectation enters. Truncating at order K gives an explicit sup norm error ≤||F||∞ Pr(Poisson(|I|s)>K). Integration error in U is bounded by t||F||∞ Pr(Poisson(|I|t)>K); after applying the H_I sum the L² error is at most 2|I| times that (or use the contraction of I−E_e in L² to omit factor 2). Thus the construction is finite in sites and arbitrarily computable by explicit true compact conditional quadratures, not a proof of cheap computational complexity.

Differentiating the finite bounded exponential yields the exact identity
```
F = Σ_{e∈I}(I−E_e) U_{e,R} + r_R,
r_R=P_t^I F .
```
Every term lies in the kernel of conditioning on outside Λ_R by the tower property, because e is in I⊂Λ_R. So the shell predictor variance is ≤||r_R||₂². The equation is not achieved by defining r_R to be that predictor: r_R is determined by local dynamics at prescribed finite t. In particular, merely taking t→∞ at fixed I would reintroduce unknown shell prediction and is not used to obtain localization.

## 3. Rigorous causal localization, coupling-independent constants

First work with finite additional active sets J⊃I (or finite periodic time large enough). Couple their dynamics using identical rate-one Poisson clocks and identical independent uniform marks for each shared site, same initial full configuration x. A measurable sampling map for its continuous normalized conditional probability can be chosen on SU(2), with same neighbor data and same mark producing exactly the same drawn quaternion. No Lipschitz dependence or contraction of this map is needed. A difference reaching S by time t requires a backward chronological path of adjacent dependencies from S to I^c, because at a shared site the last update has the same value unless a neighbor previously differed. Since initial states coincide, every step of the interior path requires an actual update at decreasing time. Its first m sites lie in I, all requiring clocks, where m is the shortest graph distance to I^c.

The event B of such a potentially transmitting clock path depends only on clocks, not initial fields or random sampling marks. There are at most |S|D^{m−1} length-m lists of adjacent interior sites starting in S (using D^m is harmless). For each list, including repeated sites, expected strictly ordered tuples of Poisson event times equals t^m/m! by unit intensity factorial moment measures and independence across sites. A union bound gives
```
p=Pr(B) ≤ min(1, |S| (Dt)^m/m!).
```
On B^c the final F values of the two runs agree, even if exterior updates differ arbitrarily. Choose t=m/(4 e D), where e here is Euler's number. Using m!≥(m/e)^m yields p≤|S|4^(−m).

Retain small actual source amplitude rather than bounding difference by the uniform sup norm. Conditional on x, Cauchy–Schwarz and Pr(B|x)=p imply
```
|P_t^I F(x)−P_t^J F(x)|² ≤ p E_x[(F(X_t^I)−F(X_t^J))² 1_B]
                               ≤ p E_x[(F(X_t^I)−F(X_t^J))²].
```
Integrate x~μ; both marginals preserve the **same** true stationary μ even though one freezes more links. Using (u−v)²≤2u²+2v² gives
```
||P_t^I F−P_t^J F||₂² ≤ 4p ||F||₂² ≤ C |S| h⁴ β⁻⁴ 4^(−m).
```
Neither independence of Wilson link values nor lattice coupling smallness is assumed. The event count is in auxiliary random-clock spacetime (ordered sampling times), not a physical Wilson defect crossing event.

For clarity one can define the full auxiliary dynamics on the infinite original time cylinder by exhausting finite J. For each bounded finite-support observable and each fixed sampler t the same coupling bound with m→∞ makes P_t^J F uniformly Cauchy (use 2||F||∞ p without μ here). Hence the cylinder limits define a Markov contraction P_t on the uniform closure of cylinders and a contraction on L²(μ); stationarity and symmetry follow by finite-set limits. The semigroup law follows from uniform convergence on approximating local functions and contractivity, and strong continuity from the probability of an update at the finitely many input support links in time t, then density. Thus P_t=e^(−tH) for a nonnegative self-adjoint auxiliary generator H. This construction does not require uniqueness of infinite-volume Gibbs measures, a gap, or any limit in spatial volume. The bound survives J→the whole graph with exact unchanged constants. Equivalent finite-period estimates pass on fixed-time local cylinders via stationarity and the same uniform clock truncation.

## 4. Remaining exact scalar spectral problem

For the prescribed local construction with this t,
```
||r_R||₂² ≤ 2||P_t F||₂² + 8 p ||F||₂²
          = 2 <F,P_(2t) F> + C |S| h⁴ β⁻⁴ 4^(−m).
```
This is an actual quantitative local estimate in terms of the full auxiliary single-source autocorrelation, and only the first term lacks the target scale. It is not a bound using the unknown shell predictor. In particular the support error does not grow with β, Λ volume, or total number of update sites. This avoids the crude total-volume Doeblin constant. The unconditional bound remains ||r_R||₂²≤||F||₂²≤C h⁴ β⁻⁴ and does not decay in R.

Define the positive spectral measure σ_F(B)=||1_B(H) F||₂². For any fixed q>3, a sufficient new needed scalar estimate (for all the actual source orientations/amplitudes in the directive) is
```
σ_F([0,u]) ≤ B_L min(1,(L u)^q), u≥0
```
with volume-independent B_L≥||F||₂² and admissible cutoff dependence. Indeed ||P_tF||₂²=∫exp(−2t u)dσ_F(u). Under that hypothesis there is no mass at u=0 and Fubini gives
```
∫ exp(−2t u)dσ_F(u)
= 2t ∫_0^∞ exp(−2t u) σ_F([0,u]) du
≤ B_L Γ(q+1)(L/(2t))^q .
```
Also use the total mass B_L, combine and substitute t=m/(4eD), m≥cR−C. The exponential truncation term is ≤C_q ||F||₂²(1+R/L)^−q (L≥1 and large-R m geometry); small R handled by zero corrector. Therefore the target A_L(1+R/L)^−q follows with A_L≤C_q B_L (including the uniform geometric constants and bounded source support). Conversely any uniform bound ||P_t F||₂²≤B(1+t/L)^−q implies σ_F([0,u])≤e² B(1+1/(Lu))^−q≤e² B min(1,(Lu)^q) by t=1/u for u>0 (and then continuity at zero). This equivalence is only for the auxiliary source autocorrelation, NOT an equivalence with the full Wilson physical mass gap.

The spectral condition allows arbitrarily low nonzero spectrum on other functions and even on the source, if its integrated weight vanishes sufficiently fast, so it does not assume an auxiliary global spectral gap. It is nevertheless a genuine new missing quantitative dynamical estimate. Neither nonnegativity of H, local finite propagation, finite-time constructibility, nor the previous actual source variance moment bound implies it. If it were proved with cutoff constants satisfying the v9 real-source extrapolation requirements in the immutable directive, this construction would yield that intended paired-source polynomial bound. Those constants and that spectral estimate are not supplied here. In particular no conclusion about no-crossing residual suppression or a full connected marked CT or physical continuum gap.

## Scope and overlap

The ingredients (local generator semigroup identity, graphical dependency bound) are standard mathematical tools applied here to the actual normalized Wilson kernels. Specific new handoff is the explicit clock truncation on mixed/saturated raw boxes with the actual weak-coupling L² source amplitude retained via stationarity, plus the exact source-only spectral measure criterion with cutoff tracking. If another v15 worker independently uses the finite-time semigroup corrector, credit that shared identity once; the quantitative causal bound and amplitude preservation can be independently checked. No claim that the auxiliary clock spectrum is Euclidean physical time.
