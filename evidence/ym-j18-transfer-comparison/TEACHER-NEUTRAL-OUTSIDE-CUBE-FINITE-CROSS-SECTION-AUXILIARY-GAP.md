# JEPA v25: actual finite-cross-section auxiliary gap and localized source spectral atom

Author: Uncle Ted.

Provenance: exact saved machine-only v25 directive b8e246f05481d09519979383ccf8115307e09b17, evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v25/teacher-neutral-outside-cube-problem-decision.json; independent exact replay f4e58e60142d1a2dde38dbe4a07c8dc89ed0f6df. Independently chosen method: exact stationary Wilson temporal bridge path-coupling with sliding actual finite slab updates, surface-cut Dirichlet comparison to genuine raw single-link generator, then local causal semigroup source filter including its atom. Analytic, no native Lean/training.

**Result:** prove a genuine auxiliary raw heat-bath spectral gap at each fixed finite spatial torus, uniformly in sufficiently long original-time periodic length and its stationary limit, with explicit extremely weak lower gamma>=c exp(-C beta² V²), V spatial sites. This is derived from actual bridge kernels, not assumed global auxiliary gap, and is **not** a physical transfer gap. Combined with accepted finite-propagation local correction, the actual source outside-cube conditional mean and localized auxiliary source low spectral mass (including its atom) are bounded at that fixed cross-section by C_r |h|⁴ beta^-4 exp(-c gamma R), with all short/saturated axes handled by actual graph distance. This is valid also for cubes with spatial axes not fully saturated, unlike a two-endpoint direct Markov screening argument; however its fixed cross-section prefactor is too poor to prove the required uniform physical-scale q>3 decay. No improvement over prior direct saturated temporal bridge rate claimed; the mechanism and localized auxiliary spectral estimate are distinct. No physical mass gap.

## 1. Exact finite periodic raw law and real slab blocks

Use true unpinned Wilson SU(2) with finite even dyadic spatial periods>=4, V spatial vertices, beta>=2. Initially regularize original Euclidean time by an even periodic length T; take T→infinity at the fixed finite spatial torus. Spatial slice X_t consists of all 3V positive spatial raw links at time t, and G_t consists of V positive temporal links connecting t,t+1. Prior verified raw Wilson factorization (v13 saturated endpoint TV and companion audit) gives density proportional to product W(X_t,G_t,X_(t+1)) relative actual product Haar, W exponential of mixed plaquette action and half-actions of the spatial slices at its endpoints. There are 3V mixed plaquettes plus total 3V spatial terms in W; deficits in [0,2]. Thus with a=exp(-12 beta V),

a<=W<=1, K(x,y)=integral W(x,g,y) dHaar(g) satisfies a<=K<=1.

K is continuous symmetric positive kernel (raw temporal-link integration, no gauge fixing substitution), and given spatial path the G_t have actual independent edge densities W/K. These are exact finite raw DLR identities; no spatial volume mixing or independent X_t assumption.

Fix integer ell with T>2ell+2. Define actual raw block B_j as all spatial slices X_j,...,X_(j+ell-1), together with all incident temporal groups G_(j-1),...,G_(j+ell-1), indices mod T. The true normalized conditional law given its raw complement depends only on the fixed spatial endpoints X_(j-1),X_(j+ell), because every action term containing an included temporal variable stays within one such adjacent pair and all temporal links incident on inside X are included. After integrating the actual G's, inside X_j,...,X_(j+ell-1) has normalized K-bridge density between these endpoints. Given this bridge path sample the included G groups by their actual normalized W/K, with endpoints kept. This is a single genuine finite raw block update E_Bj (orthogonal conditional projection); outside variables untouched. Not an auxiliary approximate bridge and not a proof that entire finite-time path conditioned on arbitrary side boundaries factors.

## 2. Bridge rows and coupling of one differing group

For a fixed right endpoint b and current left state x, the true conditional transition for the next slice y in the bridge is

P_k^b(x,dy)=K(x,y) f_k^b(y) dHaar(y) / integral K(x,z) f_k^b(z)dHaar(z),

with f_k^b the positive remaining K-transition kernel to b (there is at least one remaining edge for each of the ell interior slices). Since a<=K<=1,

