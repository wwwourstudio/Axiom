# Teacher v31: actual positive next-exterior field lower at finite regulator, explicit nonuniform obstruction

Author: Uncle Ted.

Problem provenance: [exact v31 machine-only decision d1d062f7](https://github.com/wwwourstudio/Axiom/blob/d1d062f7bf0b93afd10da01b830277c972a87c3f/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v31/teacher-source-exterior-lower-problem-decision.json). Independent approach: use the **known finite product Haar Laplacian** to construct a covariant exterior test field on an actual finite coordinate block, with true conditional density and explicit energy cost. Then prove a nonzero relative lower whenever the actual source predictor survives, at each fixed finite regulator. The constants are disastrously nonuniform; this does not meet the selected physical scaling or prove the targeted q>3. No unknown physical inverse, assumed physical/auxiliary gap, training or native Lean claim.

## 1. Actual conditional coordinates and finite positive density

Use the real unpinned stationary weak SU(2) Wilson raw μ at each finite even dyadic spatial torus periods≥4, β≥2, original Euclidean-time stationary limit. Keep actual outgoing-origin nested bases C_R⊂C_{R'} containing source stencil and with the old crossing-strip origins inside new base, so the checked v30 actual next-shell bound applies. This is inclusion of actual sets of origins, not independent shells. Short axes may saturate only by taking their entire coordinate set; if whole space is saturated exterior trivial and J_{R'}=0. Write \(f=m_{R'}=E[F_i|\mathcal L_{R'}]\), \(J'=||f||²\), \(D=J_R-J_{R'}\), h=0 trivial. F_i is the original bounded centered source, ||F_i||∞≤C_r h² and actual contact \(||F_i||²≤C_r A_h,\ A_h=h⁴β^{-4}\), no arbitrary pin amplitude assertion.

For arbitrary finite nonempty set A of M raw exterior links at actual original times in \(\mathcal L_{R'}\), let \(\mathcal B\) be sigma-field of all remaining coordinates of that same exterior. These are actual nested fields; no time schedule substituted for \(\mathcal L_{R'}\) itself. Use x=(q_e:e∈A), b the remaining exterior history, y the interior raw history. On product H_A of M normalized unit S³ Haar measures the actual finite DLR density given all rest is
\[
 p(x|y,b)=\frac{\exp S_A(x,y,b)}{\int \exp S_A(z,y,b)dH_A(z)},\quad
 S_A=\beta\sum_{p:p\cap A\ne\varnothing}\tfrac12\operatorname{Re}\operatorname{tr}U_p .
\]
All conditional versions for finite x have explicit positive normalizers. Up to six plaquettes per link, each normalized real trace in [-1,1]. For all x,x', same y,b, log ratio of p is ≤12βM in absolute value. First derivative of each term in any unit tangent of its link has norm ≤β by unit quaternion products; thus \(\|\nabla_A S_A\|²≤36β²M\). This also holds for adjacent selected links, no no-common-plaquette assumption.

The actual conditional marginal \(\rho_b(x)\) of x given b is the mixture of these p against the real conditional μ(dy|b), with the same mixing law before observing x. For almost every b this gives a positive smooth density in x. Pointwise ratio max/min ≤e^{12βM} by integrating matched comparison with common mixture weights. If \(l_b=\min_xρ_b, u_b^{\rm max}=\max_xρ_b\), then \(l_b≤1≤u_b^{\rm max},\ u_b^{\rm max}/l_b≤e^{12βM}\), in particular \(e^{-12βM}≤ρ_b≤e^{12βM}\). Differentiating via bounded genuine Gibbs integrals yields
\[
 \|\nabla_A\logρ_b\|²≤36β²M
\]
by Jensen for actual posterior averaged score. Uniform at fixed β,M over b, independent total spatial periods. This is not a claimed bound on an all-time density. Similarly f(x,b) has a version smooth in x at fixed b from actual Bayes, since F_i independent of x as a function (complete source stencil inside). Bounded derivatives for each finite A follow directly by positivity and bounded DLR derivatives, no pointwise assumption of small source fluctuations. Define \(f_b=f(\cdot,b)\), \(\bar f_b=\int ρ_b f_b\,dH_A=E[f|\mathcal B](b)\), \(V_b=\int ρ_b|f_b-\bar f_b|²dH_A\).

## 2. Explicit known Haar spectral right inverse, not unknown Wilson Poisson inverse

