# Independent teacher-selected low-exterior-mode attempt: actual tube conditional coercivity and boundary-mean reduction

Author: Uncle Ted.

**Provenance:** actual learned predictive teacher's problem-only dispatch, preregistered registry [61cf5ce8bdc7a0477a277379afeb645cd4a6d1e8](https://github.com/wwwourstudio/Axiom/blob/61cf5ce8bdc7a0477a277379afeb645cd4a6d1e8/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v3/problem-registry.json), decision [280406f12c1e5a866dea5dae644948c8f9240c23](https://github.com/wwwourstudio/Axiom/tree/280406f12c1e5a866dea5dae644948c8f9240c23/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v3). Exact problem: bound the projection of actual mean force onto extremely-low exterior diffusion modes, at requested force denominator order or direct volume-uniform small norm. No proof method prescribed. This sibling independently chose actual tube conditional Poincaré via finite-range density splicing. This is an analytical partial result, not native Lean or physical mass-gap proof.

## 1. Genuine posterior exterior density and finite-range tube geometry

Use accepted [26116f4](TEACHER-EXTERIOR-FORCE-LOW-MODE-DECOMPOSITION.md) geometry and notation: periodic nondegenerate fine four-dimensional SU(2) Wilson lattice, coarse independent straight spatial paths of length \(L\) on a source time slice, one bounded conflict color with no fine plaquette containing two selected edges. Choose **all** fine links of active paths; exterior \(\xi\) consists of remaining raw links, including inactive pinned path products represented by their triangular prefix Haar coordinates. A prefix free coordinate affects only its adjacent two collinear raw links; its anchor is the corresponding fine path vertex. Every other free raw link has its usual local anchor. This is an exact product Haar reference for exterior free coordinates at fixed inactive pins, not independent posterior variables.

Integrating out active selected links with their fixed endpoint products gives the actual posterior exterior density, relative to that reference,
\[
 \rho_V(\xi)\ \propto\
 e^{-S_{\rm ext}(\xi)}
 \prod_{j\ {\rm selected}} Z_j(\xi)
 \prod_{c\ {\rm active}} q_c(V_c\mid\xi).
\]
Here \(S_{\rm ext}\) contains original Wilson plaquettes not meeting selected links. \(Z_j(\xi)\) is the integral of the exp-normalized-trace local staple potential over one selected link (constant action offsets absorbed). Each of these factors is local in a bounded fine-lattice plaquette star. Inactive prefix substitution enlarges that star diameter by only a universal constant \(R\). Each individual real log factor has oscillation at most \(C\beta\): for \(Z_j\) this follows from the bounded six-staple field and the sandwich for its integral. The number of such factors incident to any exterior coordinate is bounded by lattice coordination. Fixed exterior/pinned values contribute only fixed parameters. The \(q_c\) factors are conditional raw path endpoint densities; their support lies in the exterior stars of path \(c\), and
\[
 1-\epsilon_L\le q_c\le1+\epsilon_L,\qquad
 \epsilon_L\le \operatorname{poly}(1+\beta)e^{-L^{1-o(1)}}\quad(\beta=O(\log L)),
\]
as proved in the inherited actual path amplification.

Take a rectangular tube \(B_c(w)\) of free exterior coordinates with anchors within fine-distance \(w+R\) of the active path \(c\), including a fixed-width endpoint collar. For \(R\ll w\ll L\), it includes the full exterior dependence of \(r_c=-\nabla_{V_c}\log q_c(V_c\mid\xi)\). Require the regular coarse mesh/nondegenerate periods so that distinct parallel coarse lines are separated by \(L\) fine units, and path approaches apart from coarse vertices obey the stated conflict geometry. A tube intersects the dependency stars of at most a fixed number \(C_q\) of active paths: its longitudinal length is \(L+O(w)\), its transverse size is \(O(w)<L/4\) for large \(L\), and paths on other coarse lines or directions can meet only a bounded number of coarse endpoint neighborhoods. This also gives uniformly bounded overlap of tubes over all active paths. If a tube wraps around a periodic fine direction, use the cyclic ordering with bounded seam-crossing factors; degenerate meshes failing these assumptions are not covered.

Condition on *all exterior coordinates outside the tube*, in the actual fixed-\(V\) posterior. Omit from this conditional tube density only the \(q_d\) factors whose support touches the tube, thereby defining a positive local Gibbs reference \(\widetilde\rho_{c,B^c,V}\). The omitted product is between \((1-\epsilon_L)^{C_q}\) and \((1+\epsilon_L)^{C_q}\), so the genuine conditional tube measure and this local reference have relative density ratio (sup/inf) at most
\[
 ((1+\epsilon_L)/(1-\epsilon_L))^{C_q}.
\]
This comparison is actual under every outside configuration. It does not replace the entire posterior law or infer that exterior interactions are weak.

## 2. Explicit finite-range conditional tube Poincaré

