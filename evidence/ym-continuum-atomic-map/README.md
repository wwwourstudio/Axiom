# Wilson-to-continuum Yang–Mills atomic dependency map

Author: Uncle Ted.

**Research map, not a proof.** This is the continuum-existence side of the Clay problem. It complements the actual local thin-loop estimate and does not promote that estimate to a full mass gap. The statements below are our own dependency formulation informed by [the official Jaffe–Witten statement](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf) and [the pinned conditional manuscript](https://arxiv.org/html/2612.30552v1), especially its S2.22–28, H/J/K/L/M appendices. The archive's conditional abstract implications are not independent verification that its hypotheses hold for Wilson theory.

Notation: a is fine lattice spacing, V physical spatial volume, Ω_a,V the normalized stationary vacuum, H_a,V physical Hamiltonian, P_a,V its vacuum projection, and `S_a(t)` the physical time semigroup. Distinguish regularized positive-resolution observables R_a and renormalized local unflowed composites O_P,a; never infer one limit from another just because labels resemble. Fix an admissible family indexed by a_N=A/L^N, compatible calibrated couplings, spatial subsequences or a specified diagonal exhaustion with a_N n_N→∞, and the same physical units throughout.

Status **I** = inherited general mathematical method/result at precisely its assumptions, **C** = abstract implication conditional on previous model inputs, **O** = actual four-dimensional Wilson input remains open here. No native Lean result for these entries is claimed.

| ID | Atomic acceptance statement | Dependencies | Status |
|---|---|---|---|
| C01 | Finite compact-link Wilson partition function Z is finite and positive; normalized measure exists relative to product Haar. | compact G, continuous finite action | I |
| C02 | Exact lattice gauge transformation on links preserves Haar and all plaquette trace factors, hence the law. | C01 | I |
| C03 | Appropriate time-link and time-site reflection quadratic forms are nonnegative on physical positive-time cylinders. | Wilson reflection-positive discretization; actual boundary/reflection compatibility | I at stated discretization |
| C04 | Normalized symmetric positive transfer on the physical fixed-volume space has the specified stationary top singlet state; its time step is a. | C01–03, strict kernel positivity and spectral construction | I, fixed cutoff |
| C05 | At fixed cutoff, a consistent subsequence of increasing boxes has a local weak limit on the countably indexed product of compact link spaces. | C01, compactness/projection consistency | I |
| C06 | Local weak limit preserves cylinder reflection positivity, gauge symmetry and supported inherited translations. | C02–03,C05; continuous local tests | C |
| C07 | Select a cutoff stationary state family whose spatial limit is translation invariant and boundary independent on all declared observables. | C04–06 | O; subsequential compactness does not prove uniqueness |
| C08 | Exact blocking pushforward, source measures, gauge equivariance and retained/complement spaces are identified at every scale. | C02–04; actual block maps | I/C for exact pushforward; O for physical matching identifications |
| C09 | Derive uniform one-step relevant/marginal/stable coordinate estimates from actual pushed-forward Wilson interactions; sum all multiscale exceptional histories with uniform constants. | C08; H.13/H.19 | O |
| C10 | Prove chosen gauge-invariant relevant/marginal coordinates exhaustive and remaining interactions contract. | C09; H.23 | O |
| C11 | Tune and match an RG family with a single physical calibration, universal asymptotically free coefficients and controlled remainders across horizons. | C09–10; I.33, J.33, K.43 | O |
| C12 | Prove terminal physical form gap, discarded-sector coercivity and reverse-transfer losses leaving a common strictly positive margin. | C11; H.33–35; J.33 plus either J.10/J.18 or J.23/J.27 | O; local raw-loop result does not fill this |
| C13 | On every sufficiently fine selected cutoff and all volumes, H_a,V form dominates m_*||(I−P_a,V)u||² with the same m_*>0. | C12; J.35 | C |
| C14 | Every fixed positive-resolution observable is a specified gauge-invariant smeared/regularized coordinate with cutoff-independent target topology; local unflowed fields are a separate family. | C07,C11; K.8 | O |
| C15 | For every ε>0 choose a compact subset in the joint regularized state space with probability ≥1−ε uniformly over selected cutoff states. | C14; K.8 | O |
| C16 | Prokhorov/subsequence gives joint Radon law on that space with weak convergence for bounded continuous tests. | C15 and topology hypotheses | C |
| C17 | For every regularized label tuple and Schwartz test, obtain seminorm-based uniform moment bounds of order high enough for uniform integrability. | C14; K.12 | O |
| C18 | Regularized polynomial moments converge on common tests, define tempered distribution tensors and inherit permutation symmetry. | C16–17; uniform integrability and continuity | C |
| C19 | Lattice approximations to arbitrary physical translations converge consistently, and rotations in compact subsets of O(4) have vanishing anisotropy error. | C18; K.19–20 | O |
| C20 | Full Euclidean covariance of regularized Schwinger tensors follows by density and convergence. | C18–19 | C |
| C21 | Reflection action on regularized insertions respects time-support/reflection-compatible approximants; reflected polynomial evaluations converge. | C03,C18; K.23 premises | O |
| C22 | Regularized continuum reflection positivity follows by limit on finite positive-time polynomial tests. | C21 | C |
| C23 | Supply uniform factorial/order-controlled bound across n using a fixed continuous Hilbertian Schwartz seminorm; regularized positive OS norm and higher connected witness survive. | C17–18; K.29/K.35 | O |
| C24 | Construct actual renormalized unflowed O_P,a for generating gauge-invariant local differential curvature-polynomial labels P with fixed tensor conjugations and mixing prescriptions. | C11; K.42/K.43 | O |
| C25 | For each local field tuple, renormalized joint distributions converge on Schwartz tests flat to all orders on every coincidence diagonal. | C24, selected state family C07 | O |
| C26 | Construct a specified full-Schwartz extension and prove convergence to it, with consistent contact counterterms. | C25; independent K.43 data | O |
| C27 | Full local distributions are tempered and normalized at degree 0; form a continuous functional on the finite-word Borchers-Uhlmann test algebra. | C26; distribution seminorm estimates | O |
| C28 | Tensor permutation symmetry, conjugation and Euclidean covariance hold on full local tests including contacts, not only separated tests. | C26–27 | O |
| C29 | For every finite collection of positive-time test words F_i and complex c_i, sum conj(c_i)c_j S(Θ F_i F_j)≥0. | C26–28; actual reflection-compatible contact extension | O for local family |
| C30 | The local corrected OS growth criterion holds, e.g. source's sufficient factorial bound with uniform order controls. | C27; M.6/B.11 | O |
| C31 | For each local finite test word pair F,G with separated translated supports, S(F τ_xG)→S(F)S(G) along the required Euclidean directions. | C26–30; actual uniform clustering or independent proof | O |
| C32 | Gauge Ward rows, curvature/Bianchi and differential descendants pass on all Schwartz tests with predetermined contact terms; no disappearing identities at diagonals. | C24–28; K.43 | O |
| C33 | Fix operator mixing by nondegenerate renormalization conditions and match curvature-square/action coefficient, short-distance/OPE/asymptotic freedom predictions to C11. | C24–28,C32 | O |
| C34 | For every auxiliary regulator or relevant/marginal deformation, prove vanishing FULL local Schwinger differences by insertion estimates; small bare coefficients alone insufficient. | C24–26,C33 | O |
| C35 | Construct conserved normalized local stress tensor with Ward/contact relations, and reconstruct its charges as the translation generators on their stated domain. | C32–34,C39 below | O |
| C36 | A centered positive-time local test word has strictly positive local OS norm; at least one separated-support higher connected local correlator is nonzero. | C26,C29; witnesses independent of C23 | O |
| C37 | Local field family generates intended physical cyclic sector and separates local states; specify all additional field labels if needed. | C24,C32–36 | O |
| C38 | Positive reflected sesquilinear form yields null-space quotient and completed physical Hilbert space; unit gives norm-one vacuum. | C29; C30; positivity Cauchy–Schwarz | C |
| C39 | Corrected OS reconstruction gives strongly continuous Poincaré action, positive energy, common invariant dense field domain, local commuting fields on that domain, cyclic invariant vacuum and nonnegative self-adjoint H_loc. | C27–31,C38; established reconstruction theorem | I/C |
| C40 | If required, promote weak domain locality to local bounded operator algebras via essential self-adjointness and strong commutation of spacelike separated closures, plus covariance and cyclicity. | C39; B.13 explicitly extra | O; optional stronger net, not automatic |
| C41 | A common bounded gauge-invariant positive-time algebra C has quotient images dense in every cutoff physical Hilbert space and its continuum bounded space. | C07,C11,C37; L.37 | O |
| C42 | Reflection norm pairings converge for every F,G in C, including common unit vector normalized in all spaces. | C41; L.37 | O |
| C43 | For every fixed physical t≥0 and F,G∈C, ⟨[F]_a,S_a(t)[G]_a⟩→⟨[F],S_b(t)[G]⟩. S_b is strongly continuous symmetric contraction semigroup with invariant unit; cutoff/continuum use same physical time. | C41–42; L.37 | O |
| C44 | From convergence of core pairings and semigroup composition, weak plus norm convergence yields intrinsic strong semigroup convergence; extend to all convergent vectors by contractivity. | C41–43, self-adjoint semigroups | C |
| C45 | Generalized Mosco recovery for closed nonnegative physical energy forms follows from that strong semigroup convergence; the common normalized unit gives strongly convergent vacuum projections. | C44; L.35–36, L.39 | I/C |
| C46 | Alternative common-rate route: cutoff dense centered vectors satisfy ⟨v,S_a(t)v⟩≤C_a,v exp(−m_*t) for all t≥0, one volume/cutoff-independent m_*>0. | C12, or independent genuine physical estimate | O; equivalent to gap once spectral theorem applied |
| C47 | For each spectral interval (0,r] with r<m_*, positivity of spectral measure and C46 force spectral weight zero on dense centered core, hence everywhere. | C46; spectral theorem | C |
| C48 | Cutoff form lower bound passes through recovery: E_a(u_a)→E(u), u_a→u and P_a u_a→Pu imply E(u)≥m_*||(I−P)u||². | C13 or C47; C45 | C |
| C49 | Construct onto vacuum-preserving unitary W from full bounded comparison Hilbert space onto the cyclic local reconstruction, intertwining semigroups for every physical t≥0. | C37,C39,C41–43; M.29/K.43 | O (central independent interface) |
| C50 | Equality of generators and domains under W follows from semigroup uniqueness, so C48 transfers to actual local H_loc. | C49,C48 | C |
| C51 | The reconstructed physical kernel consists only of the vacuum via C50 and invariant unit; positive local witness ensures nonzero complement, hence finite positive bottom of positive spectrum ≥m_*. | C36,C50; spectral theorem | C |
| C52 | All above statements hold for each compact simple G with same theory identification, physical units, unbounded spatial exhaustion and required axiomatic endpoint. | C01–51; Clay §4 | O, final target |

## Two rigorous joins worth directly formalizing

**Spectral exclusion:** At fixed cutoff let μ_v be positive spectral measure of centered v. If μ_v((0,r])>0, its Laplace transform is at least μ_v((0,r])e^(−rt); an upper bound C_v e^(−m_*t) for all t contradicts this as t→∞ when r<m_*. Taking countably many r↑m_* shows the forbidden interval has measure zero. A bounded spectral projection vanishing on a dense centered set vanishes throughout that complement. This uses all-time exponent, not a small all-time amplitude or finite-time fit.

**Direct semigroup limit variant:** from C13 or C47, for every cutoff core F set v_a=[F]_a−⟨Ω_a,[F]_a⟩Ω_a. Spectral contraction gives ⟨v_a,S_a(t)v_a⟩≤e^(−m_*t)||v_a||². C42–43 pass both sides for each fixed t (same centered core and unit); the resulting inequality holds for all t and all dense centered vectors. Spectral exclusion in the limit gives C48 without needing compact resolvent or isolated excited eigenvalues. To claim full energy-form comparison, use C44–45; to claim the relativistic local physical mass gap still need C49 and the local field construction. Nonzero positive complement, not merely an upper bound on the vacuum energy, ensures the finite positive threshold.

**Stationary torus/cross-horizon addenda:** K.43/M.29 impose extra model-specific calibration requirements in their torus realization, rather than universal consequences of the scalar recursion. Audit separately: common target and step map on whole coordinate envelope; actual response derivative from tilted box gauge-invariant observable nonzero; consistent local and box probe conversion; uniform ultraviolet analytic inverse-step remainder and cross-horizon compatibility; exact selected torus cutoff/transfer unitary with physical vacuum; full joint renormalized product distributions plus prescribed contact corrections (zero for pairwise disjoint supports); fixed support-preserving mixed test insertions generating all local labels; matching Ward, stress-tensor and action-normalization matrices; inter-family deformation and local witnesses. Treat every line as a model input, not conventional notation disguising a proof.

## Dependency priorities

1. Actual tuned Wilson action/physical gap: C09–13 and C46.
2. Model-specific local composite construction, contacts and positive witnesses: C24–37.
3. Dense physical time matching and onto bounded/local reconstruction: C41–43,C49.
4. The regularized probability compactness branch C14–23 can be studied independently but cannot certify C24–37 or C49.

The count 52 describes this dependency ledger; it is not a count of known bottom-level mathematical steps in the unknown proof. No claimed percentage of problem solved. Arbitrary lattice probability compactness at fixed spacing cannot solve continuum existence, Lorentz invariance, nontriviality, or mass generation.
