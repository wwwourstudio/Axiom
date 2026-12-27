# v73 actual collective nonradial thermal refresh of canonical source supports

Author: Uncle Ted.

Independent attack at the [actual frozen v73 directive](https://github.com/wwwourstudio/Axiom/commit/3290163b44908cc4a8f82c2a8911119ec2985e54), following audited [v72 singleton thermal axis exposure](https://github.com/wwwourstudio/Axiom/commit/8cea30932dede601506e9f576c95ea4f0f53f2e1). New result is a **collective nonlinear source-sector comparison with no exponential in the selected row count**, even though the moving-angle kernel need not preserve the angular distribution after conditioning on the private mates. The true canonical collective nonradial variance fraction relative to J remains open. No sum of incompatible singleton estimates is used.

## 1. Actual geometry and collective conditioning

Use the original stationary unpinned Wilson SU(2) μ, all original Euclidean time, actual ordinary negative flat face, v71-v72 opposite-mate subclass and source separation. For each selected old tangent q_i at face origin -R-1 and private opposite w_i at -R, use its actual farther inward opposite link u_i at -R+1 as in v72. Refine the actual pair class by requiring enlarged triples (q_i,w_i,u_i) disjoint and no plaquette incident to two distinct triples. This admits a bounded deterministic refinement of the eligible single face: all q_i distinct, the inward-shift maps to w_i and u_i are injective on a fixed face and link direction, and the three origins lie on disjoint parallel layers. Thus every raw link belongs to at most one triple. Each raw link shares a plaquette with at most 18 other links, so every triple conflicts with at most 3·19−1=56 other triples; a countable greedy coloring with ≤57 colors suffices. For different faces/corners or a changed matching map do not assume this count, and do not transfer summed source variances across overlapping refined groups. At each finite selected subgroup all actual source f=P_E F_i remains alltime. With Q now this subgroup, X=E minus its old coordinates, y=full complement Q,W, K=full complement Q,U, where U here denotes the farther inward u-list, **not the scalar old source variance**. K includes all w_i and X, and f is K,Q-measurable, functionally independent every u_i.

Given K, all q_i,u_i have genuine independent single-link vMF rows: q_i,u_i within a triple are parallel distance two in the normal direction (no common plaquette), and different enlarged triples do not meet any plaquette. The actual q field and actual u field, and A_i,b_i,O_i of v72, are all K-measurable because their defining plaquettes contain no variable from another triple; the excluded q_i,u_i never occur in each other's fields. The private w_i is fixed in K. No independence of K, X, y or exterior. Condition also on the full actual radial tuple t=(q_i·a_i), where a_i=A_i/|A_i| for A_i≠0, arbitrary fixed measurable unit vector for A_i=0. Then the old angular coordinates s_i on S² perpendicular to a_i are independent with their actual conditional densities p_i given K,t; independent also of the actual conditional u rows. Degenerate t_i=±1 fibers are trivial (zero probability for actual positive q row). Write φ(s)=f(K,Q) on this genuine conditional angular product. No assumption φ factorizes or is sparse.

## 2. Uniform-axis random rotation has a stronger exact kernel lower

On S² fix s, choose axis n uniformly and rotation angle θ uniformly on [0,2π). The law of s' rotated about n is invariant under rotations about s. Put z=s·s' and v=n·s, so v is uniform on [-1,1], independent θ. Rodrigues' formula gives z=v²+(1−v²) cos θ. For |v|<1 the conditional z density is

    [π sqrt((1−z)(1+z−2v²))]^-1,
    2v²−1<z<1.

Integrating v from 0 to sqrt((1+z)/2) (symmetry cancels the 1/2 uniform density) gives

    p(z)=[π sqrt(1−z)]^-1 ∫_0^sqrt((1+z)/2) dv/sqrt(1+z−2v²)
        =1/[2 sqrt(2(1−z))],   −1<z<1.

It integrates to one; no endpoint atoms. Uniform sphere would have density 1/2 in z, and azimuth is uniform by symmetry. Thus the random uniform-axis random-angle kernel has pointwise minorization

    P_unif(s,ds') ≥ (1/2) σ(ds').

No use of a Wilson spectral gap: exact auxiliary rotation law.

For each row define the v72 actual K,t good conditions at deterministic chosen L_i≥1 with L_i²≤c_0β (or K,t-adaptive L_i subject to this pointwise condition): |A_i|≥4, |H_(u_i)|≥3, |P_(a_i⊥) b_i|, |O_i m_(u_i)−a_i|, |P_(a_i⊥)H_(q_i)|≤L_i/√β, and t_i≥1−L_i²/(2β). On good row i, the true conditional u_i thermal chart lower from v72 gives its moving axis law ≥c exp(−C L_i²) σ. The old actual angular density p_i≤exp(2 L_i²) σ. Thus, conditional on K,t and current s_i, averaging the actual moving-axis rotation law yields the **actual kernel**

    P_i(s_i,ds_i') ≥ ε_i p_i(ds_i'), ε_i=c exp(−C' L_i²)>0

on good row i, uniformly in its angle. Choose c small so ε_i≤1/2. Bad rows assign ε_i=0. No claim that P_i preserves p_i (K includes w_i, unlike the natural marginal row given y). These are actual conditional kernels, not a product marginal law substituted for y.

For a bad A_i=0 or parallel/zero projected ℓ_i, choose the rotation subgroup fixing a_i and ℓ_i, using arbitrary measurable axis if needed so it keeps t_i; this is always a subgroup of the actual plane stabilizer. Good rows use precisely the original SO(2) axis rotation. Conditional y all these subgroup twirls are Haar orthogonal projections under the genuine product q pair-marginal law. Their product projects onto a larger invariant space than the full v71 angular twirl. Therefore the full original angular innovation dominates half the unconditional squared change of f when all these row subgroup rotations are independently performed, at the actual realized hidden axes. Evaluate that same nonnegative integral by K,t. Independence of all u conditional K,t and independent rotation randomizers give product kernel ∏P_i; no need that individual kernels preserve p_i.

## 3. Nonstationary product-refresh comparison pays every actual good-touch source support

Conditional on K,t, write each good-row kernel exactly as ε_i p_i+(1−ε_i)R_i with R_i a Markov remainder; for bad row ε_i=0. Independently sample Bernoulli refresh flags with probabilities ε_i. Let M be the set of refreshed old angles. Given M, the initial angles s have the actual product p; outgoing refreshed s'_M are fresh independent p_M, independent of the initial s_M and of both initial and final angles of rows in M^c. This follows directly from the product kernel decomposition; no stationarity of the remainder kernels is required. Condition on s_(M^c),s'_(M^c),M. Averaging the independent initial and final M angles gives

    E[(φ(s)−φ(s'))² | s_(M^c),s'_(M^c),M,K,t]
        ≥ Var_(p_M) φ(s_M,s_(M^c)).

The equality before inequality is the sum of the two variances (initial and final slice) and the squared difference of their means; dropping final variance and mean term is valid without comparing the final nonrefreshed marginal. Integrate initial s_(M^c), final remainder outputs, then flags.

Use the exact finite product Hoeffding decomposition of the actual φ under p at K,t. For nonempty support S let W_S(K,t) be the squared norm of its centered interaction component, so V(K,t)=Var(f|K,t)=Σ W_S. For fixed mask M the conditional erased variance integrated over initial retained coordinates is exactly Σ_(S:S∩M≠∅) W_S by orthogonality and zero-mean factors. Taking expectation over the independent flags therefore gives the genuine collective comparison

    **E A_ang(X) ≥ (1/2) E Σ_(S≠∅) [1−∏_(i∈S)(1−ε_i)] W_S(K,t).**       (1)

All W_S are actual canonical source sectors, and not ANOVA of a proxy source. The factor 1/2 is retained because the squared-change integral defines angular loss and only initial variance was guaranteed in a nonstationary kernel. This bound includes coherent high-support sectors and counts each once. For common admissible L, ε_i=ε 1_good_i gives weight 1−(1−ε)^#(S∩good), ≥ε if any member is good. Hence

    **E A_ang(X) ≥ (ε/2) V_good,**
    V_good=E Σ_(S:S touches at least one good row) W_S.                       (2)

Purely bad-touch supports may remain uncontrolled, and there is no factor exponential in N or requirement all selected pin histories simultaneously good. Large support with many genuinely good rows can get weight closer to one. This is a collective source-mass conversion, not merely N individual angular inequalities.

## 4. Actual source-weighted trimming with polynomial instead of exponential row-count cost

Let N be finite selected subgroup size and common deterministic 1≤L²≤c_0β. Each row has actual bad marginal probability ≤C exp(−c L²) by the finite local true plaquette defect bounds of v72; the enlarged conditioning K,t does not change this event's actual marginal probability, because the good quantities are true local K functions and t_i. No independence of these bad events needed.

Set V_*=E V(K,t). To bound bad-only source sectors, assign each nonempty support S to its least member i in a fixed order. Put M_i(K,t)=Σ_(S assigned i) W_S; thus Σ_i M_i=V(K,t), M_i≥0. Every bad-only support is assigned to a bad row, so

    V_*−V_good ≤ E Σ_i M_i 1_bad_i
                 ≤ [Σ_i E M_i²]^(1/2) [Σ_i Pr(bad_i)]^(1/2)
                 ≤ C_r A_h sqrt(N) exp(−c' L²).

The last step uses Σ_i M_i²≤V(K,t)², V(K,t)≤E[f²|K,t], and actual source L4 contraction ||f||4²≤||F_i||4²≤C_r A_h, where A_h=|h|⁴β^-4. This weights the actual assigned support mass, not arbitrary raw pin multiplicities. A sharper nonuniform version is the displayed sum with actual M_i and possibly adaptive ε_i; no assumed favorable source-support distribution.

Together with (2),

    **E A_ang(X) ≥ c exp(−C' L²)[V_*−C_r A_h sqrt(N) exp(−c' L²)]_+.**   (3)

If V_*>0 and 0<η<1, a choice L²=C_1[1+log_+(C_2 sqrt(N) A_h/(η V_*))] with sufficiently large fixed constants and lying within L²≤c_0β gives E A_ang≥c(1−η)V_* exp(−C' L²). Thus the row-count and source-ratio costs are polynomial in this thermal regime, not exp(−c N). If the absolute thermal cap cannot pay that log ratio, (3) does not give a useful fraction. Formula (1) can instead exploit actual good-touch supports without any global union/log N requirement, if their mass is proved. No division for V_*=0 or h=0.

## Remaining physical gate

V_* is the genuine canonical **collective nonradial conditional variance given K and every selected fixed-old radial t_i**. It is not the older X-only old marginal variance, nor a claim that V_*/J or V_good/J has a physical lower. K retains the private mates, t retains radial sector, triple refinement may split support, and no cross-class summation or volume-uniform temporal cap is inferred. This result establishes a collective thermal source conversion, not another single-angle estimate, and requires actual source support mass, compatible cap size/ratio and shell density to prove physical q>3. Radial-only and hidden conditioning redundancy, continuum and matching remain red. No J/A_h floor, artificial exterior independence, generic gap, training, or native Lean claim. Independent review requested.