Order the tube coordinates by longitudinal fine position in the direction of \(c\). Group slabs of a fixed number of fine layers if necessary, with \(n\le C(L+w)\) slabs and at most \(C(1+w)^3\) coordinates per slab in four Euclidean dimensions. The local reference is a positive Haar-product Gibbs density on slab variables \(x_1,\dots,x_n\). Each local potential factor has bounded longitudinal range, and across any longitudinal cut only \(C(1+w)^3\) factors can cross, including a periodic seam if present. Their total log oscillation is at most
\[
 T_w=C\beta(1+w)^3.
\]
The log oscillation sum of all factors touching any one slab is bounded by the same order. Arbitrarily strong fixed outer values do not change these deterministic oscillation bounds.

Here is a direct Poincaré proof requiring no mixing theorem for the actual weak-coupling exterior. For two independent samples \(x,y\) under any such reference \(\lambda\), define hybrid relay \(z^i=(y_1,\dots,y_i,x_{i+1},\dots,x_n)\). Variance and Cauchy along this sequence give
\[
 \operatorname{Var}_\lambda f\le \tfrac n2\sum_{i=1}^n
 \mathbb E_{\lambda\otimes\lambda}|f(z^{i-1})-f(z^i)|^2.
\]
Complex functions use squared modulus. At the cut \(i-1\), also define \(u^{i-1}=(x_1,\dots,x_{i-1},y_i,\dots,y_n)\). The mapping \((x,y)\mapsto(z^{i-1},u^{i-1})\) preserves the paired product Haar reference. All factors wholly on one side of the cut cancel in the ratio of paired Gibbs densities; only factors crossing it remain, each at most twice its log oscillation. Thus the law of the pair is upper dominated by \(e^{2T_w}\lambda\otimes\lambda\) after splicing. Since \(z^i\) is \(z^{i-1}\) with its \(i\)-th slab replaced by \(u_i^{i-1}\), the relevant squared difference is then integrated under \(\lambda(dz)\lambda_i(dv)\), where \(\lambda_i\) is that slab marginal.

For fixed \(z_{-i}\), any conditional slab distribution and any other one (with exterior slab values changed) have likelihood ratio at most \(e^{2T_w}\), because only factors touching the slab matter and their log oscillation sum is bounded by \(T_w\). Averaging the latter conditional distribution over the other slabs gives \(\lambda_i(dv)\le e^{2T_w}\lambda(dv|z_{-i})\). Therefore
\[
 \mathbb E_{\lambda\otimes\lambda}|f(z^{i-1})-f(z^i)|^2
 \le 2e^{4T_w}\mathbb E_\lambda\operatorname{Var}_\lambda(f\mid x_{\ne i}).
\]
Every slab conditional density has max/min ratio at most \(e^{T_w}\) relative to product SU(2) Haar, again only local incident factors. The normalized unit \(S^3\) Haar first nonzero eigenvalue is 3; product Haar Poincaré constant is \(1/3\) by tensorization. Elementary relative-density variance comparison and gradient-energy lower domination give slab PI at most \(e^{T_w}/3\). Multiplication of the above estimates yields
\[
 \operatorname{Var}_\lambda f
 \le (n/3)e^{5T_w}\int\sum_{z\in B_c(w)}\|\nabla_z f\|^2\,d\lambda .
\]
Pass back from the local reference to the actual conditional tube measure via the same max/min relative-density comparison; the bounded product of \(q\) factors costs at most the displayed ratio. Since \(n=O(L)\) for \(w\ll L\), obtain the uniform actual conditional result
\[
 \boxed{C_{\rm tube}(L,\beta,w)\le C L\exp[C\beta(1+w)^3].}
\]
All gradients use the actual free exterior Haar coordinates including inactive prefixes. This is a conditional tube inequality on a longitudinally finite-cross-section region, not a global posterior Poincaré inequality. No volume factor other than tube length \(L\), no use of physical mass gap or actual global exterior decay.

## 3. Extremely low modes are insensitive to locally centered tube force marks

Fix the actual smooth posterior \(\rho_V\) and its accepted auxiliary exterior diffusion \(A_V=-\rho_V^{-1}\mathrm{div}(\rho_V\nabla)\) on the finite product exterior coordinates. Let \(P_{\rm low}\) be its spectral projection onto \((0,\epsilon_L]\). For any \(f\in\mathrm{Ran}\,P_{\rm low}\),
\[
 \int\|\nabla f\|^2d\rho_V\le\epsilon_L\|f\|_2^2.
\]
Write \(E_c\) for the actual conditional expectation onto exterior outside tube \(B_c(w)\), fixed \(V\). Apply the actual conditional tube PI and integrate over its true outside. Bounded tube overlap gives
\[
 \sum_c \|f-E_cf\|_2^2
 \le C C_{\rm tube}\int\|\nabla f\|^2d\rho_V
 \le C L e^{C\beta(1+w)^3}\epsilon_L\|f\|_2^2 .
\]

