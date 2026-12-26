# Actual lateral-history truncation by hidden-interior conditional bridges (v29)

Author: Uncle Ted.

Exact problem-only machine directive: a2ded50dbd2928fb24ef332b16eb730fbf92ee54, independent frozen replay 8fe7975e41d511fcaa31af591657929c91700011. Independent worker method: actual hidden-slice transfer contraction under arbitrary observed lateral history, followed by a true-law conditional pair moment inequality. Scope is a finite-window sufficient reduction of the *all-time* lateral spatial predictor, not its spatial attenuation. This is analytic evidence, not a Lean compilation, no model training. The separate v29 logical worker independently studies lateral-window approximation: shared truncation mechanism is credited once. Here the explicit arbitrary-exterior row comparator omits only the bottom/top hidden spatial links' time plaquettes, and the true-moment squared error gives a growing window bound independent of total spatial volume.

## Actual outgoing raw geometry and hidden conditional chain

Use the stated finite even periodic spatial torus and true stationary original Euclidean time Wilson law, equivalently first finite time periodic law of length >2n+2d+2. Haar product on all raw oriented links, action s_p=1-ReTr(U_p)/2 in [0,2]. Fix any spatial base C_R containing the complete original mark stencil, not necessarily a product box; N=|C_R|. For outgoing-origin geometry let hidden X_t be all three positive spatial link variables based in C_R at time t, and G_t be all positive time-directed links based in C_R on slab t→t+1; actual exterior contains the complementary base-origin variables. This works with genuine spatial saturation too (count each actual link once, no invented nesting). No gauge fixing or independent exterior hypothesis. All mixed cross-boundary plaquettes retained. Canonical F=M_i(h)-E M_i(h) itself is used, not a different projected residual; its local finite raw support lies in hidden X_{-d:d}, G_{-d:d-1}, for fixed d after time translation and enlargement if needed.

Write b_n for actual exterior X^o_{-n:n}, G^o_{-n:n-1}, n>d. Full exterior sigma field L_R has these increasing windows; B_n=σ(b_n). Fix arbitrary b_n and two hidden spatial caps X_{-n}=u, X_n=v. DLR screening by the raw time-nearest-neighbor plaquettes makes the central hidden law independent of all links beyond the window given these caps and b_n. Spatial plaque weights at endpoints depend on fixed cap only. Integrate each hidden G_t conditional on its two adjacent hidden X's and fixed exterior emission G_t^o; the raw emission factors are separate over t. The resulting bridge density on hidden X is proportional to a product of positive kernels K_t(x,y) against product Haar, with the spatial weight at t assigned to row x. External-only terms can be removed as constants. Within the central block the actual G_t law is restored through its true conditional kernel, not replaced by independent Haar. All statements concern the true unpinned Wilson marginal conditioned on its actual exterior.

## Uniform conditional row comparison, independent of total spatial volume

For each slab, the only temporal plaquettes that depend on the bottom hidden spatial x are those containing a hidden spatial positive link at time t. Each such link occurs in exactly one forward time plaquette in that slab, with possible reversal of orientation. Thus there are at most 3N distinct such plaquettes, including genuine wrap/short directions; use the same count for top y in reverse. Spatial-action weights at t depend only on x and cancel in the forward normalized row. Delete just these at most 3N temporal factors in a comparison integral H_t(y) over the hidden G_t (with fixed exterior and top y). This comparison integral is strictly positive and independent of x. All remaining mixed temporal factors are preserved. Since each deleted weight exp(-βs_p) is in [exp(-2β),1], the exact temporal integral satisfies

    a H_t(y) ≤ K_t(x,y)/w_t(x) ≤ H_t(y),   a=exp(-6βN),

where w_t(x)>0 is the actual spatial weight (external-only constants harmless). This is a pointwise bound before integrating over y; no estimate of any conditional partition function by the full unconditioned measure. In the reverse comparison delete the top hidden y factors instead, retaining w_t(x) with the comparison function of x.

Fix the right cap v. Future bridge messages h_{t+1}(y)>0 arise by integrating the same actual positive kernels with that fixed cap (last endpoint deterministic). The normalized forward conditional transition for an interior step satisfies

    P_t^v(x,dy) = K_t(x,y)h_{t+1}(y) dHaar(y) / ∫K_t(x,z)h_{t+1}(z)dHaar(z)
                  ≥ a ν_t^v(dy),

