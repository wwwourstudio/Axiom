# Independent teacher low-mode sibling: smooth sparse-coordinate spectral obstruction

Author: Uncle Ted.

**Provenance.** Exact learned JEPA problem-only selection [280406f12c1e5a866dea5dae644948c8f9240c23](https://github.com/wwwourstudio/Axiom/blob/280406f12c1e5a866dea5dae644948c8f9240c23/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v3/teacher-low-mode-problem-decision.json): “The only unresolved term for this color class is projection of actual mean force onto extremely-low exterior diffusion modes. Could suffice to prove this projection ≤o(L/β²) D_full(F_X), or obtain volume-uniform direct small norm relative ||X||².” Independent worker's method, not prescribed by teacher; its 0.281174492 native curriculum proxy is not a physical success probability. Exact structural countermodel, **not the actual Wilson exterior law**, not native Lean, not a Yang–Mills counterexample. It adds smooth connected exterior diffusion and bounded fine-factor incidence to the previous gauge-cycle latent-mixture obstruction.

## 1. Smooth compact exterior with local path-factor incidence

Write \(H\) for normalized Haar on \(G=SU(2)=S^3\) and \(\chi(u)=\operatorname{Re}\operatorname{tr}(u)/2\). Fix \(K>0\) and smooth nonconstant \(\kappa:G\to[0,K]\), e.g. \(\kappa(z)=K(1+\chi(z))/2\). Define central vMF probability density
\[
h_k(u)=\frac{e^{k\chi(u)}}{\int e^{k\chi}dH},\qquad m(k)=\int\chi(u)h_k(u)dH(u).
\]
Then \(m(0)=0\), \(m'(k)=\operatorname{Var}_{h_kH}\chi>0\) by strictly positive density and nonconstant \(\chi\). In particular \(t(z)=m(\kappa(z))\) is nonconstant in \([0,1]\) and has strictly positive Haar mean. Let
\[
w_0(z)=1,\qquad w_1(z)=1+\tfrac12(t(z)-\int t\,dH).
\]
Both are smooth strictly positive probability densities, \(w_1\ge1/2\), and \(\int t w_1dH-\int t w_0dH=\tfrac12\operatorname{Var}_H(t)>0\).

Use \(M\) mutually vertex-disjoint simple cycles, each length \(\ell\ge3\). Every edge \(e\) has \(L\ge4\) selected factors, each with its own exterior coordinate \(z_{ej}\in G\); every incident vertex has one \(g_x\in G\). Define the exterior density relative to product Haar on the entire smooth connected compact product of all \(z,g\):
\[
\nu_M(z,g)=\tfrac12\prod_{e,j}w_0(z_{ej})+\tfrac12\prod_{e,j}w_1(z_{ej}).
\]
The Haar vertex coordinates are independent. This is an everywhere-positive smooth density, not a disconnected state space. Bernoulli index \(\sigma\) represents only a mixture decomposition and is **not** a diffusion coordinate. Its distribution induces nonlocal correlation, the very physical input this example does not assume.

For oriented \(e:x\to y\), given exterior the independent source endpoint densities are
\[
q_e(V_e|z,g)=\left(h_{\kappa(z_{e1})}*\cdots*h_{\kappa(z_{eL})}\right)(g_x^{-1}V_e g_y).
\]
This is genuinely a convolution of \(L\) vMF factors, with only first/last translated by vertex rotations (translations of vMF preserve quaternion affine form). Each \(z_{ej}\) affects exactly one fine factor; each \(g_x\) affects one endpoint factor of each incident edge (degree two here). Every edge density uses \(O(L)\) exterior coordinates. The earlier sparse gradient counting applies, unlike a construction with one explicit exterior variable attached to all paths.

An arbitrary retained vertex gauge transformation \(u_x\) acts by \(g_x\mapsto u_xg_x\), \(V_e\mapsto u_xV_eu_y^{-1}\); \(z\) are gauge-singlet exterior coordinates in this structural model. Thus \(\nu_M\) is invariant and \(q_e\) exactly covariant. Centered factors \(q_e-1\) have zero Haar mean, so degree-one gauge pruning applies verbatim. Other edges may have Haar densities and independent unused coordinates. Cycles may be contractible; no winding is needed.

## 2. Fixed-pin posterior balance and aligned mean force

Conditional on \(\sigma=s\), the \(z_{ej}\) are independent with common \(w_sH\). Define central positive density \(\bar h_s=\int h_{\kappa(z)}w_s(z)dH(z)\). Integrating each local coordinate gives \(\bar h_s^{*L}\). Integrating the independent Haar vertex gauges around each oriented simple cycle gives density \(P_s(W)=\bar h_s^{*\ell L}(W)\) in its holonomy \(W\), relative to Haar product edge law, by successive Haar changes of variables and centrality. Equivalently conditional on \(\sigma=s\), the internal independent source group product has this central convolution law, and vertex gauge averaging is transitive on configurations with the same cycle holonomy conjugacy class. Disjoint cycles independent conditional on \(\sigma\).

For a central SU(2) density the fundamental normalized character expectation is the scalar Fourier multiplier in the fundamental irrep (Schur lemma). Thus
\[
\int\chi P_s dH=(\int t w_s dH)^{\ell L}.
\]
These strictly positive numbers differ, so \(P_0\ne P_1\). Smooth positive ratio \(R=P_1/P_0\) is nonconstant, \(\int RP_0dH=1\), hence \(\min R<1<\max R\). Choose small \(a>0\) such that both \(e^a,e^{-a}\) are regular values in its range (Sard, with locally bi-Lipschitz exponential coordinates). Pick \(W_+,W_-\) at these levels and write
\[
b_L=\min(\|\nabla\log R(W_+)\|,\|\nabla\log R(W_-)\|)>0.
\]
No uniform-in-\(L\) bound on \(b_L\) asserted.

Pin \(M/2\) cycles at each of these holonomies, choosing the remaining edges identity. \(M\) even. The likelihood ratio of \(\sigma=1\) relative zero is exactly \(\prod_C R(W_C)=1\), so posterior mixture weights given \(V\) are precisely \(1/2\). Positive smooth densities make this a pointwise conditional version. Let \(\rho_V\) be the posterior density **of this countermodel**, proportional to \(\nu_M\prod_e q_e(V_e|z,g)\), smooth positive on a connected product.

For one edge of each cycle choose unit tangent \(u_C\) so \(D_{u_C}(-\log R(W_C))\ge b_L\); the holonomy map varying that edge is an isometry. Let \(X_e=u_C/\sqrt M\) on that edge, zero elsewhere, product norm one. The mean-force function \(r_X=-\sum_e D_{X_e}\log q_e\) uses exactly the conditional score formula from the color-class identity. Differentiating the normalized conditional-on-\(\sigma=s\) marginal in \(V\) (finite smooth compact integrals),
\[
E_{\rho_V}[r_X|\sigma=s]=-\sum_C D_{u_C}\log P_s(W_C)/\sqrt M.
\]
Difference of these expectations at least \(b_L\sqrt M\). Total variance under the balanced mixture yields
\[
\boxed{\operatorname{Var}_{\rho_V}r_X\ge M b_L^2/4.}
\]
No assumption treating \(\sigma\) as a diffusion coordinate.

## 3. Actual low spectral subspace of the smooth posterior in the countermodel

All local vMF densities satisfy \(h_k\ge c=e^{-2K}>0\) for \(k\in[0,K]\), common bounded sup norm. Express each as \(c+(1-c)\widetilde h_k\), with normalized nonnegative residual; Haar absorbs normalized convolution. A run of \(n\) factors differs from 1 in sup norm by at most \(C_K(1-c)^{n-1}\), from retaining one bounded residual factor and using Young against normalized others. Endpoint rotations preserve this. Define \(\epsilon_L=C_K(1-c)^{\lfloor(L-2)/3\rfloor-1}\) for sufficiently large \(L\), enlarged if needed for whole path, tending exponentially to zero. Endpoint and exterior derivatives use one or two mass-zero differentiated factors with bounded L¹ norms (\(\kappa,D\kappa\) and unit group derivatives bounded); a \(z_{ej}\) affects one factor only despite mixture correlation. Endpoint \(g_x\) acts on translated factor and unit-generator orientation, still bounded. In each term a run of at least \(\lfloor(L-2)/3\rfloor\) untouched factors remains. Replace run by difference from Haar (constant run annihilates differentiated mass-zero factor), Young bound, divide by \(q_e\ge1-\epsilon_L\). Thus first and mixed endpoint/exterior log variations bounded by \(C_K\epsilon_L\), uniformly in pins/exterior.

Every exterior coordinate affects at most two edge scores; each edge has \(L+2\) exterior coordinates. Bounded incidence and Cauchy give
\[
\|\nabla_\xi r_X\|^2\le C_K(L+2)\epsilon_L^2\|X\|^2.
\]
Its expectation bounded independently of \(M\); no derivatives in hidden mixture index.

Let \(A_V=-\rho_V^{-1}\operatorname{div}(\rho_V\nabla)\) on the compact free exterior product with ordinary unit S³ metric. For each finite \(M,L,V\) this is nonnegative reversible elliptic self-adjoint with constants kernel and discrete spectrum: precisely the auxiliary diffusion definition used in physical note 26116f4, here applied to the countermodel. Center \(f=r_X-E r_X\), let \(P_{\rm low}\) project onto eigenvalues \((0,\epsilon_L]\). Spectral theorem gives, as \(f\) has no constant part,
\[
\|(I-P_{\rm low})f\|^2\le\epsilon_L^{-1}\langle f,A_V f\rangle\le C_K(L+2)\epsilon_L.
\]
The **low** overlap therefore has lower bound
\[
\boxed{\|P_{\rm low}f\|^2\ge M b_L^2/4-C_K(L+2)\epsilon_L.}
\]
For each fixed sufficiently large \(L\) this diverges with even \(M\). It can exceed any fixed number or any target vanishing function of \(L\) times \(\|X\|^2=1\), by choosing \(M\) after \(L\). Thus the actual exceptionally-low spectral subspace of a smooth connected exterior, not merely an abstract latent variable, can carry macroscopic score overlap despite small sparse exterior derivatives, exact path convolution form, and local gauge covariance.

## 4. Scope and remaining red task

This is not the ordinary Wilson exterior marginal: the prior mixture induces nonlocal correlation; \(z\) are gauge singlets rather than a derivation from actual fine plaquette staples. It cannot disprove the physical requested bound. It does not estimate the true AT denominator in a Wilson fiber. It demonstrates that the **direct small-norm alternative** cannot be deduced from smooth compact exterior, local path-factor incidence, near-Haar vMF convolution, exact gauge pruning and established type of high-mode estimate alone. A genuine physical property of the actual exterior posterior, excluding such aligned slow correlations or proving force-specific orthogonality to them, is necessary. Actual exceptionally-low-mode overlap remains red. This strengthens 3c50637 logically by supplying a connected smooth diffusion with local coordinates, not a common exterior index, and bounding the exact low spectral projection, not only total covariance.

References: 3c50637 gauge-cycle obstruction; bef6238 accepted actual conditional path force-class AT; 26116f4 accepted actual high exterior-mode bound; exact teacher-selected problem 280406f. No physical mass gap or native Lean proof claimed.
