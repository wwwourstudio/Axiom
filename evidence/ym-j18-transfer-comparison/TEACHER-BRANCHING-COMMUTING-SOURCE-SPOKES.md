# JEPA v19: complementary commuting source-spoke block and pair-defect branching rule

Author: Uncle Ted.

Provenance: exact learned problem-only directive at 9f97daa9b06827b2362a83680fb63d78cadb5e96, evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v19/teacher-branching-residual-problem-decision.json; canonical fourth advancing-ray branch 44eec990 independently audited at 24c63a8. Method independently chosen: actual nonadjacent parallel-link conditional product, leading normalized-sum pair-defect expansion, and a signed network substitution rule. Native curriculum proxy is not physical proof probability. Analytic result, not native Lean compilation or training.

**Result:** on the exact r5=E_f0 E_g E_f E_i E_e F of the directive, three further complementary source spokes can be genuinely integrated, in any order within the commuting block. Each removes a strictly positive fixed fraction of the previous true residual for large beta, uniform in spatial volume. The coefficient of dependence on any as-yet-unupdated clean spoke in this block has uniform positive leading linear norm. An explicit independent-block pair-defect replacement rule extends to arbitrary finite path-framed pair networks with independent updated endpoints and controlled integrated error. Its absolute coefficient norm need not contract, so this is NOT a depth-uniform spatial contraction or proof of q>3. All actual kernels, finite supports and errors below are explicit.

## 1. Exact geometry and inherited leading canonical residual

Use the same genuine stationary unpinned SU(2) Wilson raw probability mu_beta at fixed finite nondegenerate dyadic spatial periods >=4, with original Euclidean-time stationary limit. All E_l are actual single raw-link conditional expectations. Source i=(x,mu_direction), preferred side +nu, e=x+nu, f=x+nu+rho, g=x+nu+rho+sigma, all parallel mu_direction, and distinct transverse axes nu,rho,sigma. F=M_i(h)-E M_i(h) with fixed real |h|<=r. At h=0 everything below vanishes. Use gamma=25h^2/(108 beta). The audited advancing-ray theorem for k=2 gives

r4/gamma = R + sum_j p_j tilde d(b,z_j)+epsilon,
||epsilon||_2 <= C_r beta^-2,

where p_j >=0, P=sum_j p_j=961/1296; b=B/|B| is normalized sum of five nonpreferred staples of i in its quaternion frame, d(u,v)=1-u dot v, tilde denotes actual centered expectation. Every z_j is one of the finitely many unit directions in the first two advancing-front operations; R is the remaining finite centered scalar-defect expression independent of b. All transport maps involve only transverse raw links. In particular the central parallel edges on which R and z_j depend are contained in e,f,g and their nearest parallel staples, excluding the original preferred source B dependence. The actual upper variance ||r_l||²<=Var M_i<=C_r |h|^4 beta^-4 holds for every projection composition.

Denote the five central parallel source nonpreferred links by offsets -nu, +rho, -rho, +sigma, -sigma. Let C be the four clean spokes with offsets -nu,-rho,+sigma,-sigma; the omitted +rho can also occur in f's other staple directions and is deliberately NOT treated as clean. For all c in C, its central parallel edge is outside every non-B stencil above: distances to e,f,g are at least two, with periodic periods >=4 (for the two-step same-axis difference, distance is still two at period four). The selected edges are pairwise nonadjacent in the transverse nearest-neighbor graph, including +sigma and -sigma. No plaquette contains two such parallel raw links. Transverse transports never use them. Hence R, every z_j, and every conditional field of one clean spoke are independent **as functions** of every other clean raw edge. This is an exact raw action factorization, not assumed independence of random staples. Given the complement of C in the finite Gibbs law their true conditional joint law is the product of the four actual vMF laws; the statement persists in the stationary DLR law because it is finite and local. Their conditional means m_c in the source frame are measurable in the complement, ||m_c||<=1, with actual concentration <=6 beta. The E_c commute. E_f0 with f0=x-nu is exactly the first clean-spoke projection already accepted in v19. It is not counted anew.

## 2. Actual leading source sum expansion and simultaneous partial integration

Write B=sum_{a=1}^5 A_a, A_a transported unit raw parallel links in source frame; at B=0 use the specified gauge-covariant unit convention. The true no-log local deficit estimates imply for every fixed moment p that 5-|B| and all d(A_a,A_b), d(A_a,z_j) are O_Lp(beta^-1), via source and fixed local path chord triangles. On good |B|>=4,

