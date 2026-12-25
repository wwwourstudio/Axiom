# Independent successor worker: actual exterior mean-force derivatives and relative denominator reduction

Author: Uncle Ted.

**Provenance:** independent sibling execution of the actual learned teacher's successor problem selected from preregistration 1920e09c41f9a0425ae562609f8c500d43b65fb1: “Need independent actual exterior force mean covariance / full denominator comparison (or other full physical retained gap criterion).” Inherited exact conditional path force-class result [bef6238](R-FORCE-AT-PATH-CONDITIONAL-FORCE-CLASS.md), §7. No proof technique was prescribed; this is an independent analytic worker attempt. No native Lean or full gap claim.

## 1. Actual conditional path setup and safe amplification parameters

Use actual finite nondegenerate periodic SU(2) Wilson geometry of the inherited proof, selected contiguous independent fine interiors of each coarse retained source path, \(m_c=L-O(1)\), exterior \(\xi\) all nonselected links, and pinned endpoints \(V\). All selected fine links are independent given \(\xi\). For path \(c\), write selected raw link factors
\[
p_j(u;\xi)=\frac{\exp(\beta h_j(\xi)\cdot u)}{Z_j(\xi)},\qquad |h_j|\le 6,
\]
where each staple is unit quaternion and each product contains only exterior variables. Exact conditional endpoint Haar density
\[
q_c(V_c\mid\xi)=Q_c(A_c^{-1}V_c B_c^{-1};\xi),\quad
Q_c=p_1*\cdots *p_{m_c},
\]
with fixed exterior initial/final segment multipliers \(A_c,B_c\). The noncentral raw vMF factors are normalized smooth densities even at zero staple \(h_j=0\); no derivative through a singular chosen center is needed.

Use the inherited uniform amplification for independent raw vMF factors with strength \(\le6\beta\) and arbitrary centers. Take one safe bound \(\eta=\eta(L,\beta)\) for
\[
\|p_i*\cdots *p_{i+r-1}-1\|_\infty\le\eta
\quad\text{for any contiguous unaffected run of length }r\ge\lfloor (L-r_0)/4\rfloor.
\]
Here convolution of arbitrary extra probability densities does not increase the sup norm of a centered function; under \(\beta=O(\log L)\), the same proved path amplification at length comparable to \(L\) gives \(\eta\le\operatorname{poly}(1+\beta)\exp[-L^{1-o(1)}]\). Assume \(L\) sufficiently large that \(\eta\le1/2\) and the inherited relative denominator hypotheses hold. Constants below are independent of exterior, retained \(V\), number of coarse paths and spatial volume. All density claims concern the actual path conditional laws.

For unit source direction \(X_c\) in the group left frame, define selected-normalization force \(F_c\), and its conditional mean
\[
r_{X_c}(\xi,V_c)=\mathbb E[F_c\mid\xi,V_c]
=-D_{X_c}\log q_c(V_c\mid\xi).
\]
For a collective direction \(X\), let \(F_X^{sel}\) be the selected-only spread lift and \(r_X=\sum_c r_{X_c}\). This lift gives the true endpoint derivative and observed physical score; it need not equal the original all-link spread force pointwise.

## 2. Relative bound on exterior mean by actual conditional path denominator

Fix \((\xi,V)\) and one path. The inherited center-prefix change of variables shows the endpoint density is a central convolution of factors of strengths \(\kappa_j=\beta|h_j|\in[0,6\beta]\), up to exterior translations. Denote \(\kappa_*=\min_j\kappa_j\), \(W=\sum_j\kappa_j^2/(1+\kappa_j)\). For the actual selected normalized path force, the inherited lower bound gives
\[
D_c=\sum_{j=1}^{m_c-1}\mathbb E\operatorname{Var}(F_c\mid\text{all other path prefixes},\xi,V_c)
\ge c_0 W/[m_c^2(1+2\kappa_{\max})^2]\,\|X_c\|^2.
\]
No lower bound on individual \(\kappa_j\) is required.

Central factors commute under convolution. Move the factor of minimal \(\kappa_*\) to the first position; a unit left endpoint derivative acts on it. The derivative integrates to zero, its \(L^1\) norm is at most \(\kappa_*\), and the convolution of remaining factors differs from Haar by at most \(\eta\). (The centered remaining sequence has length \(m_c-1\), and the same uniform amplification holds.) Therefore
\[
\|Dq_c\|_\infty\le\eta\kappa_*,\qquad
|r_{X_c}|^2\le 4\eta^2\kappa_*^2\|X_c\|^2.
\]
If \(\kappa_*=0\), \(q_c=1\) exactly and the conclusion is trivial. Also \(m_c\kappa_*^2\le\sum_j\kappa_j^2\le(1+\kappa_{\max})W\). Combining gives the **pointwise relative residual-mean estimate**
\[
\boxed{|r_{X_c}(\xi,V_c)|^2\le C\,\eta^2 L(1+\beta)^3 D_c(\xi,V_c).}
\]

