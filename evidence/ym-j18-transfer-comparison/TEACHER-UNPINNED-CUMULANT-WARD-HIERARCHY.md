# JEPA v7 unpinned cumulant problem: exact conditional tree bound and repeated Ward-mark hierarchy

Author: Uncle Ted.

**Provenance:** actual learned teacher problem-only decision [28a24d12ef1c950aa4074b995f3b879a1bd75138](https://github.com/wwwourstudio/Axiom/blob/28a24d12ef1c950aa4074b995f3b879a1bd75138/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v7/teacher-unpinned-cumulant-problem-decision.json), registry 97d6575134b34c869258565aa268c55d40b7068a. Exact target is all-order actual unpinned weak-coupling exterior \(CT(K_L)\) for bounded gauge-invariant coarse path-star network marks, including repeated/overlapping marks, with tree weights \(\omega(U,W)\), summable exponent \(s>3\), volume-uniform constants and prescribed smallness. No technique assigned. This worker independently uses conditional independent-site cumulant combinatorics and exact gauge-invariant Schwinger–Dyson marks. No native Lean, weak-coupling CT proof or physical gap claim.

## 1. Actual unpinned exterior local law and conditional factorization

Use actual pure finite periodic nondegenerate SU(2) Wilson law and independent selected straight-path interiors from [de9be4c](TEACHER-SPATIAL-MARK-STRONG-COUPLING-UNPINNING.md). Exterior \(\xi\) consists of all nonselected raw fine links; **no retained source products pinned**. In the normalized product Haar reference its actual marginal is
\[
 d\nu(\xi)\propto e^{-S_{\rm ext}(\xi)}\prod_{j\ {\rm selected}} Z_j(\xi)\,dH(\xi),
 \quad Z_j(\xi)=\int e^{\beta h_j(\xi)\cdot u}\,dH(u).
\]
Here \(S_{\rm ext}\) is the original plaquette action omitting selected edges, and \(h_j\) is the sum of the six actual staple quaternions (with bounded norm and local dependency). This is exact integration of independently selected raw links, not a source-pin approximation. Each real log factor is smooth, gauge invariant in its total scalar form, bounded-range, bounded incidence, with oscillation and unit derivative size \(O(\beta)\). Thus the actual exterior local interaction graph on raw link coordinates has bounded degree independent volume and \(L\). For a subset of sites with no shared local factor, its conditional law given all remaining coordinates is product (factor separation), even at weak coupling and arbitrary remainder. The same is true of disjoint noninteracting blocks with their own internal conditional distributions. No assertion of *unconditional* independence.

## 2. Exact conditional tree cumulant inequality (all orders, overlap and repetitions)

A general self-contained combinatorial fact applies to the actual conditional laws just described.

Let \(Y_\alpha\) be independent underlying probability coordinates or blocks, \(F_i\) (\(i=1,\dots,n\)) bounded real functions, each measurable in a subfamily \(D_i\). Their dependency graph \(G\) has an edge \(i\,j\) exactly when \(D_i\cap D_j\ne\varnothing\). Repeated marks are distinct index vertices and may have identical support. Then
\[
 \boxed{|\kappa(F_1,\ldots,F_n)|
 \le 2^{n-1}\prod_i\|F_i\|_\infty
 \sum_{T\ {\rm spanning\ tree\ on}\ [n]}
       \prod_{ij\in T}\mathbf1_{D_i\cap D_j\ne\varnothing}.}
\]
For disconnected dependency graph the right side and cumulant both vanish. All constants are independent of dimension of each block, interaction strengths internal to a block, and number of underlying coordinates.

**Proof.** The moment \(m(S)=E\prod_{i\in S}F_i\) factors across connected components of induced \(G[S]\). Introduce formal commuting markers \(t_i\) and finite polynomial
\[
 Z(\mathbf t)=E\prod_i(1+t_i F_i).
\]
Its coefficient of \(t_S\) is \(m(S)\). Factorization means it is exactly a hard-core polymer partition on nonempty connected index subsets \(B\), activity \(m(B)\prod_{i\in B}t_i\); polymers compatible iff disjoint with no dependency edge between them. The squarefree \(t_1\cdots t_n\) coefficient of \(\log Z\) is the actual joint cumulant (higher powers of any \(t_i\) do not affect this coefficient, so \(\prod(1+t_iF_i)\) and \(\exp(\sum t_iF_i)\) give the same one). Expand log formally at zero. The squarefree coefficient groups by partitions \(\pi\) of \([n]\) into connected blocks and is
\[
 \kappa(F_1,\dots,F_n)=\sum_{\pi} u(G/\pi)\prod_{B\in\pi}m(B).
\]
Here \(G/\pi\) is simple block graph, adjacent iff a dependency edge joins the two blocks, and \(u(H)\) is the signed sum \(\sum_{A\subseteq E(H):([q],A)\text{ connected}}(-1)^{|A|}\) for its \(q\) vertices. This standard finite Mayer coefficient follows by expanding the compatibility product \(\prod_{ij}(1-\mathbf 1_{\text{incompatible}})\) into graphs; the exponential formula factors graphs into connected components, hence log leaves connected graphs only. In the squarefree coefficient all blocks disjoint, their order multiplicity cancels the polynomial factorial, giving exactly the displayed partition formula.

For clarity, \(|u(H)|\le t(H)\), number of spanning trees, has an elementary proof. Fix a strict total order on edges and apply Kruskal to each connected spanning edge set. For a fixed output tree \(T\), extra edges that can have been rejected are precisely those larger than every edge on their unique \(T\)-path. Conversely adjoining any subset of those edges keeps Kruskal output \(T\). The signed sum over that class is \((-1)^{q-1}(1-1)^{k_T}\), zero unless no such extra edge, and absolute value at most one. Sum over trees. The singleton case has \(u=t=1\).

Finally \(\sum_\pi t(G/\pi)\le 2^{n-1}t(G)\). For each partition into connected blocks choose deterministic internal spanning tree per block. For each quotient-tree edge choose deterministic original dependency edge connecting its two blocks. Union gives a spanning tree of \(G\) with a distinguished subset of cross-block edges. This encoding is injective: delete the distinguished edges to recover the block partition, then contract blocks to recover the quotient tree. Each original spanning tree has \(2^{n-1}\) choices of distinguished subset. Bound \(|m(B)|\le\prod_{i\in B}\|F_i\|_\infty\) and combine. QED.

Applied conditional on actual exterior remainder \(\zeta\) from §1, this gives the full all-order tree estimate for any bounded marks of the independent conditional blocks; no high-temperature hypothesis. If a mark is allowed also conditioned coordinates, those are fixed parameters in its conditional norm. For blocks supported in fixed local coarse path-star haloes, shared block implies the two corresponding tube networks have a pair of coarse anchors at uniformly bounded distance; its indicator is at most \(C_s\omega(U_i,U_j)\) for fixed \(s>3\). Thus the conditional tree bound has \(K\le2\max(1,C_s)\), even with overlapping/repeated regions, whenever this locality of block labels holds.

**But this is conditional CT, not CT of the actual unpinned exterior.** The exact law of total cumulance is
\[
 \kappa_\nu(F_1,\ldots,F_n)
 =\sum_{\pi\in\Pi_n}
 \kappa_{\nu_\zeta}\big(\kappa(F_i:i\in B\mid\zeta):B\in\pi\big).
\]
To see the identity, take conditional log generating function \(K_\zeta(t)=\log E[\exp(\sum_i t_iF_i)\mid\zeta]\), then \(\log E_\zeta e^{K_\zeta(t)}\), and extract its squarefree coefficient. The inner cumulants are now actual functions of the physical remainder. Their outer cumulants must be controlled; the conditional tree bound gives zero terms for disconnected conditional dependency blocks, not spatial decay of these conditional mean or moment functions. The following actual example identifies exactly why repeated labels in the EVALUATED teacher target matter.

## 3. Gauge-invariant local Ward marks in the actual exterior law

On the full actual unpinned exterior coordinate manifold let \(\varrho\) be the positive smooth Haar density \(\nu\). For a fixed exterior link \(i\) and a smooth real local gauge-invariant function \(f_i\) (for instance normalized trace of an exterior plaquette), define
\[
 Y_i=\nabla_i f_i,\quad D_i=D_{Y_i},\quad
 W_i=L_{\nu,i}f_i=\varrho^{-1}\operatorname{div}_i(\varrho\nabla_i f_i)
             =\Delta_i f_i+\nabla_i\log\varrho\cdot\nabla_i f_i .
\]
Product metric uses the unit \(S^3\) SU(2) group metric. Because every genuine fine vertex gauge transformation is an isometry on each raw link and preserves \(\nu\), the scalar \(W_i\) is gauge invariant (the gradient field transforms equivariantly). It is a bounded local exterior mark with uniformly bounded stencil support: \(\nabla_i\log\varrho\) involves only the actual local Wilson exterior factors and adjacent selected normalizers, derivatives \(O(\beta)\). For the fixed local plaquette trace \(f_i\), \(\|W_i\|_\infty=O(1+\beta)\). Marks lie in fixed path-star haloes when the chosen exterior link/plaquette do, with the required finite stencil enlargement.

Actual conditional Haar divergence identity on site \(i\), given every other exterior coordinate,
\[
 E_\nu[W_i\mid\xi_{\ne i}]=0,\qquad
 E_\nu[W_i H]= -E_\nu[D_i H]
\]
for smooth bounded test \(H\). Thus a single isolated Ward insertion is orthogonal to any remote observable independent of \(i\). The exact all-order connected version for smooth \(F_2,\ldots,F_n\) follows by taking \(H=\exp(\sum_{j\ge2}t_jF_j)\), dividing by its positive real expectation near zero, and differentiating the normalized logarithmic moments:
\[
 \boxed{\kappa_\nu(W_i,F_2,\ldots,F_n)
 =-\sum_{j=2}^n\kappa_\nu(D_iF_j,F_2,\ldots,\widehat{F_j},\ldots,F_n).}
\]
On the right each list has \(n-1\) entries, with a one-entry cumulant just expectation. Derivation: \(E_t W_i=-\sum_j t_j E_t(D_iF_j)\); differentiate once in each \(t_2,\ldots,t_n\) at zero. In particular if every other mark is independent of varied link \(i\), the connected cumulant is exactly zero. This is a genuine local Ward cancellation, not sufficient for repeated insertions.

## 4. Exact repeated-mark reduction to real exterior conditional variance cumulants

Choose \(m\) exterior links \(i_1,\ldots,i_m\) so far separated that no local factor of \(\nu\) meets two of them and each \(W_{i_a}\) depends only on \(i_a\) plus coordinates in the common remainder \(\zeta=\xi_{\{i_1,\dots,i_m\}^c}\). This is possible on large nondegenerate lattices in disjoint local haloes. Given \(\zeta\), the actual links and the \(W_{i_a}\) are independent, centered as above.

Define the true local gauge-invariant conditional variance marks
\[
 m_i(\zeta)=E_\nu[W_i^2\mid\zeta]
           =E_\nu[W_i^2\mid\xi_{\ne i}].
\]
Equality holds as the local conditional law and \(W_i\) do not depend on the other chosen sites. The latter conditional expectation is a bounded function of a local exterior stencil, gauge invariant by true equivariant conditional measure. Conditional integration by parts also gives
\[
 m_i=-E_\nu[D_iW_i\mid\xi_{\ne i}].
\]

Apply the exact law of total cumulance from §2 to the \(2m\) entries with each Ward mark repeated **twice**. An inner conditional cumulant vanishes if it spans two distinct selected sites by independence, or is a singleton by centering. With exactly two copies per site, the only surviving partition is the one into its physical same-site pairs. Thus
\[
 \boxed{\kappa_\nu(W_{i_1},W_{i_1},\ldots,W_{i_m},W_{i_m})
        =\kappa_\nu(m_{i_1},\ldots,m_{i_m}).}
\]
Outer cumulants can be taken under \(\nu\) because all \(m_i\) are remainder functions. In particular
\[
 \kappa_\nu(W_i,W_i,W_j,W_j)=\operatorname{Cov}_\nu(m_i,m_j)
\]
despite \(E W_i=0\), \(E W_j=0\), \(E W_iW_j=0\) and exact single-Ward correlations vanishing at every distant separation. One can also verify the \(m=2\) identity by direct conditional second moments and subtraction of the \(E W_i^2 E W_j^2\) term.

This is an actual reduction of arbitrary-order repeated local Ward cumulants to equally real connected cumulants of local gauge-invariant conditional **force-curvature/variance marks**. It pinpoints why an attempted proof of the teacher's all-order CT via linear Schwinger–Dyson cancellations alone would fail. No claim that the latter cumulants are non-decaying in the actual Wilson exterior; their spatial bound is exactly additional physical information.

## 5. Actual explicit nonconstant local conditional variance (pure-staple patch)

To check that this hierarchy does not merely yield identically constant marks, choose an exterior free link \(i\) whose incident plaquettes meet no selected link (and thus no selected normalizer involves \(i\)). Such patches can be chosen in a fixed enlarged path-star halo, e.g. a nearby parallel spatial link a fixed number of fine time steps from the time-zero selected paths, on nondegenerate periodic volume with sufficient temporal extent. The entire local stencil remains exterior. There the actual \(\nu\) link conditional is exactly raw Wilson vMF
\[
 \nu(dq\mid\xi_{\ne i})\propto e^{\beta h\cdot q}dH(q),\quad h=\sum_{p\ni i}h_p,\quad |h|\le6.
\]
Each staple quaternion orientation is chosen so plaquette trace equals \(h_p\cdot q\). Take \(f_i(q)=v\cdot q\) the trace of one designated plaquette, \(v\) its unit staple. As a function of \(q\), \(v\) is fixed when conditioning. In the actual exterior configurations where \(h\) is parallel to \(v\) with \(h=(\kappa/\beta)v\), \(\kappa\ge0\), write \(x=v\cdot q\). The conditional Haar coordinate density is proportional to \((1-x^2)^{1/2}e^{\kappa x}\), and on the unit sphere \(\Delta x=-3x,\ |\nabla x|^2=1-x^2\). Therefore the invariant local Ward mark is
\[
 W_i=-3x+\kappa(1-x^2),\quad E_\kappa W_i=0.
\]
Conditional integration by parts gives the exact moment formula
\[
 m_i=E_\kappa W_i^2
    =E_\kappa[(3+2\kappa x)(1-x^2)]
    =1+5E_\kappa x^2.
\]
For the last equality integrate the derivative of \(x(1-x^2)^{3/2}e^{\kappa x}\) over \((-1,1)\); boundary terms zero, giving \(\kappa E_\kappa[x(1-x^2)]=4E_\kappa x^2-1\). At \(\kappa=0\) Haar isotropy gives \(E x^2=1/4,\ m_i=9/4\). For \(\kappa>0\), distribution of \(|x|\) is tilted by \(\cosh(\kappa|x|)\); its logarithmic derivative \(|x|\tanh(\kappa|x|)\) and \(x^2\) strictly increase on \((0,1)\), giving strictly positive derivative of \(E_\kappa x^2\) by the two-independent-sample covariance identity. Thus \(m_i>9/4\) for every \(\kappa>0\) (and tends to 6 as \(\kappa\to\infty\), although no asymptotic field distribution assumption needed).

Both configurations are genuinely admissible exterior neighborhoods of actual Wilson law: the six opposite parallel links of the six incident plaquettes are distinct on a nondegenerate periodic lattice; with transverse sides fixed identity their staple products can be independently chosen. Fix designated staple \(v\), choose three \(+v\), three \(-v\) for cancellation \(h=0\); choose all \(+v\) for \(h=6v\), \(\kappa=6\beta>0\). Every such exterior value has positive smooth density, and by continuity neighborhoods give distinct \(m_i\) values, so this is a nonconstant local gauge-invariant physical conditional moment. This is **not** a bound on probability of those values uniformly in \(\beta,V\), not a lower long-range covariance and not an actual failure of CT.

## 6. Outcome for the exact v7 target

A genuine conditional tree cumulant inequality uniform in coupling and volume is available on independent actual exterior block fibers. Unconditioning necessarily introduces cumulants of conditional mean/moment functions. Exact gauge-invariant Ward cancellation does not remove them: even moments of repeated local centered Ward marks give the full connected hierarchy of nonconstant actual conditional force-variance marks. Any proof of the requested \(CT(K_L)\) via conditional factorization or single-mark Ward identities must control those *actual* exterior moment correlations (or supply another physical meeting estimate). The accepted strong-coupling fixed-pin theorem remains valid, but neither these identities nor the conditional CT theorem proves the all-order weak-coupling unpinned tree estimate. No actual uniform physical decay, full retained direct bound or mass gap/continuum claim.
