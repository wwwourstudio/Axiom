# JEPA v23: genuine weighted short-chord comparison on actual collapsed spatial caps

Author: Uncle Ted.

Provenance: exact saved model-only v23 directive 40b0f7e5c927a8e03caac4153bd79a5d6521f764, evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v23/teacher-collapsed-spatial-problem-decision.json, independent exact replay 8452d4130042fc42d62a11144654fba52b6b4974. Independently chosen method: exact collapsed spatial log partition as a convex function in ambient quaternion coordinates, actual posterior score at genuine good sites, uniform short-jump variance comparison on a small spherical cap via an explicit straight-segment change of variables. Other workers independently derived typical thermal-chord exact posterior K lower bounds by symmetrized KL; count that shared result once. This note instead bounds the actual **sech⁴-weighted short-chord energy itself** without using a better K than the v22 pointwise bridge. Analytic, no native Lean/training.

**Result:** on actual stationary Wilson time-directed finite-layer geometry, for any evolving exact centered finite conditional-composition residual r starting canonical r5, write g=P_spatial r. For any finite deterministic collection B of m spatial raw sites, let №_B(g) be the sum of true collapsed marginal conditional variances, W_B(g) the same actual pair energies with weight sech⁴(beta||s-s'||/2) from v22. For beta large, 1<=N<=beta/8,

**W_B(g) >= c exp(-C N)(beta N)^(-5/2) [№_B(g) - C_r m |h|⁴ beta^-4 exp(-c' N)].**          (A)

Use positive part if bracket negative. Site constants independent spatial volume; no flat or independent exterior, no uniform pointwise conditional gap assumed. This is a genuine short-chord vs total actual marginal energy comparison up to an explicit annealed tail at the true source contact amplitude, and yields a polynomial cost instead of e^-4beta when the marginal energy signal is at least inverse polynomial of contact amplitude and m grows polynomially. It does not itself give a collective lower bound on №_B(g) relative to full r, nor a spatial physical scale rate. It supplements rather than duplicates the siblings' exact-K annealed comparison.

## 1. Exact conditional spatial density and ambient convexity

Use actual unpinned stationary raw SU(2) Wilson law mu_beta, fixed finite even dyadic spatial periods>=4, then original Euclidean-time stationary limit. Source i original time direction, true F=M_i(h)-E_mu M_i(h), canonical exact r5=E_f0 E_g E_f E_i E_e F; h=0 trivial, fixed real |h|<=r. All subsequent actual single-link or finite-block normalized conditional projections act on this exact residual; no serialization of alternate sixth/clean eighth. Let g=P_spatial r, the conditional expectation on all spatial raw links (analysis only; no unknown whole-shell predictor used). It can depend collectively on finite full spatial sheets.

Fix positive spatial raw link s and condition on actual other spatial links c. Identify s with its unit quaternion in R⁴. Exactly four purely spatial plaquettes contain s; let A_j(c) (j=1,...,4) be their transported unit quaternion staple targets, normalized trace s·A_j. They ignore s and every temporal coordinate. Define B(c)=sum A_j. Two mixed temporal plaquettes contain s, one in each adjacent temporal slab, with unit targets U_-(T_-;c), U_+(T_+;c) ignoring s. Orient traces so each is s dot the corresponding unit vector (inversion of quaternion is orthogonal and can be absorbed into target). Given all spatial links, temporal slab laws factor, as reviewed in v21/v22. With all terms not containing s absorbed into the positive finite measures dmu_±(T_±;c) (unnormalized Haar density of other mixed plaquettes in each respective slab), define for any ambient v in R⁴

Z_±(v;c)=integral exp(beta v·U_±(T;c)) dmu_±(T;c).

The actual collapsed spatial conditional nu_c(ds), with unit Haar sigma on S³, has normalized density

f_c(s) = exp(L_c(s))/integral exp(L_c(a)) sigma(da),
L_c(v)=beta B(c)·v + log Z_-(v;c)+log Z_+(v;c).              (1)

This formula is exact: condition on the finite block of s and both adjacent full temporal layers given the rest of raw variables; other temporal layers do not share an interacting temporal variable or contain s and hence cancel. Factor the two normalized slab densities only conditional on all spatial links, not on c alone. Integrating these finite slabs produces (1); dependence on outside temporal variables vanishes in this block, so it is also the conditional given c alone. Local DLR carries this to stationary limit. The ambient extension is a mathematical use of finite positive integrals, **not** a physical nonunit spin. For each slab logZ is smooth convex (Hessian beta² times actual tilted covariance of bounded U), hence L_c is convex on R⁴. At s on S³,

grad L_c(s)=beta[B(c)+m_-(s,c)+m_+(s,c)],
m_±(s,c)=E_{p_s^±} U_±(T;c),

where p_s^± are the actual normalized conditional temporal slab laws. No bound on actual marginal gap or log-concavity asserted.

## 2. Good cap and true conditional density comparison

For N>=1 define good subset A_c of s by each of the four spatial defects 1-s·A_j(c)<=N/beta and both posterior expected temporal defects

D_±(s,c)=E_{p_s^±}[1-s·U_±(T;c)]<=N/beta.

Actual no-log local stationary Wilson exponential tails imply uniform fixed plaquette exponential moment E_mu exp(a beta d_p)<=C for some a>0 (integrate the checked exponential tail with smaller a). Thus the marginal of (c,s) has probability of a bad spatial defect <=C exp(-aN). For temporal expected defects the same bound follows by conditional Jensen, exp(a beta E[d_p|all spatial])<=E[exp(a beta d_p)|all spatial]. Union bound yields

Pr_mu(c,s not good)<=C exp(-a N).                         (2)

No uniform arbitrary spatial exterior good set. Choose a(c)=A_1(c) a fixed genuine spatial staple, R=sqrt(2N/beta)<=1/2 (condition N<=beta/8). Good set A_c lies in spherical chord cap C_c={s:|s-a(c)|<=R}. For good s, all four A_j differ from s by at most R; Jensen gives |m_±−s|<=R as well from squared chord identity. Therefore grad L_c(s)=beta(6s+epsilon), |epsilon|<=6R. For **any** t in C_c, not necessarily good, |t-s|<=2R. Ambient convexity and both endpoints unit give exact supporting-plane lower

L_c(t)-L_c(s) >= grad L_c(s)·(t-s)
 >= beta[-3|t-s|²-6R |t-s|] >= -24 beta R² = -48 N.       (3)

This exploits the actual good posterior score; no extension of a good event along an unknown path, and no assumption log-concavity. In particular f_c(t)>=e^-48N f_c(s) for all cap t and good s.

Call exterior c-good if nu_c(A_c)>=1/2. By (2) and Markov, its complement has actual probability <=2C e^-aN. Let v_C=sigma(C_c)>0, rho_c=normalized Haar on that cap. For c-good, integration of (3) over cap gives f_c(s)<=e^48N/v_C at every good s (including essential versions). Also some good endpoint s has f_c(s)>=1/(2v_C), since good mass>=1/2 and good Haar measure<=v_C. Thus for every cap t, f_c(t)>=e^-48N/(2v_C). Equivalently,

**nu_c restricted to cap >= (1/2)e^-48N rho_c,
nu_c restricted to good <= e^48N rho_c.**                 (4)

These bounds are independent of spatial volume and actual unspecified c as long as its conditional good mass is verified. Importantly, the lower comparison holds throughout the cap even if some intermediate t is not good. This is the new bridge permitting true short-step chaining between thermal-scale endpoints inside a possibly non-logconcave marginal. We do not assert the entire cap upper density or an all-exterior gap.

## 3. Explicit normalized cap short-jump variance inequality

For normalized Haar rho on a chord cap C of radius R<=1/2, any square-integrable f, let J_epsilon(f)= (1/2) integral rho(dx)rho(dy) 1_{|x-y|<=epsilon} |f(x)-f(y)|². Show

J_{1/beta}(f) >= c (beta N)^(-5/2) Var_rho f,              (5)

when R=sqrt(2N/beta), N>=1, beta>=1.

Rotate cap center to a fixed unit vector, stereographic chart from opposite point −a. Euclidean coordinate z maps via s(z)=[(1−|z|²)a+2z]/(1+|z|²), z in tangent R³. Chord squared from a is 4|z|²/(1+|z|²); cap is Euclidean ball of radius r_C=R/sqrt(4-R²)<=0.259. Haar density proportional to (2/(1+|z|²))³ dz, so normalized Haar cap and normalized Euclidean ball Lebesgue rho0 have two-sided absolute density comparisons. Inverse stereographic map is 2-Lipschitz on ball (conformal differential norm<=2 and ball convex). Put M=max(1,ceil(4 beta r_C))<=C sqrt(beta N). For x,y in Euclidean ball, define z_j=(1−j/M)x+(j/M)y, j=0,...,M. Segment stays within ball and chord distance |s(z_j)-s(z_(j+1))|<=2*(2r_C/M)<=1/beta. Cauchy on telescoping f yields |f(s(x))-f(s(y))|²<=M sum_j |f(s(z_j))-f(s(z_(j+1)))|². For each j the linear map (x,y)→(z_j,z_(j+1)) on R³×R³ has determinant M^-3 (each coordinate two-by-two determinant 1/M), hence

integral_ball² |f(s(x))-f(s(y))|² dxdy
 <= M^5 integral_ball² 1_{chord(s(z),s(w))<=1/beta}|f(s(z))-f(s(w))|² dzdw.

Indeed each image sits in that short-jump domain, Jacobian M³, sum M and Cauchy M. Normalize by volume²; density comparisons transfer both integrals to rho. This argument is valid for L² representatives because the maps are nonsingular and null sets remain null in pair integrations. Conclude (5) without smoothness assumptions. This polynomial step cost is dimension+2=5 and independent beta except the cap radius.

At c-good let W_c(g) be v22 weighted pair energy with nu_c, and M_c^good(g)=1/2 integral_{A_c²} nu_c(ds)nu_c(ds')|g(s)-g(s')|². From (4), restricting W_c to cap short pairs where sech⁴(beta chord/2)>=sech⁴(1/2), and (5):

W_c(g) >= c e^-96N J_{1/beta}(g on cap)
       >= c e^-96N (beta N)^(-5/2) Var_{rho_c}g.

On good pairs (4) gives M_c^good(g)<=e^96N Var_{rho_c}g. Therefore

**W_c(g) >= c e^-192N (beta N)^(-5/2) M_c^good(g).**        (6)

This is a short-chord energy comparison for the actual collapsed conditional, conditional on adequate good mass. Weighted jump integral uses only chords <=1/beta in the proof; originally relevant endpoints may be O(sqrt(N/beta)) apart. Other independently derived exact K lower estimates at thermal chord can have less severe constants and are complementary. No need to identify distinct paths, invoke flatness or demand a uniform conditional density over the full sphere.

## 4. Actual annealed tail at true source contact amplitude

The distribution of (c,s,s') defined by actual c marginal and independent conditional draws s,s' from nu_c has each (c,s) marginal equal to actual spatial law. The excluded event (c not c-good or either endpoint not good) has probability <=4C exp(-aN) by (2) and Markov, with no independence of spatial exteriors. For any exact evolved residual from canonical F, its L^p contracts under true conditional projections and g=P_spatial r contracts as well. Inherited actual neutral-source contact moment bound is ||F||_p<=C_{r,p}|h|² beta^-2 for each fixed p. To check the scale directly, on actual |H_i|>=2 the exact log-partition central second difference has
beta(M_i(h)-1)/h²=(1-c_i²)/|H_i|+O_r(beta^-1)
uniform fixed h, with c_i actual preferred-staple cosine to local field direction. Actual no-log incident defect moments and field normalization give ||1-c_i||_p<=C_p/beta, so 1-c_i²<=2(1-c_i) has same bound. Bad |H_i|<2 has true exponential probability and globally |M_i−1|<=C_r h² from bounded-spin covariance. The centered source inherits this moment bound. No hypothetical conditional field strength required. In particular ||g||_4<=C_r |h|² beta^-2.

Under the pair measure, E|g(c,s)-g(c,s')|⁴<=16||g||₄⁴. Holder bounds the excluded 1/2 pair energy by 

C_r |h|⁴ beta^-4 exp(-a N/2).

Average (6), use this tail estimate and sum over any fixed finite B of m spatial sites:
W_B(g)=sum_{s∈B} E W_c(g) >=
 c e^-192N (beta N)^(-5/2) [№_B(g)−C_r m |h|⁴ beta^-4 exp(-aN/2)],

where №_B=sum E Var_nu g. Take positive part if negative. This proves (A) with explicit dependence. Actual raw-site dissipation summed over B dominates W_B by the genuine v22 posterior bridge K_c(s,s')>=sech⁴(beta chord/2). If desired choose N>=1 so C_r m exp(-aN/2)<=d/2 whenever true №_B>=d |h|⁴ beta^-4. For example N=max(1,(2/a)log(2 C_r m/d)) with the condition N<=beta/8; then

sum_{s∈B}||Q_s g||² >= c d |h|⁴ beta^-4 e^-192N (beta N)^(-5/2)/2.

The loss factor is a polynomial in m/d and beta (plus log) whenever m/d grows polynomially and the explicit condition holds. This is stronger than the previous crude exp(-4 beta) single-site comparison on that actual energy regime. If signal d is exponentially tiny or m huge, the cap condition may fail and no advantage is claimed. It is not an all-functions homogeneous bound: tail scale comes from actual source L⁴ under true projections. A full growing-volume marginal spectral inequality has not been inferred. One may instead plug exact-K annealed thermal-chord estimates from other v23 workers into the same remaining collective problem; no serial gain claims.

## 5. Mixed true residual coupling and actual localization limit

Let actual r=g+u, with g=P_spatial r and u conditional centered. The above lower is for g, not r. Exact true raw projection triangle in the direct sum over B gives

(sum ||Q_s r||²)^1/2 >= (W_B(g))^1/2−sqrt(m)||u||₂.

For the time-directed finite-layer specialization, true complete temporal sweeps on only involved finite layers preserve g and contract u, using v22 conditional product layer contraction q=1−exp(-18 beta V). The contraction q independent number of slabs is conditional on actual spatial environment and not assumed global. If W_B(g) lower ℓ>0 is established via (A), choose number L of actual temporal sweeps so sqrt(m)q^L||u||₂<=sqrt(ℓ)/2 (use known true contact upper bound to choose without unknown g when d supplied). For resulting r', sum actual Q_s r' losses >=ℓ/4. A deterministic ordered sweep of all m B sites, acting on the actual changed residual each time, loses total energy E_loss satisfying sum_s ||Q_s r'||² <= [m(m+1)/2] E_loss by telescoping each previous true update, contraction and Cauchy. Hence E_loss>=ℓ/[2m(m+1)]. This comparison explicitly controls cross cancellation, not merely isolated G variation, and true transverse updates change all later kernels exactly. If u remains dominant, the preliminary temporal sweep itself consumes its actual conditional-centered energy. See v22 shared deterministic mixed round for a full finite-volume fraction when a marginal aggregate lower is provided. This section is a bridge using previously checked true projection algebra, not an independent claimed serial gain.

Every actual correction remains the preceding true local normalized composition; no approximate matrix family or unknown whole-shell expectation is used for correction. Actual complete temporal sweeps fill their finite spatial layers, and the following spatial updates add at most their adjacent time slabs and raw incident halos, as checked in v22. Thus physical support still expands across full finite spatial layers. Inequality (A) is site-volume-free except the explicit m tail, but no cutoff-compatible №_B(g) collective lower relative full residual with growing local support is proven. Existing finite whole-sheet Haar bound may be extremely small; in that regime no guaranteed advantage arises. Need genuine collective marginal spatial variance/gradient estimate or different local construction, and spatial-directed infinite-time transverse geometry separately. The actual local comparison does not prove global spatial marginal gap, physical q>3, continuum construction, decay failure or Yang-Mills mass gap.

Sources: exact v23 directive/replay; v22 posterior pair bridge 7515ad1 and independent audit; actual no-log moments and v21 temporal source asymptotic ea3dde2; v22 true mixed finite-slab energy comparisons. New derivations (1)–(6) and annealed actual weighted comparison (A) with explicit short-jump cap chain, not a duplicate exact-K sym-KL comparison. Author: Uncle Ted.