For each b, define \(k_b=ρ_b(f_b-\bar f_b)\); \(\int k_b dH_A=0\). On the **finite product unit S³ Haar space only**, expand in ordinary spherical harmonics tensor products: eigenvalues of \(-\Delta\) are sums of \(n(n+2)\), with first nonzero 3. Such harmonics are complete on the sphere and hence finite product. Use the explicit inverse eigenvalue coefficients \(u_b=\sum_{\lambda>0}\langle k_b,Y_\lambda\rangle Y_\lambda/\lambda\). It solves \(-\Delta_{H_A}u_b=k_b,\int u_b=0\), and from eigenvalue bound and compact Bochner integration
\[
 \int|\nabla u_b|²≤\tfrac13\int k_b²,\qquad
 \int\|\nabla²u_b\|_{\rm HS}²≤\int k_b².
\]
The latter follows \(\int (\Delta u_b)^2=\int\|\nabla²u_b\|²+2\int|\nabla u_b|²\), first for finite sums and then H² closure. No inverse of the actual Wilson generator, unproved conditional Poincaré, unknown transfer spectral floor or cutoff-uniform claim. The coefficient formula specifies explicit finite harmonic truncations of a known operator; required inputs are finite conditional integrals under true exterior law. Use it to prove existence of genuine test fields and a quantitative lower, not as a practical computation of unknown m_{R'} or a corrective operation.

Define tangent field on A, zero off A, by \(X_b(x)=ρ_b^{-1}\nabla u_b\). It may depend on the remaining actual history b, which will be approximated in §3. Weighted integration by parts against Haar gives the exact conditional pairing
\[
 \int ρ_b\, D_{X_b} f_b\,dH_A
 =\int\langle\nabla u_b,\nabla f_b\rangle\,dH_A
 =\int k_b f_b\,dH_A=V_b .
\]
The same computation shows the finite conditional **marginal** divergence \(-ρ_b^{-1}\mathrm{div}(ρ_b X_b)=f_b-\bar f_b\) as a weak identity. This is derived with the explicit Haar inverse and known density ratio, not by assuming existence of a uniformly bounded inverse of the actual conditional divergence. Conditional field cost is bounded as follows:
\[
\begin{aligned}
 \int ρ_b\|\nabla_A X_b\|²
 &\le 2l_b^{-1}\int\|\nabla²u_b\|²
       +72β²M\,l_b^{-1}\int|\nabla u_b|²,\\
 \int ρ_b\|X_b\|² &\le l_b^{-1}\int|\nabla u_b|²,\qquad
 \int k_b²≤u_b^{\rm max} V_b ,
\end{aligned}
\]
where \(u_b^{\rm max}= \max ρ_b\) (not the Poisson function). Indeed derivative of ρ^-1 contributes tensor of ∇logρ with ∇u, and \(||A-B||²≤2||A||²+2||B||²\). Therefore the exact v30 field norm has actual bound
\[
 \mathcal N_A(X)=E[\|\nabla_A X\|²+(2+24β)\|X\|²]
 \le C_A E V_b,\qquad
 C_A=e^{12βM}\left(2+\frac{72β² M+2+24β}{3}\right).
 \tag{1}
\]
The pointwise ratio u_b^{max}/l_b used here is bounded by e^{12βM}, not by an independent product marginal or an extensive full-space vacuum lower. All costs explicit. Gauge averaging of finite approximating fields is possible below; computations on raw product valid without quotient-coordinate Jacobian.

## 3. Genuine finite smooth actual exterior test fields

The preceding field depends measurably on b, not necessarily smoothly on a finite subset of its links. This is not itself an eligible finite cylinder test. Here is exact approximation for the dual supremum rather than pretending that history has been truncated uniformly. The joint law of (x,b) has density ρ_b(x) with respect to H_A×μ_B and the fixed finite block upper/lower just proved. The H¹-in-x norm of X is finite under this product, by (1); use global left-invariant smooth tangent frames on each S³. Measurability follows e.g. from measurable finite harmonic coefficients of k_b and H² convergence of inverse, then measurable ρ and its bounded derivative. For each frame component, finite harmonic linear combinations in x with measurable L²(b) coefficients are dense in L²(μ_B;H¹(H_A)); this follows tensor Hilbert expansion with eigenvalue-weighted norm and truncating it. Every such finitely many coefficient functions of countably many b links can be approximated in L²(μ_B) by finite smooth cylinder functions (finite-coordinate martingale approximation, compact regular probability and polynomial approximation on finite S³ products). The resulting fields X_N have finite smooth dependence in true exterior raw coordinates, nonzero components only in A, and converge to X in partial H¹ norm of μ by density comparison. Derivatives in b are not in the v30 norm; no bound on them required. Pairings \(E D_{X_N} f\to E D_X f=E V_b\), since f has bounded A-derivative at each fixed β,A, and field costs converge. This is an existence/approximation sequence, not a claimed uniform truncation rate or fixed finite full-history observation. If needed, gauge-average the finite fields over their finite incident vertex group with the ordinary tangent pushforward: raw law, exterior coordinate set, metric and f invariant; the pairing is unchanged and norm convexity contracts the cost. Nonzero pairing ensures nonzero field.

Applying audited v30 [next-shell divergence bound 855cefca](TEACHER-SOURCE-SHELL-ENTROPY-NEXT-SHELL-DIVERGENCE.md) to each eligible X_N and taking limits gives a **genuine actual lower**
\[
 \boxed{\quad W_A\ \ge\ \frac{E V_b}{C_A},\qquad
 J_R-J_{R'}\ \ge\ \frac{E\operatorname{Var}(m_{R'}|\mathcal B)}{C_A} .\quad}       \tag{2}
