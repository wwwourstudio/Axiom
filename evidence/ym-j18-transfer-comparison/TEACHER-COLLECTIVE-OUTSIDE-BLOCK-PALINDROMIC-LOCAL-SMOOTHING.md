# JEPA v24: actual deterministic palindromic mixed sweeps, collective local smoothing and the exact outside-union spectral atom

Author: Uncle Ted.

Provenance: [actual frozen problem-only decision 6e5deb421537f9041e0bfa963fc629469c010478](https://github.com/wwwourstudio/Axiom/blob/6e5deb421537f9041e0bfa963fc629469c010478/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v24/teacher-collective-outside-block-problem-decision.json), exact independent replay dba5885f. Inherit accepted true v23 nonlinear local mixed block estimate d38489d2/audit b53aa18. Independent method: positive palindromic product of **actual** local projections, last-iterate spectral bound, and precise identification of its invariant atom. No prescribed proof tactic, native Lean, simulation, model training or new learner update.

**Result:** on an expanding finite family of bounded local blocks with uniformly bounded spatial conflict degree, the genuine changing residual has a deterministic realizable local correction schedule with quantitative smoothing of its *collective conditional variances* at the last iterate. Neither a randomly chosen best iteration nor any assumed global spectral gap is used. A single forward pass need only perform one exact mixed pair per block; its palindrome and deterministic final forward pass give a polynomial auxiliary smoothing bound for the actual final residual. A precision-enhanced variant using the actual v23 inner cycles improves the local-form rate to inverse palindrome count with explicit extra work. This is not a residual norm decay theorem: the spectral atom at one is exactly the actual outside-union conditional mean, and the required source spectral mass estimate near one remains red.

Independent sibling also found the bounded-conflict final-aggregate detectability inequality for approximate block sweeps by the same invariant-mean telescoping argument. Count that mechanism once. The distinct extensions here are the **one-mixed-pair** aggregate conversion without inner tolerances, deterministic last-iterate palindrome filter, exact outside-union invariant identification and associated spectral budget. We do not combine independent routes as serial gains.

## 1. Actual local mixed blocks and commutation

Use the exact canonical r5, original-time-directed source and actual stationary unpinned raw Wilson law and volume/cutoff geometry in v23. B_i (i=1,...,M) deterministic finite nonempty spatial raw-link sets, no common plaquette within each B_i. T_i is the union of their incident temporal links in the two mixed plaquettes for each spatial link (at most 4|B_i|), and U_i=B_i union T_i. Each E_{U_i} is true conditional projection (used only to quantify variance, never as an oracle update). Actual elementary block updates are E_{T_i} and E_{B_i}, finite normalized conditional integrals computed in principle from exact raw Gibbs dependence on their immediate exterior. E_{B_i} is the commuting product of its raw one-link conditionals. The single mixed pair C_i=E_{B_i}E_{T_i} is the exact v23 operation. Its adjoint C_i^*=E_{T_i}E_{B_i} is also a legitimate sequence of actual projections; the reverse operation is not assigned the forward inner-rate claim.

Set J_i(f)=||(I-E_{U_i})f||², A*=C_r |h|⁴ beta^-4 chosen as in the accepted v23 proof, sufficiently large that ||r5||²<=A*. h=0 trivial. Every finite composition in the following proof is centered and contracts actual L4, so the very same A* and v23 estimate apply to every changed residual:
    ||f||²-||C_i f||² >= (J_i(f)/4)(J_i(f)/A*)^(p_i),  p_i=|B_i|/a, a=1/512.
All norms and expectations are with respect to actual mu_beta; no path transports identified or hidden conditional complement neglected.

Call i,j in conflict if U_i,U_j intersect or a Wilson plaquette meets both. Otherwise their finite conditional joint law given the rest factors into the two normalized block laws, since no action term contains variables of both blocks. Integrating either first gives E_{U_i}E_{U_j}=E_{U_j}E_{U_i}; the same argument gives E_{U_i} commuting with E_{B_j}, E_{T_j}, hence with C_j and every finite power of C_j. Thus in the absence of conflict,
    ||(I-E_{U_i})C_j^n f|| <= ||(I-E_{U_i})f|| .
This does not assume independence of the blocks or of the exterior under the unconditional actual measure. For conflicting pairs no commutation is used.

Let D be maximum number of distinct other conflicts per family member. For an explicit bounded-local family, all spatial links in a raw graph ball may be used as singleton B_i. Each U_i then contains at most five raw links. Any spatial link belongs to only its own singleton block, any temporal link to at most twelve such U_j (six mixed incident plaquettes, each with two spatial positive links). Any raw link shares a plaquette with at most eighteen distinct other links. Hence D<=5*19*12 (coarse absolute bound), independent of volume, radius and beta. More generally if |B_i|<=m and multiplicity of each spatial link across B_i is <=b, then D<=5m*19*12b. No unwrapping of a periodic stencil is required, and repeated indices can only lower the count.

## 2. One mixed pair per block: actual final collective form versus actual total loss

For an arbitrary deterministic ordering, perform f_i=C_i f_(i-1) from actual f_0, so W=C_M...C_1 and f_M=W f_0. Let
    ell_i=||f_(i-1)||²-||f_i||² >=0,   L=sum_i ell_i=||f_0||²-||f_M||².
The two true projection differences have squared norms adding to ell_i by Pythagoras; thus ||f_i-f_(i-1)||<=sqrt(2 ell_i). The E_{U_i} component is unchanged during that local move by tower, so J_i(f_i)=J_i(f_(i-1))-ell_i<=J_i(f_(i-1)).

For p=max_i p_i=m/a (or any larger bound), J_i(f)<=A* and v23 give
    J_i(f_(i-1)) <= A* (4 ell_i/A*)^(1/(p+1)).                                  (1)
Actual mixed cross terms within C_i already handled by the accepted v23 estimate. For a later move j>i, if not in conflict, the norm ||(I-E_{U_i})f|| cannot increase. Otherwise triangle and Q_i=I-E_{U_i} contraction give an increase in this norm at most ||f_j-f_(j-1)||. Hence the true final changed residual obeys
    sqrt(J_i(f_M)) <= sqrt(J_i(f_i)) + sqrt(2) sum_{j>i, j conflicts i}sqrt(ell_j). (2)
Let A_+ be the 0/1 matrix indicating these strictly later neighbors. Its row and column sums <=D; Cauchy-Schwarz (or Schur test) gives ||A_+||_{l2->l2}<=D. Taking l2 norm of (2) over i, using (1) and concavity of x mapsto x^(1/(p+1)) yields
    sqrt(sum_i J_i(f_M))
       <= [A* M^(p/(p+1)) (4L/A*)^(1/(p+1))]^(1/2) + sqrt(2) D sqrt(L).
In squared form,
    sum_i J_i(f_M)
       <= 2 A* M^(p/(p+1)) (4L/A*)^(1/(p+1)) + 4 D² L.                         (3)
This is a nonlinear bound for the exact final residual, not independent initial loss estimates treated as successive gains. It requires no inner approximation to any E_{U_i}; one actual mixed pair suffices in the forward pass. It is weak as M grows but uniform in beta and total volume for each finite family. The shared bounded-conflict mechanism is the same as the independent inner-tolerance approach; (3) is its direct one-pair nonlinear specialization.

## 3. Deterministic palindromic actual schedule and last-iterate smoothing

For this fixed finite family and W just defined, set H=W^*W. H is a positive selfadjoint contraction in actual L2(mu), regardless of noncommutation of the projections. Applying H is an actual forward W sequence followed by the reverse W^*: reverse block order and reverse within-pair order, each a true conditional operation; no inverse or hidden projection. Define the exact realizable output
    z_k = W H^k r5,    k=0,1,2,...
by k palindrome rounds and one last forward pass. It begins with r5 and contains no alternate canonical branch.

The loss of the last forward pass on its exact input H^k r5 has a deterministic upper bound, not a best-iterate choice:
    L_k = ||H^k r5||² - ||W H^k r5||²
        = <H^k r5,(I-H)H^k r5>.
By spectral theorem for the bounded positive contraction H, with spectrum in [0,1],
    L_k <= ||r5||² sup_{0<=lambda<=1} lambda^(2k)(1-lambda)
         <= A*/(2k+1).
For k=0 obvious; for k>0 one-variable maximization at 2k/(2k+1) proves the last bound. This is spectral calculus of the actually constructed **auxiliary projection product**, not of physical Wilson time transfer, and assumes no lower gap. Plug into (3):
    sum_i J_i(z_k)
       <= 2 A* M^(p/(p+1)) [4/(2k+1)]^(1/(p+1))
          + 4D² A*/(2k+1).                                                    (4)
This is genuine deterministic last-iterate collective local conditional smoothing. No reordering after inspecting losses, no unknown target mean, no asserting the source norm has become small.

For a sharper local-form bound when more inner work is permitted, fix a desired tolerance eta_i²>=0 (strictly positive for finite prescription). Replace C_i in W by its power C_i^{n_i}, where actual v23 fixed-U local renewal gives J_i(f_i)<=eta_i² for any preceding true residual if
    n_i >= max(1, ceil((4/p_i)[(A*/eta_i²)^{p_i}-1])).
The local outside-U_i component is invariant, and net movement is bounded by
    ||f_i-f_(i-1)||<=sqrt(J_i(f_(i-1)))+sqrt(J_i(f_i))
                  <=sqrt(ell_i)+2eta_i.
The same proof of (2), now with tolerance and exact accumulated losses, gives the shared approximate-block estimate in Schur form:
    sqrt(sum_i J_i(f_M)) <= D sqrt(L) + (1+2D) sqrt(sum_i eta_i²).               (5)
All these are actual inner mixed cycles; E_U_i is still unused as an update. Define W_eta with those fixed powers, H_eta=W_eta^*W_eta. For a prechosen integer k, use eta_i²=A*/[M(k+1)] and this one fixed W_eta throughout the k palindrome rounds plus last forward pass. Then the same positive spectral bound proves for the deterministic output z_{k,eta}
    sum_i J_i(z_{k,eta}) <= 2D² A*/(2k+1) + 2(1+2D)² A*/(k+1).                (6)
The W_eta chosen for different k may differ; this is a family of predetermined schedules, not convergence of one changing operator by a fixed-operator theorem. No random/selected best iterate, and no measurement of an exterior conditional norm required to implement the schedule. Its enormous inner count is explicit and not a claim of an efficient physical cutoff budget.

## 4. Exact outside-union mean and actual source spectral mass

Let U=union_i U_i, finite, and C its full raw exterior. For either fixed W (one pair per block) or fixed W_eta (positive inner counts), characterize the invariant subspace of H=W^*W exactly. If H f=f then ||Wf||=||f||. Since W is a finite product of actual orthogonal conditional projections, its total squared norm loss is a sum of nonnegative true losses. Equality forces every projection, in its actual order, to leave the input unchanged; hence all E_{B_i}f=f and E_{T_i}f=f. Conversely those invariances imply Hf=f.

To identify their intersection, condition on C. The finite U Gibbs density is Haar-equivalent with two-sided positive bounds e^(+-12 beta |U|) for each exterior, so L2 sections may be treated under product Haar without changing null sets. The property E_V f=f for any V contained in U means f is measurable outside V, equivalently for a.e. C its section is independent of V coordinates under product-Haar equivalence. For finitely many such V, independent product-Haar coordinate averages commute and the composition over their union U is full product-Haar averaging. Thus a section invariant under all is independent of all U variables; the common fixed subspace is precisely the true outside-U sigma-field. This is a measurability argument, **not** a product approximation of the actual interaction. The orthogonal projection onto ker(I-H) in actual mu is exactly E_U. No such unknown whole-U projection is applied by the schedule.

If sigma is the true spectral measure of H at r5, then exactly
    ||W H^k r5||² = int_[0,1] lambda^(2k+1) d sigma(lambda),
    sigma({1}) = ||E_U r5||²,
    ||W H^k r5 - E_U r5||² = int_[0,1) lambda^(2k+1) d sigma(lambda).           (7)
W leaves the invariant component fixed and W^*W=H supplies the norm identity on its orthogonal complement. Consequently for *fixed* W and fixed finite U, dominated convergence yields actual norm convergence to the exact outside-U mean. This gives no uniform norm convergence rate as beta, U or family grows; the spectral atom itself may carry all the collective low residual. For any 0<delta<1, the nonatom remainder satisfies
    (1-delta)^(2k+1) sigma([1-delta,1))
       <= ||W H^k r5-E_U r5||²
       <= sigma([1-delta,1)) + exp(-(2k+1)delta)||r5||².                        (8)
This identifies the exact additional source-specific spectral mass requirement for a physical radius residual estimate in this local schedule, over and above small local conditional forms. It never equates H's auxiliary spectrum with physical Wilson transfer energies. The same actual invariant identification applies for every fixed W_eta in (6), but dominated convergence for a fixed W does not prove a uniform rate for the family W_eta depending on k.

## 5. Actual finite support and physical-radius local energy certificate

For singleton spatial B_i choose all spatial positive links in a raw spacetime graph ball of radius R+O(1) around the original source. Every interior temporal raw link lies in a mixed plaquette with a spatial link of this family; every interior spatial raw link is itself selected. M<=C(1+R)^4 independent of total volume (saturation only lowers the count), and the union U extends the chosen region by at most a fixed fine incidence halo. More generally |U_i|<=5m. Since for s in U_i, the outside-U_i measurable subspace is contained in outside-s, the orthogonal projection variational property gives ||(I-E_s)z||²<=J_i(z). Assign each covered raw link to one covering block, and sum:
    sum_{s in U} ||(I-E_s)z||² <=5m sum_i J_i(z).
Thus (4) or (6) controls the actual aggregate of all covered raw-link conditional forms, including temporal links and actual spatial fields, for deterministic final residuals.

Exact support at each projection is contained in preceding support union the one-plaquette halo of the updated block. Iteration within U cannot extend beyond original r5 support union that fixed finite halo; no support inflation proportional to number of palindrome rounds. Gauge covariance of the true conditional kernels preserves gauge invariance; winding transports are neither approximated nor erased. No approximate operator introduced: even the tolerance variant is exact actual finite mixed cycles, with the tolerance measuring **conditional energy**, not discarded approximation error. All support and L4 amplitude claims refer to actual raw operations.

For any prescribed q>3 and matching scale L, choose k>=M^p(1+R/L)^{q(p+1)} up to integer constants in (4), or k>= (1+R/L)^q and the explicit huge inner counts in (6). With fixed m,b, both give an actual deterministic *local conditional-form profile*
    sum_i J_i(z) <= C_{D,m} A* (1+R/L)^(-q)
(and corresponding elemental local form), uniform beta,total volume for that family geometry. This is **not** the desired full residual norm profile. Cost in the one-pair route is 2(2k+1)M actual local block operations, with p=m/a>=512; the precision route uses 2(2k+1)sum n_i with n_i of order [M(k+1)]^{p_i}. These may exceed any inherited physical budget. In particular these exponents control auxiliary work, not physical time nor physical energy. No largest-volume saturation or spatially-directed infinite-time transverse assertion is made.

The precise unresolved physical input is now one of: small actual outside-union mean ||E_U r5||² on growing physical regions and uniform control of the true nonatom source spectral mass near 1 in (8) within realizable work budget; or a noncircular collective estimate converting these actual small local conditional forms into small full true residual norms. Neither is supplied by fixed-U decay, local form smoothing, gauge invariance, nor full finite-volume positivity. No global approximate tensorization, assumed physical gap, unknown shell correction, CT, continuum construction or Yang–Mills mass-gap proof.
