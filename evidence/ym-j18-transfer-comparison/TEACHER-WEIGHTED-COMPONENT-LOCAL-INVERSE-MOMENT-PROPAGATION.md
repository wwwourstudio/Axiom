# v77 actual component gradient propagation without a global all-good history

Author: Uncle Ted.

Independent attempt from actual frozen v77 choice [3c033b383283920d1d2877ab51376daf44f21c7b](https://github.com/wwwourstudio/Axiom/commit/3c033b383283920d1d2877ab51376daf44f21c7b), v76 actual weighted local rigidity 8d5ed507/5f348308. Shared finite component gradient-to-energy-span propagation with sibling 0d842b75: count one mechanism. Distinct refinement here controls **local truncated radial multiplier moments above L²**, so only individual vertex/edge bad probabilities are paid instead of requiring every selected pin on a whole component good. The deterministic graph inverse cost remains; no global energy-fiber, source/J or physical lower claimed.

## 1. True geometry, source and conditional inverse gradient moment

Original stationary unpinned Wilson SU(2) μ, beta≥2, finite nondegenerate even spatial periods and all original Euclidean time. Use the same finite eligible retained old union Q and true incidence graph of v75/v76, canonical F=F_i outside selected Q, f=P_E F, scalar g=P_B F,J,D, true component energy S. At each selected i let A_i five-retained-staple sum independent q_i, g_i=gradient_i S=A_i−(q_i·A_i)q_i, |g_i|≤5, and c_i=gradient_i f·g_i/|g_i|² at nonzero gradient. At zero set c_i=0; use truncated c_i^*=1_(|A_i|≥4)c_i throughout, so no inverse A_i on weak histories. Let A_h=|h|⁴ beta^-4.

At fixed all other raw links, A_i is fixed. Actual q_i conditional DLR has S³ vMF density with strength κ≤6beta. Its maximum relative to normalized Haar is ≤C(1+κ)^(3/2)≤C beta^(3/2): after dividing by the exponential at the mode, the S³ Haar radial integral in s=1−m·q is proportional to ∫_0² sqrt(s(2−s))exp(-κs)ds, bounded below c(1+κ)^-3/2 by integrating s in [1/(4(1+κ)),1/(2(1+κ))]. On |A_i|≥4, |g_i|=|A_i|sin θ. For 0<t≤1 the event sqrt(beta)|g_i|≤t lies in two ordinary Haar spherical caps of radius C t/sqrt(beta), volume ≤C t³ beta^-3/2. Thus, using the genuine row and tower,

    P(|A_i|≥4, sqrt(beta)|g_i|≤t) ≤ C t³.

This is the same local small-ball mechanism as 0d842b75. Integrating the tail at 0 gives, for every fixed 0<s<3,

    E[1_(|A_i|≥4) (sqrt(beta)|g_i|)^(-s)] ≤ C_s.

Define the product zero outside strong A; zero-gradient points on strong A have probability zero by the positive sphere density. For proof, integrate P(the inverse >u) with u≥1, bounded C u^-3, and use 1 for u≤1. This establishes inverse moment on actual strong pins without assuming a lower gradient everywhere or paying a factor total chosen coordinates.

Weak event |A_i|<4 implies the sum of the five actual defects exceeds 1, hence P≤C exp(-c beta) by genuine stationary thermal tails and a five-element union. Shared plaquette d_p>1/4 has the same type of tail. None of these probabilities is uniform conditioned arbitrary retained source histories or simultaneous independent pins.

## 2. Actual high moments of truncated canonical multipliers

The v76 genuine normalized local posterior derivative is pointwise |D_i f|≤C beta E[|F||E], for unit derivative and fixed sphere dimension. Actual all-order source moments b3d7bbf8 (audit 98aba834, inherited e.g. v28 3e28daac/e2c87ba8) give ||F||_p≤C_(r,p) sqrt(A_h) for each fixed p (the stronger specified p² growth is not needed). Conditional Jensen and a three-coordinate unit tangent frame thus imply || |gradient_i f| ||_24≤C_r beta sqrt(A_h), independent total Q. This is actual source amplitude, not an imposed uniform derivative norm for arbitrary f.

With p=12/5 and s=8/3, 1/p=1/24+1/s. Apply Holder to |c_i^*|≤1_strong |gradient_i f|/|g_i|; the inverse moment from §1 gives

    **||c_i^*||_(12/5) ≤ C_r beta^(3/2) sqrt(A_h).**          (1)

No independence of source and gradient asserted; Holder uses their true joint law. Multipliers stop at weak A, where no analogous inverse bound supplied.

## 3. Local bad-event removal and ordinary graph propagation

Let N_i be actual singleton old marginal radial residual squared, and B_ij the exact v76 weighted bound

    B_ij=C_r[beta² A_h^(3/8)(N_i^(1/8)+N_j^(1/8))
              +beta A_h^(1/4)(N_i^(1/4)+N_j^(1/4))].

For a genuine unique adjacent retained plaquette graph edge ij, v76 bounds ||1_(d_p≤1/4)|g_i|²|g_j|²(c_i−c_j)||_2≤B_ij. Take deterministic 0<t≤1. Let good edge require both |A|≥4, both sqrt(beta)|g|≥t, and d_p≤1/4. On that edge event weight ≥t⁴/beta² and c_i^*=c_i, c_j^*=c_j. Thus norm of difference restricted good ≤beta² t^-4 B_ij. On the bad edge event, the genuinely derived probability is ≤min(1,C[t³+exp(-c beta)])=:p_t; by (1) and Holder (1/2−1/p=1/12),

    **||c_i^*−c_j^*||_2 ≤ beta² t^-4 B_ij
              +C_r beta^(3/2) sqrt(A_h) p_t^(1/12).**        (2)

This pays *only that edge's* true bad event; does not divide by a small gradient on bad histories. No simultaneous component-good condition or union over n. In particular the bounded inverse moment handles a strong endpoint whose neighbor is weak, small-gradient or bad-defect, which cannot be dropped merely because its own gradient is good.

For vertex i set e_i=gradient_i f−c_i^*g_i. On strong and sqrt(beta)|g_i|≥t, e_i=d_i the true tangent remainder. By v76 Hodge norm identity Σ_k|V_(i,k)f|²=|g_i|²|d_i|² and actual generator estimate, ||1_good e_i||_2≤ C_r beta^(3/2)t^-1 A_h^(1/4)N_i^(1/4). On bad vertex e_i is a tangent orthogonal projection remainder if strong nonzero g, or gradient itself if weak (zero gradient harmless), hence |e_i|≤|gradient_i f|. Using true L24 derivative and actual vertex bad probability ≤p_t,

    **||e_i||_2 ≤ C_r[beta^(3/2)t^-1 A_h^(1/4) N_i^(1/4)
                        +beta sqrt(A_h) p_t^(11/24)].**      (3)

Now one true finite connected component C of size n≥2, with graph Laplacian first nonzero eigenvalue lambda_C>0 on its deterministic selected incidence graph (eigenvalue of ordinary finite graph, not physical transfer). Define the measurable random coefficient bar c_C=n^-1 Σ_(i∈C)c_i^*. For each original configuration, ordinary finite graph spectral inequality gives Σ_i |c_i^*−bar c_C|²≤lambda_C^-1 Σ_edges |c_i^*−c_j^*|². Integrate after using (2). The pointwise identity gradient_i f−bar c_C g_i=e_i+(c_i^*−bar c_C)g_i, with |g_i|≤5, then yields

    **(E Σ_i |gradient_i f−bar c_C g_i|²)^(1/2)
        ≤ (Σ_i E_i(t)²)^(1/2)
               +5 lambda_C^(-1/2)(Σ_edges C_ij(t)²)^(1/2),** (4)

where E_i(t) is the right of (3), C_ij(t) the right of (2). For singleton take bar c_C=c_i^*, no graph term. In particular this bounds the true pointwise minimum distance to component energy gradient span, same quantity treated by sibling 0d842b75. There is no factor from P(all component good); number of vertices/edges and graph inverse still explicit in sums. No uniform spectral lower for lambda_C assumed. Note p_t multiplied by local terms, not by the all-component bad event. Tradeoff: smaller bad-event exponent 1/12 for multiplier mismatch and extra beta^(3/2) coefficient. These are alternative bounds within the same propagation mechanism; do not add them as independent losses.

## Remaining physical gate

Strong and weak histories paid only via true unweighted local probability and canonical source moments. Formula (4) is a global component gradient alignment estimate with explicit graph and cutoff dependence, not L² function approximation by component-energy measurability, energy-fiber connectedness, or actual canonical source response relative J. Need actual N_i/J, graph growth and small-gradient/cutoff/source-relative budgets, plus genuine energy fiber control or direct component-energy radial attenuation. No actual alltime infinite component estimate or uniform N factor; finite selected cap only. Physical q>3 matching/cap/hidden/continuum remain red. No assumed J/A_h floor, generic gap/AT, exterior independence, training or native Lean. Independent audit requested.