|B|²=25-2 D, D=sum_{a<b} d(A_a,A_b),
z dot B=5-sum_a d(z,A_a).

Taylor expansion of inverse length about 5 gives

d(z,b) = (1/5) sum_a d(z,A_a) - (1/25) sum_{a<b} d(A_a,A_b) + O_L2(beta^-2).

The error is bounded by C times D²+D sum d on good set, and the bad resultant event has exponentially small actual probability by incident plaquette deficits. Centering leaves an O_L2(beta^-2) error. This is the actual integrated expansion, not pointwise arbitrary-pins linearization. Thus

r4/gamma = R + center[ P-(1/5) H dot sum_a A_a -(P/25) sum_{a<b} (1-A_a dot A_b) ] + O_L2(beta^-2)

where H=sum_j p_j z_j and center removes actual mean. The harmless constant P can equivalently be obtained from summing the first d terms. All z_j have norm one and ||H||<=P.

For K subset C, define X_a^K=m_a if a in K, A_a otherwise. Exact conditional product law and linearity of each distinct-variable dot term imply

r_K/gamma = R + center[ P-(1/5) H dot sum_a X_a^K -(P/25) sum_{a<b} (1-X_a^K dot X_b^K) ] + epsilon_K,
r_K=(product_{a in K} E_a)r4, ||epsilon_K||_2 <= C_r beta^-2.

For a pair with one replaced endpoint, the other is measurable under the corresponding conditional; for two replaced endpoints independence holds conditional on C-complement. There are no squared same-variable terms. E_K leaves H,R intact. Errors contract exactly; this uniform finite-block bound does not need sequential Taylor approximations. Conditional mean fields of already updated clean edges never depend on another clean edge, so no hidden reappearance of earlier kernels within C.

The canonical r5 is precisely r_{K={-nu}}. For each c in C minus K, the remaining scaled leading dependence on its raw unit A_c is exactly a linear term -V_{K,c} dot A_c with

V_{K,c}=(1/5) H-(P/25) sum_{a != c} X_a^K.

All terms of this coefficient are measurable in the complement of c, including each m_a (no shared plaquette). All four other vectors have norm<=1. In the actual stationary law H is nearly aligned with any z_j of positive weight: the finite common source-frame transport gives ||z_j-z_1||_2<=C beta^-1/2 by chord moment estimates, hence ||H-P z_1||_2<=C beta^-1/2. Since H excludes c, the event G={|H|>=9P/10} is c-exterior measurable and has probability >=1-C/beta. On G,

|V_{K,c}| >= (9P/10)/5-4P/25=P/50.

No conditional concentration or orientation of the other replaced vectors is required. The actual conditional unit A_c vMF has concentration <=6 beta. The inherited theorem that every unit projection has variance >=c(1+kappa)^-2 (including zero concentration) gives

||Q_c center[...X^K...]||_2² >= c (P/50)^2 beta^-2 P_mu(G) >= c' beta^-2,

for sufficiently large beta. This bound does not assume the true variance of a mean-field model. Contracting the O(beta^-2) scaled error by Q_c=I-E_c then yields

||Q_c r_K||_2 >= c_r |h|² beta^-2.

Since ||r_K||²<=C_r |h|^4 beta^-4, exact projection orthogonality implies ||r_{K union {c}}||² <=(1-eta_r)||r_K||² for fixed eta_r>0, with the same eta over the finitely many choices of K,c (decrease eta if needed). In particular from the exact already accepted r5, choose the remaining clean spokes -rho,+sigma,-sigma in that order: r6,r7,r8 each satisfy this strict fraction. The resulting block bound is ||r8||²<=(1-eta_r)^3 ||r5||². This is one actual complementary finite block, not three independent unrelated branches chained. Equivalent permutations of the three new spokes give the same terminal residual. Count overlapping worker proofs of the same update only once.

At each step the corrector U_c is the previous exact conditional composition applied to M_i(h)-1, not the unknown spatial-shell conditional mean. These functions are bounded gauge invariant; true conditional expectation preserves both properties. Supports grow by the raw incidence halo of the updated edge; the entire three-spoke extension lies within a fixed finite halo of the canonical stencil, and (I-E_c)U_c pairs to zero against any exterior-shell test outside that halo by tower. The scaled error bounds and beta thresholds are uniform in volumes, but fixed-block constants do not imply iteration with a radius-dependent rate.

## 3. Reusable branching substitution on finite independent parallel-link blocks

