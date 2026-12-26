# Teacher v30: actual shell loss dominates a collective weak derivative energy at the next shell

Author: Uncle Ted.

Machine-only provenance: [v30 frozen decision 7b38786d](https://github.com/wwwourstudio/Axiom/blob/7b38786d19138ec6e8086c69ec9e203dfb9064fc/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v30/teacher-source-shell-entropy-problem-decision.json). Independent method: use the exact immediate crossing-strip measurability to distinguish the old predictor from the next exterior coordinates, differentiate an actual finite-coordinate Gibbs posterior, and use **collective weighted divergence energy** of genuine raw Wilson vector fields. This yields an actual volume-free lower on shell loss by a source-specific weak derivative form, and a concrete cumulative sufficient criterion. The needed lower on this new source form remains red. No training or native Lean claim; no physical-scale decay asserted.

## 1. Actual separated nested spatial geometry

Use the actual unpinned stationary pure SU(2) Wilson raw μ at fixed finite even dyadic spatial torus periods≥4 and β≥2, original Euclidean time limit. Write the actual local centered bounded neutral F=M_i(h)−E M_i(h), |h|≤r, h=0 trivial. Retain genuine outgoing-origin C_R with source halo, full exterior \(\mathcal L_R\) at **all** original times, \(m_R=E[F|\mathcal L_R]\), \(J_R=||m_R||₂²\), \(c=E M_i(h)\) and H_R from audited v29. In particular \(J_R≤C_r |h|⁴β^{-4}\) and 2ac² H_R≤J_R≤2bc² H_R, a=e^-2r,b=e^2r; not yet matching amplitude.

Use a nested larger spatial base C_{R'} with an extra true outgoing-coordinate halo containing **all spatial origins** of the crossing-plaquette strip \(\mathcal S_R\) of C_R. For an ordinary nonwrapping cube it suffices to take R' at least R plus two fine lattice layers. This condition is a coordinate inclusion, not a statement of spatial independence. Short periodic axes can be saturated only when the actual nested origins inclusion is satisfied; if the entire space is saturated there is no exterior and J=0. By verified v29 local-tilt shell result [8ef08be3](TEACHER-LATERAL-SPATIAL-NEUTRAL-TILT-SHELL-ENTROPY.md), [audit a722ae4](AUDIT-TEACHER-LATERAL-SPATIAL-NEUTRAL-TILT-SHELL-ENTROPY.md), m_R has a version measurable in the immediate actual crossing-plaquette raw history \(\mathcal S_R\) at *all* original times. Thus m_R as a function does not use any coordinate from \(\mathcal L_{R'}\). It need not be probabilistically independent of them. This property is why the next-shell Bayes derivative has no direct derivative of m_R; no cap truncation used.

Let A be any finite set of actual raw outgoing exterior links in \(\mathcal L_{R'}\), as many original times as desired; it may include neighboring links and need not be an independent color. The shell loss is the actual
\[
 \mathscr D=J_R-J_{R'}=E_\mu[(m_R-m_{R'})²].
\]
The entropy loss satisfies \(\mathscr D/(2bc²)≤H_R-H_{R'}≤\mathscr D/(2ac²)\). Both are genuine nested projection/entropy identities, not different independent-shell marginals. We prove a new bound on \(\mathscr D\).

## 2. Actual finite-coordinate Bayes derivative of the next predictor

Use x=(q_e:e∈A) as variables on the finite product of unit S³ with bi-invariant metric, b_0 all other coordinates in \(\mathcal L_{R'}\), and y the remaining raw inside coordinates. Conditional on (y,b_0), the actual finite DLR density of x with respect to product normalized Haar is
\[
 p(x|y,b_0)=Z_A(y,b_0)^{-1}\exp S_A(x,y,b_0),\quad
 S_A=\beta\sum_{p:p\cap A\ne\varnothing}\mathrm{Re\,tr}(U_p)/2 .
\]
Factors not touching A cancel. This density is strictly positive bounded for fixed A,β, with all x-derivatives locally bounded uniformly in y,b_0 by finite incidence counts. Because all actual exterior raw histories are standard Borel, the other-order conditional prior \(ν(dy|b_0)\) exists, and for almost every b_0 the actual conditional posterior is
\[
 ν_x(dy|b_0)=p(x|y,b_0)ν(dy|b_0)/\int p(x|z,b_0)ν(dz|b_0).
\]
This is just Bayes on a finite raw coordinate block after all other exterior histories fixed, not a pointwise statement over artificial boundary laws. Fixed finite β,A strictly positive denominator permits differentiating bounded m_R by dominated convergence, with no uniform inverse assumed. Since the measurable version m_R doesn't depend on x at fixed y,b_0, differentiation and tower give the exact identity
\[
 D_X m_{R'}(x,b_0)=E_{\nu_x}\big[(m_R(y)-m_{R'}(x,b_0))\,s_X(x,y,b_0)\big],\qquad
 s_X=D_X S_A.
 \tag{1}
\]
Here X is any tangent at x, for instance an exterior-measurable finite smooth variable field whose components vanish off A. Normalizer \(Z_A(y,b_0)\) is independent x, so its derivative vanishes. Derivative of posterior denominator is precisely conditional centering of the score; formula uses residual of old and new predictors. Differentiating raw x does not require differentiating the fixed infinite history, nor reconstructing an unknown global inverse.

For any such X, conditioning and Cauchy-Schwarz give
\[
 \left|E_\mu[D_X m_{R'}]\right|²
 \le \mathscr D\,E_\mu\mathrm{Var}_\mu(s_X|\mathcal L_{R'}).       \tag{2}
\]
This holds collectively for any finite set A even if the local scores have long-range posterior correlations. **Do not replace** the conditional score variance by sum of separate conditional variances. The next step bounds this integrated variance without that incorrect independence inference.

## 3. Actual collective weighted divergence bound, independent of |A| and total volume

Consider any smooth real vector field X on product A, allowed to depend smoothly on arbitrary additional finite exterior coordinates (fixed parameters in the DLR x integral); X_e=0 for e∉A. All geometry in the x directions, product S³ unit metric. Define
\[
 \delta_\mu X=-\mathrm{div}_A X-s_X .
\]
Condition on all coordinates outside A, actual DLR integration by parts on compact group product. For smooth u,
\(E_\mu[D_X u]=E_\mu[u\,\delta_\mu X]\)
when u is smooth in A, including with other coordinates fixed. There are no gauge-fixing Jacobians or boundaries. The divergence term is itself exterior measurable, so exactly
\[
 E\mathrm{Var}(s_X|\mathcal L_{R'})
 =E|\delta_\mu X-E[\delta_\mu X|\mathcal L_{R'}]|²
 \le E|\delta_\mu X|².                                               \tag{3}
\]
This is conditional variance contraction; it is not equality to a sum of independent scores.

Here is an actual dimension-free bound on the last expression. At fixed other coordinates, with raw DLR density exp S_A, Riemannian weighted integration by parts and commutation of covariant derivatives give
\[
 \int |\delta_\mu X|²
 =\int \big[\operatorname{tr}((\nabla_A X)^2)
     +(\mathrm{Ric}-\mathrm{Hess}_A S_A)(X,X)\big].
\]
All integrals use the normalized conditional Haar density. For completeness expand \(-\int X^j\nabla_j(\nabla_i X^i+X^i\nabla_i S_A)\). Commuting \(\nabla_j\nabla_i X^i=\nabla_i\nabla_j X^i-\mathrm{Ric}_{jk}X^k\), integrate \(\nabla_i\) off \(\nabla_j X^i\) to obtain trace term and cross \(X^j\nabla_jX^i\nabla_iS_A\); that cross cancels the derivative of \(X^i\nabla_i S_A\). Remaining Hessian has negative sign. Thus trace term ≤||∇_A X||_HS², Ricci on product unit S³ is 2 times metric. This estimate holds for variable X as well as constants, no integrability of outside derivatives needed, provided finite smooth components and finite integrals.

Each Wilson plaquette contributes at most \((\sum_{e\in p\cap A}|X_e|)^2\) to absolute second derivative of normalized real trace along product geodesic: a unit quaternion factor (or its inverse) has first derivative of norm |X_e| and second derivative of norm |X_e|², the other factors have norm one, and expansion of product derivative gives precisely the sum of diagonal plus ordered cross products of these norms. With distinct links in each plaquette (periods≥4), Cauchy bounds by \(4\sum_{e\in p\cap A}|X_e|²\), and each link incident to six plaquettes in 4D. Consequently \(|\mathrm{Hess}_A S_A(X,X)|≤24β \sum_{e∈A}|X_e|²\), independent total V and A. Averaging genuine DLR conditionals now proves
\[
 \boxed{\quad E|\delta_\mu X|²
       \le \mathcal N_A(X):=E\|\nabla_A X\|_{\rm HS}²
                   +(2+24β)E\|X\|² .\quad}                         \tag{4}
\]
Temporal coordinates in A can be any finite set of original link times, including outgoing temporal links; locality/incidence does not use a rescaled clock. This is **not** a covariance operator bound for conditional scores at every exterior value: variable fields control their own exterior dependence through the derivative cost in (4). No unconditional score orthogonality shortcut applied to weighted functions. If desired, finite vertex gauge averaging of a covariant tangent field preserves support/gauge quotient and contracts these squared costs, because the product metric and actual μ are invariant under left-right multiplication and the functional \(E D_X m_{R'}\) is invariant; arbitrary raw fields were already allowed by (2)-(4).

Combining (1)-(4) gives the new exact source-specific estimate
\[
 \boxed{\quad
 |E D_X m_{R'}|²\le (J_R-J_{R'})\mathcal N_A(X)
 \quad\text{for every finite actual exterior field }X .\quad}        \tag{5}
\]
In particular the supremum over finite A, exterior cylinder vector fields X with nonzero \(\mathcal N_A(X)\), defines a collective weak derivative form \(\mathcal W_{R'}=\sup |E D_X m_{R'}|²/\mathcal N_A(X)\), and exactly \(J_R-J_{R'}≥\mathcal W_{R'}≥0\). This is a lower on actual loss with explicit cutoff β cost, no factor proportional to number of boundary sites or observation times, no assumption of a positive spatial transfer gap or finite exterior density moments. Fields may be chosen independently at each R'. Bounds are finite even at arbitrary spatial periods, after the geometric separation needed for old crossing strip.

## 4. Cumulative sufficient route, explicit remaining red

Let \(X_j\) be constructive finite smooth exterior fields at nested radii with old-strip separation, possibly multiple fields (take supremum as in (5)). If one can prove using actual Wilson source
\[
 |E D_{X_j}m_{R_{j+1}}|²
 \ge \kappa_j J_{R_{j+1}}\mathcal N_{A_j}(X_j),\quad \kappa_j\ge0,
 \tag{6}
\]
then (5) yields \(J_{R_{j+1}}\le J_{R_j}/(1+\kappa_j)\) exactly. Thus sufficient for actual squared-norm target is \(J_{\rm anchor}\le A_L(1+R_{\rm anchor}/L)^{-q}\) and \(\sum_{j<n}\log(1+\kappa_j)\ge q\log[(1+R_n/L)/(1+R_{\rm anchor}/L)]\), with q>3. For a comparably dense radius sequence a monotone interpolation permits the usual bounded ratio factors; do not infer the all-radius claim from sparse radii without this check. In KL variables, Jloss/(2bc²)≤Hloss plus Jnext≥2ac²Hnext gives H_next≤H_old/(1+(a/b)κ_j); either route is sufficient. The actual registry uses **squared** norm \(J_R\le A_L(1+R/L)^{-q}\). It still requires amplitude compatibility \(m_{\rm extrap}>6/(q-3)\), \(C_{m_{\rm extrap}}\beta^{-8/(m_{\rm extrap}+2)}(C A_L)^{m_{\rm extrap}/(m_{\rm extrap}+2)}\le4K_L^4\), \(C_0K_L^\delta\le1/2\), \(K_L² B²\epsilon^{g_0-2}=o(1)\), genuine renormalized trajectory, and other gates. Distances R,L in fine units and a_lat R,a_lat L in physical units; no clock change.

Equation (6) is a **specific remaining red estimate**, not an established lower on the dual form or an assumption of global Poincaré. One way to express its numerator without postulating a derivative of unknown infinite observation as a corrective operation is \(E D_X m_{R'}=E F\,E[\delta_\mu X|\mathcal L_{R'}]\): conditional adjoint by (3) and integration by parts, tower; local raw divergence has explicit Wilson plaquette formula, but its conditional exterior projection must be estimated on the true law. In fact \(E F\,\delta_\mu X=E D_X F=0\) because the original stencil is inside, which shows why the full raw divergence cannot simply replace its conditional posterior projection. The relevant exterior weak derivative numerator is not automatically positive. No uniform right inverse for that divergence, no selection of X by an assumed physical gap or unknown exterior expectation as correction, and no (6) inferred from (4). If actual source-specific fields can be built and verified, (5) furnishes the dimension-free cost and the shell loss route; as written that construction remains genuinely open.

Independent sibling v30 marginal score identities at 5989aae1 and f1256ea9 share Bayes differentiation and derivative loss mechanisms: count that shared ingredient once. The claim here is specifically propagation from a separated old crossing strip to next-shell derivative, and the integrated **variable**-field dimension-free denominator (4), not an extra independent physical decay theorem. This differs from v29 entropy/Schur identities by exploiting actual Wilson local score differentiation and compact SU2 derivative-energy geometry, and by yielding a quantitative lower bound on shell loss, not mere entropy monotonicity. It also differs from earlier individual reveal-score conditional covariance bounds, because variable vector fields have the explicit collective weighted divergence energy (4). Such a bound is on this precise staggered nested shell conditional difference, not on arbitrary joint posterior derivatives. No true physical q>3, growing-radius cap Q, matching/extrapolation, continuum construction or Yang–Mills mass gap supplied.
