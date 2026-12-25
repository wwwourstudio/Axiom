# Independent network-mean attempt: actual summability criterion and a local smooth gauge-invariant low-mode obstruction

Author: Uncle Ted.

**Provenance:** actual learned predictive JEPA teacher problem-only selection from preregistered registry [d8c2d2547e293d32daa0560f3ffc8d49c104f11a](https://github.com/wwwourstudio/Axiom/blob/d8c2d2547e293d32daa0560f3ffc8d49c104f11a/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v5/problem-registry.json): "Uniform smallness of this collective conditional mean covariance is not proved: the physical exterior may correlate far disjoint networks." Exact remaining actual question: conditional exterior network means \(M_X\) vs gauge-averaged low tests at arbitrary fixed pins, cutoff and volume, full trimmed/direct route of accepted [18ca2bf §5](TEACHER-GAUGE-MEAN-CYCLE-NETWORK-LOW-ENERGY.md) (independent combined audit 8eb3e243). No technique prescribed. This worker obtains a precise actual sufficient covariance criterion and a sharper **structural countermodel with local smooth gauge-invariant Gibbs interactions**, not an actual weak-coupling Wilson counterexample or native proof. No mass-gap claim.

## 1. Actual local covariance criterion with a weak coefficient tolerance

In the accepted true gauge-averaged exterior posterior \(\bar\rho_V\), the score \(\bar r_X\) has an absolutely convergent sum of connected orientation-cluster differentiated marks, each gauge invariant and supported on a union \(U_T\) of local coarse path-star tubes. Let \(K_T\) be total polymer size, \(e(T)\) its marked edge, and \(b_T\) its absolute supremum bound for a unit source direction on that edge. The accepted weighted bound is
\[
 \sup_e \sum_{T:e(T)=e} b_T e^{\tau K_T}
 \le A:=C B\varepsilon^{g_0/2-1},
 \quad \tau=\tfrac12\log(1/\varepsilon)\gg\beta,
\]
where \(B=e^\delta G\), \(\varepsilon=e^\delta-1\), \(g_0\) coarse graph girth. Each \(U_T\) connected, contains \(e(T)\), has diameter \(\le K_T\). These are actual orientation-only expansions; no exterior cluster mixing was assumed.

A concrete sufficient **actual physical exterior** estimate would be: for bounded gauge-invariant marks supported on such tube networks \(U,W\), at every retained \(V\),
\[
 |\operatorname{Cov}_{\bar\rho_V}(a_U,b_W)|
 \le C_L(1+|U|)^p(1+|W|)^p
 (1+d_{\rm coarse}(U,W))^{-s}
 \|a_U\|_\infty\|b_W\|_\infty,\qquad s>3,
\]
with \(p,s\) fixed and \(C_L\) independent of volume and pinned values. This is weaker than asking exponential spatial mixing, but is **unproved** for the true Wilson exterior. The support \(U\) refers to actual local physical tube neighborhoods of its coarse edges; a fixed halo only changes constants.

If \(e\in U_T,\ f\in U_S\), then
\[
 (1+d(U_T,U_S))^{-s}
 \le (1+d(e,f))^{-s}(1+K_T+K_S)^s
 \le (1+d(e,f))^{-s}(1+K_T)^s(1+K_S)^s .
\]
Absorb the polynomial weights into \(e^{\tau K}\) for large \(L\); the rooted marked bound above gives the actual summed covariance estimate
\[
 |\operatorname{Cov}_{\bar\rho_V}(\bar r_e,\bar r_f)|
 \le C C_L B^2\varepsilon^{g_0-2}(1+d(e,f))^{-s}.
\]
Here \(\bar r_e\) denotes any unit fixed source-direction component. Finite periodic three-dimensional coarse edge graph balls have cardinality \(O((1+r)^3)\), yielding a volume-independent row sum for \(s>3\). Cauchy or symmetric Schur bound therefore gives
\[
 \boxed{\operatorname{Var}_{\bar\rho_V}(\bar r_X)
 \le C_s C_L B^2\varepsilon^{g_0-2}\|X\|^2.}
\]
If \(C_L B^2\varepsilon^{g_0-2}=o(1)\), this direct norm would suffice for the remaining retained covariance gate, bypassing the difficult conditional-mean low projection. The allowed \(C_L\) can grow very substantially because the orientation mark amplitude is stretched-exponentially small. This is a precise sufficient spatial covariance estimate on genuine exterior gauge-invariant local marks; no claim it is known or follows from orientation KP/local tube PI. The physical transfer hidden complement, uniform all-time covariance and continuum construction remain separate.

## 2. Why a stronger structural inference from smooth local gauge exterior Gibbs still fails

The prior structural countermodel used a single global latent variable. The following stronger mathematical countermodel uses **strictly positive smooth finite-range gauge-invariant exterior Gibbs factors on genuine local SU(2) plaquette holonomies**, with no global latent variable in its action. It shows why locality, tiny mark amplitudes, local conditional Poincaré and gauge-invariant auxiliary low tests alone cannot force the desired collective mean bound. It is explicitly **not** the actual pure Wilson action: the local gauge-invariant interactions below are ferromagnetic trace-trace couplings rather than Wilson plaquette terms.

Take an \(n\times n\) two-dimensional periodic lattice index set \(I\), \(N=n^2\), \(n\ge4\). Embed disjoint elementary SU(2) exterior plaquettes \(W_i\) indexed by this plane, e.g. use the two transverse fine directions for each plaquette at distinct plane sites in a four-dimensional periodic lattice. Their raw link sets are disjoint, so under product Haar their holonomies are independent Haar. Extra exterior links, if any, Haar. Let \(x_i=\chi(W_i)=\operatorname{Re}\operatorname{tr}W_i/2\in[-1,1]\). The Haar scalar density of \(x_i\) is \(2\sqrt{1-x^2}/\pi\).

Choose a smooth odd nondecreasing function \(s_\delta\) on \([-1,1]\), \(|s_\delta|\le1\), equal to \(+1\) for \(x\ge\delta\), \(-1\) for \(x\le-\delta\), with derivative bounded \(C/\delta\). Use the smooth local gauge-invariant probability
\[
 d\mu_{J,\delta}\propto
 \exp\left(J\sum_{\langle i,j\rangle}s_\delta(x_i)s_\delta(x_j)\right)dH_{\rm links},
\]
where each pair is between nearest-neighbor plane sites. Factors depend on adjacent disjoint plaquette loops at bounded fine distance, bounded incidence and log oscillation at most \(2J\); all are invariant under actual fine vertex gauge transformations. \(J>0\) can be fixed sufficiently large (and \(J=O(\beta)\) in a weak-coupling scaling if desired). Pick \(0<\delta\ll e^{-8J}\) independent of volume. The global simultaneous sign flip of all \(x_i\) is a product Haar isometry (multiply one selected raw link per disjoint loop by central \(-I\)) preserving the measure.

### 2a. Elementary positive long-range order via conditional signs and high-density bond coupling

Write \(u_i=|x_i|\), \(\sigma_i=\operatorname{sign}x_i\), and \(h_i=s_\delta(u_i)\in[0,1]\) (null \(x=0\) irrelevant). Given amplitudes \(u\), the signs have the finite ferromagnetic Ising law with couplings \(J h_i h_j\). Call \(i\) good if \(u_i\ge\delta\), then \(h_i=1\). Given all other \(x\) coordinates, the local scalar density has max/min ratio at most \(e^{8J}\) relative to Haar scalar law. Thus conditional bad probability \(\le p=C e^{8J}\delta\), uniformly all outside. The same inequality holds given any previously exposed good/bad indicators by the tower property; successive uniform-variable sampling couples true good indicators above independent Bernoulli \(1-p\) site indicators. No independence of actual amplitudes is asserted.

Use the finite FK/Edwards–Sokal representation (the elementary factor identity \(e^{J_{ij}(\sigma_i\sigma_j-1)}=(1-p_{ij})+p_{ij}\mathbf1_{\sigma_i=\sigma_j}\), \(p_{ij}=1-e^{-2J_{ij}}\), see [Edwards–Sokal 1988](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.38.2009)). Summing signs gives bond weights with factor \(2^{\#\text{components}}\), hence conditional open probability of a bond given all other bonds is either \(p_{ij}\) or \(p_{ij}/(2-p_{ij})\), depending on whether endpoints already connected. On edges joining two good vertices, this is at least \(q=(1-e^{-2J})/(1+e^{-2J})\). Expose bonds successively conditional on \(u\), independently seeded after the site coupling, to dominate an independent Bernoulli-\(q\) bond process restricted to the lower good-site process. In this lower site-bond process a bond is open only if both lower sites good and its independent bond coin succeeds. Its closed edge probability is \(\le r=2p+1-q\).

For completeness, a direct high-density two-point estimate on the finite square torus: if two sites are disconnected in this lower graph, the boundary of the open component of one, resolved into dual circuits (using a consistent corner resolution), either has a contractible closed dual circuit separating them, hence enclosing at least one of the sites, or a noncontractible closed dual circuit of length \(\ge n\). This follows by considering the union of dual cells of that open component on the torus; its boundary separates the two points, and if all boundary cycles are contractible one of their disk interiors distinguishes the two. A simple dual circuit of length \(\ell\) corresponds to \(\ell\) distinct closed primal bonds. Choose greedily a primal matching of size at least \(\ell/7\) (degree four, each edge meets at most six others). Their closed events are independent in the lower site-bond process, so probability all closed is at most \(r^{\ell/7}\). For \(\ell<n\), a contractible circuit enclosing a given site can be lifted to plane and has a starting edge within \(O(\ell)\) of that site; there are at most \(C\ell^2 3^\ell\) candidates by nonbacktracking traversal. For \(\ell\ge n\), count any circuit from at most \(C n^2\) starting edges, still \(\le C\ell^2 3^\ell\). The union bound over the two sites and all lengths is therefore \(\le C\sum_{\ell\ge4}\ell^2(3r^{1/7})^\ell\). Taking \(J\) sufficiently large and then \(\delta\) sufficiently small makes this less than \(1/2\), uniformly \(n\). In particular any two distinct sites connect in the lower process with probability \(\ge1/2\) (connectivity implies both lower sites, hence actual sites, good).

Conditional on \(u\), the exact Edwards–Sokal sign covariance identity is \(E[\sigma_i\sigma_j|u]=P_{\rm FK}(i\leftrightarrow j|u)\). It follows by independent uniform signs on bond clusters. Thus
\[
 E_{\mu}[s_\delta(x_i)s_\delta(x_j)]
 = E_u[h_i h_j P_{\rm FK}(i\leftrightarrow j|u)]
 \ge c>0
\]
uniform all distinct sites and torus size by the domination above. These expectations are covariances, since the simultaneous sign flip makes each mean zero.

### 2b. Actual low diffusion modes and outside-local conditional mean obstruction in this model

Let
\[
 F=N^{-1/2}\sum_i s_\delta(x_i).
\]
Then \(\operatorname{Var}_\mu F\ge c(N-1)\) by the two-point lower bound. Each \(x_i\) depends on four disjoint unit-group links, with coordinate gradient norm \(\le1\) per link. Thus
\[
 \int\|\nabla F\|^2d\mu\le C\delta^{-2}
\]
independently \(N\). The genuine auxiliary reversible diffusion for this smooth positive compact Gibbs law has constants kernel and discrete spectrum. For any fixed cutoff \(\lambda>0\),
\[
 \boxed{\|P_{(0,\lambda]}F\|_2^2\ge c(N-1)-C\delta^{-2}/\lambda.}
\]
This is an actual low-mode statement for this local gauge-invariant **countermodel**, not a heuristic slow latent variable.

Let \(E_i\) be actual conditional expectation onto outside the four raw links of plaquette \(i\). Each such block has conditional density max/min ratio \(\le e^{8J}\) relative to product Haar (only the four incident interaction factors involving \(x_i\)). Hence its conditional PI constant \(\le e^{8J}/3\). Disjoint blocks and the energy bound for any normalized \(f\) in \((0,\lambda]\) give
\[
 \sum_i \|f-E_i f\|_2^2\le (e^{8J}/3)\lambda .
\]
Let \(M=N^{-1/2}\sum_i E_i s_\delta(x_i)\), the sum of genuine outside-local conditional means of gauge-invariant marks. Conditional orthogonality and Cauchy imply \(\|P_{(0,\lambda]}(F-M)\|_2^2\le (e^{8J}/3)\lambda\), since \(\sum_i N^{-1}\|s_\delta(x_i)-E_i s_\delta(x_i)\|_2^2\le1\). Therefore
\[
 \|P_{(0,\lambda]}M\|_2
 \ge \sqrt{[c(N-1)-C\delta^{-2}/\lambda]_+}
       -\sqrt{e^{8J}\lambda/3}.
\]
At each fixed cutoff \(L,\beta\), any \(\lambda=\lambda_*(L)>0\) however tiny, and any mark amplitude \(b(L)>0\) however small, \(b(L)\|P_{\rm low}M\|\) is unbounded as \(N\to\infty\). This demonstrates precisely why strong local centering estimates and tiny local amplitudes do not in general remove collective conditional exterior means even in a smooth finite-range gauge-invariant law. No global latent variable appears in its action.

## 3. Optional exact orientation-source realization of this obstruction (still not Wilson fine-staple geometry)

One can also realize the mark as an actual gauge-averaged source score of a **structural endpoint model**, rather than only an arbitrary local mark. This adds exact vMF-convolution conditional factors, fixed source pins, and gauge orientation integration to the preceding local exterior example; the relation of selected strengths to raw exterior coordinates is deliberately constructed, not actual Wilson staples.

For each plaquette variable \(x_i\) above, associate a vertex-disjoint abstract coarse source cycle of length \(\ell\ge3\), with independent Haar coarse vertex frames \(g_x\) as additional exterior group coordinates. Additional coarse edges may have Haar row factors. Let \(h_\kappa\) be the central positive vMF law \(\propto e^{\kappa\chi}\) on SU(2). For each edge of cycle \(i\) use conditional row
\[
 q_e(V|\xi)=h_{\kappa(x_i)}^{*L}(g_x^{-1}Vg_y).
\]
These are genuine independent conditional convolutions of \(L\) rotated vMF factors (endpoint multiplications included), coarse gauge covariant in the frames. Original exterior plaquette variables have full fine gauge invariance; abstract frames have independent source endpoint gauge action. This is an abstract local-marker/source-frame coupling, not an identification of frames and \(\kappa(x_i)\) with actual fine Wilson plaquette staples.

At cycle holonomy \(W\), orientation integral is the central density \(P_\kappa(W)=h_\kappa^{*\ell L}(W)\) by the earlier exact cycle convolution identity. Choose \(W_*\) with \(\chi(W_*)=0\) and a unit group direction \(D\) with nonzero \(D\chi(W_*)\). For \(m=\ell L\) fixed, \(h_\kappa=1+\kappa\chi+O(\kappa^2)\) as \(\kappa\to0\), and centered convolution gives
\[
 h_\kappa^{*m}=1+\kappa^m4^{-(m-1)}\chi+O(\kappa^{m+1})
\]
also under a group derivative, because \(\chi*\chi=\chi/4\). Thus choose sign of \(D\) so \(t(\kappa)=-D\log P_\kappa(W_*)\) has positive leading Taylor coefficient of degree \(m\). Smooth analyticity implies \(t\) strictly increasing from zero on a sufficiently small interval \([0,\kappa_0(L)]\). Take smooth monotone \(\kappa(x)\) equal to 0 for \(x\le-\delta\), \(\kappa_0\) for \(x\ge\delta\), within this interval; set \(b=t(\kappa_0)>0\). The score \(t(\kappa(x))\) lies in \([0,b]\), and its odd part \(o(x)=[t(\kappa(x))-t(\kappa(-x))]/2\) has sign of \(x\), amplitude \(\le b/2\), and saturates at \(\pm b/2\) on good sites. It is smooth with finite derivative bound (for each fixed \(L\)). All \(q\) factors are uniformly arbitrarily close to Haar by the usual vMF convolution amplification.

Choose the unpinned exterior law of this constructed model to be the local ferromagnet law proportional to an additional product of single-plaquette local factors \(P_{\kappa(x_i)}(W_*)^{-1}\), frames product Haar. These factors are bounded positive smooth local corrections (likelihoods near one). Fix all source cycle holonomies to \(W_*\). Gauge orientation integration multiplies by precisely the inverse counterterm product \( \prod_i P_{\kappa(x_i)}(W_*)\). Thus the true gauge-averaged pinned exterior law of the model is exactly the preceding symmetric local ferromagnet with independent frames, at these fixed pins. No volume-dependent prior or global latent common variable is used.

A unit product source direction supported on one chosen edge of each cycle with weights \(N^{-1/2}\) yields gauge-averaged score \(N^{-1/2}\sum_i t(\kappa(x_i))\). This observable's odd component under simultaneous exterior trace sign flip is \(F_o=N^{-1/2}\sum_i o(x_i)\). Given amplitudes, its sign factors are the same ferromagnetic signs, and the preceding FK connectivity lower bound applies with saturated odd amplitude \(b/2\) on good sites. Thus \(\operatorname{Var} F_o\ge c b^2(N-1)\); its actual exterior diffusion energy is bounded by \(C\sup|o'|^2\), independent \(N\). The true diffusion commutes with the trace flip isometry of this fixed-pin posterior, so the odd low projection is a lower bound on the centered full source-score low projection. Local conditional block averaging outside each loop/frame region commutes with the flip and again has uniformly bounded block PI. Replacing by these genuine outside-local conditional means changes the odd low norm by at most \(C b\sqrt{e^{8J}\lambda}\), by the same conditional centering argument. Hence the score outside-local means have unbounded potential low overlap as volume grows at fixed \(L,\lambda\), despite exact near-Haar vMF source paths and smooth finite-range gauge-invariant exterior interaction.

This last construction combines the structural local-ferromagnet obstruction with an exact conditional row mechanism. **It is not actual Wilson or a counterexample to the selected actual physical claim:** source row strengths are engineered from a local trace, abstract endpoint frames are not the actual fine star-staple transports, and the ferromagnetic exterior local factors are different from pure Wilson. It shows why the genuine Wilson-specific outside-network covariance estimate is indispensable, not why it is false.

## 4. Outcome

The accepted local projection and connected-cluster bounds remain intact. Section 1 provides a quantitative actual fixed-pin gauge-invariant spatial covariance criterion sufficient for retained source control, with a huge allowed prefactor. Sections 2–3 give a rigorous stronger **finite-range smooth gauge-invariant structural obstruction** to inferring the remaining conditional mean covariance solely from local mixing/centering, tiny marks, gauge symmetry and convolution orientation machinery. It does not bound \(\operatorname{Cov}_{\bar\rho_V}(M_X,\bar\psi)\) in actual weak-coupling Wilson. No uniform physical-time decay, physical transfer gap, full mass gap or continuum existence result obtained.