The preceding proof isolates a general algebraic closure on actual finite pair-defect expressions, not an independence approximation. Consider a finite network of transported raw parallel unit quaternions and fixed exterior unit directions, with frame maps formed from transverse raw links. Let J be a selected set of distinct parallel raw links, no two in a plaquette, with every fixed direction exterior-J measurable. In each pair defect d(u,v) assume the endpoints are distinct raw variables or exterior vectors: two different transports of the SAME updated link require second conditional moments and are not included. For any endpoint A transported from a link in J, let W_1,...,W_6 be its six actual staple unit directions in that transported frame. They involve no selected central link. Conditional E_J A=m_A, actual vMF mean. Let bar W=(1/6)sum_s W_s and D_A=sum_{s<t}d(W_s,W_t). The exact normalized conditional mean has the expansion

m_A = bar W [1+D_A/36-1/(4 beta)] + O_L2(beta^-2)

provided the endpoints and staples have the inherited actual finite-path chord moment bounds. Indeed |sum W|²=36-2D_A, and the radial m(beta|sum W|)=1-3/(2 beta|sum W|)+O(beta^-2). On |sum W|>=5 expand 6/|sum W| and the radial factor, then use true local deficit moments; on bad set use exponential tail. Uniformly for fixed p the same estimate is valid in L^p by the same higher moments. For a fixed exterior unit v aligned in actual moments with W_s, 1-bar W dot v=(1/6)sum_s d(W_s,v)=O_Lp(beta^-1). Hence

E_J tilde d(A,v) = (1/6)sum_s tilde d(W_s,v) -(1/36)sum_{s<t} tilde d(W_s,W_t) + O_L2(beta^-2).

The 1/(4 beta) radial constant disappears on centering. For two distinct selected endpoints A,B, the true conditional product (independence conditional on exterior J) gives E_J(A dot B)=m_A dot m_B. Using the same expansion, the actual bound 1-bar W dot bar V=(1/36)sum_{s,t}d(W_s,V_t)=O_Lp(beta^-1) and product moment control,

E_J tilde d(A,B) =
 (1/36)sum_{s,t} tilde d(W_s,V_t)
 -(1/36)sum_{s<t} tilde d(W_s,W_t)
 -(1/36)sum_{s<t} tilde d(V_s,V_t)
 + O_L2(beta^-2).

This is a simultaneous branching rule with actual exterior staple endpoints. It includes all 36 cross terms and both 15 internal-pair subtractions. Terms wholly exterior remain exact. Directions transformed differently along distinct paths must retain their actual transports; no identification of different holonomies is allowed.

For an expression with deterministic signed coefficients a_t, let C1=sum |a_t|. The substitution maps one selected endpoint's coefficient absolute mass to <=17/12 times that mass, and two selected endpoints to <=11/6 times that mass. Unaffected mass is unchanged. The signed sum of new coefficients per replaced term is 7/12 for one endpoint, 1/6 for two, but these do NOT bound the absolute coefficients or residual norm. In particular this is not a proof of geometric damping of the total pair network. If common-frame path lengths are <=L, the actual local path triangle bounds pair-defect moments by C_p (L+1)^2/beta. The error in the block substitution is then <=C (L+1)^4 beta^-2 times the sum of the absolute coefficients of affected terms; existing actual L2 residual error is contracted. Each update's support expands by at most one raw local incidence halo beyond the selected network (transport paths already present); repeated blocks must explicitly track any new path frames and same-link collisions. Under a fresh deterministic block schedule, the cumulative error bound is the sum of these coefficient-weighted costs, not automatically finite. This rule supplies a well-defined reusable branching family wherever these conditions hold, including the source-spoke block above; it does not claim the family remains closed when arbitrary revisits produce same-link terms or when exterior directions contain new selected links.

## Remaining gate

Actual canonical r5 has three complementary strict gains, and one finite independent block removes the selected four clean source raw dependencies in the exact terminal residual. This removes rather than merely advances those four actual coordinates. The omitted +rho source spoke and the new six-staple exterior conditional fields can retain dependence. The signed pair substitution incurs internal negative terms; coefficient mass may grow, and the present argument has not proved a depth-uniform norm contraction, bounded cumulative error over expanding branching networks, or q>3 spatial shell decay. A method controlling those signed internal terms and actual evolving source dependence (or a genuinely different quantitative construction) is still required. No circular global auxiliary gap, unknown full shell projection, Wilson nondecay counterexample, continuum existence or Yang-Mills mass gap claim.

Sources: v19 directive, canonical advances and floor 44eec990/24c63a8, prior actual local source variance and radial directional lower estimates 9847212/42ff2eb, actual no-log moments f63aa05/de88929. Author: Uncle Ted.
