# Independent outside-network covariance sibling: finite-range smooth ordered exterior obstruction

Author: Uncle Ted.

**Provenance.** Exact learned JEPA problem-only directive [ba92c4059081afb9cd2e2a152724b7208663e531](https://github.com/wwwourstudio/Axiom/blob/ba92c4059081afb9cd2e2a152724b7208663e531/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v5/teacher-network-mean-problem-decision.json): “Uniform smallness of this collective conditional mean covariance is not proved: the physical exterior may correlate far disjoint networks.” The selected problem concerns actual gauge-invariant outside-network means against gauge-averaged low exterior tests. Independent fourth worker, mathematical method chosen by worker, no model-prescribed method or new training. Native curriculum proxy not a physical theorem forecast.

**Result:** exact structural countermodel exhibiting unbounded pairing of the outside-network means with a gauge-averaged true low diffusion test, even for smooth strictly positive *finite-range* local exterior Gibbs factors, sparse local path incidence, actual vMF convolution endpoint factors and exact gauge averaging. Unlike a previous nonlocal mixture, it has no inserted common latent mixture: a conventional nearest-neighbor ordered spin field provides the correlations. This model is **not the Wilson plaquette exterior**. The actual fixed-pin Wilson bound remains open.

## 1. Genuine finite-range local exterior model on a fine cubic mesh

Fix large integer \(L\), and let \(\Lambda\) be cubic three-dimensional fine tori of side \(n\) a multiple of \(4L\), \(N=n^3\). Choose \(M\) vertex-disjoint oriented elementary coarse square cycles with coarse spacing \(L\), periodically separated by a fixed number of coarse cells, so \(M\asymp N/L^3\). For example choose one square in each \(4L\)-cube away from the far faces. Additional coarse edges may have Haar endpoint factors. The regular bounded-degree coarse graph and fixed-width path-star tube network have the same incidence property: each square tube meets \(O(L)\) fine sites and only a bounded number of other paths.

Exterior coordinates are \(z_x\in SU(2)=S^3\) at all fine sites and an independent Haar orientation coordinate \(g_v\in SU(2)\) at each coarse vertex. Let \(\chi(z)=\operatorname{Re}z\), a real coordinate on unit \(S^3\). At each square choose one fine site \(x_C\) within its chosen marked path-star. Distinct squares use distinct sites. Fix \(k>0\), and let \(s=s_L>0\) be sufficiently small, specified below. The central vMF probability density is
\[
h_a(U)=e^{a\chi(U)}\big/\int e^{a\chi}dH.
\]
Here signed \(a\in[-k,k]\) is equivalent to nonnegative strength and center \(\pm I\); as a density it is smooth through zero. For each of the four paths in cycle \(C\) use \(L\) factors of \(h_k\), except for one factor in the chosen edge replace \(h_k\) by \(h_{s\chi(z_{x_C})}\). Define the endpoint factor \(q_e(V_e|z,g)\) by its ordered convolution evaluated at \(g_v^{-1}V_e g_w\) for oriented edge \(v\to w\), equivalently translate first and last vMF factors by endpoint rotations. Conditional on exterior, all source endpoint links independent. Each \(z_{x_C}\) affects only one factor, and each orientation variable only the incident endpoints. Remaining edge factors exactly Haar via zero-strength factors. Uniform bounded-strength vMF Haar floor \(e^{-2k}\) gives untouched convolution error exponentially small in \(L\); differentiated local factors are smooth with uniformly bounded derivatives and mass zero. Thus the sparse convolution and orientation activity assumptions of 18ca2bfe hold in this example. Gauge action on exterior is \(g_v\mapsto u_vg_v\), with gauge-singlet \(z_x\) unchanged, and source \(V_e\mapsto u_vV_eu_w^{-1}\).

Integrate the coarse vertex orientations at fixed exterior as in 18ca2bfe. Since active cycles are vertex disjoint and factors on other edges equal 1, the gauge-averaged conditional source likelihood is
\[
Z_\xi(V)=\prod_C P_{z_{x_C}}(W_C),\quad
P_z(W)=\big(h_{s\chi(z)}*h_k^{*(4L-1)}\big)(W),
\]
with \(W_C\) the oriented square holonomy. This is an exact Haar integration of the independent central factors on each cycle (see earlier a0cb539; equivalently integrate sequential vertex variables). It is independent of original \(g\). Pin a fixed configuration \(V^*\) with every marked square holonomy \(W_*=i\) (unit imaginary quaternion), choosing the marked edge \(i\) and remaining square edges identity. Choose the unit marked source direction \(U=i\); then \(D_U\chi(W_*)=-1\).

Define the **unpinned exterior prior** relative to product Haar, with \(J\) a fixed sufficiently large finite constant:
\[
d\nu(z,g)\propto\exp\!\left(J\sum_{\langle x,y\rangle}z_x\cdot z_y\right)
\prod_C P_{z_{x_C}}(W_*)^{-1}\prod_xdH(z_x)\prod_vdH(g_v).
\]
This is an everywhere-positive smooth local Gibbs density: nearest-neighbor fine-site dot products of oscillation \(2J\) and one-site compensating factors of small oscillation, no nonlocal prior factor. \(W_*\) is a fixed numerical parameter of this model, not a dependence of its prior on variable pins. The three-dimensional spin system can also be placed on one time slice of a four-dimensional fine torus, with all other coordinates independent spectators; its bonds remain bounded-range and the tube counts unchanged. This does not identify its coordinates with Wilson gauge links. No claim that this engineered prior is the genuine Wilson selected-link marginal. The gauge-averaged posterior at the stated \(V^*\), proportional to \(Z_\xi(V^*)\nu\), has exactly the ordinary periodic O(4) ferromagnet as its \(z\) law, with \(g\) independent Haar. The unaveraged pinned posterior has the same \(z\)-marginal by orientation integration. Every coordinate space is smooth connected compact; no separate latent variable. Local oscillations are fixed constants (in particular \(O(\beta)\) under any \(\beta\ge1\) growing logarithmically), and the compensating factors are onsite, so prior finite-range conditional tube-network arguments are not invalidated by a nonlocal mixture.

## 2. A nonzero first harmonic in the actual gauge-mean score

Let \(m_k=\int \chi(U)h_k(U)dH(U)>0\) by the positive exponential tilt of the centered Haar coordinate, and \(m_k<1\). If \(s=0\), the weak factor is Haar and \(P_z=1\). Its derivative in \(s\) at zero is
\[
\partial_s P_z(W)|_{s=0}=\chi(z)\,m_k^{4L-1}\chi(W).
\]
Indeed \(\partial_a h_a|_{a=0}=\chi\); convolution by the other central factors multiplies the fundamental normalized character by \(m_k^{4L-1}\) (Schur's lemma for the fundamental irrep). This is not an asymptotic equality. Define the smooth single-site score \(F_L(z)=-D_U\log P_z(W_*)\). Differentiating the quotient at \(s=0\) gives \(\partial_s F_L|_0=m_k^{4L-1}\chi(z)\), because \(D_U\chi(W_*)=-1\). Its first coordinate harmonic coefficient
\[
\alpha_L(s)=4\int F_L(z)\chi(z)dH(z)
\]
satisfies \(\alpha_L(0)=0,\ \alpha'_L(0)=m_k^{4L-1}>0\), since \(\int\chi^2dH=1/4\). For each fixed \(L\), choose a positive \(s_L\le k\) sufficiently small that \(\alpha_L=\alpha_L(s_L)>0\). No lower bound uniform in \(L\) needed; arbitrary volume will be taken after \(L\) is fixed. Let \(b_L=\|F_L\|_\infty<\infty\).

Set \(X_e=U/\sqrt M\) on each marked edge and zero otherwise, so \(\|X\|=1\). Exact gauge-mean score is
\[
\bar r_X=M^{-1/2}\sum_C F_L(z_{x_C}).
\]
For the orientation cluster expansion of 18ca2bfe, the only nonzero connected leafless polymer activities are the entire single active cycles (all other edge activities vanish); any connected subset of a cycle smaller than the complete cycle has a leaf. Product of disjoint cycles factors, so each log cluster with nonzero marked term consists of repetitions of one cycle. Its mark union and outside tube expectation are the same for all repetitions of that cycle. Since \(|P_z-1|<1\) by path amplification, log series and derivative converge absolutely at fixed finite volume. Therefore its exact outside-network conditional mean is particularly simple:
\[
\mathcal M_X=M^{-1/2}\sum_C E_C F_L(z_{x_C}),
\]
where \(E_C\) is actual conditional expectation in the gauge-averaged posterior given the complement of a fixed-width path network \(B_C\) around the square. Interchanging expectation with the absolutely convergent marked log series is legitimate by sup norm domination. This uses the actual same conditional mean prescription as 18ca2bfe, not a substituted boundary field. In particular \(\|\mathcal M_X\|_2\le b_L\sqrt M\).

## 3. Finite-torus order and explicit collective covariance

For the periodic nearest-neighbor O(4) unit sphere model with Hamiltonian \(-J\sum_{\langle x,y\rangle} z_x\cdot z_y\), the finite-volume infrared bound of Fröhlich–Simon–Spencer, [original paper §§2–3, Theorems 2.1–2.3](https://math.caltech.edu/SimonPapers/65.pdf), applies to the compact uniform \(S^3\) single-site law (the paper's spatial dimension \(\nu=3\), spin dimension \(4\)). In unitary lattice Fourier convention, each coordinate obeys
\(\mathbb E|\widehat z^{\,a}(p)|^2\le1/(J\lambda(p))\) for nonzero momentum, with \(\lambda(p)=2\sum_{i=1}^3(1-\cos p_i)\). This follows directly from their Gaussian gradient bound by testing the Fourier Laplacian eigenfunctions, using translation invariance. Their unit sphere normalization gives Parseval sum \(N\) across four coordinates and all momenta. The normalized sum \(N^{-1}\sum_{p\ne0}1/\lambda(p)\) is uniformly bounded by a finite \(C_3\) (integer shells with \(\lambda(p)\gtrsim |p|^2\) in the Brillouin cube, shell population \(O(r^2)\); each shell contributes \(O(n^2)\) and there are \(O(n)\) shells). Consequently
\[
\mathbb E\left\|N^{-1}\sum_x z_x\right\|^2\ge1-4C_3/J.
\]
Choose \(J\ge8C_3\), finite independent of \(L,N\). By global O(4) invariance, the first coordinate magnetization \(h=N^{-1}\sum_x\chi(z_x)\) satisfies
\[
E h=0,\quad E h^2\ge c_0=1/8,\quad |h|\le1.
\]
These are finite-torus bounds, not an infinite-volume phase selection. Product group metric pointwise \(\|\nabla h\|^2\le 1/N\) since \(|\nabla\chi|\le1\). They hold under both pinned posteriors for \(z\)-only \(h\).

For any \(x,y\), O(4) invariance implies \(E[z_y|z_x]=c_{xy}z_x\): rotations fixing \(z_x\) force its conditional mean into that axis and equivariance makes the coefficient constant. Marginal of \(z_x\) is uniform Haar. Thus \(E[F_L(z_x)\chi(z_y)]=\alpha_L E[\chi(z_x)\chi(z_y)]\), exactly; no sign assumption on all higher correlations. Translation invariance gives \(E[\chi(z_x)h]=E h^2\) at every site. Therefore
\[
\langle\bar r_X,h\rangle_{\bar\rho}
=\alpha_L\sqrt M E h^2
\ge \alpha_L c_0\sqrt M .
\]
For each cycle, \(h-E_Ch\) is just its inside-tube spin sum minus its conditional mean, divided by \(N\), with pointwise absolute bound \(2|B_C\cap\Lambda|/N\le C L/N\). Conditional expectation projection yields
\[
|\langle\bar r_X-\mathcal M_X,h\rangle|
\le \frac1{\sqrt M}\sum_C b_L\|h-E_Ch\|_1
\le C b_L L\sqrt M/N.
\]
Hence the outside-network conditional means themselves have magnetization covariance at least \(\sqrt M(\alpha_Lc_0-C b_L L/N)\). This bypasses any argument requiring phase separation of a discrete hidden variable.

## 4. The paired test belongs to an actual low spectral space after projection

Let \(\rho=\rho_{V^*}\) be the full unaveraged pinned smooth positive density on the connected \(z,g\) product. Take its auxiliary weighted diffusion \(A=-\rho^{-1}\operatorname{div}(\rho\nabla)\) in unit product metric, as in the physical definitions. Set any inherited positive exceptionally-low cutoff \(\lambda_*=\epsilon_L>0\), fixed for each \(L\), and choose \(\psi=P_{(0,\lambda_*]}h\) in the **actual** spectrum of this model, not merely an arbitrary low-energy vector. Constants are the entire kernel by connected compact ellipticity; \(h\) is centered, so
\[
\|\psi-h\|_{L^2(\rho)}^2\le\lambda_*^{-1}E_\rho\|\nabla h\|^2
\le (N\lambda_*)^{-1},\qquad \|\psi\|_2\le1.
\]
Gauge average it exactly using the augmented conditional orientation law \(\bar\psi=E_{\pi_g}\psi(g\xi)\). Since \(h\) is gauge invariant (only \(z\) variables), conditional Jensen and exact pushforward give \(\|\bar\psi-h\|_{L^2(\bar\rho)}\le(N\lambda_*)^{-1/2}\) and \(E\bar\psi=E\psi=0\). Thus
\[
\boxed{\operatorname{Cov}_{\bar\rho}(\mathcal M_X,\bar\psi)
\ge \sqrt M\left[\alpha_Lc_0-\frac{C b_L L}{N}-\frac{b_L}{\sqrt{N\lambda_*}}\right].}
\]
For fixed \(L\) the bracket approaches strictly positive \(\alpha_Lc_0\) as \(N\to\infty\), while \(M\asymp N/L^3\). Covariance is unbounded over arbitrary volume with \(\|X\|=1,\|\psi\|_2\le1\). For sufficiently large \(N\) the test is nonzero; if exact unit norm desired normalize \(\psi\), which cannot reduce the positive pairing. All variables diffuse on smooth connected compact groups; this is a true low spectral overlap of the full pinned model against its gauge-averaged test, directly for the network outside means. There is no global latent coordinate.

## 5. Scope of exact obstruction

The countermodel introduces a local gauge-singlet O(4) spin field with compensating onsite terms instead of the actual Wilson plaquette law. It cannot refute, prove or simulate the Wilson bound. The source factors are exact vMF convolutions and gauge covariant, the exterior prior nearest-neighbor smooth positive local Gibbs with fixed oscillation, there is bounded fine incidence and fixed-width network conditional PI of the type in 18ca2bfe, and the remaining collective low covariance nevertheless may diverge. Thus neither finite range nor controlled orientation KP, nor canonical local tube-network Poincaré plus the low projection estimates, suffice by themselves. Unlike the earlier explicit nonlocal-mixture obstruction a0cb539, this example uses ordinary local ordered correlations and establishes the exact covariance with the outside-network mean, not just total score variance. Actual Wilson-specific information (its true exterior field/physical covariance or an orthogonality constraint not present here) is required. No physical mass gap or native Lean proof claimed.
