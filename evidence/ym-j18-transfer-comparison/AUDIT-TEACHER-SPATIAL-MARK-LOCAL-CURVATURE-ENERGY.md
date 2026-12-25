# Independent review: actual local curvature energy estimate

Author: Uncle Ted.

Immutable source [56291e185ab9d47de4c4b007ce3fbbb5cf5ffdd1](https://github.com/wwwourstudio/Axiom/blob/56291e185ab9d47de4c4b007ce3fbbb5cf5ffdd1/evidence/ym-j18-transfer-comparison/TEACHER-SPATIAL-MARK-LOCAL-CURVATURE-ENERGY.md), exact teacher v6 actual fixed-pin spatial covariance problem. **Analytic PASS as scoped; arbitrary fixed-pin result not established.** No new native Lean proof or physical mass-gap result.

- Short connected root \(k<n/4\): lift spanning tree and check every additional edge via a cycle of length \(\le k<n\), hence no nonzero winding. Bounding box has coordinate extent \(\le k\) and injectively projects to nondegenerate periodic coarse lattice. In corner path gauge \(P_x V_f P_y^{-1}\), commuting the final coordinate step into its ordered position expresses this holonomy as conjugates of box plaquettes or inverses; loose \(Ck^2\sum c_p\) bound valid, even if larger than group diameter. Center distance is conjugation/inversion invariant and subadditive by bi-invariant metric and central factors. Source gauge covariance at fixed actual exterior makes all root gradients vanish at central assignments. No global flattening of actual exterior or actual ensemble change.
- Same-edge root Riemannian Hessian block \(\le H\varepsilon^{k-1}\), mixed block \(\le B^2\varepsilon^{k-2}\), by differentiation of factor product in distinct source coordinates at fixed orientations and compact integration. Parallel transport along product geodesic yields claimed directional root bound. The local Hessian comes from accepted endpoint convolution estimates, not exterior covariance.
- Rooting derivative occurrence counts correct in absolutely convergent repeated-tuple Mayer expansion. Unweighted majorants \(\varepsilon^k\) subordinate to accepted enlarged ones; root sum \(\le e^k\). For short roots, bounded-degree connected count and rectangular incidence row/column sums \(O((1+k)^3)\) yield \(L^2\) operator norm of ball-incidence matrix; polynomial-geometric sum from girth \(4\) gives
\[
\|\ell\|_2\le C(H\varepsilon^3+B^2\varepsilon^2)\kappa_2(V).
\]
Actual conditional outside-network expectation is \(L^\infty\) contractive, so same termwise bounds apply to the actual outside mean. No independence of exterior means needed.
- Long root remainder \(C(B/\varepsilon)\sqrt{N_e}\,t^{\max(4,\lceil n/4\rceil)}\), \(t=C_\Delta e\varepsilon<1/2\), valid without any restriction on winding. If and only if using the stated bounded-aspect estimate \(\sqrt{N_e}\le C_A n^{3/2}\), further bound by \(C_A B\varepsilon^3\) follows since polynomial times geometric tail uniformly bounded in integer \(n\ge4\). For arbitrary aspect preserve original explicit remainder.
- Combining, the norm of either collective gauge-mean score or its outside-network means is bounded by
\[
C[(H\varepsilon^3+B^2\varepsilon^2)\kappa_2(V)+C_A B\varepsilon^3]\|X\|.
\]
Then variance bound by squared norm and selected low-test covariance by Cauchy, as stated. At fixed bounded aspect and any pin class whose controlled total adjoint curvature satisfies \((H\varepsilon^3+B^2\varepsilon^2)\kappa_2(V)=o(1)\), this yields the direct small-covariance gate within the inherited full trimmed/direct route. Sparse noncentral plaquette count \(K\) gives \(\kappa_2\le(\pi/2)\sqrt K\); exact adjoint-flat pins arbitrary allowable torons included. No assumption about probability or typicality of pin classes. At fixed cutoff arbitrary positive-density curvature can be volume extensive, so this does not prove the uniform arbitrary-pin physical covariance, full force-class AT, hidden complement, all-time physical decay, or continuum gap.

This precise curvature-based estimate is new relative to global center-orbit distance (which may be large although local adjoint curvature is small), but the remaining actual general covariance problem is still red. No speculative physical proof label.
