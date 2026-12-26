# Actual immediate exterior-shell deletion: global reverse fractional likelihood and source innovation bound

Author: Uncle Ted.

Independent v48 attempt on the exact [saved teacher-selected problem](https://github.com/wwwourstudio/Axiom/blob/3969007f1b6b4f584b7e97bc59bc15ca5d2f3a65/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v48/teacher-immediate-exterior-shell-source-innovation-problem-decision.json). Technique: global reverse fractional moment of the true local Wilson row likelihood against the actual exterior conditional mixture, then a source-weighted squared error comparison. This is an alternative to the independently found known-exterior thermal common-cap comparison (shared local geometry/thermal moments counted once). No hard modal-good cutoff, uniform fixed-history lower density, or arbitrary latent product assumption. It yields a beta-independent nonlinear conversion for every positive exterior deletion fraction at bounded finite block size, not a fixed relative fraction of J itself.

## 1. True finite local shell block and the two probability measures

Keep actual unpinned stationary SU(2) Wilson mu at finite even dyadic spatial periods and original Euclidean-time limit, actual nested outgoing exterior B and immediate raw sufficient shell S_B, source F_i and g=P_B^mu F_i, original J=||g||²_mu. Take a finite eligible raw block E of m≥1 distinct shell links in B (in the desired application E⊂S_B), no two sharing a plaquette. It must separately meet the earlier/base and output-descriptor restrictions of the v47 partial-erasure bridge. Additional geometry for this comparison: **each e∈E has a return staple a_e in an elementary plaquette whose other three raw links belong to B\E**, so a_e is known given the exterior excluding the erased block. For example a tangential spatial link on an ordinary face with its wholly exterior tangential return plaquette; proper coloring ensures no other E-link shares that selected plaquette. No assertion every shell link, corner, or retained winding product has this return.

Write b=B\E, the complete actual exterior excluding E, and Y=E^c, the full raw complement including hidden interior and b. As usual use these letters for both fields and realizations when clear. The actual normalized full conditional row K_Y on q=(q_e:e∈E) is the product of its vMF one-link rows given all other raw links by the genuine no-common-plaquette DLR: each selected link interacts through six true incident oriented staples a_es(Y), each a unit quaternion, H_e=sum_s a_es, strength kappa_e=beta |H_e|≤6beta. Its density k_Y is with respect to normalized product Haar on S^3. This is original mu, not its hard no-crossing restriction.

The true exterior conditional row lambda_b on q given only b is the mixture of the actual K_Y with the actual conditional law of Y given b; denote its density relative to the same Haar by l_b. Let P(dY,dq)=mu_Y(dY) K_Y(dq) be the true original raw joint law, and define an explicit **reference** probability R(dY,dq)=mu_Y(dY) lambda_b(dq). Thus R retains the actual Y marginal and the actual (b,q) exterior marginal, but samples q from its true exterior mixture given b independently of the additional Y coordinates. R is an auxiliary comparison of genuine conditional rows, not a purported Wilson law or a replacement for the v48 restricted experiment. Both P and R have the same b marginal, actual source g=g(b,q) under either has the actual original exterior marginal. The exact ratio

    W=dR/dP = l_b(q)/k_Y(q)

exists P-a.s., because K_Y has strictly positive finite Gibbs density on the compact group on every finite fiber. No lower pointwise bound independent beta claimed.

## 2. Actual global reverse fractional moment independent beta

With normalized Haar on S^3, the elementary scalar vMF partition normalization obeys numerical two-sided bounds

    c e^k/(1+k)^(3/2) ≤ Z(k) ≤ C e^k/(1+k)^(3/2),   k≥0.

For example integrating the axial density const sqrt(1-x²) on [-1,1] and substituting y=1-x gives the factor exp(k) ∫_0^2 exp(-k y) sqrt(y(2-y))dy. Upper by extending the integral to infinity for k≥1, lower by integrating 0≤y≤1/k; bounded compact k≤1 follows directly. Thus for a fixed full complement Y, every normalized one-link row has density upper C(1+6beta)^(3/2), and lower

    k_e(q_e) ≥ c(1+kappa_e)^(3/2)
                   exp( - beta(|H_e|-H_e dot q_e) ).

The mixture l_b is globally bounded above by the same product upper C^m(1+6beta)^(3m/2); this does not assert product structure of the mixture. Let

    U_e(Y) = Σ_s |a_es(Y)-a_e(b)|²,   V_e(b,q)=|q_e-a_e(b)|².

Using actual quaternion Euclidean norm, |H_e|-H_e dot q_e ≤6-H_e dot q_e = (1/2)Σ_s |a_es-q_e|² ≤ U_e+6V_e. If |H_e|≥3, the log ratio of row normalizing factors (1+6beta)/(1+kappa_e)≤2. If |H_e|<3, then U_e=2(6-a_e dot H_e)>6, and log(1+6beta)≤6beta is bounded by beta U_e. Thus **even arbitrarily small strength** is covered without a bad-strength conditioning. Combining product bounds gives the exact upper, for all actual conditional rows and q,

    log W ≤ C m + C beta Σ_(e∈E)(U_e(Y)+V_e(b,q)).          (1)

Here C is fixed numerical, independent total volume, original time, beta and block position. The crucial physical point is that both energies on the right have true thermal moment control under R, despite decoupling q from hidden Y at fixed b. Under R, V_e=2 d_(return_e) has its actual exterior marginal, since the chosen return's three other links are in b. The U_e are Y-measurable and have actual mu_Y marginal; to bound them use the actual original q_e^0 on P, which is not assumed jointly independent of the staples. Pointwise there,

    U_e ≤ 2 Σ_s (|a_es-q_e^0|²+|q_e^0-a_e|²)
         =4 Σ_(p incident e) d_p + 24 d_(return_e)
         ≤28 Σ_(p incident e) d_p.

All 6m elementary incident plaquettes across proper E are distinct, and the m chosen exterior return plaquettes likewise distinct. The inherited genuine stationary joint defect moment [a1027e9 §3](https://github.com/wwwourstudio/Axiom/blob/a1027e913ddee50123dc675d2e63d7fbbe91de9e/evidence/ym-j18-transfer-comparison/TEACHER-FINITE-SHELL-JOINT-DEFECT-NETWORK-CROSSING.md), as used in v42, is E_mu exp(a beta Σ_(p in finite distinct set) d_p)≤C_a^(number), for fixed a>0. Applying it at reduced fixed coefficients to U_e and V_e separately, and Hölder with exponents 2 to their sum under R, requires **no joint independence under R beyond its defining conditional replacement**, and no unverified pointwise pin moments. From (1), for a numerical t0>0 small enough fixed by that actual a and C,

    **E_R W^t0 ≤ C_0^m, uniformly beta≥2.**                 (2)

Equivalently E_P W^(1+t0)≤C_0^m; the reverse fractional Rényi cost D_(1+t0)(R||P) ≤ m log(C_0)/t0. This handles all raw row strengths and rare configurations, rather than clipping to a finite thermal cap and asserting comparison there. No exponent beyond this fixed small t0, no inverse cost on arbitrary pinned histories, no uniform m-independent bound. The only cardinality cost here is exponential in m, not in beta m, at fixed explicit geometry.

## 3. Actual canonical source comparison without paired product ratio

The original local full-complement source innovation and actual exterior deletion innovation are

    I_E(g) = E_P Var_P(g|Y) = ||g-P_Y^mu g||²_mu,
    I_del(E)=E_mu Var_mu(g|b) = ||g-P_b^mu g||²_mu.

Put a_Y=P_Y^mu g (this is an actual conditional mean, not a new physical observable), and psi(Y,q)=(g(b,q)-a_Y)^2. Then E_P psi=I_E(g). Under R, condition on Y: q has true lambda_b, so

    E_R[psi|Y] = Var_mu(g|b) + (P_b^mu g-a_Y)^2.

Averaging Y gives I_del(E)≤E_R psi. This single-row mean comparison avoids using a *two-copy* likelihood product or squared density lower. The actual canonical F_i has inherited all-order moment ||F_i||_k≤C_r k² sqrt(A_h) for k≥2, A_h=|h|⁴ beta^-4 (e.g. source moment family reviewed v29). By conditional contraction under original mu, the same bound holds for g and a_Y. Their respective marginals under R are the same as under original P, so by Minkowski, for k≥2,

    ||psi||_(k,R) = ||g-a_Y||_(2k,R)^2 ≤ C_r k^4 A_h.

For any event of R probability x, Hölder and choice k=max(2,ceil(log(1/x))) yields

    E_R[psi 1_event] ≤ C_r A_h Phi(x),
    Phi(x)=min(1,x(1+log_+(1/x))^4), Phi(0)=0.

This is the same type of inherited actual thermal label-tail conversion, now applied to the true difference of the two projected source marks under the actual-marginal reference; it is not a new all-order tail of F_N polynomial. No normalization by J or assumption of uniform normalized source moments.

Split at any M≥1. On W≤M, E_R[psi 1_{W≤M}]=E_P[W psi 1_{W≤M}]≤M I_E(g). On W>M, (2) gives R(W>M)≤min(1,C_0^m M^-t0). Thus the actual global source comparison is

    **I_del(E) ≤ M I_E(g) + C_r A_h Phi(min(1,C_0^m M^-t0)),   every M≥1.**  (3)

This is a genuine variance comparison with true local row cost and actual canonical source weighting, not an assumption of a uniform conditional shell gap. It avoids the exp(24 beta m) likelihood constant of the prior worst-history comparison. It also needs no lower on I_del or J to be valid: the error stays explicit. Only E shell geometry with known return, proper color and original mu as stated is used.

## 4. Optimized nonlinear relative tradeoff, no modal-cap cutoff

If h=0 or I_del=0, the relevant source or deletion is trivial. Otherwise let d=min(1,I_del(E)/A_h)>0. Choose epsilon_d=c_r d/(1+log(1/d))^4 with a sufficiently small fixed c_r>0 so C_r Phi(epsilon_d)≤d/2. This follows since log(1/epsilon_d)=log(1/c_r)+log(1/d)+4log(1+log(1/d)), and the ratio of (1+log(1/epsilon_d)) to (1+log(1/d)) is bounded by a constant depending at most on log(1/c_r); c_r times this constant to the fourth power can be made arbitrarily small. Take M=(C_0^m/epsilon_d)^(1/t0)≥1 in (3); error ≤I_del/2. Therefore

    **I_E(g) ≥ c'_r exp(-C' m) I_del(E)
          [ d/(1+log(1/d))^4 ]^(1/t0),   d=min(1,I_del(E)/A_h).**   (4)

Constants numerical except fixed source r, independent beta, actual spatial periods and original time. Unlike selecting a thermal cap K/√beta with K limited by a modal-good strength threshold, this is valid also for arbitrarily tiny positive d, with its explicit weak power loss. It gives a beta-independent nonlinear conversion at bounded local block size, not a uniform linear deletion-to-innovation constant. The alternative worst-history finite-energy bound e^-24 beta m I_del can still be used when larger, not added in series. The sibling known-exterior-cap comparison is likewise an alternative, not independent added progress.

For actual I_del(E)≥kappa J, the right side is at least the explicit quantity obtained by replacing I_del with kappa J and d with min(1,kappa J/A_h) (the formula is monotone). This does not prove I_del≥kappa J, nor a fixed relative fraction I_E/J when J/A_h may vanish, nor enough physical q>3 from a nonlinear decrement. An equivalent sufficient actual source-relative criterion, if available from a separate proof, would be a normalized tail bound of E_R[psi 1_{W>M}] relative I_del at a fixed moderate M; no such normalized source-tail estimate was assumed. The current genuine v47 partial-erasure bridge may use I_E as its input, paying sqrt D+e_R and bad-event budgets once with the true eligible raw sets. Conversion (4) can be too weak for that use unless actual deletion amplitude and mask/cardinality/radius/time budgets are established.

## Scope

New is the actual beta-independent reverse fractional moment for the true full-row versus exterior-mixture local comparison, and the global source-specific nonlinear power conversion, without imposing a hard thermal cutoff or uniform modal-good event. The geometry of known returns, true vMF rows, joint defect bounds and canonical moment tails are inherited/overlap with the sibling cap route, counted once. No asserted lower on original J, no spatial deletion fraction, all-time block summation, physical exponent q>3, matching/cap, hidden and continuum. Original mu is used for the comparison, never substituted for the true restricted BCB physical response. No synthetic Wilson countermodel, numerical compute, native Lean merge or training; mass gap unresolved.
