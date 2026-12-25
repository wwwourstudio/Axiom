# Actual full-orbit partition survival: a constructive branch and a sharp obstruction

Author: Uncle Ted.

This attacks W1 itself rather than another lesson exercise. It uses the actual stationary J.18 compression P=P_b, pure Wilson selected fine-link geometry and the relative loop density comparison [already derived](README.md). No native Lean compilation or full physical gap is claimed. The chosen cells below are full configuration-space cells (preimages), though their labels are selected raw thin-loop observations. The construction is **not** claimed to identify the archive's controlled/LF partition or any renormalized field cell.

## A. A genuine full-cell stay lower bound for a finite anchor partition

Let Z:X_k→G_conj^r be r fixed separated raw straight matching-loop conjugacy classes and let σ_r be product Haar class law. Under B≥ℓ₀/a, β≤C log(1/a), the earlier actual stationary proof gives simultaneously for all Borel E, almost every past x∈X_k,

    α_a^r σ_r(E) ≤ P(x,Z∈E) ≤ u_a^r σ_r(E),

where α_a→1 and u_a→1, constants independent of allowed volumes. Fix a finite Borel partition (A_i) of the observation space with p₀=min_i σ_r(A_i)>0; simple fixed Haar quantile bins suffice for a nontrivial compact connected group with non-atomic class law, or choose any two nontrivial fixed Haar-continuity bins. Define **full** orbit cells C_i=Z^{-1}(A_i), with every unobserved coordinate unrestricted. Their positive stationary masses and genuine physical stay satisfy

    μ(C_i)≥α_a^r p₀,  ess inf_{x∈C_i} P(x,C_i)≥α_a^r p₀.

Consequently for sufficiently fine a, each has actual stay at least p₀/2 independent of allowed spatial volume, history and past exterior. No division by stay or clock acceleration is used. The estimate is uniform over arbitrary previous slice x, not merely average cells. The local bin partition is genuine and gauge invariant, and all full configurations belong to it.

**Limit:** The full within-cell variance still varies in every unrestricted coordinate; the above does not certify either a full-cell gap or a bridging inequality. Nor is an anchor-bin necessarily a controlled bounded block of J.10, and it can contain both small- and large-field configurations. If one tried to classify all these cells as LF, the full LF kernel-coercivity input of J.18 would still be an independent task. We do not assert this satisfies the intended J.18 controlled/LF split.

## B. Actual concentration and failure of naive global density hard partitions

Choose r separated raw loop sides with the same verified geometry, potentially increasing with spatial volume. Let Bad be a fixed conjugacy-class event of Haar probability q∈(0,1) whose boundary has Haar measure zero (e.g. a nonexceptional metric-distance threshold). Define the bounded defect fraction

    D_r(Z) = r⁻¹ Σ_j 1_Bad(Z_j).

At each fixed a, V, condition on all fine spacetime links except the selected sets. The indicators of the r future loops are independent conditional on that exterior, as in the actual pure Wilson proof. Each conditional Bernoulli parameter q_j lies in [α_a q,u_a q], and also in [1−u_a(1−q),1−α_a(1−q)]; both facts follow from the uniform single-loop density bounds. In particular q_j≤u_a q (cap at 1 if necessary).

For threshold t∈(q,1), fix a sufficiently small a so u_a q<t. Hoeffding's inequality for bounded independent variables (conditional on arbitrary exterior) gives

    Pr(D_r≥t | exterior) ≤ exp(−2r(t−u_a q)²).

Similarly for threshold h∈(0,q) and α_a q>h,

    Pr(D_r≤h | exterior) ≤ exp(−2r(α_a q−h)²).

The conditional constants are uniform over exterior and permitted volumes/geometry. Integration over the exterior gives the same mixed inequality against every nonnegative bounded test of the actual past slice. At each fixed a,V,r, the stationary transfer trace-norm limit passes it as follows: the event boundaries are contained in the finite union of loop-class boundary preimages. Their limiting stationary measure is zero by the earlier two-sided relative Haar domination. Approximate indicators by continuous functions and use this continuity-set fact for mixed insertions. Regularity of past tests then gives the same stationary almost-everywhere conditional row estimate. This is an actual Wilson spacetime estimate with the genuine two-time stationary path law, not a bare equilibrium surrogate.

Set C_typ={D_r<t}, C_rare={D_r≥t}. Then

    ess inf_{x∈C_typ} P(x,C_typ) ≥ 1−exp(−2r(t−u_a q)²),
    ess sup_{x∈C_rare} P(x,C_rare) ≤ exp(−2r(t−u_a q)²).

The first cell has very strong stay. The second has vanishing stay for growing r, even though escape from it is easy. When C_rare has positive stationary mass and nonzero centered L², its true reflected dimensionless spectral gap is at most the latter bound (the positive-compression estimate in the previous note). The stationary probability of C_rare itself is bounded above by the same number. Refining C_rare into smaller cells cannot fix this stay upper bound.

This disproves the inference that strong raw-field defect-density concentration itself can certify uniform stay of every cell in a two-way typical/rare partition using actual reflected kernels. It does not refute all possible J.18 partitions or estimate actual *renormalized* local large-field activity.

## C. Why the renormalized coarse window remains separate

For any true full cell C determined by a gauge-invariant renormalized observable W, define its exact conditional row event probability

    q_C(x)=E[1_C(W_b)|Y_0=x].

To transfer A's stay bound to W one needs a lower comparison of W's actual future conditional law with a reference law assigning every chosen cell a positive probability uniformly in volume. Pure Wilson independence of selected fine thin-path links is broken by constraints on W that share or aggregate those links; our proof conditioned on the full exterior of independent selected links, not on arbitrary shared coarse variables. Smeared and flowed W can depend on many nearby variables and are not automatically the same group multiplication map. B's raw defect-fraction result cannot replace the true relative RG large-field estimate, and a positive-resolution regularization is not a local unflowed limit.

An admissible partition route therefore has to provide one of:
1. A partition with full-cell labels expressible through a fixed number of gauge-invariant observations whose actual conditional law has the relative bounds (A), and a separately certified full controlled/LF geometry and full conditional variance; or
2. A true coarse/renormalized conditional likelihood bound on actual rows, not just a marginal tail or cutoff effective-action coefficient; or
3. A different chosen bounded local kernel with a proved bridge to actual P, allowing it to move within rare cells without treating rejected time as free.

For route 2, the actual row-relative second-moment test is one concrete scalar target: find a family of probabilities r_x such that dP_x/dr_x=f_x, E_r f_x²≤M and r_x(Cᶜ)≤q with Mq<1 uniformly on the entire cell C. Then true stay ≥1−sqrt(Mq)>0. The required probability laws, relative moments and actual event bound are still open for renormalized full cells; assigning them values would be circular.

Primary links: [pinned J.18](https://arxiv.org/html/2612.30552v1#A10) equations 1251–1261; [Hoeffding's probability inequalities](https://doi.org/10.1080/01621459.1963.10500830), standard bounded independent random variables inequality. This is a scoped analytic derivation under explicit pure Wilson and raw-path assumptions, not a claim of general Yang–Mills mass gap.
