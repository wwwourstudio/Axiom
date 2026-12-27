# v73 actual private-radial source channel attenuation with no output cap

Author: Uncle Ted.

Independent attempt on [frozen actual v73 choice](https://github.com/wwwourstudio/Axiom/commit/3290163b44908cc4a8f82c2a8911119ec2985e54), canonical v72 ledger 9be15996. Inherit exact [flat old-return and farther-link geometry](https://github.com/wwwourstudio/Axiom/commit/5f39e498e3b7c3228655ef83c8653afba6124a70) and actual thermal defect/source envelope. New positive radial route: condition the old q on its actual private mate, rather than integrating the mate in the old pair marginal. The true radial output channel depends on *one private radial scalar*, so the original canonical source admits a genuine radial-input conditional expectation. Thermal good private scalar values give a common radial channel component on the entire output interval, without an output cap. This gives an actual nonlinear radial-source attenuation lower on the preceding separated-shell loss plus the genuine nonradial residual, at singleton scale. No radial source mass/J lower or multirow product-exterior assumption.

## 1. True geometry, original source and radial sufficient channel

Original stationary unpinned SU(2) Wilson μ, β≥2, genuine ordinary nonwrapping negative flat face with sufficient inset/extent, selected singleton old tangential q at normal origin −R−1, private inward parallel w at −R, sole shared plaquette. Use true old exterior reduced E=B∨S_R, actual X=E minus q, canonical centered bounded F=F_i, f=P_EF=P_oldF, g=P_BF, J=||g||². Source halo disjoint q,w. True five nonshared old returns A=Σ_{j=1}^5 S_j and shared connector isometry T are X-measurable by checked v71 geometry: four tangential returns in same S_R, outward normal return in B, shared connecting edges retained in X. Other old q retained in X (this is a singleton, not treating them as independent).

Let W̃=T w (include actual fixed orientation quaternion isometry so sole shared action β q·W̃). Given full raw complement of q, true conditional q law has density proportional expβ(A+W̃)·q. All other raw values enter that q row only through X and W̃. F itself is measurable in full raw complement of q by actual source stencil separation, not an inserted proxy. Let a=A/|A| for A≠0, arbitrary fixed X-measurable unit when A=0; later thermal good event explicitly excludes weak |A|. Define scalar output s=q·a, hidden input ζ=W̃·a. At fixed X and full q complement, by Haar disintegration into latitude s and sphere S² the normalized s density on [-1,1] relative Lebesgue is

    p_ζ(s) = c sqrt(1−s²) exp[β(|A|+ζ)s]
             × Z_2(β sqrt(1−ζ²) sqrt(1−s²))
             / Z_3(β sqrt(|A|²+1+2|A|ζ)) .                (1)

Here Z_j(κ)=∫_{S^j} exp(κω_0)dσ_j normalized Haar/surface, c is the S³ latitude normalization. Formula: q=s a+√(1−s²)ω, measure density c√(1−s²); W̃ parallel ζ, perpendicular length √(1−ζ²); integrate ω in S². Denominator is exact full S³ vMF normalizer. Orientation fixed by actual X. Thus s given full q complement depends ONLY on X,ζ, regardless of remaining hidden configurations or source. No mixture approximation or substitution of q|pair-complement marginal.

By actual conditional independence from this kernel, s and the full q complement are conditionally independent given X,ζ (test bounded functions and tower). In particular

    E[F|X,ζ,s]=E[F|X,ζ].

Define true radial latent source v_rad=P_(X,ζ) F, and actual old radial source f_rad=P_(X,s) F=P_(X,s) f. Actual tower gives

    **f_rad=P_(X,s) v_rad.**                             (2)

This is an honest original canonical source, not a freshly defined source copied from old predictor. If |A|=0, the physical radial-nullspace scalar q·A is constant; no claim that using arbitrary a there measures it. All useful good input bound below is on |A|≥4. On weak X, one may instead define s and ζ as constants and v_rad=f_rad=P_XF, preserving (2) and all inequalities by conditioning separately on that X event.

## 2. Actual thermal good hidden input and common radial channel

At fixed X with |A|≥4 take reference p_1 (formula (1) with ζ=1). For any ζ∈[-1,1], on output interior s∈(-1,1),

    p_ζ(s)/p_1(s)
      = exp[−β(1−ζ)s] Z_2(β sqrt(1−ζ²) sqrt(1−s²))
         × Z_3(β(|A|+1))/Z_3(β sqrt(|A|²+1+2|A|ζ))
      ≥ exp[−β(1−ζ)].

Indeed s≤1, Z_2≥1 by symmetry/Jensen, and Z_3(κ) nondecreasing for κ≥0 (pair cosh integral); κ(ζ)≤κ(1). Denominator ratio has favorable sign. Thus for true good event C={|A|≥4, β(1−ζ)≤L²}, deterministic L≥1,

    **p_ζ(ds) ≥ α p_1(ds),  α=e^(−L²), on C.**           (3)

This is an actual radial common channel component over the *entire radial output*, no cap of s, no exp(−Cβ) or √β density loss on C. It does not assert all vectors q have uniform overlap or all hidden rows simultaneously good.

Check true good-event tail using only actual thermal plaquettes. Let d_j=1−q·S_j, j≤5, and d_6=1−q·W̃, true normalized plaquette defects. Then q·A=5−Σ_{j≤5}d_j. If Σ_{j≤5}d_j≤1, |A|≥4, q·A positive and |A|≤5 imply

    |q−a|²=2(1−q·A/|A|) ≤ (2/5)Σ_{j≤5}d_j.

Also |q−W̃|²=2d_6. Squared triangle yields 1−ζ=(1/2)|a−W̃|²≤|a−q|²+|q−W̃|²≤CΣ_{j≤6}d_j. Consequently if βΣ d_j≤c L² for sufficiently small absolute c and 1≤L²≤c0β, then C holds. Actual inherited uniform thermal defect tail Pr(β d_j>t)≤C exp(−c′t) and union over the actual six plaquettes give

    **Pr(C^c) ≤ C exp(−c′ L²), 1≤L²≤c0β.**             (4)

No independence of the plaquettes or of good events required. Rare X with weak A included in this bad event.

## 3. True radial latent canonical variance attenuation

Let b=v_rad−P_XF, V=E b², R=||f_rad−P_XF||². E[b|X]=0 and (2) gives actual output predictor k(X,s)=E[b|X,s]. So

    V−R=E[(b−k)^2] = E Var(b|X,s) ≥0.

At fixed X with |A|≥4, let ν_X be actual conditional ζ law, and p_C(X)=Pr(C|X). Conditional b is a function of X,ζ; take any output estimator k. By (3) and nonnegativity,

    E[(b−k)^2|X]
      ≥ α ∫ p_1(ds) ∫_C (b(ζ)−k(X,s))² ν_X(dζ)
      ≥ α p_C(X) Var(b|X,C).                            (5)

The last bound is variance infimum over constants for the restricted actual input. If p_C=0 read zero; on weak X same trivial lower. This does not require independent input ζ and hidden original F. The original label/source compression (2) already established the actual output relation, and (5) uses exact channel only.

Write V_X=E[b²|X], B_X=E[b²1_Cc|X]. Where p_C≥1/2,

    p_C Var(b|X,C)
       = E[b²1_C|X]−(E[b1_C|X])²/p_C
       ≥ V_X−B_X−(1−p_C)B_X/p_C ≥ V_X−2 B_X,

since conditional b centered. On remaining X use zero. True canonical envelope ||F||₄²≤C A_h with A_h=|h|⁴β^-4 yields ||b||₄²≤C A_h by projection contraction; V_X has L² norm≤C A_h. Thus E B_X≤C A_h Pr(C^c)^1/2 and Pr(p_C<1/2)≤2Pr(C^c); Cauchy bounds lost V_X on those histories by same order. Combining (4)-(5) gives the actual nonlinear radial-source attenuation:

    **V−R ≥ e^(−L²)[V−C A_h e^(−c′′ L²)]
          ≥ e^(−L²)[R−C A_h e^(−c′′ L²)].**             (6)

No lower on V or R relative J inferred. h=0 trivial. All λ/L choices deterministic; if R>0 choose L²≥C[1+log_+(C A_h/(η R))] on the admissible range L²≤c0β to obtain ≥(1−η)e^-L² R. This gives a polynomial-in-actual-source-ratio payoff on that range, not a uniform source ratio assumption.

## 4. Physical recent-shell consequence and precise aggregation limit

For stated outgoing geometry the actual singleton private w at origin −R and old retained X are in B_(R−2), as is ζ (T,a X-known). Let f_-=P_(B_(R−2))F and H_recent=||f_-||²−||f||²≥0 by true nesting. Then ||v_rad||²≤||f_-||² because X∨ζ⊂B_(R−2). f_rad=P_(X,s)f gives N_rad=||f−f_rad||²=||f||²−||f_rad||². Since P_Xv_rad=P_Xf_rad=P_XF,

    V−R = ||v_rad||²−||f_rad||²
             ≤ H_recent + N_rad.

Thus (6) yields

    **H_recent + N_rad ≥ e^(−L²)[R−C A_h e^(−c′′ L²)].**   (7)

This is genuine actual radial source attenuation expressed in the previous physical shell loss plus the actual nonradial remainder. If canonical source is radial-dominated at this singleton, actual R is its radial innovation (not just a local trace test); substantial R with sufficiently small N_rad pays a previous-shell loss. For example if R>0 and the admissible thermal choice makes error≤ηR, and N_rad≤(1−η)e^-L² R/2, then H_recent≥(1−η)e^-L² R/2. Neither source fraction R/J nor nonradial remainder smallness proved. This is not another independent current-shell gain; H_recent is existing actual loss.

For a finite proper class, true Q|X,W is product of these vMF rows under own retained A_i,T_i when geometry holds, hence scalar output vector conditional on hidden radial tuple likewise product, but hidden radial inputs ζ_i are correlated under actual law. Simultaneous common radial channel component on all-good inputs can have product mass α^N; no count-free collective attenuation inferred. Statement (7) holds for a singleton with all other old q retained in X. Distinct singleton X fields differ and their radial masses and previous shell losses can overlap; no summing these bounds without an independently proved aggregate. For alternate shell lacking stated earlier inclusion, use F envelope/full previous residual, not H_recent.

## Remaining red

A genuine original canonical radial-input compression, full-output good-input channel minorization and singleton radial attenuation criterion are proved without repeated angular bounds or product-cap substitution. Actual radial mass relative surviving J, actual controlled nonradial residual or compatible aggregation under correlated hidden radial inputs still open. Physical q>3 cumulative matching/cap/hidden/continuum unresolved. No generic gap/AT, assumed J/A_h floor, exterior independence, training, Lean, or mass-gap claim. Independent review requested.