P_k^b(x,dy)>= a f_k^b(y)dHaar(y)/integral f_k^b.

Thus a common probability minorization a for every x, though f_k^b varies with position/right endpoint. Couple two bridges having different left boundary and identical right boundary by shared coin of probability a, common draw from this normalized law on coin success, otherwise any coupled remainder. Once current slices identical, sample all later transitions identically. Expected number of differing interior spatial slices <=sum_{k=1}^ell (1-a)^k <=1/a. For right-boundary difference use reverse K (symmetric) with same conclusion. After sampling spatial path pair, couple each included G group identically whenever both endpoint slices agree; others may differ. The number of included temporal groups with a discrepant endpoint is at most twice number of differing interior slices plus one for the single differing external endpoint. Hence expected number of differing **raw groups** inside B_j is <=3/a+1. No replacement by independent spin field, no path-length approximation, all temporal emissions accounted.

On full periodic raw configuration space use Hamming distance d_H counting distinct X_t groups and distinct G_t groups (whole slice/temporal group, regardless continuous quaternion size). For two configurations differing by one X_t only:

- exactly ell block starts have t as an interior spatial slice: all raw outside B_j then same, so identical true resampling erases the discrepancy;
- exactly two blocks have t as one of their boundary spatial endpoints: use above actual bridge coupling, original outside discrepancy remains and expected new inside group differences <=3/a+1;
- all other blocks have identical endpoints and do not contain the discrepancy, hence create none.

For configurations differing only in one G_t, exactly ell+1 blocks include that group and erase it by identical resampling; other blocks have identical conditional laws because they depend only on spatial endpoints, not outside temporal groups. Choose deterministic ell>=4(3/a+1), e.g. ceiling. For any adjacent pair, selecting one common block index uniformly among T and using its coupling gives

E d_H(new pair) <= 1-ell/(2T).                             (1)

Indeed X discrepancy expected change <=[-ell+2(3/a+1)]/T<=-ell/(2T); G discrepancy even smaller. T>2ell+2 ensures distinct geometry and legitimate probability. Actual block laws and couplings are measurable (continuous compact density and shared minorization construction). We do not need all couplings across different pairs to be consistent.

## 3. Actual block generator gap uniform original-time length

Let P=(1/T)sum_j E_Bj, actual random-block Markov operator (each conditional resampling stationary). It is positive self-adjoint contraction in finite raw Wilson L², being an average of orthogonal projections. For bounded measurable f with Lipschitz seminorm in d_H, coupling (1) bounds |P f(x)-P f(y)|<=Lip(f)(1-ell/(2T)) for adjacent groups; any two full configurations can be connected by changing their differing groups one at a time, so Lip(P f)<=q Lip(f), q=1-ell/(2T). Every bounded f has Lip<=2||f||inf because distinct full states have integer group distance>=1. Iterating and using preservation of actual mu_T yields

||P^n f-E_mu_T f||inf <= 2T Lip(f) q^n,

since d_H diameter at most 2T. Constants here may depend on T; exponent controls spectrum. For every bounded centered f, ||P^n f||₂<=C_(f,T)q^n. Spectral theorem for positive self-adjoint P: any source mass in (q,1] would yield a larger exponential lower bound for these norms (first restrict to [q+delta,1]); hence no such mass. Bounded centered functions dense, so spectrum on centered subspace <=q. Thus the actual block generator

H_blk=(1/ell)sum_j (I−E_Bj)=(T/ell)(I−P)

has gap at least 1/2 uniformly all T>2ell+2. Equivalently

Var_mu_T f <= (2/ell)sum_j J_Bj(f), J_B=||f-E_B f||₂².      (2)

This is a proved fixed-cross-section block gap for the genuine raw Gibbs conditional updates, not a physical transfer spectrum assumption nor an independent-environment chain.

## 4. Interface-surface comparison to raw single-link generator

We independently proved in v24 dd15395 the actual finite-block interface inequality: splitting raw V into V1,V2, conditioned on actual complement, delete only crossing plaquettes to a product conditional reference; likelihood sup/inf ratio<=exp(2 beta M_cut). Variance infimum and product tensorization give J_V<=exp(2 beta M_cut)(J_V1+J_V2). We use the accepted proof, not an assumed uniform conditional tensorization.

