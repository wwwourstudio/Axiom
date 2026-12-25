# Teacher-selected gauge-invariant exterior mean: low-test energy and connected-cycle network centering

Author: Uncle Ted.

**Provenance:** independent sibling on the actual learned predictive teacher's problem-only selection, frozen registry [8211f52e0ad1752d6dd680632a425111701987b2](https://github.com/wwwourstudio/Axiom/blob/8211f52e0ad1752d6dd680632a425111701987b2/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v4/problem-registry.json), [exact decision](https://github.com/wwwourstudio/Axiom/blob/main/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v4/teacher-cycle-mean-problem-decision.json). The directive concerns actual gauge-invariant exterior mean scores against gauge-averaged extremely-low exterior modes, uniformly fixed pins and arbitrary volumes. No technique assigned. This independent analytical attempt combines actual conditional gauge orientation energy, an absolutely convergent *orientation-only* polymer expansion, and genuine conditional local tube-network Poincaré. No new native Lean proof, solved covariance or gap claim.

## 1. Exact augmentation and gauge-averaged low tests still have low Dirichlet energy

Use the accepted full trimmed all-path setup of [6dfd764](TEACHER-LOW-EXTERIOR-GAUGE-ORIENTATION-PROJECTION.md): pure finite periodic SU(2) Wilson, actual selected noninteracting interiors of independent straight source paths, all other raw links exterior \(\xi\), actual unpinned exterior marginal \(\nu\), source retained pins \(V\). Exact conditional row factors \(q_e(V_e|\xi)\), independent given exterior before pin, obey
\[
|\log q_e|\le\delta,\quad |q_e-1|\le\varepsilon=e^\delta-1,\quad
\|D_{V_e}q_e\|\le B=e^\delta G,
\]
with \(G=\sup\|\nabla_{V_e}\log q_e\|\) tending to zero and \(\delta,\varepsilon\) stretched-exponentially small in the inherited amplification regime \(\beta=O(\log L)\), \(\beta\ge1\). Let \(\eta\) be the safe analogous small bound from actual untouched contiguous-run amplifications for derivatives, as in [adbc213](TEACHER-FORCE-SUCCESSOR-EXTERIOR-RELATIVE-DERIVATIVE.md) and [26116f4](TEACHER-EXTERIOR-FORCE-LOW-MODE-DECOMPOSITION.md); it also decays stretched-exponentially. Let \(g_x\) be independent coarse vertex Haar orientation variables. At fixed \(V\),
\[
Q(g,\xi,V)=\prod_e q_e(g_x^{-1}V_e g_y|\xi),\quad
Z_\xi(V)=\int Q\,dg,\quad
d\mathcal M(\xi,g)=p(V)^{-1}Q\,d\nu(\xi)\,dg.
\]
Then \(\bar\rho_V=p(V)^{-1}Z_\xi(V)\nu\) is the \(\xi\)-marginal, \(\pi_g^{\xi,V}=Q\,dg/Z_\xi\) the actual conditional orientation law, and pushforward \(\xi'=g\xi\) gives the true pinned exterior posterior \(\rho_V\). All are actual, no extra selection of inactive coarse pins in this full trimmed route.

For an exterior low test \(\psi\) of cutoff \(\lambda_*>0\) in the actual auxiliary diffusion \(A_V\) of \(\rho_V\), set
\[
\bar\psi(\xi)=E_{\pi_g}\psi(g\xi).
\]
One may first project onto the internal fine-gauge invariant subspace as in the accepted argument; this does not increase original energy or norm or change pairing with the invariant score. The actual orientation conditional variance estimate previously proved is
\[
E_{\bar\rho}\operatorname{Var}_{\pi_g}\psi(g\xi)\le C\lambda_*\|\psi\|_{L^2(\rho)}^2.
\]
We show a stronger **energy** statement for this gauge-averaged function in the gauge-averaged posterior itself.

At every fixed \(\xi\), for any raw exterior tangent direction \(Y=(Y_z)\), differentiate the true conditional orientation expectation:
\[
D_Y\bar\psi=E_{\pi_g}D_Y[\psi(g\xi)]
+\operatorname{Cov}_{\pi_g}(\psi(g\xi),s_Y),\quad
s_Y=D_Y\log Q.
\]
Finite low eigenspaces of the smooth positive compact weighted diffusion consist of smooth functions; differentiation under finite compact integrals valid. Complex tests handled by real/imaginary or conjugated Hilbert pairings. For fixed \(g\), raw gauge action is a product isometry on exterior group variables, so Jensen and exact pushforward bound the integrated squared norm of the first gradient vector by \(E_{\rho}\|\nabla\psi\|^2\le\lambda_*\|\psi\|_2^2\).

For the second vector, \(D_{Y_z}\log q_e(W|\xi)\) vanishes outside exterior path-star support \(N_e\), with \(|N_e|\le C L\) and any raw exterior coordinate belongs to \(O(1)\) such supports. The inherited actual convolution derivative bound gives \(|D_{Y_z}\log q_e(W|\xi)|\le C\beta\eta\,\|Y_z\|\), uniformly all endpoint values \(W\), including gauge-rotated endpoints; fixed trimmed multipliers add bounded directions and preserve this order. As a function of \(g\), this term depends only on the two endpoint gauges of \(e\). Thus varying \(g_x\) in \(s_Y\) changes at most the incident-edge terms, with oscillation at most
\[
 C\beta\eta\sum_{e\ni x}\sum_{z\in N_e}\|Y_z\|.
\]
The actual orientation nearest-neighbor weak-factor heat-bath variance bound from 6dfd764 has constant \((1-\theta)^{-1}\) with \(\theta=O(\delta)<1/2\) for large \(L\). Squaring the displayed oscillation, applying Cauchy to at most \(CL\) terms per gauge vertex and using bounded incidence after summing vertices gives
\[
\operatorname{Var}_{\pi_g}(s_Y)\le C L\beta^2\eta^2\|Y\|^2.
\]
Taking supremum over unit \(Y\) controls the whole second gradient vector by covariance Cauchy:
\[
\|(\operatorname{Cov}_{\pi_g}(\psi(g\xi),D_z\log Q))_z\|^2
 \le C L\beta^2\eta^2\operatorname{Var}_{\pi_g}\psi(g\xi).
\]
In the complex case a harmless factor 2 accounts for real/imaginary parts of the vector. Thus
\[
\boxed{\int\|\nabla\bar\psi\|^2\,d\bar\rho
\le C(1+L\beta^2\eta^2)\lambda_*\|\psi\|_{L^2(\rho)}^2.}
\]
This is a genuine gauge-averaged low-test Dirichlet estimate, uniform fixed retained \(V\), cutoff/volume as stated, not just a norm bound or an averaged-over-pins assertion. It does not say \(\bar\psi\) is an eigenvector or prove a gap of the gauge-averaged physical exterior law.

## 2. Exact convergent orientation-polymer expansion with derivative incidence bound

**Only integrate orientations at fixed exterior**, not physical exterior variables. Put \(\phi_e=q_e(g_x^{-1}V_e g_y|\xi)-1\). As in 6dfd764, expanding the finite product and integrating \(g\) gives the hard-core polymer partition \(Z_\xi\) on connected nonempty coarse edge sets \(\gamma\) with no degree-one vertex. A leaf integrates to zero by Haar normalization; disjoint vertex components factor exactly at fixed \(\xi\). Two polymers incompatible when sharing a vertex (including self-incompatibility). Activity \(z_\gamma=\int\prod_{e\in\gamma}\phi_e dg\) satisfies
\[
|z_\gamma|\le\varepsilon^{|\gamma|},\qquad
|D_{X_e}z_\gamma|\le B\varepsilon^{|\gamma|-1}\|X_e\|\mathbf1_{e\in\gamma}.
\]
Each is gauge invariant in exterior \(\xi\) and depends only on the union of its path exterior stars. Derivatives in \(V\) preserve exterior gauge invariance. Graph maximum degree bounded by a lattice constant, girth \(g_0\ge4\) for the stated nondegenerate coarse cubic mesh (use actual girth otherwise). Any nonempty leafless connected polymer has size at least \(g_0\). The number of connected edge sets of size \(s\) containing a given edge or incident vertex is at most \(C_\Delta^s\), by encoding a rooted spanning-tree depth-first traversal in the bounded-degree line graph.

Use the original Kotecký–Preiss criterion and the repeated-tuple absolute derivative version recorded in [Fernández–Procacci, arXiv:math-ph/0605041, equations (2.7), (2.10), (2.12)–(2.15)](https://arxiv.org/pdf/math-ph/0605041), with the original [Kotecký–Preiss 1986 theorem](https://www.math.ucla.edu/~biskup/290k.1.24w/PDFs/Kotecky-Preiss.pdf). Here is the exact instantiation and marking bound, so no physical mixing is hidden in this use of the theorem.

Let \(\tau=\tfrac12\log(1/\varepsilon)\) (if \(\varepsilon=0\) force trivial), \(\rho_\gamma=\varepsilon^{|\gamma|}e^{\tau|\gamma|}=(\sqrt\varepsilon)^{|\gamma|}\), and \(a_\gamma=|\gamma|\). The incompatibility sum \(\sum_{\gamma'\not\sim\gamma}\rho_{\gamma'}e^{a_{\gamma'}}\le|\gamma|\cdot C\sum_{s\ge g_0}(C_\Delta e\sqrt\varepsilon)^s\le a_\gamma\) for large \(L\). Thus the usual connected Mayer expansion for \(\log Z_\xi\) and its rooted derivative series converge absolutely with these enlarged majorants; for root \(\gamma_0\), the absolute rooted derivative sum \(\Pi_{\gamma_0}(\rho)\) is at most \(e^{|\gamma_0|}\).

In the unrooted ordered tuple expansion, write a cluster of \(n\) polymers as \(\Gamma=(\gamma_1,\dots,\gamma_n)\) (repetition allowed), incompatibility graph connected, coefficient \(u(\Gamma)\) the signed connected graph sum. Each log term is \(u(\Gamma)\prod_j z_{\gamma_j}/n!\). Differentiate one factor \(j\) with respect to one edge \(e\in\gamma_j\). Denote this signed differentiated term by \(T=(\Gamma,j,e)\), taking the source direction to be unit in \(X_e\)'s direction and multiplying \(\|X_e\|\) separately. Its absolute supremum bound, independent of configuration,
\[
 b_T=(B/\varepsilon)|u(\Gamma)|\varepsilon^{K}/n!,
 \qquad K=\sum_{j=1}^n|\gamma_j|.
\]
(Uniform enlargement proves termwise differentiation to the actual endpoint force; no optimization of weights assumed.) Its exterior support lies in the union of path stars indexed by the distinct coarse edges in the connected union of \(\Gamma\). Call this union \(U(\Gamma)\), of size at most \(K\).

Two useful *weighted* absolute sums, uniform arbitrary volume:

- For fixed marked edge \(e\), reroot the differentiated factor as \(\gamma_0\ni e\). Summing \(b_T e^{\tau K}\) over terms with this marked edge is at most
\[
 (B/\varepsilon)\sum_{\gamma_0\ni e}\rho_{\gamma_0}\Pi_{\gamma_0}(\rho)
 \le C B\varepsilon^{g_0/2-1}=:A.
\]
The ordered-tuple \(n\) choices of root account for the \(n!\) denominator, giving the conventional rooted derivative expansion.

- For fixed coarse edge \(f\), sum *all* marks whose union \(U(\Gamma)\) contains \(f\). Each tuple has exactly \(\sum_j|\gamma_j|=K\) marked edge occurrences; with one more factor \(K e^{C\beta K}\), the multiplicity contributes at most \(K^2e^{C\beta K}\). For any fixed \(C\) and large \(L\), this is \(\le e^{\tau K}\) since \(\tau/\beta\to\infty\). Bound the indicator of \(f\) belonging to the union by the sum over polymer occurrences containing \(f\), then reroot there by symmetry. It follows that
\[
 \sum_{T:f\in U(\Gamma)} b_T K e^{C\beta K}\le A
\]
(up to harmless uniform constants in \(A\)). This removes the volume/cardinality factor from local incidence even at all cluster sizes.

These are absolute orientation-cluster derivative estimates. No convergence of a cluster expansion after integrating the actual correlated exterior has been used; the structural latent orientation countermodel is not contradicted.

## 3. Actual conditional tube-network Poincaré in \(\bar\rho_V\)

For each connected cluster union \(U\), take \(B_U\) as the union of fixed-width fine exterior tubes around its distinct coarse paths, wide enough to contain all external dependency stars and endpoint segments. Then \(B_U\) contains all coordinates on which its mark \(T\) depends. There are at most \(C K L\) exterior free raw links there. For fixed fine exterior coordinate \(z\), membership in \(B_U\) implies that \(U\) contains one of a bounded number of coarse paths with a tube at that coordinate. The regular coarse mesh ensures different straight path interiors separated by distance \(\gg1\) except collars at shared coarse vertices; use a sufficiently wide fixed endpoint collar for any local action stencil. This argument assumes the same nondegenerate geometry as previous actual path and tube notes.

Before orientation averaging, true unpinned exterior marginal \(\nu\) has density given by local Wilson factors with no selected link, multiplied by local normalizers of selected raw links. Each factor is of fixed fine range, real log oscillation \(O(\beta)\), bounded incidence. In the gauge-averaged posterior \(\bar\rho_V=Z_\xi(V)\nu/p(V)\), condition on outside \(B_U\). At most \(CK\) source path factors \(q_d\) depend on any coordinates inside \(B_U\) (coarse mesh, fixed tube width and endpoint collars). Omit those factors from the orientation integral defining \(Z_\xi\). All remaining factors are unchanged as inside variables vary, so the quotient of \(Z_\xi\) by the truncated integral lies between \(e^{-C\delta K},e^{C\delta K}\), directly by positivity. Therefore the actual conditional tube-network density is a max/min relative perturbation \(\le e^{C\delta K}\) of a genuinely local Gibbs reference on \(B_U\). This does not assert the full \(\bar\rho\) density is local.

Order disjoint partition cells of the tube network as follows: put overlapping endpoint collars into bounded-size coarse-vertex cells, then each path's remaining fine interior tube longitudinal slabs (bounded size), one path at a time, with unused crossing endpoint cells already ordered. Any local reference potential spanning different tube interiors must touch an endpoint collar; for distinct coarse straight paths their interiors otherwise cannot share a local stencil. At any cut in this ordering the number of local factors crossing is therefore \(O(K)\) (all endpoint contact factors, plus current longitudinal slice; periodic seam similarly bounded). Sum log oscillation across each cut \(O(\beta K)\); the factors touching any single bounded cell have oscillation \(O(\beta)\). There are \(O(K L)\) cells. Apply the exact canonical pair-splice Poincaré proof of [9f63f67](TEACHER-FORCE-LOW-MODE-TUBE-CONDITIONAL-PI.md): for two samples, hybrid replacing cell by cell, crossing-only log-ratio, local marginal-to-conditional comparison, product Haar cell coercivity. The proof requires only the stated oscillation sum, not that cells form a literal nearest-neighbor chain. The local reference PI constant is \(\le C K L e^{C\beta K}\), and the bounded \(q\) perturbation is absorbed since \(\delta\) small and \(\beta\ge1\). Thus **actual gauge-averaged posterior** tube-network conditional PI:
\[
\boxed{C_{B_U}(\bar\rho_V)\le C K L e^{C\beta K},}
\]
uniform fixed outside values, retained pins, arbitrary volume; one conditional region's size \(K L\), not global exterior PI.

## 4. All local centered connected-mark contributions have negligible low overlap

At finite volume write \(\bar r_X=\sum_T\|X_{e(T)}\|a_T(\xi)\), where \(a_T\) are the signed differentiated terms above, \(\|a_T\|_\infty\le b_T\); sign of negative score included. Let \(E_T\) be the actual conditional expectation under \(\bar\rho_V\) onto exterior complement of \(B_{U(\Gamma)}\), and set
\[
 \mathcal M_X=\sum_T\|X_{e(T)}\|E_T a_T.
\]
These series converge absolutely in sup norm at each fixed finite volume by the root bound; conditional expectation contraction preserves it. Each conditional mean is gauge invariant as a function of exterior: its outside coordinate sigma-field is gauge-stable, term is invariant, and \(\bar\rho_V\) is invariant. No assertion that these conditional means are zero or strictly local outside their patch is made.

For any smooth test \(h\), conditional projection and Cauchy yield
\[
\begin{aligned}
|\langle \bar r_X-\mathcal M_X,h\rangle|
&\le 2\sum_T\|X_{e(T)}\| b_T\|h-E_T h\|_2\\
&\le 2\Big(\sum_T \|X_{e(T)}\|^2 b_T\Big)^{1/2}
       \Big(\sum_T b_T\|h-E_T h\|_2^2\Big)^{1/2}.
\end{aligned}
\]
First square sum at most \(A\|X\|^2\). For the second, apply actual conditional tube-network PI, integrate outside and swap the nonnegative sums:
\[
\sum_T b_T\|h-E_T h\|_2^2
\le C L\sum_z \Big(\sum_{T:z\in B_{U(\Gamma)}} b_T K e^{C\beta K}\Big)
             E_{\bar\rho}\|\nabla_z h\|^2
\le C L A E_{\bar\rho}\|\nabla h\|^2.
\]
The last inequality follows by bounded path-tube incidence and the **weighted unrooted incidence bound** of section 2, not by a volume-dependent sum over all clusters. Consequently
\[
\boxed{|\langle\bar r_X-\mathcal M_X,h\rangle|^2
\le C L B^2\varepsilon^{g_0-2}\|X\|^2\, E_{\bar\rho}\|\nabla h\|^2.}
\]
This includes all connected orientation-polymer sizes, not just a finite local truncation whose neglected tail could align in a large volume.

Apply to the actual gauge-averaged low test \(h=\bar\psi\) using section 1:
\[
\boxed{|\langle\bar r_X-\mathcal M_X,\bar\psi\rangle|^2
\le C L B^2\varepsilon^{g_0-2}(1+L\beta^2\eta^2)\lambda_*\|X\|^2\|\psi\|_{L^2(\rho)}^2.}
\]
For \(\lambda_*=\eta\), actual amplification and \(\beta=O(\log L)\), the coefficient tends to zero uniformly fixed pins and arbitrary volume. Combined with the accepted orientation fluctuation estimate \(C G\sqrt{\lambda_*}\|X\|\|\psi\|\), all the gauge-averaged connected-cluster **locally centered** score contributions have negligible low projection. Remaining exact pairing is \(\operatorname{Cov}_{\bar\rho}(\mathcal M_X,\bar\psi)\).

## 5. Actual remaining physical gate

\(\mathcal M_X\) is now a convergent sum of conditional exterior means of genuine gauge-invariant connected orientation-cluster marks, each conditioned *outside its whole sparse tube network*. Its terms can still depend on the physical outside law and, through orientation averaging, on altered far-boundary orientation factors. Uniform smallness of this collective conditional mean covariance is not proved: the physical exterior may correlate far disjoint networks. The local gauge orientation KP convergence, local posterior conditional Poincaré and full low-test energy bound do not establish physical exterior mixing. The conditional means may retain precisely slow gauge-invariant modes; a structural latent product-vMF countermodel is already recorded, not actual Wilson. A pin-averaged bound would likewise not solve the required fixed-pin supremum.

This is a new exact reduction attacking the selected low-overlap problem, not a volume-uniform bound on the remaining conditional means, not a full force denominator comparison, physical-time uniform decay, or Yang–Mills mass gap. The actual metric here is auxiliary exterior diffusion, not the physical transfer generator.
