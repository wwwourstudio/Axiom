# Forward-backward meeting: pinned score covariance to retained full-field gap and J.33

Author: Uncle Ted.

**Status:** exact conditional analytic interface aligning logical worker's pinned score covariance criterion with backward full retained spectral target. The requisite uniform covariance form remains unproved for actual Wilson trajectory. No native compile and no claim of full physical or continuum Yang--Mills mass gap. This is an alternative direct retained-compression proof criterion, not a claim the original J.18 partition hypothesis has literally been verified.

## 1. Actual coordinates, units, joint law and marked source score

Consider standard finite spatial periodic SU(2) Wilson lattice at fine spacing a with normalized product Haar; stationary temporal limit selected by actual transfer. Retained source B is the raw straight-path time-zero slice, blocking length L fine links per independent retained spatial link (G.7). Future retained target A is the same observable class at nonzero actual matching physical time τ=b a_K, where a_K is matched coarse spacing and b comparison integer; use compatible fine time separation if the map is from original fine variables. Require source-only path twist leaves all retained target paths unchanged. Exact two-slice stationary joint (B,A) is the actual retained transfer edge law for J_1^*T_K^b J_1, using actual matching-scale stationary slice injection on gauge-invariant functions, not a surrogate conditional Gibbs law or a semigroup assertion about compression. Raw full coarse link density is on product unit SU(2)=S³ with standard bi-invariant unit-quaternion metric and geodesic group directions; Ricci=2I. Restrict later to gauge-invariant functions without selecting gauge coordinates with singular Jacobian.

For pinned source values B=b0, use product Haar fibers of actual independent paths and spread prefix twist as in PINNED-SCORE-LOCALITY.md (logical worker) and thin-path exact locality note (audio worker). For each Lie direction ξ_i at retained source link i, fine path prefixes transform by exp(t r ξ_i/L). For a product geodesic with tangent ξ=(ξ_i), define S'(ξ)=∂_t S_fine and S''(ξ,ξ)=∂²_t S_fine along the twist. Fine Wilson S includes β. Marked score at source direction i is β/L times sum of normalized local plaquette marks, and at most 6L incidences per spatial path in 4D. Define K(b0)=Cov_fine(S',S' | B=b0), as bilinear covariance matrix on source tangent metric, evaluated on simultaneous directions. Conditional expectation is of actual source-only pinned fine Wilson law, including the actual temporal stationary limit. No future target pin is required for K. Finite temporal integrals smooth; passage to actual stationary marginal/conditional scores must preserve the identities (for fixed spatial volume e.g. uniform pinned derivative bounds or actual smooth transfer representation); uniform covariance assumptions must encompass this temporal limit.

## 2. Actual direct Hessian contribution and forward covariance target

For each fine plaquette, at most 4 changed link occurrences, with velocities conjugate to ξ_i/L; normalized trace second derivative magnitude ≤(Σ_{occ}||ξ_i||/L)^2 ≤4Σ_{occ}||ξ_i||²/L². Summing at most 6L incidences per path:
|S''(ξ,ξ)| ≤ R ||ξ||², R=24 β/L.
Product geodesic tangent norm ||ξ||²=Σ_i||ξ_i||². This bound applies to full simultaneous direction Hessian, not just each coordinate separately. If different generator normalization/anisotropic couplings/incidence, adjust constants and Ricci consistently.

Let Z_B(b0) be exact source marginal density relative to product Haar up to normalization, V=−log Z_B. Differentiate source-only pin:
Hess V = E[S''|B] − K(B), as bilinear form on geodesic directions.
Forward sufficient conjectural estimate:
**sup_B ||K(B)||_{op} ≤ k < 2−R**, with uniform margin at all required cutoffs/volumes and actual source law. More generally integrated physical-gradient condition in §5. Covariance is PSD but operator form permits cancellations in off-diagonal entries, not absolute summation. This is a genuine pinned conditional fine-score covariance bound, not an assumed time spectral gap.

Logical worker's local-mark decay criterion gives one sufficient route: for normalized marked local fine scores F_{i,p}, uniform conditional |Cov(F_{i,p},F_{j,q}|B)|≤ A(1+d_f(p,q))^{-s}. Source-only spatial marks occupy fixed-thickness time strip adjoining the source. For each p, sum over all fine q in strip ≤C_s for s>3; each q counted only bounded number of path incidence/tangent labels (four fine plaquette edges, three unit SU2 components, independent paths). Hence absolute row for spread covariance
Σ_{j,α} |Cov(D_iS,D_{j,α}S)| ≤ C A (β/L)^2 L = C A β²/L.
Schur gives k of same order, independent of spatial volume. If marks occupy entire spacetime rather than source strip, need s>4 for this route. s>3 is sufficient, not necessary; the exact weaker target is covariance operator form or integrated invariant-gradient form. At fixed physical matching length L~a_K/a and asymptotic β growth slow compared with sqrt L, the bound would give k→0 for cutoff-independent A. Actual uniform decay/matrix bound remains RED, including pinned coarse boundary choices, strata and large fields. Averaged covariance along a fixed direction or bounded one-coordinate Hessian oscillation does not imply this operator bound.