Within B_j bisect by **time origin** of raw variables (X_t and G_t group at origin t), with its cyclic interval lifted (length ell+1<T). A cut crosses only mixed plaquettes across one adjacent time slab (at most C V, possibly constant convention bound), since purely spatial plaquettes lie on one time slice. Thus each time split costs exp(C beta V). Binary time hierarchy has root-to-leaf depth <=ceil(log2(ell+1)), so total factor exp(C beta V[1+log(ell+1)]). At leaf of one origin time, at most 4V raw link variables. Direct compare their conditional raw law to product Haar, preserving actual outside: each moved raw variable at most six incident plaquettes, normalized action oscillation <=12 beta*4V. Likelihood sup/inf ratio bound exp(C beta V) and Haar tensorization give final singleton comparison. No extra factor from number of hierarchy leaves beyond the sum of their J_e. Consequently

J_Bj(f) <= C_comp sum_{e in B_j} ||(I−E_e)f||²,
C_comp=exp(C beta V[1+log(ell+1)]).

Each raw spatial variable in ell blocks; each temporal raw variable in ell+1 blocks. Sum and divide by ell then use (2):

**Var_mu_T f <= 4 C_comp sum_e ||(I−E_e)f||².**             (3)

The actual raw rate-one auxiliary generator H_raw=sum_e(I−E_e) therefore has gap at least gamma_*=1/(4 C_comp). Our ell=ceil[4(3/a+1)], a=e^-12 beta V, hence log(ell+1)<=12 beta V+C and

