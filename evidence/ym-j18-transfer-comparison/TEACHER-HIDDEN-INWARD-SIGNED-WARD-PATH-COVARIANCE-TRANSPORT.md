# JEPA v52 — actual signed Ward path covariance transport with source-relative thermal remainder

Author: Uncle Ted.

Immutable [actual v52 decision 7c3b8e11](https://github.com/wwwourstudio/Axiom/commit/7c3b8e1156c15c960b3291222ea661d8ed6b6d80). Independent approach: exact constant-coefficient Wilson conditional Ward identity (no Bessel asymptotic), apply it to the **actual centered old-source conditional covariance**, and unfold through an explicitly eligible finite path tree with source-weighted thermal error. Shared first-step five-return transport [edc00152](https://github.com/wwwourstudio/Axiom/commit/edc00152548b6964380cd473b983c745c2f91dae) and [1c47193d](https://github.com/wwwourstudio/Axiom/commit/1c47193dcb9f4f341546beaac1e9f840c6c191ea) count once, as do actual elementary path deformation/filling from [v15 0dddc5e7](https://github.com/wwwourstudio/Axiom/commit/0dddc5e7b4ee53b3d6b08b4ff0c690b1cbcfffae). New here is the exact fixed coefficient plus defect remainder for signed vector **posterior source covariance**, and its rigorous finite-depth terminal path budget. This does not prove the required actual source lower.

## 1. True extra-separated old/new shell

Use original stationary unpinned Wilson SU(2) μ, actual even dyadic finite spatial periods≥4, original Euclidean-time limit, β≥2, no arbitrary finite pin or restricted law. Actual exteriors B⊂B_old from genuine separated bases; exact centered canonical F_i, f=P_Bold F_i, g=P_B f, J=||g||², V(B)=Var(f|B), D=E V. Fix genuine flat immediate exterior tangent e, q=q_e, X=B\e; one hidden inward return W through opposite parallel hidden t with actual two connectors; the five other e returns wholly exterior. Require sufficient old/new separation so f is functionally independent of e and t, i.e. f measurable with respect to each of their full complements. Additional links chosen later must satisfy the same verified functional separation (do not infer merely from stationarity). Let P_q=I−qqᵀ, actual B-measurable projection. By v51 exact posterior derivative,

    ∇_e g = β Cov(f,P_q W|B),   ℰ/β = β ||Cov(f,P_q W|B)||²_(L²).

The full t-complement Z=t^c contains B and f is Z-measurable; W=O_Z q_t with actual quaternion isometry O_Z. Its six transformed t-staple vectors are H_t=q+Σ_(j=1)^5 R_j (unit actual return vectors R_j in Z). The shared outward plaquette is exactly q·W. Thus T_t=β(6−W·H_t) equals β times six true touching plaquette defects, including T_in=β(1−q·W). No independent latent vectors. Moment bounds on each actual marked plaquette from v13, and canonical F_i moment envelope from prior are the only source-amplitude inputs below.

## 2. Exact constant-coefficient Ward source transport

At fixed Z, true W-row density proportional exp(β H_t·W) on round unit S³. For each coordinate of W, ΔW=−3W, ∇(H_t·W)·∇W=H_t−(H_t·W)W. The actual reversible row generator L_t therefore satisfies

    L_t W = β H_t − (6β+3) W + T_t W.

Integrating against its genuine positive conditional law, E[L_t W|Z]=0, gives the exact no-asymptotic mean identity

    (6β+3) E[W|Z] = β H_t + E[T_t W|Z].

Because f∈Z and B⊂Z, conditional source covariance obeys

    **Cov(f,P_q W|B)
       = c_β Σ_(j=1)^5 Cov(f,P_q R_j|B)
         + d_β Cov(f,T_t P_q W|B),**
    c_β=β/(6β+3), d_β=1/(6β+3).                         (1)

The known outward q term has disappeared exactly, P_q q=0. This formula is exact even for weak/cancelling t-staples and includes signed vector covariance on the true hidden field, not raw thermal variance. It is an alternative derivation of the same shared five-return mechanism in the other v52 notes; their modal-alignment remainder may be sharper at aligned histories. Here the benefit is the fixed deterministic coefficient and an exact defect-weighted remainder that can be tracked through finite path substitution.

For any B-measurable vector covariance write its L² norm with Euclidean norm inside. Scale by √β as required by ℰ/(β J). Conditional Cauchy and |P_q W|²≤2 T_in/β imply

    ||√β d_β Cov(f,T_t P_q W|B)||²
        ≤ 2 d_β² E[V T_t² T_in].

All mark variables actual. T_in≤T_t, E exp(aT_t)≤C via actual individual plaquette exponential moments and Jensen (or the prior distinct joint bound), a small fixed a. Source envelope ||V||_p≤C_r p⁴ A_h, A_h=h⁴β^-4, D=E V. As in reviewed v50, for any nonnegative random K with E exp(aK)≤C, the source-weighted moment obeys E[V K^k]≤C_(r,k) D ℓ^k for fixed k and ℓ=1+log_+(A_h/D). Indeed Hölder at p=max(2,s) gives E[V1_(K>s)]≤C A_h (1+s)^4 exp(−a's); normalize by D and integrate min(1,RHS/D), splitting at Cℓ. This needs no independence of V,K and no J floor. For D=0 all relevant covariances vanish. Hence (1) has scaled L² remainder ≤C_r β^-1√D ℓ^(3/2), the same order as sibling one-step bound. No new serial gain.

## 3. True finite path substitution, exact signed covariance

For any actual oriented raw path P from the starting endpoint of q to its other endpoint, let U_P be ordered quaternion product. Initially P=P_0 is the three-link W return; q itself is direct alternative path. We permit elementary Wilson plaquette deformation of a selected raw link a if it appears **exactly once**, either orientation, and a∉B and f measurable in Z_a=a^c (actual disjoint old-shell support). All such choices are deterministic paths/links, not configuration-adaptive selection from realized f or q. Leave a path unchanged as terminal if no such link (including repeated-only cases or source support); a path wholly B-measurable has zero source covariance given B. This rule is valid even when path intersects old source in other factors, provided selected a itself is outside its support. In the ordinary extra-separated geometry one may restrict choices to a verified strip between old and new actual boundaries and a finite original-time halo; not every branch admits N moves. Overlapping plaquettes and repeated deformations are not relabelled independent.

When a singly occurs, U_P=O_{Z_a} q_a, where O is real orthogonal unit quaternion left/right multiplication with possible inversion (conjugation linear on unit sphere). Under actual q_a DLR, transform its six genuine oriented staples by this same O: exactly the path products U_(P→p) obtained replacing a by the complementary three-link route in each touching plaquette, with orientations adjusted. They are Z_a-measurable. Let T_a=β times six actual plaquette defects at a; the previous generator identity applies to U_P with these actual transformed staples. By f∈Z_a and P_q,B fixed there, the exact signed recursion is

    C(P)=c_β Σ_(p∋a) C(P→p) + d_β √β Cov(f,T_a P_q U_P|B),
    C(P)=√β Cov(f,P_q U_P|B).                            (2)

This uses the actual same μ and source at each step, not a new independent draw or iteration of a projected transfer. In particular ℰ/β=||C(P_0)||².

If P is reached after k elementary deformations of P_0, each path difference chord equals the chord across that deformation's actual plaquette (all surrounding link products are isometries, including inverse orientation). By path triangle,

    ||P_q U_P|| ≤ ||U_P−q||
        ≤ Σ_(j=0)^k √(2 d_(p_j)),
    ||P_q U_P||² ≤ 2(k+1)² \bar T_P / β,

where p_0 is the shared inward plaquette, p_j are the true visited elementary plaquettes (multiplicity allowed), and \bar T_P=(k+1)^−1 Σ_j β d_(p_j). No independence or simple surface assumed. Jensen gives E exp(a\bar T_P)≤C uniformly in k even repeated p_j, using individual actual stationary plaquette exponential moment; similarly uniform E exp(a'(T_a+\bar T_P))≤C by Hölder and smaller fixed a'. Hence

    E[V T_a² \bar T_P] ≤ C_r D ℓ³.

Conditional CS in (2) establishes the rigorous per-node source-relative error

    **||d_β √β Cov(f,T_a P_q U_P|B)||₂
         ≤ C_r (k+1)/β √D ℓ^(3/2).**                     (3)

This differs from ordinary v15 raw loop defect corrector: here every error is weighted by the exact same old-source conditional variance, not absolute h²β^-3. No assumption D/A_h or J/A_h lower; arbitrary source-relative smallness remains unproved. Similarly without any eligible elimination condition on terminal paths the true covariance satisfies

    ||C(P)||₂ ≤ C_r (k+1)√(Dℓ),

by the same chord and source-weighted first-moment inequality. This is an upper, not a signed source lower.

## 4. Finite-depth signed terminal budget and exact limitation

Choose an actual deterministic tree of depth at most N by the stopping rule of §3. Repeated terminal path labels may be combined algebraically, but keep coherent covariance vectors and do not interpret branch weights as independent channels. With r_β=6c_β=2β/(2β+1)<1, total coefficient mass of all depth-k nodes is at most r_β^k; after retaining the early stops, total mass of terminal coefficients is ≤1. At initial step the outward q branch is a true exterior zero, which need not be true for any backtracking branch later. Expanding (2) exactly gives

    **C(P_0) = Σ_terminal c_β^(depth P) C(P) + E_N,**
    **||E_N||₂ ≤ C_r √D ℓ^(3/2)/β Σ_(k=0)^(N−1)(k+1) r_β^k
               ≤ C_r N(N+1)/(2β) √D ℓ^(3/2).**         (4)

Finite tree, no exponential loss in number of leaves. Every path in the expansion uses actual link support and original times; each deformation changes time/spatial halo by at most one elementary plaquette, and the expansion must stop before exceeding verified separation for selected raw a. No claim there is no early terminal node, no all-depth invariant simple path class. Countable time remains in conditioning B and B_old, not a finite-history replacement.

In particular, if the actual selected gate ||C(P_0)||₂≥c√J were independently known and the RHS error≤c√J/2, then the coherent terminal sum has norm ≥c√J/2. At least one genuine nonzero terminal covariance has norm at least c√J/2 since total terminal coefficient mass≤1. This is an exact backward **necessary** signed source-overlap transport; a coherent terminal sum lower with paid remainder would conversely suffice for the initial target. Neither follows from separate absolute leaf sizes. No actual lower established.

An explicit limitation on naive coefficient contraction is visible even in the *additional hypothetical compatible geometry* where every nonzero terminal is reached at full depth N: using the leaf upper,

    ||C(P_0)||₂ ≤ C_r (N+1)r_β^N √(Dℓ)
                  + C_r √D ℓ^(3/2)/β Σ_(k=0)^(N−1)(k+1)r_β^k.

To make the bare r_β^N small requires N on β scale (or β log inverse for small power), whereas the certified remainder for N~β is O(β√D ℓ^(3/2)) rather than a small relative error. Even making N=o(√β) keeps the remainder small relative to √Dℓ^(3/2) but r_β^N tends to 1. This is a precise limitation of this certified error/cancellation-free proof route, **not a lower on actual error, not an actual nondecay claim, and not a statement that every tree must run to depth N**. It is consistent with v15's separate annealed obstruction for raw positive vMF mean coefficient; the exact Ward coefficient is below one only because it retains the defect-weighted remainder. It cannot count as a new uniform contraction.

## 5. Remaining genuine lower

Need actual signed source correlation of these true hidden inward/lateral terminal returns, signed residual cancellation or another actual raw shell I/J lower, with genuine step coverage and source-relative D, J, ℓ along the physical trajectory. The exact finite transport does not show the required actual terminal covariance, density, angular alignment or error payment across physical matched scales. No new logarithmic scalar recurrence, cap/entropy or global Haar inverse; no independent positive branching or theorem on physical original-time transfer. Physical q>3 cumulative profile, restricted ν transfer, cap matching, hidden continuum remain separate. No training/full Lean merge/mass-gap proof. Independent audit requested.
