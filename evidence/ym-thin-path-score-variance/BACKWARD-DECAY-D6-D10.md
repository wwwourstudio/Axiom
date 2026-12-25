# Exact raw Wilson fiber: single-coordinate force estimates and five backward decay packets

Author: Uncle Ted.

Scope: finite periodic SU(2) Wilson Euclidean law, normalized unit S³ quaternion metric, exact disjoint straight length-(L) path products (G.7 of [reference](https://arxiv.org/html/2612.30552v1)), not a renormalized physical channel or Yang–Mills solution. Prior exact prefix estimates: [score variance](../ym-thin-path-score-variance/README.md). This is an analytical note, not Lean-compiler evidence.

## D8: actual conditional local force atom (proved)

Condition on all retained path products, and on all free coordinates except one. The fine-to-prefix transformation is triangular Haar-preserving: (U_i=P_{i-1}^{-1}P_i, P_0=1, P_L=V). An internal prefix (P_i) occurs in (U_i,U_{i+1}), two consecutive collinear edges. On a nondegenerate hypercubic torus no elementary square contains both. Each trace is real-linear in either that quaternion or its inverse, and inversion is linear over the reals. Thus a single free unobserved fine link or internal prefix has conditional density (Z^{-1}\exp(\kappa v\cdot q)) against S³ Haar, (\kappa\ge0, |v|=1), with (\kappa\le6\beta) for a free edge or (12\beta) for an internal prefix. This requires elementary squares with distinct edges; exclude degenerate small periods. All other multiplicative factors only rotate or reflect quaternion coefficients. No gauge quotient measure is substituted: these are redundant exact Haar coordinates; gauge-invariant functions are a subclass. The same local DLR statement passes to the stationary limit by finite-volume local conditional expectation identities, not by asserting a uniform infinite-volume density.

Write (x=v\cdot q\in(-1,1)), (q=xv+\sqrt{1-x²}\omega), (\omega\in S²\subset v^\perp). Under this conditional density the variables are independent, ω uniform and (x) has density proportional to ((1-x²)^{1/2}e^{\kappa x}). Its negative log density has second derivative (V''=(1+x²)/(1-x²)^2). The one-dimensional Brascamp–Lieb inequality ([original article](https://doi.org/10.1016/0022-1236(76)90004-5)) on the open interval applies by restriction to compact subintervals with normalized density and passage to the limit. Since (1/V''\le1-x²), Jensen applied to the angular mean derivative yields a radial variance bound by (E(1-x²)|\partial_x f|²). The unit S² first Laplace eigenvalue is 2; the angular variance is at most (\frac12 E|\nabla_\omega f|²\le\frac12 E(1-x²)^{-1}|\nabla_\omega f|²). The sum is bounded by the intrinsic S³ gradient Dirichlet form, because metric (ds²=dx²/(1-x²)+(1-x²)ds_{S²}²). Smooth functions suffice and closure extends to the weighted Sobolev domain. Coordinate poles are Haar-null. **Every single-site conditional Poincaré constant is at most 1, independent of beta, retained values, exterior, length and volume.**

The exact spread-twist force (F_X=D_XS) is affine in a single such quaternion at fixed other coordinates: differentiating at the endpoint twist preserves the real-linearity of each affected trace. If (F_X=c+a\cdot q), then integrating the derivative of ((1-x²)^{3/2}e^{\kappa x}) (boundary terms zero) gives (\kappa E(1-x²)=3E x). In transverse directions covariance is (E(1-x²)/3\le1/\kappa), and the longitudinal variance by BL is at most (E[(1-x²)^2/(1+x²)]\le3/\kappa). The covariance of radial and transverse components is zero. Hence
[
  \operatorname{Var}_{site}F_X \le \min(1,3/\kappa)|a|²,
]
with 1 for \(\kappa=0\). The first bound uses \(|q|=1\). This is a genuine local force-specific high-staple gain, not a claim that small staples are rare uniformly under pins.

Let μ_V be full conditional pinned fiber, and take any unit coarse direction X. Prior mixed gradient bound gives (\sum_i |\nabla_i F_X|²\le2304\beta²/L). Integrate the proved one-coordinate PI:
[
\sum_i E_{\mu_V}\operatorname{Var}(F_X\mid\xi_{\ne i})\le2304\beta²/L.
]
First red atom: the force-class-only inequality
[
\operatorname{Var}_{\mu_V}(F_X)\le C_{force}(L,\beta)\sum_i E_{\mu_V}\operatorname{Var}(F_X\mid\xi_{\ne i}),
\quad C_{force}=o(L/\beta²),
]
uniform in finite volume and retained values. This gives actual coarse score covariance norm K=o(1), not merely entrywise decay. It is weaker than assuming the inequality for every conditional observable. A weighted version could exploit the high-staple factor if low-staple coefficient-weighted contributions are controlled for all pins. Pointwise high staples cannot be assumed.

### D8 obstruction: worst-boundary Dobrushin fails on the actual raw fiber

In a large 4D torus choose a central free edge deep in a block with each of its six opposite parallel elementary-square edges also free. These opposite edges are distinct. Set all remaining neighboring edges to identity. Each of six opposite edges independently specifies one staple quaternion (possibly inversion, irrelevant). Hold five staples at five equally spaced unit quaternions in a circle, so they sum to zero. Change the sixth staple between v and -v. The outside configurations differ at only one free edge, preserve retained pins (all retained edges can be identity), and the conditional central link laws are vMF with fields ±beta v. Hemisphere concentration as beta→∞ gives TV→1: for any fixed small positive cap near v the opposite law exponentially suppresses it, while the positive law concentrates there. Repeat separately for each opposite edge. Thus the ordinary worst-exterior TV Dobrushin row sum is at least six times this TV and tends to ≥6, not <1. This defeats that sufficient criterion, not the force-only inequality. It also exhibits actual zero staples by choosing all six in opposite pairs. The local Poincaré constant remains uniform. No global conditional tensorization follows.

Local divergence identity: for smooth Haar tangent vector field Y preserving pins and local smooth G, let W=div_Haar Y−D_YS. Then E(WG)=−E(D_Y G) by integration by parts. Remote G independent of varied coordinates gives exact zero. Unconditioned such W may be genuine gauge-invariant if Y covariant, but these equation-of-motion marks alone cannot supply physical detection: any bounded-time OS insertion with exact vanishing covariance at all sufficiently separated positive times represents zero vector whenever the true positive-time transfer is injective. Conditional endpoint force is NOT such a fiber-tangent divergence, so this identity cannot replace the red estimate.

## D6: weighted tail to a spectral exclusion (backward)

Required: a fixed physical m>0 excludes the centered physical spectrum below m. For any actual centered gauge-polynomial vector v and true transfer T=e^{-aH}, require finite per-regulator sum \(\sum_{n\ge0}a e^{m an}\langle v,T^n v\rangle\). Spectral calculus and Tonelli show any spectral weight in H≤m forces divergence (including the endpoint). A common positive exponent and a detecting class suffice; prefactors need not be uniform if exclusion is established separately for every regulator. First red: exact all-time weighted connected cluster summability for true physical marked insertions (including arbitrary regulator support); decay of a compressed channel or finite-time fit cannot supply it.

## D7: geometry to weighted susceptibility (backward)

Required D6 for two marks at physical time separation t. A sufficient predecessor is a connected mixed marked-log expansion with absolute weighted history sum finite after multiplication by exp(m t). For genuinely localized history graph edges with physical time extent bounded by bℓ, connecting the marks requires graph length at least t/(bℓ); then multiplication by exp(m bℓ times length) supplies a sufficient weighted summability condition. First red: show actual expansion covers arbitrary coarse/gauge-polynomial mark supports and handles a physical-time weighted history, including nonlocal RG activities and large-field components; unmarked singly anchored absolute convergence cannot establish mixed two-mark bound. If mark support has finite temporal thickness, replace t by its true separation and retain the finite prefactor. This packet links to the marked cluster attack, not an assertion of known weighted geometry.

## D9: complete detection interface (backward)

Required: spectral exclusion from D6 for all physical states. The [forward constructive mode coverage](../ym-j18-reflected-cell-stay/FORWARD-CONSTRUCTIVE-MODE-COVERAGE.md) supplies regulator-specific finite gauge invariant Casimir polynomial spaces detecting low vectors after suitable cutoff R; all supports, winding and both center sectors are necessary. First red on decay side: apply D6 to this exact growing class with common physical m, not only one plaquette or SD-exact scores. Independent center-odd atom: with normalized finite transfer T, commuting spatial Z₂ center-sheet involution J, and projection E_-=(I−J)/2, positive trace of odd sector
[
\operatorname{Tr}(E_- T^n)=\tfrac12[\operatorname{Tr}(T^n)-\operatorname{Tr}(JT^n)]\ge0.
]
For finite cutoff with trace-class T^n and vacuum normalization, a bound \(\operatorname{Tr}(E_-T^n)\le C_{a,V} e^{-m an}\) for all sufficiently large n with common m>0 excludes every odd energy below m by any single nonzero odd spectral contribution. Twisted trace uses the actual temporal gluing J, not a mere spatial label; path integral trace identification needs exact transfer/boundary matching. First red: uniform physical twist free-energy/trace estimate in the weak-coupling scaling regime. Even sector gap is separate; this identity does not cover it. Numerical flux data are not proof.

## D10: cutoff/volume and continuum (backward)

Required: gap in nontrivial 4D continuum physical OS theory on R⁴. Finite regulator spectral bounds from D6/D9 must have common physical m and the **same** properly normalized transfer observable meaning; raw thin path marginal concentration toward Haar loses information. Sufficient limit predecessor: construct reflection-positive Euclidean correlation functions of renormalized local gauge-invariant observables with compatible regulator/volume convergence, nontrivial reconstruction, locality and all needed OS axioms; pass uniform-in-regulator weighted decay or spectral support by positivity to their cyclic reconstructed sector. A regulator-by-regulator prefactor used for spectral exclusion may be replaced by the resulting operator inequality before passing to limit, provided vectors/norms and correlations converge. First red: actual nontrivial renormalized continuum construction and matching of dense observable vectors in reconstructed physical Hilbert space; raw channel gap alone cannot do it. No Clay claim.

Status: D8 contains two proved local conditional estimates and a precise failed worst-boundary criterion. D6,7,9,10 are exact/conditional backward proof packets with explicit red physical inputs. None proves full weak-coupling gap or continuum existence.
