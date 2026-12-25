# JEPA v6 spatial-mark problem: actual strong-coupling fixed-pin bound and weak-coupling unpinning criterion

Author: Uncle Ted.

**Provenance:** exact learned-teacher problem-only directive [0761c90e33424c1ab11d2f0fdc983b4e55bdbc1a](https://github.com/wwwourstudio/Axiom/blob/0761c90e33424c1ab11d2f0fdc983b4e55bdbc1a/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v6/teacher-spatial-mark-problem-decision.json), registry d396b5c7fe341d46e953fb64e8a56aeba4cac732. Selected actual R-FORCE-AT: fixed-pin gauge-averaged Wilson exterior spatial covariance for bounded gauge-invariant local coarse path-star network marks, with \(s>3\) and \(C_L B^2\varepsilon^{g_0-2}=o(1)\), or comparable direct collective score bound. No proof method prescribed. This worker independently attacks via unpinned Wilson realization of the exact orientation tilt, weighted Dobrushin at strong coupling, and an actual unpinned connected-cumulant perturbation criterion for weak coupling. No native Lean or mass-gap claim.

## 1. Exact unpinned-Wilson realization of the fixed-pin gauge-averaged posterior

Use actual nondegenerate finite periodic SU(2) Wilson lattice, normalized trace action \(S=\beta\sum_p(1-\operatorname{Re}\operatorname{tr}U_p/2)\) with normalized fundamental trace (equivalently \(1-\chi(U_p)\)), pure Gibbs law \(\mu\) on raw fine links. Exact independent straight retained source paths, trimmed noninteracting selected interiors; genuine unpinned exterior law \(\nu\) is the marginal of \(\mu\) on all nonselected raw links \(\xi\). Source rows \(q_e(V_e|\xi)\) are actual positive normalized conditional path-product densities, with near-Haar log/absolute bounds \(\delta,\varepsilon=e^\delta-1\) in their proved amplification regime. Use the actual coarse vertex gauge orientation partition of [6dfd764](TEACHER-LOW-EXTERIOR-GAUGE-ORIENTATION-PROJECTION.md):
\[
Z_\xi(V)=\int \prod_e q_e(g_x^{-1}V_e g_y|\xi)dg,\qquad
\bar\rho_V(d\xi)=\frac{Z_\xi(V)}{\mathbb E_\nu Z_\xi(V)}\nu(d\xi).
\]
At any fixed source pin \(V\), define the real log tilt \(H_V(\xi)=\log Z_\xi(V)\). The **exact** gauge-averaged exterior posterior is the exterior marginal of the following tilted full raw-link law:
\[
 \mu_V^{\rm tilt}(dU)=
 \frac{e^{H_V(\xi(U))}}{\mathbb E_\mu e^{H_V(\xi(U))}}\mu(dU).
\]
This is a convenient representation for \(\bar\rho_V\), not the raw pinned conditional full measure or a physical transfer substitution. Any mark depending only on exterior has its \(\bar\rho_V\) expectations/covariances exactly those under this tilted law. Before tilting, its \(\nu\)-cumulants are exactly full **unconditioned** Wilson cumulants.

### 1a. Exact unmarked local orientation potential and uniform small activity

From the accepted [18ca2bf](TEACHER-GAUGE-MEAN-CYCLE-NETWORK-LOW-ENERGY.md) orientation-only polymer expansion, at fixed \((V,\xi)\), connected leafless edge sets \(\gamma\) have activities \(z_\gamma\), \(|z_\gamma|\le\varepsilon^{|\gamma|}\), zero leaf terms, incompatibility by common vertex, coarse actual girth \(g_0\ge4\) (use actual girth otherwise). The Mayer log expansion gives
\[
 H_V=\sum_\Gamma h_\Gamma(\xi,V),\qquad
 h_\Gamma=\frac{u(\Gamma)}{n!}\prod_{j=1}^n z_{\gamma_j},
 \quad K_\Gamma=\sum_j|\gamma_j| ,
\]
where ordered cluster tuple \(\Gamma=(\gamma_1,\ldots,\gamma_n)\) is connected in incompatibility graph (repetitions allowed). Each term is a real smooth gauge-invariant exterior function, supported on actual path-star tube neighborhoods of the connected union \(U_\Gamma\), \(|U_\Gamma|\le K_\Gamma\). Define its uniform envelope
\[
 a_\Gamma=\frac{|u(\Gamma)|}{n!}\varepsilon^{K_\Gamma},\quad
 \tau=\tfrac12\log(1/\varepsilon).
\]
For \(\varepsilon=0\) tilt/score trivial. The weighted Kotecký–Preiss bound of the accepted orientation calculation, enlarged activities \((\sqrt\varepsilon)^{|\gamma|}\), gives
\[
 \sup_f\sum_{\Gamma:f\in U_\Gamma} a_\Gamma e^{\tau K_\Gamma}
 \le C\varepsilon^{g_0/2}=:\mu_L .
\]
Indeed root at an occurrence containing \(f\), weighted sum \(\sum_{\gamma_0\ni f}\rho_{\gamma_0}\Pi_{\gamma_0}(\rho)\le\sum_{\gamma_0\ni f}(\sqrt\varepsilon)^{|\gamma_0|}e^{|\gamma_0|}\); indicator of union membership bounded by number of occurrences, ordered tuple multiplicity accounts for root. This is the *unmarked* version of the prior accepted derivative-incidence bound, not an exterior clustering theorem. See [Fernández–Procacci, eqs. (2.7), (2.10), (2.12)–(2.15)](https://arxiv.org/pdf/math-ph/0605041) for exact rooted series criterion. Choose an arbitrary deterministic coarse edge anchor \(a(\Gamma)\in U_\Gamma\) per term. In particular, for any fixed \(p\ge0\) and large \(L\),
\[
 \sup_f\sum_{\Gamma:a(\Gamma)=f} (1+|U_\Gamma|)^p\|h_\Gamma\|_\infty
 \le C\varepsilon^{g_0/2}
\]
by absorbing the polynomial into \(e^{\tau K}\). Constants independent of pin \(V\) and volume. At finite volume the series converges absolutely in sup norm. Each raw exterior path-star support has \(O(L)\) raw links, and any raw link belongs to \(O(1)\) such supports by regular straight-path geometry.

## 2. Actual fixed-pin spatial covariance at genuine strong coupling

This section proves the requested spatial form for fixed \(\beta\le\beta_0<1/18\) and sufficiently large \(L\), not the asymptotically free weak-coupling limit.

### 2a. Weighted raw-link interdependence for the exact tilt

Let \(\mathcal C_{zz'}\) be a uniform upper bound on the total variation change of the conditional law of raw fine link \(z\) when only raw link \(z'\) in its exterior is changed. Use matrix majorants below symmetric by multiplicity and support. For Wilson alone, \(z\) appears in at most six plaquettes, each with three other distinct edges. Each plaquette contributes log density difference with oscillation at most \(4\beta\) over \(z\). The elementary bound if likelihood-ratio log oscillation is \(D\) gives TV at most \(\tanh(D/4)\le D/4\): for density ratio in \([a,b]\), mean one, extremizing the absolute deviation gives \((1-a)(b-1)/(b-a)\), whose maximum at \(b/a\le e^D\) is \(\tanh(D/4)\). Therefore the Wilson contribution to \(\mathcal C_{zz'}\) is at most \(\beta\) times number of shared plaquettes, and row sum \(\le18\beta\).

For an additional potential \(h_\Gamma\) supported on raw links \(B_\Gamma\), changing \(z'\) alters its contribution to conditional log density at \(z\) only when both in \(B_\Gamma\), with oscillation at most \(4a_\Gamma\). Absolute summability permits adding these oscillations even for the full log tilt. Thus actual tilted conditional influence has the symmetric majorant
\[
 C_{zz'}=\beta m_{zz'}+\sum_{\Gamma:z,z'\in B_\Gamma}a_\Gamma\quad(z\ne z'),\qquad C_{zz}=0,
\]
where \(m_{zz'}\) shared plaquette multiplicity. No assumption conditional tilt is local vMF.

Assign each raw fine link an anchor coarse spatial cell (use its base spatial coordinates divided into coarse cells of side \(L\), ignore Euclidean time coordinate for this spatial metric). Let \(d_b(z,z')\) be their periodic coarse distance. Raw plaquette neighbors have \(d_b\le c_0\) with universal constant; any two raw links in \(B_\Gamma\) have \(d_b\le C_0(K_\Gamma+1)\) because \(U_\Gamma\) connected with path-star halo of fixed width. A fixed raw link \(z\) belongs to stars of only boundedly many coarse paths, say \(f\in I_z\). Hence \(z\in B_\Gamma\) requires some \(f\in I_z\cap U_\Gamma\). Also \(|B_\Gamma|\le C L K_\Gamma\). For any fixed \(\theta>0\),
\[
 \sum_{z'\ne z} e^{\theta d_b(z,z')}
 \sum_{\Gamma:z,z'\in B_\Gamma}a_\Gamma
 \le C L\sum_{f\in I_z}\sum_{\Gamma:f\in U_\Gamma}
 K_\Gamma e^{C_0\theta(K_\Gamma+1)}a_\Gamma
 \le C_\theta L\varepsilon^{g_0/2}.
\]
At large \(L\), the extra fixed exponential and \(K_\Gamma\) are absorbed by \(e^{\tau K_\Gamma}\). The actual weighted row (and column) bound is thus
\[
 \boxed{\sup_z\sum_{z'}e^{\theta d_b(z,z')} C_{zz'}
 \le 18\beta e^{c_0\theta}+C_\theta L\varepsilon^{g_0/2}.}
\]
For \(\beta\le\beta_0<1/18\), choose \(\theta>0\) with \(18\beta_0e^{c_0\theta}<1\). Actual amplification at bounded \(\beta\) is at least exponential in \(L\), so residual term tends to zero. Obtain \(q_*<1\) as uniform bound on weighted row. This is true for every retained \(V\) and arbitrary finite spatial volume. \(\beta=0\) is trivial; no extrapolation of \(18\beta\) to large \(\beta\).

### 2b. Conditional coupling gives actual spatial mark covariance

Let \(D=\sum_{n\ge0}C^n\). By triangle inequality for \(d_b\), weighted convolution row norms are submultiplicative, so \(D_{zz'}\le(1-q_*)^{-1}e^{-\theta d_b(z,z')}\).

For completeness, covariance estimate follows directly by comparing actual conditional Gibbs laws given two configurations on a boundary subset \(J\) of raw links. Couple their remaining free raw variables by random-scan maximal conditional heat-bath. Single-update mismatch probability at free site is at most \(\sum_k C_{zk}\) times mismatch indicators (telescoping over differing coordinates); fixed boundary mismatch at most 1. Marginals are stationary for their respective positive conditional Gibbs laws. Starting from stationary marginals, iterate vector mismatch inequality: contraction \(q_*<1\) gives limit upper bound \(\sum_{j\in J}D_{zj}\) for free-site mismatch; use limsup or the finite-dimensional linear recurrence. For \(z\in J\) this bound also holds since \(D_{zz}\ge1\). Thus for a bounded observable \(A\) supported on raw set \(I\), the oscillation of its conditional expectation as \(J\) varies is bounded by \(2\|A\|_\infty\sum_{z\in I,j\in J}D_{zj}\) (telescope the coordinates in \(I\)). Covariance with \(B\) supported in \(J\) then bounded by this oscillation times a harmless constant \(\|B\|_\infty\), by conditional expectation and centering. The argument works for complex marks by real/imaginary components. No independence of the tilted law assumed.

For actual exterior marks on coarse path-star tube networks \(U,W\), their raw supports contain at most \(C L|U|\) and \(C L|W|\) links. Any such raw links' coarse anchor distance is at least \(d_{\rm coarse}(U,W)-C\) by fixed halo. Their tilted full law covariance is exactly \(\bar\rho_V\) covariance by §1. Hence
\[
 \boxed{|\operatorname{Cov}_{\bar\rho_V}(a_U,b_W)|
 \le C_{\beta_0} L^2 (1+|U|)(1+|W|)
 e^{-\theta d_{\rm coarse}(U,W)}\|a_U\|_\infty\|b_W\|_\infty.}
\]
This solves the specified spatial inequality with \(p=1\) and any fixed \(s>3\) in the **genuine strong-coupling regime** (convert exponential to polynomial with fixed constant), uniformly in fixed pins and volumes, with \(C_L=O(L^2)\). Gauge-invariant marks are a subclass; no fake quotient. The accepted root-mark summation then gives direct retained score bound at this regime, since \(L^2 B^2\varepsilon^{g_0-2}\to0\). This is not weak coupling \(\beta(a)\to\infty\), nor a uniform continuum physical-time theorem.

## 3. Weak-coupling perturbative unpinning: explicit true Wilson connected-cumulant criterion

The remaining desired weak-coupling estimate is on \(\bar\rho_V\), a weak orientation tilt of a strongly interacting exterior. One can isolate a sufficient **unconditioned actual Wilson** input with no retained pins and prove it implies the required fixed-pin result. This is stronger than two-point mixing alone and is not assumed proved.

Define \(w_s(d)=(1+d)^{-s}\) on the coarse spatial edge graph, \(s>3\). Its row sum \(W_s=\sup_x\sum_y w_s(d(x,y))\) is uniformly finite by three-dimensional coarse graph growth (periodic finite graphs included). Triangle inequality gives
\[
 \sum_z w_s(d(x,z))w_s(d(z,y))
 \le 2^{s+1}W_s w_s(d(x,y))=:K_s w_s(d(x,y)),
\]
since at least one distance is \(\ge d(x,y)/2\). Enlarge \(K_s\ge1,W_s\) as needed.

Here is the precise **unproved physical input** at each \(L,\beta\) in the intended weak-coupling scaling, independent arbitrary volume. For \(n\ge2\) bounded gauge-invariant exterior tube-network marks \(A_1,\dots,A_n\) with specified anchors \(e_i\in U_i\) (in particular the orientation log terms with their chosen anchors, and the two tested spatial marks), require
\[
 |\kappa_\nu(A_1,\ldots,A_n)|
 \le K_L^{\,n-1}\prod_i[(1+|U_i|)^p\|A_i\|_\infty]
 \sum_{T\ {\rm tree\ on}\ [n]}\prod_{\{i,j\}\in T}w_s(d(e_i,e_j)).
\]
The hypothesis must include repetitions and all orders with the constants shown; use no unspecified \(n!\) loss beyond the tree sum. It is a specific summable tree-cumulant condition on **actual unpinned Wilson observables**, not the desired posterior covariance assumed directly. Anchored formulation is stronger than just a two-point support-distance bound. Since the marks depend only on exterior variables and \(\nu\) is the actual unpinned full Wilson marginal, the cumulants in this criterion equal genuine unpinned Wilson cumulants without conditioning any source holonomies. This may simplify a constructive field-theory attack, but no available weak-coupling theorem is asserted to supply this exact input. In particular it is not inferred from reflection positivity, source rarity, local path mixing, or pin-averaged covariance.

Assume \(p,s\) fixed and \(e K_s K_L\mu'_L<1/2\) for the explicit upper bound \(\mu'_L=C_p\varepsilon^{g_0/2}\) on the orientation-log weighted activities per anchor, as in §1a. We show that **every fixed pin tilt** then has the required covariance.

For finite volume the true tilted covariance is analytic near \(t=0\) for law proportional to \(e^{tH_V}\nu\); its Taylor series is
\[
 \operatorname{Cov}_{t}(A,B)=\sum_{m=0}^\infty\frac{t^m}{m!}
       \kappa_\nu(A,B,\underbrace{H_V,\ldots,H_V}_{m}).
\]
This is the exact cumulant derivative identity from log normalized generating function. \(H_V\) is a bounded function at each finite volume; expand each repeated \(H_V\) into its exact convergent orientation marks, by multilinearity and absolute finite-volume convergence (uniform sup bound at finite number of roots). External marks \(A,B\) anchored \(e_A,e_B\), their weights \(W_A=(1+|U|)^p\|A\|_\infty,\ W_B=(1+|W|)^p\|B\|_\infty\). For each of the \(m\) internal mark positions, at any specified coarse edge anchor, total weight of all \(h_\Gamma\) anchored there at most \(\mu'_L\). Apply the hypothesized tree cumulant bound to the \(m+2\) marks and sum over internal anchor edges.

For any labeled tree, remove leaves in branches away from the unique path from the two external vertices, summing each corresponding \(w_s\) factor by at most \(W_s\); along the remaining path use the convolution inequality \(K_s\) once per internal vertex. The total tree anchor contraction is at most \(K_s^m w_s(d(e_A,e_B))\). The number of labeled trees on \(m+2\) vertices is \((m+2)^m\) (Cayley, with \(m=0\) interpreted as one edge). Therefore
\[
 \frac1{m!}|\kappa_\nu(A,B,H_V,\dots,H_V)|
 \le K_L W_AW_B w_s(d(e_A,e_B))
 \frac{(m+2)^m}{m!}(K_s K_L\mu'_L)^m .
\]
For \(m\ge1\), \((m+2)^m/m!\le e^{m+2}\) by \(m!\ge(m/e)^m\) and \((1+2/m)^m\le e^2\). Thus series converges absolutely for a disk of radius \(>1\) by the stated smallness, with uniform bound at \(t=1\). Equality there is justified without a hidden infinite-volume limit or assuming a partition zero-free disk: at each finite volume the real tilted covariance is real analytic on the whole interval \([0,1]\) (strictly positive finite partition for real \(t\)), agrees with this series near zero, and hence on the interval by uniqueness of analytic continuation along it. All termwise bounds are independent of retained pins and volume. It follows for the true fixed-pin posterior \(t=1\),
\[
 \boxed{|\operatorname{Cov}_{\bar\rho_V}(A,B)|
 \le C K_L(1+|U|)^p(1+|W|)^p
 (1+d_{\rm coarse}(U,W))^{-s}\|A\|_\infty\|B\|_\infty.}
\]
Use \(d(e_A,e_B)\ge d(U,W)\). This is precisely the requested spatial covariance form, **conditional on unpinned tree cumulants**. In this sufficient criterion the needed tolerance for the actual retained score follows automatically: \(K_L\le c\varepsilon^{-g_0/2}\) from the imposed explicit \(\mu'_L\) threshold, so
\[
 K_L B^2\varepsilon^{g_0-2}\le C B^2\varepsilon^{g_0/2-2}\to0
\]
for actual girth \(\ge4\) and \(B\to0\). Apply the [previous direct Schur root criterion](TEACHER-NETWORK-MEAN-LOCAL-FERROMAGNET-OBSTRUCTION.md) if the new physical input could be proved. This is not a joint fixed-pin/unpinned circular assumption: it explicitly requires actual unconditioned higher connected correlations of local gauge-invariant marks and proves stability under the small but extensive pin-induced orientation potential.

## 4. Outcome and exact remaining physical issue

This worker proves a genuine uniform fixed-pin spatial covariance result for the actual gauge-averaged exterior Wilson law at \(\beta\le\beta_0<1/18\), and a precise perturbative reduction of the intended weak-coupling fixed-pin covariance to an unpinned Wilson connected-cumulant condition with allowable growth. Neither uses a presumed full mass gap. However ordinary two-point unpinned mixing alone does not supply the all-order tree bound; orientation KP convergence and local tube PI do not control physical exterior cumulants. At asymptotic freedom \(\beta(a)\to\infty\), the raw Wilson weighted Dobrushin baseline exceeds 1, so the strong-coupling proof cannot be continued by the tiny orientation perturbation. The actual unconditioned physical-gauge tube-mark connected cumulants in the weak regime remain unproved. No weak-coupling common physical-time exponent, retained physical hidden complement, continuum construction or Clay solution follows.
