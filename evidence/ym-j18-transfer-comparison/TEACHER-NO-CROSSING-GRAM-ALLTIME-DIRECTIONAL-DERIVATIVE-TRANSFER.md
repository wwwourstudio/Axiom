# All-original-time directional derivative transfer for the actual rare Gram component

Author: Uncle Ted.

Independent v43 attempt on the exact [teacher-selected problem](https://github.com/wwwourstudio/Axiom/blob/6b4622dabd3641885396056f5dc27a57e1c69e56/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v43/teacher-no-crossing-gram-susceptibility-problem-decision.json). Technique: actual Wilson invariant-direction score moments by integration by parts, weak finite-coordinate derivatives, countable maximum cutoff, and propagation of the rare marked term through the exact three conditional projections. This extends the earlier finite-shell smoothing/derivative estimate (independent audit 22a351f) to a genuine all-time **directional** norm with no cardinality cost for the complete redraws. It does not control the remaining no-crossing term or its total angular susceptibility relative J. Distinct from the current restricted-law response comparison 12cc10b, finite-pin stability c23ee0f and conditional product obstruction c31fc37.

## 1. Exact Wilson score moments, no support-cardinality factor

Use the actual unpinned stationary raw Wilson measure on the finite even dyadic spatial tori of the directive and infinite original Euclidean time. The local Gibbs density is proportional to exp(-S), S=beta sum_p d_p, d_p=1-Re tr(U_p)/2. Only local action differences and derivatives below are used, never an infinite partition function. For a deterministic finite-support family X=(X_e) of invariant Lie algebra directions in the unit quaternion metric, let D_X differentiate the simultaneous left-translation flow on its supported links, and put |X|^2=sum_e |X_e|^2. The actual score S_X=D_X S is a finite local sum over incident plaquettes. D_X is Haar divergence-free. For any smooth cylinder test Y, local DLR and Haar integration by parts give

    E_mu D_X Y = E_mu(Y S_X).                              (1)

The identity extends to the bounded local smooth quantities below and their polynomial products; finite-support X and compact raw groups suffice. Each plaquette involves four distinct raw links; any two derivatives of its normalized quaternion trace along the same flow are bounded by (sum_{e in p}|X_e|)^2, including inverses (inversion gives right-translation with opposite sign and unit factors). By Cauchy then six plaquettes per link,

    |D_X S_X| <= beta sum_p (sum_{e in p}|X_e|)^2
                <= 24 beta |X|^2.                        (2)

This pointwise bound is not a positive Hessian or a physical gap. Taking Y=S_X^(2m-1) in (1), m≥1, gives exact even moment recursion

    E S_X^(2m) = (2m-1) E[S_X^(2m-2) D_X S_X]
                <= (2m-1) 24 beta |X|^2 E S_X^(2m-2).

Hence, in particular,

    ||S_X||_8 <= (7·5·3·1)^1/8 sqrt(24 beta) |X|.          (3)

No bound on the sum of absolute local scores, volume-dependent number of sites, all-function Dirichlet inequality, or decorrelation is needed. It is essential that X is a **fixed deterministic** direction, not a random direction that aligns itself with the field score. The actual finite conditional DLR integration proves (1) directly in the stationary limit.

## 2. Countable all-time rare cutoff and its weak derivatives

Take the actual rooted, reaching, distinct-plaquette animals P from v43, of size n≥c_g R-C_g≥c'R for sufficiently large genuine R. Set T_P=beta sum_{p in P} d_p/n. Use the inherited actual exponential rooted crossing bound at K and some K'<K still strictly above the accepted counting/thermal threshold:

    p_R=P_mu(exists P:T_P≥K') <= C exp(-cR).

No finite original-time truncation in this statement. Enumerate the countable set of actual finite animals once, take maximum over its first m elements T_m, and choose a fixed smooth nondecreasing scalar cutoff c(t) in [0,1], zero for t≤K', one for t≥K. Define chi_m=c(T_m) (zero for an empty set), and chi=lim_m chi_m. Monotone convergence gives 0≤chi≤1, it equals 1 on the actual hard crossing H_R(K) and vanishes off the above rare event; no assertion about sup T_P=K without attainment is needed. Difference from the exact hard indicator is bounded by the same rare-event indicator. Every chi_m is a bounded cylinder Lipschitz function; along finite X a.e. weak derivative exists, including ties of smooth functions via the ordinary one-dimensional Lipschitz derivative along the flow and finite conditional Haar equivalence. For each P, writing k_e(P)≤6 for incident multiplicity and sum_e k_e≤4n,

    |D_X T_P| <= (beta/n) sum_e k_e(P)|X_e|
                <= beta sqrt(24/n)|X| <= C beta R^-1/2 |X|.

A finite maximum has the same directional Lipschitz bound. Therefore almost everywhere

    |D_X chi_m| <= C beta R^-1/2 |X| 1_{H_R(K')}.          (4)

The constants have no dependence on m, animal cardinality beyond the lower bound, or number of original time levels. In the weak sense of (1) the limit chi has the same directional bound: chi_m→chi strongly in L², derivatives are bounded in L² and weakly subsequentially converge, and testing (1) against cylinder functions passes the limit. The bound and rare support pass by weak closedness of the corresponding closed convex set. This is only first-order directional Sobolev control, not a smooth finite maximum nor higher derivative control on the infinite animal union.

## 3. Actual weighted polynomial marked source bounds for first derivatives

Use the actual v41/v42 polynomial F_N=sum a_pq L_pq, L_pq=u^p v^q-E_mu(u^p v^q), total n=p+q from 1 to N=floor(eta beta). Actual joint thermal moment E exp(theta beta max(u,v))≤C gives ||max(u,v)^k||_4≤C(C_0 k/beta)^k for k≥1, and the k=0 norm equals 1. The accepted coefficient estimate |a_pq|≤C_r |h|² beta^-1 rho^-n and small fixed eta such that C_0 eta/rho≤1/2 may be taken as in the thermal weighted budget (or choose the already permitted smaller eta, keeping degree O(beta) and exponential source approximation with its adjusted constant). In particular ||F_N||_4≤C_r sqrt(A_h), A_h=|h|⁴ beta^-4.

The true u,v are smooth functions of the actual fixed finite stencil and their invariant directional derivatives are bounded by C|X|, uniformly beta and ambient volume. This follows by differentiating the finite products of unit quaternions and sums of six staples; u=1-|H|²/36, v=1-a0·H/6, both bounded coordinates. Thus

    ||D_X (u^p v^q)||_4 <= C n |X| ||max(u,v)^(n-1)||_4.

The derivative of its scalar mean is zero. For n≥2, the coefficient times this envelope has factor rho^-1 (C_0(n-1)/(rho beta))^(n-1)≤rho^-1 2^-(n-1), before the polynomial n and multiplicity n+1; n=1 uses the zero-power convention. Summing gives the true first-derivative budget

    ||D_X F_N||_4 <= C_r |h|² beta^-1 |X|
                   = C_r beta sqrt(A_h) |X|.              (5)

Define Y_m=F_N chi_m, Y=F_N chi. These are the rare component, in the same actual baseline measure, not normalized conditioning. Hölder gives (with p_R capped at 1)

    ||Y_m||_(8/3) <= ||F_N||_4 p_R^(1/8)
                  <= C_r sqrt(A_h) p_R^(1/8).
    ||D_X Y_m||_2 <= C_r beta sqrt(A_h) |X| (1+R^-1/2) p_R^(1/4). (6)

For the derivative use exact product rule a.e. for Lipschitz cylinder cutoff, (4),(5), and ||F 1_rare||_2≤||F||_4 p_R^1/4. Centering Y_m or Y subtracts a constant, which has no derivative and no centered observation gain; when estimating the Lp norm one may keep the uncentered rare mark as written.

## 4. True derivative through a complete actual retained field

Let H be a retained sigma-field generated by a set of actual raw links (possibly countably many at all original times). This includes B and C_j, not a generic abstract observation field. For a finite deterministic X write X_H for its restriction to the retained coordinates. The finite flow tau_t along X_H changes only retained coordinates and has Haar Jacobian 1. Actual local DLR for the changed finite coordinates gives exact conditional likelihood factor

    w_t(x)=exp(-[S(tau_t x)-S(x)]).

The bracket is a finite local difference, smooth uniformly in x for the fixed finite support and beta. For conditional resampling P_H under the true mu,

    (P_H F)(tau_t x)
      = P_H[(F o tau_t) w_t](x) / P_H[w_t](x)             (7)

as equality a.e. for each t, by change of variables in the actual joint law of retained and omitted raw links. To see the sign, the push of mu by tau_-t has density w_t relative to mu (finite DLR), and its conditional law at retained x is the original conditional law at tau_t x transformed back on those coordinates. Denominator positive, and for t near zero uniformly tends to 1 for fixed X. This does not change the baseline kernel or impose an independent law; it is the derivative of the actual one. The same reasoning holds directly for all-time regular conditional probabilities by the finite-coordinate transformation and Bayes identity; no substitution of a finite history.

If F has an L² flow derivative, differentiating (7) strongly yields

    D_X P_H F = P_H D_(X_H) F - Cov_H(F,S_(X_H)),           (8)

since w'_0=-S_(X_H); P_H F is invariant under omitted-coordinate flow. For finite cylinder Lipschitz F, strong flow differentiability in L² follows by bounded difference quotients and a.e. derivative in each compact finite coordinate fiber. Formula (7), bounded w_t, and conditional P_H contraction show that its projection likewise admits the indicated strong derivative; the same induction applies through subsequent projections for every deterministic finite X. The quasi-invariance factors of omitted-coordinate flows do not affect the derivative of a function measurable in retained links; split the commuting flows on disjoint link sets. Alternatively (8) agrees with the weak IBP derivative: for retained cylinder test T the right side integrates against T to E[P_H F (T S_XH-D_XH T)] by (1). No claim of differentiability of a general nonlinear projective/modal observation from (8).

For F in L^(8/3), using conditional Jensen and Hölder 1/2=3/8+1/8,

    ||Cov_H(F,S_XH)||_2
      <= ||P_H(F S_XH)||_2 + ||P_H F P_H S_XH||_2
      <= 2 ||F||_(8/3) ||S_XH||_8
      <= C sqrt(beta)|X| ||F||_(8/3).                    (9)

This bound is on a fixed directional derivative, not an L² norm of the entire derivative vector. It avoids summing one bound per site even for the complete retained field, because the true joint Wilson score obeys (3).

## 5. All-time B→C→B rare directional response

Take H successively B,C_j,B exactly as in the genuine v43 exterior redraw experiment. Each P_H contracts L^(8/3), so the same starting rare bound in (6) applies at every intermediate projected source. Equations (8),(9) recursively give, for all finite deterministic X, uniform in m,

    ||D_X P_B P_C P_B Y_m||_2
      <= C_r sqrt(A_h)|X|
           [beta(1+R^-1/2) p_R^(1/4) + 3 sqrt(beta) p_R^(1/8)].
                                                               (10)

Indeed the derivative of the preceding projected mark is evaluated only along the restricted direction, which is still deterministic finite support with norm at most |X|. The same rare input bound and one extra term apply for each of the three projections; no independent extra physical gain is counted. Since chi_m→chi and F_N in L², contraction gives P_B P_C P_B Y_m→P_B P_C P_B Y in L². Weak derivative closure by (1) (test cylinder times bounded S_X for fixed X) passes the norm bound. Thus for beta≥2, genuine large R,

    **||D_X P_B P_C P_B(F_N chi)||_2
        <= C_r beta sqrt(A_h) |X| exp(-c'R).**             (11)

The same proof with two projections handles original (non-exterior-redraw) input P_C P_B. The source factor F_N(1-chi) is a smoothed no-cross component in the original baseline measure. Its projected source differs from the hard no-cross version in L² by the inherited absolute rare bound, and its directional derivative differs from that of the full polynomial by exactly (11). No derivative of the hard indicator is claimed; no derivative control for the exponentially approximated canonical remainder F_i-F_N has been supplied. There is no use of a restricted Gibbs law or factorization of a no-cross conditional row.

## Exact remaining red fact

This provides a quantitative, volume- and countable-time-free **directional** correction budget on the genuine raw latent force before final angular observation. It complements the v14 finite-shell correction, which bounded summed finite shell derivatives with a finite halo size prefactor; here all complete projections are retained and the bound is in deterministic direction operator norm only. It is not an estimate of the full gradient squared, trace, pointwise random/field-dependent direction, arbitrary nonlinear O*, or generic physical score mixing. In particular it cannot imply Poincare or source prediction variance on the exterior, and does not by itself control the relative error (if J is much smaller than A_h exp(-cR), this absolute budget can still dominate). The genuine coherent no-crossing source derivative/susceptibility through all-time B→C→B, angular output and its relative J, physical q>3 spatial decay with required matching budget, cap, hidden and continuum remain open. No native Lean, training, numerical experiment or mass-gap claim.