\]
If E V_b=0 this is trivial, otherwise the pairing is positive and finite tests have nonzero \(\mathcal N_A\); e.g. eventually at least half of the displayed ratio. No zero X counted. The cost growth explicitly limits (2); this is not generic actual tensorization and does not assume physical decay. It applies for any finite new-exterior A with old crossing-strip separation; full source-specific useful lower on \(E V_b/J'\) for small A remains open. In particular a finite A entirely missing relevant source dependence gives no lower (2) beyond zero. The genuine finite Haar inverse has supplied the quantitative field-to-variance comparison, not an unverified exterior mixing statement.

## 4. Strict relative lower for every surviving predictor at finite spatial regulator

There is an actual choice proving nontrivial relative loss at *each fixed* finite β,V with J'>0. Let A consist of all exterior outgoing raw links at original times t∈[-T,T]. Then B is exactly outside origin time window in exterior, a subfield of the entire raw temporal outside history \(\mathcal T_T\) of full spatial torus. Tower gives
\[
 E V_b=J'-||E[f|\mathcal B]||²=J'-||E[F_i|\mathcal B]||²
 \ge J'-||E[F_i|\mathcal T_T]||² .
\]
This is a full-history conditional variance identity, not replacing f by a fixed observed window. The original F_i supported in finite time interval [-w,w] and entire finite spatial torus uses 4V raw outgoing links per time sheet. Genuine finite DLR time bridge positivity as in audited v13 yields row lower α=e^-96βV (weaker constant is safe), irrespective of cap endpoints, and two-endpoint oscillation of central source conditional expectation ≤4||F_i||∞(1−α)^{T-w} by sequential common-right then common-left comparison. Entire spatial torus saturated for this **temporal bound only**, not for the spatial source exterior profile. Centering F_i makes actual mixture mean zero, so absolute conditional expectation on full actual raw far-time caps is at most that oscillation. Hence
\[
 ||E[F_i|\mathcal T_T]||²≤16||F_i||_\infty² e^{-2\alpha(T-w)} .
\]
For any positive J' choose integer \(T\ge w+(2\alpha)^{-1}\log(32||F_i||_\infty²/J')\), which is finite, then E V_b≥J'/2. With M=4|V\setminus C_{R'}|(2T+1) for exterior origins, (2) gives
\[
 \boxed{\quad W_A \ge J'/(2C_A)>0,\qquad
 J_R-J_{R'}\ge \kappa_{\beta,V,T}J',\quad
 \kappa_{\beta,V,T}=1/(2C_A)>0 .\quad}                           \tag{3}
\]
Thus actual surviving neutral-source exterior predictor cannot have zero collective weak derivative form at a fixed finite regulator with real separated shells; no arbitrary constant/latent undetectable surviving component can make **every finite exterior field test** zero there. This uses the stationary finite-volume actual time tail to demonstrate existence of a nonzero test, not assuming its physical uniform decay. T selection here depends on J'; this is a nonconstructive *choice of sufficient finite support size from surviving amplitude*, not an algorithm to estimate J' or an admissible physical schedule at growing radius. The actual fields in §3 derive from true finite-dimensional density and known Haar harmonics; no claimed efficient computation or unknown physical inverse.

## 5. Honest growing-radius obstruction to this quantitative route

Equation (3) is a genuine positive relative lower at fixed β,V; it does **not** meet the v31 machine-selected growing-scale budget. Its T may grow like exp(96βV) log(1/J'), C_A grows like exp(12βM) times a polynomial. Even at fixed cutoff and fixed R' while allowing larger spatial periods, M in this particular full-exterior-time-block construction grows extensively; the explicit κ coefficient has infimum zero. At R' growing with physical radius and weak coupling it is worse. One cannot extract uniform \(\sum\log(1+\kappa_j)\ge q\log[(1+R_n/L)/(1+R_{\rm anchor}/L)]\) from these constants. A smaller, genuinely localized A plus an actual uniform fraction \(E V_b\) or sharper conditional weighted energy would be necessary; none proved here. The proof identifies the exact obstacle **uniform cost for finite-coordinate source detection and divergence**, not a demonstrated failure of actual Wilson source attenuation. No inference from finite-radius strictness or ordinary time mixing to physical isotropic mass.

The registry target is actual squared \(J_R≤A_L(1+R/L)^{-q}\), q>3, fine R,L with a_lat R,a_lat L physical length, original Euclidean clock preserved. Genuine matching amplitude/extrapolation \(m_{\rm extrap}>6/(q-3)\), \(C_{m_{\rm extrap}}\beta^{-8/(m_{\rm extrap}+2)}(C A_L)^{m_{\rm extrap}/(m_{\rm extrap}+2)}≤4K_L^4\), \(C_0K_L^\delta≤1/2\), \(K_L² B²\epsilon^{g_0-2}=o(1)\), true trajectory and cap Q remain red. The concurrently derived qualitative strict shell loss via disjoint measurability and temporal tail triviality is shared with the independent verify worker, count once. Distinct new step here is finite conditional Haar spectral field construction and explicit conditional-variance denominator (1)-(2), reusing v30 derivative-loss and v13 fixed-volume temporal positivity only once. No uniform physical lower, cap attenuation, continuum construction or Yang–Mills mass gap.