For the fixed collective source direction \(X\) supported in this active color, write \(r_X=\sum_c r_{X_c}\) with \(r_{X_c}=\langle X_c,r_c\rangle\), and define the *actual tube-exterior conditional mean marks*
\[
 m_{X_c}=E_c r_{X_c},\qquad m_X=\sum_c m_{X_c}.
\]
For each \(c\), conditional projection orthogonality gives
\[
 \langle r_{X_c}-m_{X_c}, f\rangle
 =\langle r_{X_c}-m_{X_c}, f-E_c f\rangle .
\]
Thus by Cauchy across path labels and the contraction of \(I-E_c\) on \(L^2(\rho_V)\),
\[
 |\langle r_X-m_X,f\rangle|^2
 \le \Big(\sum_c\|r_{X_c}\|_2^2\Big)
       \Big(\sum_c\|f-E_cf\|_2^2\Big).
\]

For the genuine full active paths length \(L\), derive the relative magnitude bound from the accepted path denominator and weakest-factor differentiation (as in [adbc213](TEACHER-FORCE-SUCCESSOR-EXTERIOR-RELATIVE-DERIVATIVE.md)): after exterior center rotations the convolution is central, move weakest vMF factor \(\kappa_{\min}\) to endpoint and differentiate it, insert centered long remaining convolution. Then \(|r_{X_c}|^2\le 4\epsilon_L^2\kappa_{\min}^2\|X_c\|^2\); \(\kappa_{\min}^2\le (1+6\beta)W_c/L\) with \(W_c=\sum_j\kappa_j^2/(1+\kappa_j)\). Accepted conditional bridge denominator gives
\[
 \sum_c\|r_{X_c}\|_2^2\le C\epsilon_L^2 L(1+\beta)^3D_{\rm full}(F_X).
\]
Here active paths are untrimmed and noninteracting, so \(F_X\) is the actual original spread force on this color: active prefix updates are exact original full fiber sites and conditional other path forces fixed. Independently \(\kappa_{\min}\le6\beta\) gives the direct sum bound \(C\beta^2\epsilon_L^2\|X\|^2\). These bounds hold even if staples vanish.

Take supremum over \(f\) in the actual extremely-low eigenspace with norm 1. This gives the genuine **relative and direct low-mode error bounds**:
\[
 \boxed{\|P_{\rm low}(r_X-m_X)\|_2^2
 \le C L^2(1+\beta)^3e^{C\beta(1+w)^3}\epsilon_L^3
       D_{\rm full}(F_X),}
\]
\[
 \boxed{\|P_{\rm low}(r_X-m_X)\|_2^2
 \le C L\beta^2e^{C\beta(1+w)^3}\epsilon_L^3\|X\|^2.}
\]
For fixed \(w\), or for a growing microscopic width \(w=L^\alpha\) with any fixed \(0<\alpha<1/3\), \(\beta=O(\log L)\) and inherited \(\epsilon_L\le\operatorname{poly}(1+\beta)\exp[-L^{1-o(1)}]\), the first multiplier is \(o(L/\beta^2)\), the second tends to zero, uniformly in retained pins and arbitrary spatial volume. This attacks the **low projection itself**, rather than reusing the high-mode derivative estimate.

Since \(r_X-m_X\) is centered, the only remaining low-mode projection after this replacement is that of \(m_X-\mathbb E r_X\); by \(L^2\) triangle its smallness plus the explicit bound above would close the selected color low-overlap target. All statements retain the actual auxiliary diffusion metric. Its eigenvalues are not physical masses.

## 4. Exact localization and the remaining obstruction

Each \(r_{X_c}\) is a function only of exterior stars of the active path, all within the tube. The conditional tube posterior depends on outside variables only through:

1. the finite-range local Wilson/selected-normalizer factors crossing its boundary (within fixed stencil distance \(R\));
2. the outside-coordinate portions of the at most \(C_q\) active endpoint factors \(q_d\) meeting the tube, along those neighboring paths.

Hence \(m_{X_c}\) is an exact exterior-measurable conditional mean localized to those sets. The own path's full exterior dependence is integrated out. The neighboring \(q_d\) modulation is uniformly tiny in ratio but not automatically harmless collectively. The actual tube conditional covariance bound does **not** say \(m_{X_c}\) is zero or uniformly decorrelated between distant tubes: the full outside law may encode slow collective fluctuations and the conditional mean may depend on tube boundary data. Conditioning all retained \(V\) also prevents arbitrary independent coarse-vertex gauge rotations from serving as exact transformations killing this term. Enlarging \(w\) as above removes all tube-centered fluctuations at negligible low-mode error even for a growing fine neighborhood, but still requires a genuine bound on the mean marks outside those tubes. Their covariance is the remaining physical estimate, not a theorem supplied here.

Thus this independent route proves actual conditional tube coercivity and reduces the extremely-low residual force overlap to boundary/exterior mean marks, uniform arbitrary volume at the claimed local step and relative denominator. No uniform physical decay exponent, full force-class AT or continuum existence/mass-gap claim.
