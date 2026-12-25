# JEPA v24: true union-block renewal by interface-only conditional comparison

Author: Uncle Ted.

Provenance: exact saved model-only directive 6e5deb421537f9041e0bfa963fc629469c010478, evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v24/teacher-collective-outside-block-problem-decision.json; independent exact replay dba5885f746f8a0083e00abbfba2f26413240b52. Independently chosen method: conditional interface decoupling, recursive geometric partitions, and exact nonlinear mixed-block overlap sweep. This is an actual conditional comparison and realizable local correction schedule. Analytic, no native Lean/training. Other workers investigate bounded-conflict detectability/near-invariance; shared true projection telescoping as in v22 is counted once. Distinct claims here are interface-only conditional factorization (surface, not bulk Haar cost), and a union renewal exponent independent of number of local constituents.

**Result:** for an arbitrary finite mixed raw union V covered by explicit singleton-spatial v23 blocks U_j, show a true aggregate conditional variance comparison with cut-surface cost, not a reference product over the whole volume. For V in a lifted 4D box of side O(R), sum J_Uj(r)>=c exp(-C beta R³) J_V(r) for every actual evolved residual r. For a thin time-slab of thickness t and spatial side R, choosing spatial-first partitions gives cost exp(-C beta[t R²+log(t+1)+1]). Then one deterministic sweep of actual v23 singleton mixed pairs consumes a quantified fraction of J_V(r), with fixed power exponent 512 independent of |V|. Repeated overlapping sweeps drive true norm down to exactly its original outside-V conditional mean floor with explicit schedule and no cumulative approximation error. Enlarging nested unions preserves the original outside mean at each new radius, reducing the total spatial localization task to a precise outside-mean estimate plus an explicit local realization. This does NOT prove the outside mean decays, and the surface/cutoff constants are still far too weak for a physical q>3 rate.

## 1. Actual canonical setting and accepted local nonlinear block inequality

Use actual stationary unpinned raw SU(2) Wilson mu_beta on finite even dyadic spatial tori periods>=4, followed by original Euclidean-time stationary limit, sufficiently large beta. Source original-time directed, fixed real |h|<=r bound; h=0 trivial. Exact initial canonical r0=r5=E_f0 E_g E_f E_i E_e F_i, F_i=M_i(h)−E M_i(h) with specified parallel raw links e,f,g,f0. No alternative sixth/clean eighth serialization. All later operations are actual normalized raw-link conditional expectations on the exact changed residual. For finite raw set V write E_V conditional projection onto its raw complement, Q_V=I−E_V, J_V(r)=||Q_V r||₂². Larger block means a smaller complement sigma-algebra; E_V used for analysis, not as unknown whole-shell correction. A*=C_r |h|⁴ beta^-4 can be enlarged to bound all true ||r||² by the inherited source variance and contraction.

The checked v23 local mixed inequality in the directive applies to any current actual residual obtained by these true projections with source L⁴ moment bound. For singleton positive spatial raw link s, set B={s}, T all actual temporal raw links in its two incident mixed plaquettes, U=B∪T (at most five distinct raw links). One true mixed pair P_U=E_B E_T obeys

||r||²−||P_U r||² >= (J_U(r)/4)(J_U(r)/A*)^p,   p=1/a=512.                 (1)

Enlarging A* only weakens this accepted lower. The norm drop is exact sum of squared removed pieces by orthogonal projection. No asserted constant fractional gap for the singleton and no replacement by an approximate path family. We use exactly the singleton m=1 theorem, not the larger m-dependent bound on a union.

## 2. Interface-only conditional variance comparison

Let arbitrary finite raw V=V1 disjoint union V2. Fix its actual raw exterior xi. Decompose the finite actual Wilson action terms touching V into those touching only V1, only V2, and cut terms with at least one raw variable from each. Outside-only constants immaterial. Let I_cut denote those crossing plaquettes and M_cut their number. Delete only the cut plaquettes and keep all other true boundary interactions with xi. With finite product Haar reference, the resulting normalized law nu^xi=nu_1^xi product nu_2^xi factors, since remaining action terms separate. This is a comparison reference under fixed actual exterior, not an independence claim about the Wilson law. The actual conditional law pi^xi has likelihood w=d pi^xi/d nu^xi proportional to exp(-beta sum_{cut} d_p), 0<=d_p<=2, so

sup w / inf w <= exp(2 beta M_cut).                                         (2)

The normalizer cancels in the ratio; no volume term from the retained action. (Use essential bounds if desired.)

For actual square-integrable r with xi fixed, variance as infimum of squared distance to constants gives Var_pi r<=sup w Var_nu r. Exact product variance tensorization on nu gives Var_nu r<=E_nu Var_{nu1}(r|V2)+E_nu Var_{nu2}(r|V1) (or orthogonal two-coordinate ANOVA). On the other hand conditional variance after integrating V1 is infimum over square-integrable functions of V2, so

E_pi Var_pi(r|V2) >= inf w E_nu Var_{nu1}(r|V2),

and similarly V2. Combine and integrate the actual exterior xi:

**J_V(r) <= exp(2 beta M_cut) [J_V1(r)+J_V2(r)].**                          (3)

Here J_V1 and J_V2 are the genuine raw conditional variances under their actual full complements (outside V plus the other child), by tower. No independent exterior, arbitrary-pinned weak field or global gap. The finite DLR calculation remains valid in the stationary time limit. Works also for winding/periodic geometry; the count of cut plaquettes must include seams. If M_cut=0 this is the true conditional independence tensorization. Crucially this pays only action terms joining the two raw blocks, not those internal to a large region.

## 3. Recursive partitions and explicit surface cost

Let V lie in a finite raw origin box (positive oriented links indexed by lattice origins, dimension four); missing links or arbitrary finite subcollections are allowed. Choose a deterministic binary hierarchy of origin-coordinate cuts, dividing V by link origins, and finally split the at most four remaining outgoing positive directions at a singleton origin. For a cut across coordinate i, any plaquette containing variables on both sides must have an i-axis edge and an origin within a bounded one-step neighborhood of that cut plane. Across other coordinates j the allowed plaquette base lies in an interval extended by at most one step beyond the containing origin box. Consequently for current side lengths L_j,

M_cut <= C product_{j != i}(L_j+2).                                         (4)

If a periodic finite axis is saturated, crossing seam adds at most another such cut plane, absorbed into C. For an unsaturated box in a common lift no seam. All constants are purely lattice valence counts; no assumed missing cut face. Final split by directions at one origin costs bounded many plaquettes (each raw link incident to at most six), so constant overhead. For general aspect ratios one may use the following explicit upper on sum of cut counts along a root-to-leaf branch: in each round bisect every current nontrivial dimension once (ceiling lengths), letting L_i(k)=max(1,ceil(L_i/2^k)),

S(L)=C[1+ sum_{0<=k<ceil(log2 Lmax)} sum_{i:L_i(k)>1} product_{j!=i}(L_j(k)+2)].              (5)

Sequential cuts within round have lengths at most those at start; (5) counts upper bounds for each cut on a branch, including dimension saturation. For a 4D cube side L comparable to R+1, summing geometric (L/2^k+2)^3 gives S<=C(R+1)^3 (constant/log endpoint term absorbed). For a thin time-slab of t>=1 origins in time and spatial cube side L, better choose bisection of three spatial dimensions first, with time thickness t fixed. Spatial cut costs C(t+2)(L/2^k+2)^2 each; sum<=C(t+2)(R+1)^2; then after spatial singleton origins split the time axis (other dimensions length one), each cut constant, total O(log(t+1)); final directions constant. Thus S<=C[(t+2)(R+1)^2+log(t+1)+1]. This avoids paying a large time-plane interface just to separate temporal layers. For mixed short finite axes, retain the explicit product/sum count or choose geometric lifts; no fictitious unsaturated 4D decay.

Apply (3) recursively down the tree. At each split multiply by its cut exponential; the coefficient of each final singleton leaf is at most exp(2 beta S(L)), since only its own root-to-leaf path matters, not all cuts in whole tree. Thus

**J_V(r) <= exp(2 beta S(L)) sum_{ell in V} J_{ell}(r).**                      (6)

This is a conditional collective energy inequality with a surface rather than bulk exponent, but retains a large beta surface penalty. The original outside-V mean is untouched here; (6) is not Var(r) localization.

