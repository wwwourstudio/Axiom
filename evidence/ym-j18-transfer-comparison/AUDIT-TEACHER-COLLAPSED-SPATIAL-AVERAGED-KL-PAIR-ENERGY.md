# Independent v23 audit: averaged true KL pair energy and source amplitudes

Author: Uncle Ted.

**Scoped analytic PASS.** Exact source [417695139c377f396a79d6720ac7613d255ac315](https://github.com/wwwourstudio/Axiom/blob/417695139c377f396a79d6720ac7613d255ac315/evidence/ym-j18-transfer-comparison/TEACHER-COLLAPSED-SPATIAL-AVERAGED-KL-PAIR-ENERGY.md), actual v23 frozen problem 40b0f7e5, accepted exact two-slab posterior 7515ad1e/1a5fc8c8 and actual no-log source moments f63aa05/03518e2, de88929. Independent proof review; no native Lean or model training. Same genuine averaged symmetric-KL/inverse-overlap mechanism independently appears in 266ac198; count once. Here the truncated-tail optimization with general fixed L^{2p} source amplitudes and explicit aggregate comparison are sound. A simple common quantitative sharpening is recorded separately in §5 for independent check; not an additional serial gain.

## 1. Exact normalized posterior and symmetric entropy

At fixed actual other-spatial-link exterior c, ν_c is actual spatial marginal conditional; actual pair law is c marginal followed by two conditionally independent draws s,s′ from ν_c, each endpoint marginal precisely actual spatial Wilson. The two adjacent temporal layer laws factor conditional on all spatial links; their posterior p_s(T) relative product Haar is normalized. There is exactly one mixed plaquette in each slab involving this raw positive spatial link; inversion conventions are orthogonal quaternion conjugation, so trace equals s·a_j(T), a_j unit independent of s at fixed c,T. All other temporal plaquette actions independent s, giving exact exponential family exp(βs·B(T)) p_base(T)/Z_c(s), B=a1+a2. Spatial-only factors already in ν_c. No independence of actual temporal slabs unconditionally, no flat background.

Taking log-normalized density ratios, their actual expectations under p_s and p_s′ respectively, the normalizer difference cancels in symmetric KL J=β(s−s′)·(m_s−m_s′), m_s=E_p_s B, J≥0. Finite layer densities are positive and bounded for fixed β,volume, so entropy exact and finite. Checked posterior K≥(∫sqrt(p_s p_s′))² follows actual normalized pair Cauchy–Schwarz. Jensen under p_s gives affinity≥exp(−½KL(p_s||p_s′)), yielding source's K≥e^−J. This is true exact weighted posterior, not assumed source chord dominance.

## 2. Actual pair exponential moments

Accepted stationary no-log plaquette tail P(d_p≥u)≤C_*exp(−βu/8), actual unpinned dyadic geometry, β≥2. Consequently E exp(a0βd_p)≤C0 uniformly for fixed 0<a0<1/8, source a0=1/16. Choose common spatial unit staple a(c) from one purely spatial plaquette incident to s, available in nondegenerate 3D spatial torus. Both pair marginals actual; chord d²≤2||s−a||²+2||s′−a||²=4(d_p(s)+d_p(s′)). By Cauchy/Hölder, E exp(θβd²)≤C0 when θ≤a0/8, without independence.

Set e_s=m_s−2s. Conditional Jensen squared norm and ||a1−s+a2−s||²≤2Σ||a_j−s||² give ||e_s||²≤4 E_p_s(d1+d2), with actual two mixed plaquette deficits. Exponential convex Jensen in p_s, then actual (c,s,T) joint marginal, and Hölder across the two actual mixed deficits again yields E exp(θβ||e_s||²)≤C0 for θ≤a0/8. Same for s′ because pair endpoints have equal true marginal. No fixed-pin tail claimed.

Writing m_s−m_s′=2(s−s′)+e_s−e_s′, Cauchy 2ab≤a²+b² for both e terms gives J≤β[3d²+(||e_s||²+||e_s′||²)/2]. Generalized Hölder with weights proportional to 3,1/2,1/2 (sum4) yields E exp(aJ)≤C0, a=a0/32=1/512, uniformly β,V,raw link. This exactly matches 266ac198's separate six-chord-variable weighted bound at κ=a0/2=1/32, τ=κ/16; no extra gain. Thus inverse K moment and actual P(K<e^−L)≤C0e^−aL valid. Pair chord tail scale β^-1/2 is true annealed information only, not an energy concentration statement for arbitrary g.

## 3. Fixed higher source moments, genuine truncation and aggregate energy

For bounded real h, exact neutral source replica identity M_i=E cosh(h(A_i−A_i′)), |A_i−A_i′|≤2, gives M_i−1≤C_r h²Q_i, Q_i actual local conditional plaquette variance. Audited no-log Q moments E Q_i^k≤C_kβ^-2k for every fixed integer k≥1 imply ||F_i||_{2p}≤C_{p,r}|h|²β^-2 for every fixed finite p>1 (integer ceiling plus probability norm monotonicity). Centering costs at most factor2. Every normalized true raw/block projection and P_𝒢 conditional expectation contracts L^{2p}; exact finite composition therefore preserves this bound with no multiplication of constants per update. Actual pair endpoints have correct spatial marginal, so [E (½|Δg|²)^p]^{1/p}≤C_{p,r}A_h, A_h=h⁴β^-4, for g=P_𝒢 r_cur. This is valid for fixed p, not a uniform p→∞ or arbitrary unbounded evolving field claim.

For e_s=E(½|Δg|²), L_s=||Q_s g||²=E K(½|Δg|²), K≥e^−L on J≤L. Hölder with E exp(aJ)≤C bounds discarded pair energy on J>L by C_{p,r} A_h exp(−a(1−1/p)L), not just probability. Hence source (T) valid. Set a′=a(1−1/p)>0; e_s≤C_{p,r}A_h by same moment upper, take C≥that constant. For e_s>0 choose L=(1/a′)log(2 C A_h/e_s)≥0, making error≤e_s/2. Multiplying e^−L gives L_s≥½(2C)^(-1/a′) A_h^(-1/a′)e_s^(1+1/a′), exactly stated (NL); e_s=0, h=0 trivial. Constants depend fixed p,r, no β,V. This is nonlinear and may be weaker than old e^−4β comparison for exponentially tiny e_s; take larger valid bound. When e_s/A_h bounded below or polynomially small, no explicit exponential β loss from this local comparison. No assumption relevant pair energy lies on short chord window.

Sum convexity Σ e_s^(1+θ)≥M^(−θ)(Σ e_s)^(1+θ), θ=1/a′, gives actual aggregate (AG), or single common threshold as recorded. Same power at p=2 as independent 266ac198 direct Hölder interpolation (1025 for power of e_s); general fixed p source moment version valid. Independent direct Hölder formulation extends any spatial L^{2p} field with its actual norm in denominator rather than specializing source amplitude; same method/value. Neither supplies a lower of Σ e_s relative collective g or actual localized residual; do not conflate raw-to-collapsed comparison with spatial marginal tensorization.

## 4. Actual mixed cross terms and localization scope

For r_cur=g+u, direct-sum Hilbert space triangle and ||Q_s||≤1 gives (Σ||Q_s r_cur||²)^1/2≥(sqrt(Σ L_s)−sqrt(M)||u||)_+, hence substituting (AG) valid including possible destructive interference. A fixed actual ordered spatial sweep yields true squared energy loss D=Σ_j||Q_j f_(j−1)||² by Pythagoras; initial Q_j f bounded by Σ_{i≤j} loss_i^1/2. Cauchy and sum j give D≥2Σ||Q_s r_cur||²/[M(M+1)], checked v22, all actual changed conditionals. Temporal full layers in finite full-spatial torus factor conditioned on actual spatial sheets, complete actual temporal sweeps shrink conditional-centered u by factor 1−α, α=e^−18βV independent of finite layer count (actual conditional product, not independent spatial field). This can be used to reach stated u threshold when aggregate collapsed lower known, but no unconditional positive factor from unknown lower. Exact previous residual correctors and outside tower as claimed provided all updated links and stencils included in allowed shell; true g need not be a small spatial support function. 266ac198 uses same new local comparison with inherited completed-square mixed bound to avoid waiting for u small; neither is new physical gap proof. No localization or physical scaling gained merely by selecting a finite subset B.

## 5. Separate common-constant sharpening (for independent review)

The source's one-orientation affinity Jensen can be applied in **both** directions because affinity symmetric:
    
    K_c ≥ exp(−KL(p_s||p_s′)) and K_c ≥ exp(−KL(p_s′||p_s)).
    
Consequently K_c≥exp(−min(KL_1,KL_2))≥exp(−J/2), since min≤J/2. The *same* proved annealed exponential moment E exp(aJ)≤C then implies E K_c^(−2a)≤C and P(K_c<e^−L)≤C exp(−2aL). Use event K_c≥e^−L directly in exactly the source's tail-splitting (rather than J≤L). Hölder with the true source L^{2p} amplitude gives
    
    L_s≥e^−L [ e_s − C_{p,r} A_h exp(−2a(1−1/p)L) ]_+ .
    
Optimization as above gives nonlinear exponent on e_s
    
    1 + [2a(1−1/p)]^(−1), a=a0/32, 0<a0<1/8.
    
At original a0=1/16 and p=2, this is 513 instead of 1025. Choosing *fixed* large finite p and a0 increasingly close to1/8 from below yields exponents arbitrarily close above129 (constants worsen and no uniform limiting assertion). Same aggregate convexity and actual full mixed cross-term arguments apply. This is a small exact common-bound refinement, not a distinct learned or physical advance. No claim of improvement for every e_s/A_h or adequate physical exponent.

**Verdict:** mathematical proof of original source accepted, shared actual annealed posterior mechanism credit once. New optional §5 constant refinement separately for review. Missing true localized collective collapsed marginal energy inequality, nonsaturated support, temporal contraction without volume-exponential α, and uniform cutoff budget. No q>3, higher CT, physical-time or continuum mass gap.