This controls the conditional mean relative to the actual path denominator even as all strengths approach zero; an absolute near-Haar score estimate by itself did not do this. It is not yet a collective exterior covariance estimate.

For \(X\) supported on at most \(M\) paths, Cauchy and law of total variance imply
\[
\operatorname{Var}_{\xi|V}(r_X)
\le \mathbb E_{\xi|V}|\sum_c r_{X_c}|^2
\le C M\eta^2 L(1+\beta)^3 \sum_c \mathbb E_{\xi|V}D_c.
\]
Each selected interior prefix coordinate in the actual full fixed-endpoint fiber changes only two adjacent selected raw links and leaves exterior unchanged. Conditional on all other full fiber coordinates it has exactly the relevant path-prefix conditional law. The other path forces are fixed. Thus the sum on the right is part of the actual **full fiber single-coordinate variance denominator for the selected-lift force** \(D_{\rm full}(F_X^{sel})\). Combining accepted within-path ratio with this exterior estimate,
\[
\boxed{\operatorname{Var}_{\mu_V}F_X^{sel}\le
C[(1+\beta)^2+M\eta^2 L(1+\beta)^3]D_{\rm full}(F_X^{sel}).}
\]
In particular at \(\beta=O(\log L)\) (and \(\beta\ge1\)), this is the requested order \(o(L/\beta^2)\) for selected-lift force classes with support \(M\) satisfying \(M\eta^2(1+\beta)^5\to0\). It permits extremely large support, but does not cover all arbitrary spatial volumes at each fixed cutoff. It does not compare the original all-link spread force denominator, whose extra exterior deterministic terms require separate control. The selected-lift derivative is exact for actual marginal/observed-channel identities.

## 3. Actual mixed residual derivative with respect to exterior links

A stronger direct route avoids a factor \(M\) at the level of the exterior single-coordinate denominator. In the **raw**, noncentral vMF factor representation, let \(D_z\) vary one exterior fine link along a unit group tangent direction; each selected staple term involving it is a product of unit quaternions with one occurrence of that link or its inverse. Wilson plaquettes in the nondegenerate geometry have distinct links, so this derivative has Euclidean norm at most 1 per staple. Uniform bound \(|D_z h_j|\le6\) suffices. Write \(S_j(u)=\beta h_j\cdot u\). For left or right unit group derivatives \(D_u\),
\[
|D_z S_j|,\ |D_u S_j|,\ |D_zD_u S_j|,\ |D_u^2S_j|\le6\beta.
\]
The latter group second derivative along a unit quaternion geodesic uses \(X^2=-1\); bilinear second derivatives in two fixed left/right unit directions are equally bounded by products of unit generators, with a universal constant if frames vary.

Normalized density derivatives (Haar \(L^1\) norms) hence obey
\[
\|D_zp_j\|_1\le12\beta,\quad
\|D_up_j\|_1\le6\beta,\quad
\|D_zD_up_j\|_1\le72\beta^2+6\beta,\quad
\|D_u^2p_j\|_1\le36\beta^2+6\beta.
\]
Indeed \(D_zp_j=p_j(D_zS_j-\mathbb E_{p_j}D_zS_j)\), \(D_up_j=p_jD_uS_j\); differentiate these formulas, or the latter once by \(D_z\), and use normalization. No singular \(\partial_z\kappa_j\) or center derivative occurs. Every differentiated factor above has Haar mean zero, since group derivatives integrate to zero and normalized density derivatives integrate to zero.

On the ordered (possibly noncentral) convolution \(Q_c\), a left endpoint derivative acts on the first factor, a right endpoint derivative on the last. Exterior differentiation is a finite sum over affected factors. The number of factors hit by a fixed exterior link is at most the number of other links in its incident plaquettes (at most \(6\cdot3\)); this remains independent of \(L\) and volume. In every term for \(D_z Q_c\), \(D_u Q_c\), \(D_zD_u Q_c\), or two endpoint derivatives, at most two factors are differentiated. Even if they lie at arbitrary positions, the remaining ordered list contains an untouched contiguous run of length at least \(\lfloor m_c/4\rfloor\) for \(m_c\) sufficiently large. Replace its convolution by Haar plus centered remainder with sup norm \(\le\eta\). The term with Haar vanishes: the ordered convolution includes a mean-zero differentiated factor, and convolution with normalized Haar on either side preserves only mass. The remaining term is bounded by Young's inequality, multiplying the displayed \(L^1\) derivative bounds, the untouched run's sup norm \(\eta\), and the other probability factors' unit \(L^1\) norms. Consequently
\[
\|D_z Q_c\|_\infty+\|D_u Q_c\|_\infty\le C(1+\beta)\eta,\qquad
\|D_zD_u Q_c\|_\infty+\|D_uD_vQ_c\|_\infty
\le C(1+\beta)^2\eta
\]
for every fixed pair of unit endpoint/exterior directions (left/right as appropriate).