For the actual overlapping singleton-spatial block cover use all positive spatial links with origins in a chosen actual coordinate box, each paired with its temporal T from (1), and let V be the union of these U_j, j=1,...,M. Such a cover includes every requested spatial link in the box and every temporal positive link at its origins (choose one of the spatial links incident at the same origin's forward mixed plaquette; its temporal boundary includes the temporal link at that origin). It may add one incident halo of temporal links outside; include those in V and in the containing box for (5). Larger nested boxes yield nested unions. Every raw link in union V is in some U_j by definition. Assign each leaf ell to one containing U_j; each block receives at most |U_j|<=5 leaves. Monotonicity of conditional projections for nested complements gives J_ell<=J_Uj. Then (6) yields

sum_{j=1}^M J_Uj(r) >= delta_V J_V(r), delta_V=(1/5)exp(-2 beta S(L)).          (7)

This is an actual aggregate for local mixed blocks on their genuine overlapping raw supports, not a bound on a flattened path coefficient. It requires no pairwise independence of the U_j, and is valid for all actual changed residuals. Its right-hand side is the relevant conditional norm remaining inside the covered union, not a claim of full true variance control if outside means dominate.

## 4. Actual overlapping deterministic sweep: nonlinear aggregate consumed

Fix this union V and an arbitrary deterministic order of its M local mixed pairs P_j=E_Bj E_Tj (both projections within U_j). Set r^(0)=r, r^(j)=P_j r^(j-1), actual loss L_j=||r^(j-1)||²−||r^(j)||², L=sum L_j. By two exact orthogonal drops, each displacement ||r^(j)−r^(j-1)||<=sqrt(2 L_j). This does not assume any pairs commute. Write S0=sum_j J_Uj(r), which by (7) >=delta_V J_V(r). Compare in the direct sum of L² spaces:

(sum_j J_Uj(r^(j-1)))^(1/2)
 >= sqrt(S0) − (sum_j ||r^(j-1)−r||²)^(1/2)
 >= sqrt(S0) − sqrt(M(M-1)L).                                (8)

The second line uses the actual telescope and Cauchy:
||r^(j-1)−r||<=sum_{ell<j} sqrt(2L_ell)<=sqrt(2(j-1)L).
This is a stability bound for the changing true residual and its changing conditional complements, not summing initial block gains as if each survived.

If L>=S0/(4M²), there is already adequate loss. Otherwise (8) gives sum current J>=S0/4. Apply actual singleton nonlinear bound (1) to every current residual r^(j-1), then Jensen of x→x^(1+p):

L >= (1/4) A*^-p M^-p (S0/4)^(1+p)
  = (S0/16) (S0/(4M A*))^p.

In either case, since S0<=M A* by true norm contraction and J<=||r||², we can use the uniform conservative lower

**L >= [S0/(16M²)] (S0/(4M A*))^p
       >= kappa_V J_V(r) (J_V(r)/A*)^p,**
**kappa_V=delta_V^(1+p)/[16 M² (4M)^p], p=512.**              (9)

No individual later gain assumed if earlier update alters the relevant hidden field. The estimate applies any deterministic order. All updates are known actual two raw conditional steps, no approximation, no scalar diffusion surrogate. Compared to treating the entire union as one enormous v23 mixed posterior block, power exponent here depends only on a singleton local block, not |V|; the price lies in explicit overlap/partition constants.

## 5. Repeat sweeps and nested true localization schedule

Because U_j subset V, each constituent raw projection preserves E_V r exactly by nested conditional expectation; so the entire deterministic sweep preserves the **original actual outside mean** E_V r. Let r_n denote true residual after n such full M-pair sweeps within fixed V. Then

J_V(r_{n+1})=J_V(r_n)−L_n
 <= J_V(r_n)−kappa_V J_V(r_n)(J_V(r_n)/A*)^p.

Put x_n=J_V(r_n)/A*<=1. If x_n positive and nonzero afterward, (1−y)^(-p)>=1+p y for y=kappa_V x_n^p in [0,1), hence x_{n+1}^-p>=x_n^-p+p kappa_V. Zero is invariant and trivial. Thus the genuine conditional-centered part satisfies

**J_V(r_n) <= A*(1+p kappa_V n)^(-1/p),
||r_n||² <= ||E_V r_initial||² + A*(1+p kappa_V n)^(-1/p).**                 (10)

Unlike isolated fixed U, this approaches the actual **union** outside mean despite all overlapping raw steps. The outside mean may be nonzero and is not shown small.

For an explicit nested growing localization choose nested origin boxes radius R_1<R_2<..., with V_i their singleton-spatial block unions (all contained raw variables plus their temporal neighbors). Start from exact canonical r0. At stage i, run n_i deterministic cover sweeps in V_i from the exact previous residual. All earlier corrections act inside V_i, hence E_V_i of the current residual equals E_V_i r0. At stage end (10) gives

**||r_after_i||² <= ||E_V_i r0||² + A*(1+p kappa_V_i n_i)^(-1/p).**           (11)

This is cumulative without approximation errors from previous stages. For target normalized tolerance tau_i in (0,1), choose integer n_i >=(tau_i^-p−1)/(p kappa_V_i); then centered union part <=A* tau_i. Since prior canonical operations themselves are supported in V_i for sufficiently large starting boxes, E_V_i r0=E_V_i F exactly by tower. This reduction explicitly isolates the actual outside-block predictor still needed for a physical radius profile, without using it as a corrective operation. All true correction functions are bounded gauge-invariant previous actual conditional compositions of M_i−1 acted on by I−E_l, with raw support inside the union of initial source support and incident halo of updated variables. For fixed V repeated sweeps keep support within that halo; for growing nested V support grows with its containing box and boundary incidences, not number of sweeps. Actual tower annihilation holds against exterior tests beyond such halo. No unknown whole-shell expectation/inverse used to implement any step.

## Remaining red

The partition cost delta_V is exp(-C beta R³) for 4D cubes or exp(-C beta[t R²+log t]) thin slabs; kappa_V further contains fixed power512 and polynomial block count. This is smaller exponent in geometric size than bulk Haar comparison and fixed conditional renewal exponent independent of size, but still extremely weak at physical growing scales. No estimate of ||E_V_i F||² toward q>3 actual spatial decay; it can carry all remaining collective energy. In particular (11) cannot establish physical mass gap without a separate actual outside-block mean bound and practical cutoff-compatible radius/error budget. The exact union comparison and sweep hold for the allowed time-directed spatial-neighbor geometry, including finite original-time windows; other source orientations would require appropriate actual local block theorem and localization, not assumed. No uniform global auxiliary gap, no independent exterior/flat transport, no physical nondecay theorem. Author: Uncle Ted.
