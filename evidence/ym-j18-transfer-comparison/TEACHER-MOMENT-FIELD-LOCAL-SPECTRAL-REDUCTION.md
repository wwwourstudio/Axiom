# Teacher v8 moment-field problem: actual local spectral/trace reduction and weak-coupling moment bounds

Author: Uncle Ted.

**Provenance:** actual learned JEPA problem-only directive [71e8910f6fdf4e60c0850cdf5f68bf8c4fd1fe2d](https://github.com/wwwourstudio/Axiom/blob/71e8910f6fdf4e60c0850cdf5f68bf8c4fd1fe2d/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v8/teacher-moment-field-problem-decision.json), frozen registry 6f65f0d0c606b497c9a4e0ee3cafc6415c96eb81. Exact target: summable covariance of actual local conditional variance fields \(Q_i=m_i=E_\nu(W_i^2|\xi_{\ne i})\) or \(v_i=E_\nu(r_i^2|\xi_{\ne i})\) for separated exterior links, with the specified fourth-cumulant-compatible prefactor/cutoff tolerances, or comparably strong actual bound. No proof technique prescribed. This independent worker derives exact local polynomial spectral reduction for all genuine exterior patches (including generated normalizers), sharper two-invariant formulas on actual pure vMF patches, and volume-uniform true unpinned weak-coupling moment-size bounds. No spatial covariance theorem in weak coupling, native Lean proof or physical gap.

## 1. Actual local exterior conditional laws and uniform derivative envelopes

Use the actual pure finite nondegenerate periodic SU(2) Wilson law with normalized fundamental trace \(x=\operatorname{Re}\operatorname{tr}/2\), coupling \(\beta\ge1\), exact independent trimmed source selected links integrated out before pinning endpoints. Genuine unpinned exterior \(\xi\) has normalized Haar density
\[
 \nu(d\xi)\propto e^{-S_{\rm ext}(\xi)}\prod_{j\ selected} Z_j(\xi)dH,\qquad
 Z_j(\xi)=\int e^{\beta h_j(\xi)\cdot u}dH(u).
\]
All factors are smooth, gauge invariant in scalar action, bounded fine-stencil, bounded incidence, as in accepted [2011bfa](TEACHER-UNPINNED-CUMULANT-WARD-HIERARCHY.md). Fix an exterior link \(i\), and a normalized trace \(f_i\) of an elementary actual plaquette containing \(i\) entirely in the exterior (four distinct raw edges). This is the local observable in the accepted innovation/Ward reductions. Define actual \(E_i=E_\nu(\cdot|\xi_{\ne i})\),
\[
 r_i=f_i-E_if_i,\qquad W_i=\Delta_i f_i+\nabla_i\log(d\nu/dH)\cdot\nabla_i f_i,
 \qquad Q_i=E_i r_i^2\ \text{or}\ E_i W_i^2.
\]
Each is genuine gauge invariant (conditional Haar law equivariant; raw metric and action invariant), and \(Q_i\) depends only on a bounded set of exterior links \(S_i\) excluding \(i\), in the fixed enlarged plaquette-star stencil. The number \(d_i=|S_i|\le d_0\) is an absolute geometry bound, independent \(L,\beta\), spatial volume; particular stencil may enlarge a fixed coarse path-star halo to account for selected normalizers. No substitution of independent unconditional exterior law.

For every fixed nonnegative integer \(k\), mixed left-invariant derivatives of a local staple field through order \(k\) are bounded by a constant \(C_k\), since it is a bounded sum of products of finitely many unit quaternions/inverses. Derivatives of \(Z_j\), divided by \(Z_j>0\), satisfy
\[
 \left|\frac{D^{k}Z_j}{Z_j}\right|\le C_k(1+\beta)^k
\]
for all unit coordinate derivative directions, by differentiating the exponential under compact integral: each term is the original exponential times a polynomial in bounded derivatives of \(\beta h_j\cdot u\), of total degree at most \(k\) in \(\beta\). Multi-derivative chain rule for \(\log Z_j\) expresses each derivative of order \(k\ge1\) as a sum of products of these normalized ratios whose derivative orders sum to \(k\); hence same bound for the log derivative. No division by staple strength or choice of possibly singular center. Bare Wilson plaquette factors have the same or smaller bound.

The single-site conditional law of the possibly **non-vMF** exterior link \(i\) is positive density \(\exp(A_i(q,\eta))/N_i(\eta)\), \(\eta=\xi_{\ne i}\), where \(A_i\) is sum of only those actual local log factors meeting \(i\). It has boundedly many terms. The identical differentiation argument for its normalizing integral gives for exterior derivatives of order \(k\) the bound \(|D_\eta^k p_i|/p_i\le C_k(1+\beta)^k\). Derivatives of \(f_i\) bounded at every fixed order; derivatives of order \(k\) of \(W_i\) bounded \(C_k(1+\beta)^{k+1}\), and of \(r_i\) bounded \(C_k(1+\beta)^k\) (differentiate \(E_i f_i\) by the normalized density formula). Differentiate the conditional \(Q_i\) integral using product rule:
\[
 \boxed{\|D_\eta^k Q_i\|_\infty\le C_k(1+\beta)^k\quad(v_i),\qquad
 \|D_\eta^k Q_i\|_\infty\le C_k(1+\beta)^{k+2}\quad(m_i).}
\]
These are actual local smoothness bounds uniformly exterior and volume, valid including zero/canceling selected staples and generated normalizer interactions. Also \(\|r_i\|_\infty\ge1\) because a trace linear in one unit quaternion ranges over \([-1,1]\) at fixed exterior; \(\|W_i\|_\infty\ge3\) because at \(f_i=\pm1\), the site gradient is zero and \(\Delta_i f_i=\mp3\) in unit \(S^3\) metric. Full conditional support is positive. These norm lower bounds are useful for comparing the requested prefactor; no uniform variance lower bound assumed.

## 2. Exact reduction to bounded local invariant spin-network polynomials

This section covers **all** exterior sites where the local plaquette mark is defined, whether or not its actual conditional law is vMF.

Work only on the bounded local raw link coordinate product \(SU(2)^{S_i}\), with product Haar as a **reference basis** (not a replacement for actual expectation under \(\nu\)). Let \(\mathcal A=-\sum_{z\in S_i}\Delta_z\) be its product Haar Casimir. A Peter–Weyl block indexed by nonnegative integer \(k=(k_1,\ldots,k_{d_i})\) has unit S³ eigenvalue
\[
 \lambda_k=\sum_z k_z(k_z+2),\qquad D_k=\prod_z(k_z+1)^2
\]
for the full real/complex representation block dimension. Vertex gauge action restricted to this local link set is a product of left/right group rotations and commutes with each link Casimir. Hence the gauge-invariant subspace in each block has an orthonormal basis \(Y_\alpha\) of gauge-invariant matrix-coefficient polynomials (real basis can be chosen since the action/Casimir are real; equivalently real and imaginary parts). Polynomial degree parameter \(n_\alpha=\sum_z k_z\). The sum of squared evaluations of a full block orthonormal basis is the constant \(D_k\): invariant under independent left multiplication by unitarity, integral equals its dimension. Therefore \(\|Y_\alpha\|_\infty^2\le D_k\), and summing over invariant basis elements in a block gives at most \(D_k^2\).

For any fixed degree exponent \(q\ge0\), choose an even integer \(r>q+5d_0/2\). Invariant Haar expansion \(Q_i=\sum_\alpha c_{i,\alpha}Y_{i,\alpha}\) satisfies by Cauchy–Schwarz
\[
 \sum_\alpha |c_{i,\alpha}|\|Y_{i,\alpha}\|_\infty(1+n_\alpha)^q
 \le \|(1+\mathcal A)^{r/2}Q_i\|_{2,H}
 \Big[\sum_\alpha (1+\lambda_\alpha)^{-r}
        \|Y_{i,\alpha}\|_\infty^2(1+n_\alpha)^{2q}\Big]^{1/2}.
\]
The second sum is finite uniformly over support size \(d_i\le d_0\): \(n_\alpha^2\le C_{d_0}(1+\lambda_\alpha)\), block sum bounded by \(D_k^2\); among integer tuples of Euclidean size at most \(R\) there are \(O(R^{d_i})\) and \(D_k^2=O(R^{4d_i})\), so dyadic tail exponent \(5d_i+2q-2r<0\). First norm bounded by \(C_r(1+\beta)^{r+2}\) from §1 (even \(r\), differential operator of order \(r\) on a fixed-dimensional compact product). Thus
\[
 \boxed{\sum_\alpha |d_{i,\alpha}|(1+n_\alpha)^q
      \le C_q(1+\beta)^{r+2}\|g_i\|_\infty^2,\quad
 P_{i,\alpha}=\frac{Y_{i,\alpha}}{\|Y_{i,\alpha}\|_\infty},\quad
 d_{i,\alpha}=c_{i,\alpha}\|Y_{i,\alpha}\|_\infty.}
\]
Here \(g_i=r_i\) or \(W_i\), whose sup norm is at least one by §1. Each \(P_{i,\alpha}\) is an actual bounded local gauge-invariant spin-network polynomial, norm one, supported in the same stencil \(S_i\) (no degree-dependent support expansion). Absolute sup convergence gives the exact equality \(Q_i=\sum d_{i,\alpha}P_{i,\alpha}\) everywhere: its Haar \(L^2\) equality extends by continuity and full support. This is an exact decomposition, not a finite approximation whose tail may add over arbitrary volume.

Consequently a **specific sufficient remaining actual covariance estimate**, much narrower than all bounded marks, is that these normalized local invariant polynomial marks of unpinned true Wilson exterior obey
\[
 |\operatorname{Cov}_\nu(P_{i,\alpha},P_{j,\gamma})|
 \le D_L (1+n_\alpha)^q(1+n_\gamma)^q
       (1+d_{\rm coarse}(U_i,U_j))^{-s},\quad s>3,
\]
for fixed \(q,s\), actual enlarged local tube labels \(U_i,U_j\), \(D_L\) independent volume. Under this unproved input, absolute coefficient summation gives
\[
 \boxed{|\operatorname{Cov}_\nu(Q_i,Q_j)|
 \le C_qD_L(1+\beta)^{2r+4}\|g_i\|_\infty^2\|g_j\|_\infty^2
      (1+d_{\rm coarse}(U_i,U_j))^{-s}.}
\]
This implies the selected pair inequality with appropriately allowed \(K_L\): \(\omega(U_i,U_j)\ge (1+d)^{-s}\), both self weights \(A_i,A_j\ge1\), so it suffices that \(4K_L^4\) exceed the displayed prefactor and that the original \(C_0K_L\delta\le1/2,\ K_L^2 B^2\varepsilon^{g_0-2}=o(1)\) tolerances hold. Polynomial \(L,\beta\) coefficient growth is harmless compared with actual stretched-exponential orientation amplitudes in the stated logarithmic regime, but no arbitrary \(D_L\) assumed admissible.

Likewise, if actual CT holds for these normalized invariant polynomial basis marks with fixed degree factors \(\prod(1+n)^q\), a per-mark constant \(D_L\) and the required tree support kernel, then multilinearity and the same absolute sums give CT for the moment fields with per-mark multiplier \(C_qD_L(1+\beta)^{r+2}\|g_i\|_\infty^2\). This is a conditional reduction of higher connected moment-field cumulants, not evidence that the underlying polynomial CT is true. The input concerns real unconditioned Wilson correlations (the marks are exterior functions, so \(\nu\) covariance/cumulant equals full unpinned Wilson one). No conditional independence increase with distance inferred.

## 3. Sharper actual vMF patch: two local trace invariants and convergent analytic expansion

Where the chosen exterior link meets no selected-link normalizer, its actual conditional law is pure Wilson vMF \(p(q)\propto\exp(\beta h\cdot q)\) with unit designated staple \(w\), \(x=w\cdot q=f_i,\ y=h\cdot q,\ c=h\cdot w\), \(\|h\|\le6\). This is the concrete patch of the accepted repeated-moment nonconstancy result.

Set
\[
 a=h\cdot h\in[0,36],\quad b=(h\cdot w)^2\in[0,36],\quad
 Z(a)=\int_{S^3}e^{\beta\sqrt a\,u}dH,\quad \ell=\log Z.
\]
Both \(a,b\) are actual exterior local gauge invariants: \(a=\sum_{p,p'}h_p\cdot h_{p'}\), and \(h\cdot w=\sum_p h_p\cdot w\), each scalar product trace of a bounded exterior loop (staples have same endpoints, multiply one inverse with the other). These are finite local Wilson-loop polynomial invariants.

Evenness in \(\sqrt a\) makes \(Z(a)\) entire in complex \(a\). Treating \(h\) as a real field parameter and differentiating along \(w\), the actual conditional variance is
\[
 \boxed{v_i=\frac{2\ell'(a)+4b\ell''(a)}{\beta^2}.}
\]
No division by \(a\), so cancellation included. For Ward force \(W=-3x+\beta(c-yx)\) on unit \(S^3\), conditional integration by parts gives
\[
 m_i=E[-\nabla f_i\cdot\nabla W]
 =3-3E x^2+\beta(cE x+E y-2E x^2y).
\]
The normalized field derivatives give
\[
 E x=\frac{2c Z'}{\beta Z},\quad E y=\frac{2aZ'}{\beta Z},\quad
 E x^2=\frac{2Z'+4bZ''}{\beta^2 Z},\quad
 E x^2y=\frac{4aZ''+8bZ''+8abZ'''}{\beta^3Z},
\]
the last from the \(h\)-direction derivative with direction \(h\) fixed at base, of the two \(w\)-derivatives of \(Z(\|h\|^2)\). Thus
\[
\boxed{m_i=3+\frac{2aZ'}Z-\frac{6Z'+8aZ''}{\beta^2Z}
+b\left[\frac{2Z'}Z-\frac{28Z''+16aZ'''}{\beta^2Z}\right].}
\]
At \(a=b=0\), \(Z'(0)=\beta^2/8\) gives \(m_i=9/4\) as required; \(\ell'(0)=\beta^2/8\) gives \(v_i=1/4\). Each moment field is an analytic function \(A(a)+bC(a)\).

An elementary complex neighborhood estimate gives quantitative coefficient control without any unproved Wilson clustering. For complex \(a\) at distance at most \(r_\beta=c_0/(1+\beta)^2\) from a real \(t\in[0,36]\), choose the sign of a square root \(z\) so that \(|z-\sqrt t|\le\sqrt{|a-t|}\) (product of the two signed-root distances is \(|a-t|\)). Then
\[
 Z(a)/Z(t)=E_{\beta\sqrt t} e^{\beta(z-\sqrt t)u},\qquad
 |Z(a)/Z(t)-1|\le e^{\sqrt{c_0}}-1<1/2
\]
for fixed small enough \(c_0\). Thus zero-free simply connected neighborhood, analytic real branch of log. On its half-width disks, Cauchy gives \(|Z^{(k)}/Z|+|\ell^{(k)}|\le C_k r_\beta^{-k}\) for fixed \(k\ge1\) (bound the normalized ratio and its local analytic logarithm relative to the real base). For \(\beta\ge1\), the analytic coefficient functions \(A,C\) above have sup norm \(\le C(1+\beta)^4\) there.

Map \(a\) to \(a/18-1\in[-1,1]\), insert a Bernstein ellipse of parameter \(\rho=1+c r_\beta\) inside the half-width complex neighborhood. Cauchy/Laurent coefficient estimate after \(x=(z+z^{-1})/2\) shows the exact real Chebyshev expansion in bounded polynomial marks
\[
 T_n(a/18-1),\qquad (b/36)T_n(a/18-1)
\]
has coefficients bounded \(C(1+\beta)^4\exp[-c n/(1+\beta)^2]\). These marks are finite-degree polynomials of the two actual local trace invariants, with the exact same star support and sup norm \(\le1\). Thus for any fixed degree exponent \(q\), their weighted absolute coefficient sum \(\le C_q(1+\beta)^{6+2q}\), by the geometric tail sum. As in §2, spatial covariance for only these normalized staple-overlap polynomial marks with degree-polynomial prefactor would suffice for this actual patch moment covariance; it is unproved. No need to truncate polynomial degrees and erroneously sum an approximation error over arbitrary volume.

## 4. Actual unpinned Wilson weak-coupling moment-size estimates, not spatial summability

The sizes of these genuine fields can be bounded uniformly in volume using the true unconditioned Wilson Gibbs law (and thus its actual exterior marginal). Let \(A=\sum_p (1-\chi(U_p))\), \(Z_{\rm W}(\beta)=E_H e^{-\beta A}\), \(F(\beta)=-\log Z_{\rm W}(\beta)\). On the Haar event that every raw link lies within unit S³ geodesic radius \(r=\beta^{-1/2}\le1\) of identity, all plaquette product angle distances \(\le4r\) by triangle inequality, so \(A\le 8r^2 N_p\) (using \(1-\cos t\le t^2/2\)). Each Haar cap mass \(\ge c r^3\) by the S³ volume element. Hence \(Z_{\rm W}(\beta)\ge(c\beta^{-3/2})^{N_e}e^{-8N_p}\). Since \(F\) is concave (\(F''=-\operatorname{Var}_\beta A\)) with \(F(0)=0\), \(F'(\beta)=E_\beta A\le F(\beta)/\beta\). Fixed-dimensional periodic counting gives \(N_e,N_p=O(N_{\rm sites})\). By translation invariance for each plaquette orientation separately (no need isotropic periods), each of its \(N_{\rm sites}\) plaquettes has
\[
 \boxed{E_\mu[1-\chi(U_p)]\le C[1+\log(1+\beta)]/\beta.}
\]
This is a finite-volume actual unpinned energy estimate independent of arbitrary volume and valid weak \(\beta\to\infty\), no assumed covariance gap.

For any exterior site with plaquette trace \(f_i\), including generated-normalizer cases, conditional variance is at most conditional expectation of \((f_i-1)^2\le2(1-f_i)\). Thus \(0\le v_i\le1\) and
\[
 E_\nu v_i\le C[1+\log(1+\beta)]/\beta,\quad
 \|v_i\|_2^2\le E v_i,\quad
 |\operatorname{Cov}_\nu(v_i,v_j)|\le C[1+\log(1+\beta)]/\beta.
\]
The pair bound is genuinely actual and small but **has no distance decay**; summing over arbitrary volume not allowed.

For pure vMF patch Ward field \(m_i\), let \(h=\|h\|u_0,\ \kappa=\beta\|h\|\), angle \(\alpha\) between \(u_0,w\) (at \(h=0\) limit Haar). Conditional axial symmetry and linearity of \(W\) in \(w\) split
\[
 m_i=\cos^2\alpha\, m_\parallel(\kappa)+\sin^2\alpha\,m_\perp(\kappa).
\]
For radial \(w=u_0\), accepted IBP gives \(m_\parallel=1+5E_\kappa t^2\le6\) with \(t=u_0\cdot q\). For \(w\perp u_0\), \(W=-(3+\kappa t)x\), conditional angular variance \(E[x^2|t]=(1-t^2)/3\), so \(m_\perp=\frac13 E_\kappa[(3+\kappa t)^2(1-t^2)]\le C(1+\kappa)\): for \(\kappa\ge1\) use \(\kappa E(1-t^2)=3E t\le3\) (exact one-dimensional Haar IBP), and \(\kappa\le1\) directly bounded. Therefore \(m_i\le C(1+\kappa\sin^2\alpha)\).

For any actual raw link \(q\), designate the staple \(w\) and write \(D_i=\sum_{p\ni i}(1-h_p\cdot q)\), actual six plaquette deficits. Since \(h=\sum h_p\), every \(h_p,w,q\) unit,
\[
 \|h\|\sin^2\alpha\le2(\|h\|-w\cdot h)
 \le2\sum_p(1-w\cdot h_p)
 \le C D_i,
\]
where \(1-w\cdot h_p=|w-h_p|^2/2\le |w-q|^2+|h_p-q|^2\), \(w\) one of six staples. This inequality holds for every link value, including canceled staple limit (left side zero). Thus pointwise actual \(m_i\le C(1+\beta D_i)\), also \(m_i\le C(1+\beta)\) by the previous tangent/radial bounds. Averaging the true full physical Euclidean Gibbs and its exterior marginal gives
\[
 \boxed{E_\nu m_i\le C[1+\log(1+\beta)],\quad
 E_\nu m_i^2\le C(1+\beta)[1+\log(1+\beta)].}
\]
This is sharper weak-coupling size control than a crude \(O(\beta^2)\) variance bound on \(W_i\), purely from actual trace energy and single-site angular structure, but again gives no decay with separation. It applies to pure vMF patches, not automatically exterior links touching an integrated selected normalizer. No probabilistic claim that all staples simultaneously align in arbitrary volume.

## 5. Exact remaining v8 gate

Actual moment fields have bounded local smooth support and an absolutely convergent invariant polynomial expansion with controlled degree-weight norms. In pure patches their two-staple-invariant representation is sharper. Their genuine weak-coupling mean/marginal bounds above are uniform volume, but tiny local variance or energy deficit does not imply summable spatial covariance (accepted structural local ferromagnet obstruction remains relevant). The real unfinished input is summable spatial covariance of the indicated bounded local invariant polynomial marks under the actual unpinned Wilson law, with adequate degree/cutoff prefactors, or a different physical direct estimate. Its proof would close the selected moment-field pair gate; the pair bound alone would not prove all-order CT without corresponding connected estimates. No common physical-time exponential decay, hidden complement, full mass gap or nontrivial continuum construction follows.