The fixed exterior initial/final path multipliers \(A_c,B_c\) consist of \(O(1)\) unselected links; an exterior derivative in them produces a left or right group derivative of \(Q_c\), and may differentiate the conjugated generator of the first endpoint direction. Quaternion adjoint rotations are isometries and their derivative in a unit group direction has norm at most 2. The preceding first/second derivative bounds therefore also give the same orders for actual \(q_c(V_c\mid\xi)\) at fixed source \(V_c\). As \(q_c\ge1-\eta\ge1/2\), the normalized log derivative formula implies

\[
\boxed{|D_zr_{X_c}(\xi,V_c)|\le C(1+\beta)^2\eta\,\|X_c\|.}
\]

This is an exact derivative of the actual exterior mean force, not the previously bounded derivative of the full fine spread force. It remains valid at vanishing or canceling staples. The support \(N_c\) is the path's fine plaquette-star exterior plus fixed segments, of cardinality \(\le C_1 L\). A given exterior fine link belongs to at most \(C_2\) such path supports because incidence is bounded, selected edges are disjoint, and fixed segment links are disjoint; constants independent of volume.

## 4. Volume-free exterior force denominator and exact remaining requirement

For arbitrary collective unit direction \(X\), the conditional residual is \(r_X=\sum_c r_{X_c}\), now a smooth function of *all* exterior coordinates at fixed retained \(V\). For a unit exterior coordinate direction,
\[
|D_zr_X|\le C(1+\beta)^2\eta\sum_{c:z\in N_c}\|X_c\|.
\]
By bounded incidence and Cauchy, summing squared intrinsic \(S^3\) coordinate gradient norms over all exterior links gives
\[
\boxed{\sum_z\|\nabla_zr_X\|^2\le C L(1+\beta)^4\eta^2\sum_c\|X_c\|^2.}
\]
The bound is pointwise in actual pinned exterior and volume-free. In particular under the **actual exterior posterior** \(\nu(d\xi|V)\propto\prod_c q_c(V_c|\xi)\nu(d\xi)\), consider the exterior single-site heat-bath denominator
\[
D_{\rm ext}(r_X)=\sum_z\mathbb E_{\nu(\cdot|V)}\operatorname{Var}(r_X\mid\xi_{\ne z},V).
\]
There is no need to assume the posterior exterior single-site density is vMF. The geodesic diameter of a unit \(S^3\) is \(\pi\); the range of a function in its coordinate is bounded by \(\pi\) times its supremum coordinate gradient, and variance under any probability law is at most one quarter its squared range. Use the separate deterministic per-coordinate bound from above before summing; it does not depend on the pinned configuration. Thus

\[
\boxed{D_{\rm ext}(r_X)\le C L(1+\beta)^4\eta^2\|X\|^2.}
\]

This is a true uniform bound on the exterior denominator of the actual residual score, despite arbitrarily large spatial volume. It is not a proof of an upper bound on its collective variance. But it identifies a very weak sufficient remaining estimate: for this actual residual score class only,
\[
\operatorname{Var}_{\nu(\cdot|V)}(r_X)\le C_{\rm ext}(L,\beta)D_{\rm ext}(r_X)
\quad\text{uniformly all }V,\text{ spatial volumes},
\qquad C_{\rm ext} L(1+\beta)^4\eta^2=o(1).
\]
Because \(\eta\) is stretched-exponentially small, the permissible \(C_{\rm ext}\) can be vastly worse than the originally requested full force ratio \(o(L/\beta^2)\): any polynomial in \(L,\beta\), or even suitable sub-stretched-exponential growth, would suffice. This criterion concerns only the actual smooth residual means \(r_X\) and actual posterior exterior heat-bath denominators, not all observables of the fine Wilson state.

If this residual inequality held, inherited within-path covariance \(O(\beta/L+\text{small})\) and the law of total variance would give volume-uniform selected-lift covariance \(o(1)\). The selected-lift endpoint score is exactly the observed conditional score; it also supplies the marginal Hessian identity. The previous spread/selected difference is a volume-free fiber derivative, so direct covariance/retained-channel comparisons could proceed. The independent physical hidden-mode recovery, actual common all-time decay and continuum existence still require their own inputs. No original spread-force denominator claim follows from the selected-lift ratio alone.

The obstruction in [the independent teacher sibling gauge-cycle note](TEACHER-FORCE-SIBLING-GAUGE-CYCLE-COVARIANCE.md) still applies: tiny independent conditional path response and exact gauge symmetry cannot alone control posterior exterior covariance uniformly in volume. One must prove a force-specific exterior influence/AT bound or other genuine physical decay estimate; local denominator upper bound is not an AT inequality and cannot remove long-range latent alignment. This is a new exact relative/derivative reduction, not a proof or counterexample to actual Wilson weak-coupling mass gap.