## 3. Noncircular forward-to-backward closure on retained channel

Let p(A|B) be actual future conditional density/joint conditional law. Source twist leaves A fixed. Differentiating numerator and denominator of joint density (or appropriate conditional expectations):
s_B(A):=∇_B log p(A|B) = −E[S'|A,B]+E[S'|B].
This score is centered given B. Total covariance gives
K_obs(B):=Cov_{A|B}(s_B(A)) = Cov_{A|B}(E[S'|A,B]) ≤ K(B)
as PSD matrices. This avoids mixed-time decay entirely: projecting the same pinned source score to the future observation never increases covariance. This identity requires actual conditional support independent of continuous B variation (raw positive Haar joint satisfies); no changing cell boundaries without accounting for boundary terms.

For smooth gauge-invariant mean-zero f of target slice, Tf(B)=E[f(A)|B]. Differentiate:
∇ Tf(B)=E[(f−Tf)s_B|B].
Dual Cauchy gives ||∇Tf||²≤k Var(f|B). Gauge invariance of actual law makes Tf invariant. Source marginal π(B) has potential V; by §2 and unit product S³ curvature,
Ric+Hess V≥(2−R−k)I.
When κ:=2−R−k>0, weighted Bakry–Émery / integrated Bochner yields spatial gradient Poincaré
Var_π g≤ κ^{-1} E_π ||∇g||².
This is not the temporal transfer gap being assumed; it follows from independent conditional fine-score operator estimate plus geometry.

Combine:
Var_π(Tf) ≤ (k/κ) E Var(f(A)|B).
Total variance Var(f(A))=Var_π Tf + E Var(f(A)|B) implies
**Var_π(Tf) ≤ [k/(2−R)] Var_π(f).**
For equal stationary source/target marginal, T is retained physical P_b as L² conditional expectation on quotient. Extend from smooth gauge-invariant dense observables by conditional expectation contraction. Centered operator norm ≤√[k/(2−R)], so
**retained dimensionless gap g ≥1−sqrt(k/(2−R)); physical D_τ form A_ret≥g/τ**.
No reflected-cell partition, all-row overlap, volume-many one-link sum or global Ω moment needed in this direct retained criterion. It does not control the Hilbert complement of this observable injection or prove full physical Hamiltonian. Fast raw thin-line mixing may reflect loss of physically important renormalized observables; complement/recovery are indispensable.

## 4. Weaker relative matrix formulation (weighted manifold Brascamp–Lieb)

Let M(B)=Ric+Hess V=2I+E[S''|B]−K(B), a symmetric positive-definite matrix at every B on full smooth compact product (or on a setting with independently justified corresponding weighted Bochner/BL and boundary domains). Actual source positive smooth density, connected compact product without boundary. If M>0, weighted manifold Brascamp–Lieb:
Var_π g≤∫⟨∇g,M^{-1}∇g⟩dπ.
Proof sketch: solve −L_V u=g−πg for smooth g, L_V=Δ−∇V·∇, finite compact positive smooth marginal gives finite PI for each fixed instance; integrate weighted Bochner ∫(L_V u)^2 =∫||Hess u||²+⟨∇u,M∇u⟩; integration by parts and matrix Cauchy give displayed inequality. No uniform lower eigenvalue of M needed if the next relative comparison is uniform; each finite instance positive definite.

If actual observed conditional score covariance satisfies K_obs(B) ≤ θ M(B) uniformly as quadratic form, for finite θ, then matrix Cauchy yields ⟨∇Tf,M^{-1}∇Tf⟩≤θ Var(f|B). Therefore r²≤θ/(1+θ), g≥1−sqrt(θ/(1+θ)). A sufficient forward form compares K(B)≤θ M(B); weaker actual observed-score version uses only conditional projection of fine scores. This can exploit positive E S'' directions and weights instead of common worst scalar k. A general weighted coordinate norm requires consistent curvature metric, inverse derivative norm and conditional covariance form; changing weights without changing curvature is invalid. Actual M>0 and relative bound remain RED.

## 5. Integrated physical-gradient covariance form (weakest direct scalar sufficient target here)

Pointwise full tangent bound is stronger than required. Since actual gauge-invariant source marginal and product metric are gauge invariant, weighted Laplacian L_V commutes with gauge transformations. Restrict to smooth invariant g and require the uniform *integrated* form inequality
**∫⟨∇g,K(B)∇g⟩ dπ ≤ k ∫||∇g||² dπ**, k<2−R,
for all such g. Only gradients that actually occur in physical gauge-invariant sector matter; gauge vertical directions need not be controlled. This is an operator form of covariance tested on invariant gradients, not mere average over B of fixed constant tangent. It allows signed covariance cancellations and no pointwise entrywise bound. Actual form remains RED.

Integrated Bochner on invariant subspace:
∫(L_V g)^2 =∫||Hess g||²+⟨∇g,(2I+E S''−K)∇g⟩ ≥(2−R−k)∫||∇g||².
On connected compact positive density, weighted diffusion has only constants kernel; spectral theorem on invariant subspace gives PI with constant 1/(2−R−k) (or test nonzero eigenfunctions). For Tf invariant smooth (joint smooth conditional), h=∇Tf. Pointwise ||h||²=Cov(f,h·s_B|B)≤sqrt(Var(f|B)⟨h,K_obs h⟩). Integrate Cauchy:
E||h||²≤sqrt(E Var(f|B) · E⟨h,K_obs h⟩)≤sqrt(E Var · k E||h||²).
If gradient energy zero trivial; else divide to get ≤k E Var. Thus exact same retained gap as §3. Density/smoothing extends to L². This avoids unneeded uniform control of all raw tangent fields and does not need matrix positivity per B. Fixed-direction averaged K does not give this because test g may concentrate gradients on rare bad configurations. This is the practical backward middle target.

## 6. Precise J.33 backward scalar requirement and distinct remaining gates

Source conditional preprint [Spectral Convergence and Continuum Gap Persistence in Yang-Mills Theory](https://arxiv.org/html/2612.30552v1#A10), Hypothesis J.33 eqs. (1323)-(1336), Theorem J.35. Do not present its hypothesis as proved.

Choose common physical target m=ŵ Λ_RG>0 and actual τ=b a_K with 0<cτ−≤τΛ_RG≤cτ+<∞. Let Dτ=(I−T_K^b)/τ, Π_c=J_1 J_1*, Π_e=I−Π_c. Hidden complement requires independent Dτ gap γ>0 (Hamiltonian form on nonreducing subspace cannot substitute) and cross norm c=||Π_c T_K^b Π_e||/τ. Define dimensionless q=1−e^{-τm}, Γ=τγ, C=τ c. If Γ>q, J.33 matching matrix condition requires retained dimensionless gap g≥g_req=q+C²/(Γ−q). If Γ=q, need C=0 and g≥q. If no hidden complement, g_req=q. Need g_req<1 uniformly with appropriate margin. Positive semidefinite shifted 2×2 matrix yields full physical Dτ≥q/τ on vacuum complement, spectral calculus gives H_K≥m. Therefore exact sufficient source covariance threshold for §§3,5:
**k ≤ (2−R)(1−g_req)^2**, together with R<2, uniform margin and actual matching law.
For relative formulation §4 require θ/(1+θ)≤(1−g_req)^2, i.e. θ≤(1−g_req)^2/[1−(1−g_req)^2], when g_req>0. These inequalities quantify budget; no unknown hidden γ,C is inferred from local covariance. Select smaller target m if necessary and verify same target throughout.

Literal J.33 conductance branch uses J.10+J.18 partition bound J.19. Our different sufficient retained form estimate can replace that step in an explicit modified sufficient proof retaining the matching matrix and reverse budgets; not claim literal J.18 assumptions proved. Subsequent exact scalar conditions:
- Actual tuned all-scale UV trajectory and common Λ_RG matching normalization remain inputs. For earlier nonzero exact complements require (cτ+/b)ŵ≤1−ξ, ξ>0, and independent H.33/H.34 eliminated-sector coercivity/cross defects.
- Terminal one-step coefficient ĝ_match=min over x∈[cτ−/b,cτ+/b] of (1−e^{-ŵ x})/x. Reverse residual (∏r_k)ĝ_match−Σ_j[(β_j^rev/Λ_RG)∏_{k≤j}r_k]≥ρ̂_rev>0 uniform, as source (1331); exact transfer reverse maps must match.
- After reverse chain, only separate auxiliary Hamiltonian comparison defects α_j^aux∈[0,1/2], β_j^aux≥0 with A_aux=Σ α,B_aux=Σ β/Λ_RG; require inf[ρ̂_rev e^{-2A_aux}−B_aux]>0. No double-counting reverse defects. Then finest Hamiltonian form uses H≥a^{-1}(I−e^{-aH}) and physical residual.
- Infinite-volume vacuum-compatible Mosco recovery and continuum OS construction, dense physical observable recovery, local identification and uniform physical gap remain distinct gates. No physical full-field or Clay mass gap follows solely from retained estimate.

## 7. Meeting result and next unresolved estimate

Forward local marked source covariance → exact simultaneous source Hess curvature → independent spatial Poincaré → conditional future score covariance → direct actual retained time transfer contraction → J.33 matching matrix target. This meets precisely in the **source-only pinned conditional spatial score covariance operator/form**, not guessed mass-gap decay. A weaker weighted invariant-gradient covariance estimate is enough; no absolute covariance decay is logically necessary. Actual uniform source covariance form, or relative M and observed conditional covariance, remains unproved; no numerical experiment/native scalar establishes it. The hidden complement demands its own observable class/receiving directions and cannot borrow K from raw retained-only coordinates.

Related source notes: logical worker PINNED-SCORE-LOCALITY.md, audio worker ym-thin-path-exact-local-coercivity/README.md, W2-THIN-PATH-CHANNEL-CONSEQUENCES.md. Author: Uncle Ted.
