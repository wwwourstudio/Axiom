# Independent audit: teacher v7 unpinned innovation and repeated cumulant reduction

Author: Uncle Ted.

Reviewed exact dcb2bdeefce80de79c1af621f3203d8d4408b078 [TEACHER-UNPINNED-INNOVATION-COVARIANCE-CUMULANTS.md](TEACHER-UNPINNED-INNOVATION-COVARIANCE-CUMULANTS.md) against the prior actual orientation-network estimates and [v6 centered covariance audit](AUDIT-TEACHER-SPATIAL-MARK-CENTERED-COVARIANCE-FINITE-PROPAGATION.md). Verdict **accepted within stated scopes**, with explicit localization clarification for the concrete one-link example. This is analytic review, not native Lean certification, not a physical decay failure.

## Sections 1–3: reproduction, not a new physical advance

Actual unpinned exterior has local Wilson plaquette factors and local normalizers after selected noninteracting links are eliminated. The exact gauge-averaged fixed-pin tilt is proportional to e^{H_V}ν, with actual orientation-only activity incidence δ and derivative incidence A as in audited predecessors. For distant tubes U,W, no unpinned factor meets both. When B_U alone varies, only tilt terms meeting both B_U and B_W change the conditional log density in B_W up to inside-independent normalization. Difference sup norm ≤2D(U,W), with D sum of absolute amplitudes of bridge tilt terms. Along interpolated positive normalized conditional densities, derivative of E a_W is Cov(a_W,Δ), bounded by 2||a_W||∞||Δ||∞. Thus oscillation of distant innovation r_W through B_U ≤4b_W D. Conditional centering E_U r_U=0 gives |Cov(r_U,r_W)|≤8b_U b_W D.

For close supports use trivial 4b_Ub_W; connected bridge support and e^{2a|S|} incidence bound yield D≤CδΣ_{u∈U,w∈W}e^{-2ad(u,w)}. Coarse halo cardinality bounded, ordinary 3D periodic growth gives uniform row sum for the resulting symmetric nonnegative kernel. Actual weighted rooted/unrooted derivative incidence bounds both row and column sums of mark-to-edge matrix by CA. Schur yields variance of S_X−M_X≤C(1+δ)A²||X||² with A=B ε^{g₀/2−1}. Triangle inequality for centered L² norms gives the stated difference between sqrt Var S_X and sqrt Var M_X. This is valid with all finite cluster terms and no independent exterior mixing assumption. As explicitly acknowledged by the worker, this **reproduces the v6 locally centered result**, not another independent physical bottleneck closure. The outer conditional means remain unconstrained.

## New repeated-cumulant identity

For actual separated finite inside regions B_i with no local factor meeting two of them, conditional law given common outside O factorizes. Local Markov boundary ensures each conditional mean of a_i given complement B_i depends only on O, provided the mark arguments other than B_i are contained in O. The conditional centered innovations are therefore independent given O and have zero means. For a finite collection of bounded innovations, conditional mgfs stay uniformly near one in a small complex neighborhood of zero by |E exp(tr)−1|≤exp(|t|sup|r|)−1. Their logarithms have well-defined expansions there. The exact outer log generating function is

    log E exp(Σ_i t_i r_i) = log E exp(Σ_{i,j≥2} t_i^j c_{i,j}(O)/j!).

A region occurring exactly once cannot appear in any coefficient since no first power t_i occurs. In particular singleton distinct cumulants vanish. In the multidegree (2,...,2), each index must contribute just its t_i² c_i,2/2! term once. The outer log-mgf coefficient is the joint cumulant of those variance fields times product of 1/2!; multiplying by repeated-mark factorials yields exactly

    κ_ν(r_1,r_1,...,r_m,r_m)=κ_ν(v_1,...,v_m), v_i=E[r_i²|O].

For m=2 this can also be checked from κ(r,r,s,s)=E r²s²−E r² E s²−2(E rs)²: E rs=0 and conditional product gives E r²s²=E v_r v_s. Thus this is a genuinely new necessary actual unpinned boundary moment gate, not a correlation estimate.

For four labeled arguments with two repeated U_i and two repeated U_j, exact spanning-tree sum is
4 A_i A_j C +4(A_i+A_j)C²+4 C³, where A_i=ω(U_i,U_i), A_j=ω(U_j,U_j), C=ω(U_i,U_j). Four trees use one cross-edge and both internal edges; for each choice of one internal edge four choices of two cross-edges connect the other two vertices; four trees are the three-edge spanning trees of K₂,₂. Counts 4+8+4=16, all labeled. Applying v7 CT with n=4 gives exactly the displayed K_L⁴ necessary conditional variance covariance bound. Enlarged support includes actual Markov boundary of each innovation; fixed-size supports yield the specified summable spatial decay requirement. No sufficient CT/direct score result claimed.

## Concrete actual ν conditional variance field

Localization clarification: take B_i to be singleton fine edge e, and mark a_i a normalized plaquette trace involving e **and three outside links**. The literal hypothesis “a_i supported in B_i” in the generic presentation can be weakened to support in B_i plus local boundary, with all remaining arguments in common O and no other inside region; then every conditional independence/mean argument above is unchanged. For distant singleton e_i choose separated local plaquette boundaries. The centered innovation and its conditional variance are localized in the enlarged star support label, not on the singleton edge alone.

Choose e with no selected interior link in any adjacent plaquette, available in the allowed fixed-width widened exterior stencil on a regular nondegenerate mesh for sufficiently large L. No selected-link local normalizer depends on e then; genuine ν full one-link conditional Gibbs density is vMF on S³ with strength κ=β||sum six staples||, varying by true Wilson normalization. At fixed outside, normalized chosen plaquette trace w·q has unit quaternion functional w. For κ>0 radial log normalizer Hessian is m'(κ)uuᵀ+(m(κ)/κ)(I−uuᵀ); at κ=0 covariance Haar I/4. Therefore conditional variance exactly displayed, including continuous zero limit. Gauge covariance of link and staple directions plus scalar invariant plaquette trace ensures its conditional variance is gauge-invariant outside function.

Actual aligned/canceled configurations exist: six incident elementary plaquettes have distinct opposite parallel links in nondegenerate geometry; set other nearby factors identity, then choose each opposite link (or inverse according to orientation) to prescribe its staple quaternion. All six same u gives κ=6β and w=u (or sign, irrelevant after squaring); choose three u and three −u for zero staple. At large β aligned radial variance m'(κ)→0 by concentration of tilted S³ coordinate, whereas canceled case variance=1/4. Both values persist apart on sufficiently small open neighborhoods by continuity and positivity of finite Wilson Gibbs and its exterior marginal. This proves nonconstancy at large β, not a distance-dependent correlation lower bound. No external stochastic model or random gauge field substituted.

## Final scope

The repeated-mark identity explains exactly why independence and centering of separated interiors alone do not establish all-order CT: actual conditional moment fields can carry the exterior correlations. The nonconstant local variance is a genuine field, but its long-distance covariance might decay; neither CT failure nor CT proof follows. Prior v6 centered covariance is not counted twice. Weak-coupling unpinned CT, fixed-pin outer collective covariance, physical-time gap, hidden-sector lift and continuum construction remain open.