where ν is the probability with density proportional to H_t(y)h_{t+1}(y). This minorizer does not depend on x; all messages and ν may depend arbitrarily on the exterior and fixed right cap. For reverse transitions with fixed left cap the same factor a applies by the top comparison. No comparison on the deterministic fixed final cap is needed. Inhomogeneous Markov compositions with a common minorizer at each step contract TV by (1-a) per step (write P=aν+(1-a) residual Markov kernel).

Fix v and vary u. After n-d interior transitions the law of X_{-d} differs in TV by at most (1-a)^(n-d). The remaining central block law given this slice uses common future kernels, and the actual conditional G_t restoration is a common kernel; TV cannot increase under either. Reverse the argument for varying v with u fixed. Triangle through a mixed endpoint pair gives, uniformly over arbitrary b_n and caps, central block distributions P_{b,u,v} of diameter

    δ_n = min{1, 2(1-a)^(n-d)}.

This is a bound for actual conditional bridge laws, not a spatial mixing theorem. The independent reference probability is only the Doeblin decomposition of an actual row, not a replacement of hidden joint Gibbs law.

## Actual all-time target and true-moment squared truncation error

Let m_n=E[F|B_n], m_R=E[F|L_R], C=(X_{-n},X_n). DLR screening above gives E[F|L_R,C]=g(B_n,C), actual conditional cap bridge mean. Tower and conditional projection imply

    ||m_R-m_n||² ≤ E Var(g(B_n,C)|B_n).

For two independently drawn *actual conditional cap pairs* C,C' given B_n, this variance is half the mean squared difference of g; this independence is a pair integration identity, not a physical pin assumption. For the corresponding conditional central laws P,Q, |P-Q| total mass ≤2δ_n and |P-Q|≤P+Q. Hölder at p>2 gives

    | ∫ F d(P-Q) |² ≤ (2δ_n)^(2−2/p) [∫ |F|^p d(P+Q)]^(2/p).

Integrate caps and B_n, use concavity of the power 2/p. Marginalizing the *actual* central conditional law returns 2E|F|^p, so

    ||m_R-m_n||² ≤ 2 δ_n^(2−2/p) ||F||_p².
    ||m_R||² = ||m_n||² + ||m_R-m_n||².

The second identity is exact orthogonality of nested conditional expectations. In particular the previously established actual stationary moment ||F||_4² ≤ C_r h⁴β^-4 gives

    0 ≤ ||m_R||²−||m_n||² ≤ 2 C_r h⁴β^-4 δ_n^(3/2).

No bounding the source under a product endpoint law, no need for density or inverse endpoint moments, and no undefined all-time predictor in the constructed local window. At finite original periodic time take the two caps away from the source and from temporal wrap; screening holds in the interior cylinder. At the stationary limit at fixed spatial torus, the same finite range continuous Gibbs specification holds (compact Haar variables, finite positive Wilson weights), hence the conditional cap construction and bound hold directly there. Alternatively true finite-space transfer convergence gives convergence of each fixed finite-window marginal, and martingale L² convergence of B_k↑L_R identifies the full-history projection. The stationary moment bound is inherited in that actual law; we make no finite-time no-log claim without its corresponding moment estimate.

## Precise growing-radius implication and remaining obstruction

For target A_L(1+R/L)^(-q), q>3, use half this budget for the true finite-window lateral predictor and the other half for truncation. For h≠0, A= C_r h⁴β^-4. Any ε∈(0,1] satisfies the truncation estimate ≤A ε if

    n ≥ d + ceil[(2/(3a)) log(2^(5/2)/ε)],  a=e^(-6βN).

Indeed δ_n≤2 exp[-a(n-d)]. Choose ε≤min{1, A_L(1+R/L)^(-q)/(2A)}. If the actual B_n predictor at these explicitly growing n is bounded by half the target, the original all-time lateral target follows with its actual amplitude and identical extrapolation budget. h=0 trivial. This merely specifies sufficient support and work; it does not replace L_R with a fixed time observation. For unsaturated C_R size N=O(R³) the sufficient window is exponentially large in β R³, not of order R or a controlled physical time in the continuum. The minorizer's uniformity in the *total* spatial volume is genuine, but not in growing C_R. No finite-window spatial source attenuation at that depth, no better uniform conditional hidden-channel contraction, and no growing-radius cap Q_{R,T} estimate have been shown. Matching K_L and renormalized physical trajectory also remain open. Prior fixed-R cap endpoint TV and common-cap overlap reductions are not spatial attenuation, and this conditional temporal bridge does not infer it. No physical mass gap.

Independent review requested; same lateral-window reduction as the parallel logical route is corroboration, not a second serial gain.