**gamma_* >= c exp(-C' beta² V²), beta>=2, V>=1.**           (4)

Use the explicit lower gamma=c exp(-C' beta² V²)<=1 below. Constants uniform original-time length T, not uniform spatial volume or beta. This is a finite-cross-section auxiliary bound for all bounded raw functions, derived rather than assumed. It is compatible with prior actual center-even observables with growing time support and weak-coupling vanishing local forms, since this gap itself vanishes very rapidly with beta. No assertion of uniform physical mass gap. T finite at this stage; we pass stationary limit by local source construction rather than silently identify spectra across different spaces.

## 5. Actual source, local filter and finite-cube atom bound

Fix original genuine F_i=M_i(h)-E_mu M_i(h) with preferred staple and exact canonical r5 as in directive; fixed bounded real |h|<=r. For finite periodic T let F_T have same local neutral formula with actual finite-T mean. Conditional raw six-staple kernels and actual finite-T source functions are continuous local bounded. The fixed finite spatial torus stationary limit of cylinder expectations is the actual state in the directive (positive compact transfer); F_T local means converge, stationary no-log true source variance ||F||₂²<=C_r |h|⁴ beta^-4. We do not assert finite-T no-log uniformly before limit.

Take any actual fine spacetime cube Ω_R of raw links containing source stencil and canonical update sites, with proper finite halo; short finite axes saturated when applicable. Select finite interior raw update set I⊂Ω_R whose incident halo lies in Ω_R and graph distance m=dist_dependency(source support S,I^c)>=c R-C for sufficiently large R in the standard incident-link geometry, shortest periodic distances on unsaturated axes and no artificial boundary on saturated axes. When R small use the trivial actual variance bound. For T sufficiently large relative this cube and ell, no original-time wrap in this localization. Dependency graph joins raw links sharing plaquette, max degree D<=18.

Actual finite generator H_I=sum_{e∈I}(I−E_e), local P_t^I=exp(-tH_I). It preserves mu_T, support in I and incident halo and original source, gauge invariance. The v15 checked graphic coupling uses same rate-one Poisson clocks and conditional sampling marks at sites in I for P_t^I and full P_t^{raw}. A difference reaching S requires a backward chronological dependency path of length m from S to I^c. Clock-only event bound p<=|S|(Dt)^m/m!, independent initial fields, valid repeated sites by factorial moments. At t=m/(4eD) (Euler's e), p<=|S|4^-m. Using stationary marginal equality and Cauchy inside the expectation on the clock event gives exact true L² comparison

||P_t^I F_T−P_t^{raw}F_T||₂²<=4p||F_T||₂².

By actual finite periodic spectral bound (3)-(4), ||P_t^{raw}F_T||₂²<=exp(-2 gamma t)||F_T||₂². Triangle therefore gives

||P_t^I F_T||₂² <= [2 exp(-2 gamma t)+8 |S|4^-m]||F_T||₂².   (5)

Both F_T and P_t^I F_T are bounded local functions for this fixed cube I; finite exponential converges in sup norm via finite Poisson expansion, with update kernels independent of T for sufficiently large T. Thus (5) passes by actual cylinder convergence to stationary mu at fixed finite spatial V. For all sufficiently large R,

**||P_t^I F||₂² <= C_r |h|⁴ beta^-4 exp(-c gamma R).**       (6)

Constants use gamma<=1, m>=cR-C, bounded source support. This is a genuinely localized source filter, valid for cubes not saturating every spatial axis as well as saturated ones. Unlike direct two-time-endpoint screening, the outside may include same-time spatial side shell: it is handled by true local tower plus full auxiliary dynamics comparison, not removed by a false Markov factorization. At fixed V the nonuniform gamma is so small that this may give almost no quantitative improvement before the spatial axes saturate. No cross-section uniformity claimed.

Every e∈I can use the exact bounded local corrector U_e=integral_0^t P_s^I F ds; differentiation yields F=sum_{e∈I}(I−E_e)U_e+P_t^I F. Finite Poisson series truncation with explicit uniform error as in v15, no unknown exterior expectation used as applied correction. Genuine outside conditioning kills every correction by tower, and canonically updated sites all in Ω_R, hence E_Ω_R F=E_Ω_R r5. Thus J_out(R)<=||P_t^I F||², proving actual outside mean bound (6) at each finite spatial cross-section.

For the legitimate localized auxiliary self-adjoint H_I in stationary L², source spectral measure sigma_{I,F}(A)=||1_A(H_I)F||². For any 0<=u<=gamma/2,

sigma_{I,F}([0,u]) <= exp(2ut)||P_t^I F||²
 <= C_r |h|⁴ beta^-4 exp(-c' gamma R).

Indeed apply spectral theorem to (5) in limit; first term exp[-2(gamma-u)t]<=exp(-gamma t), second exp(2ut)4^-m remains exponentially decaying since gamma<=1 and t=m/(4eD). Includes the atom at zero (finite I actual complement-conditional invariant) and near-zero nonatom. No identification with physical time energy spectrum. Equivalently the explicit finite-time filter provides the source residual bound directly with the atom retained. We have not asserted any gap for H_I itself above its invariant atom; source-specific low mass is derived from comparison with proved finite-cross-section full-generator gap and locality.

## 6. Strict cutoff/volume limitation, next need

At finite spatial V, convert (6) to any desired fixed polynomial power q>3 in dimensionless R/L with prefactor

A_L <= C_(q,r) |h|⁴ beta^-4 [1+(gamma L)^-1]^q,
gamma>= c exp(-C beta² V²).

Physical radius a_lat R, matching physical scale a_lat L. This finite-cross-section prefactor is not admissible uniformly as V grows or beta→infinity: even fixed V with beta logarithmic in inverse spacing produces a superpolynomial worst cost. We do NOT treat this as the target inherited v9 budget. Prior v13 fully saturated direct Markov bridge gives a sharper exponential rate in beta V for that geometry; do not count same saturated decay as an improvement here. Distinct results are actual finite-width block coupling gap, cut-surface comparison to raw sampler and localized filter valid even with unsaturated side boundaries, explicitly controlling atom plus near-zero weight. Need a much stronger source-specific physically uniform auxiliary spectral bound or outside-cube estimate with true weak-coupling and growing spatial geometry; the general source problem remains red. No assumed global auxiliary gap, independence, flat path, uniform local tensorization, whole-shell expectation used as correction, or physical transfer identification. No physical Yang-Mills mass gap.

Sources: exact v25 directive/replay; actual finite spatial periodic raw W/K transfer and bridge (v13 saturated endpoint TV); v24 true interface conditional variance comparison dd15395; v15 accepted graphical localization and source filter; actual stationary neutral-source moments. New proof is actual sliding temporal block coupling and resulting raw auxiliary gap with local spectral/atom corollary. Author: Uncle Ted.
