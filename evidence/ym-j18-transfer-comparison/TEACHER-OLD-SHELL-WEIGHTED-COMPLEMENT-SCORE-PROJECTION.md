# v55 actual old-shell derivative survival — weighted full-complement score projection

Author: Uncle Ted.

Independent attempt on [immutable actual v55 problem](https://github.com/wwwourstudio/Axiom/commit/d2853aed7d28b3159ad31d0776fa578cc932bdc1). Use the checked old-source derivative Bessel argument [aa8fb398 / audit 38303993](https://github.com/wwwourstudio/Axiom/commit/38303993189fee062dd9abb860fe18088b3fb3c0), and credit logical's independent positive private-staple completeness [d1ab80a8 / audit 26a19866](https://github.com/wwwourstudio/Axiom/commit/26a198663f38fd33a43e79fe0b6b42394798de5d). The following distinct refinement allows actual full-complement-dependent **amplitudes**, instead of unit adapted frames alone. It identifies the exact optimal score projection, removing the loss from averaging a hidden magnitude before squaring, and a conditional thermal mixed-jet criterion sufficient for this stronger score test. No actual lower relative J is established.

## 1. True conditional product and score subspace

Keep actual original stationary Wilson μ on all original Euclidean times, fixed β, finite nonwrapping even spatial periods, nested raw exteriors B⊂B_old. Let f=P_Bold F_i, g=P_B f for the actual canonical centered source F_i, J=||g||², D=||f−g||². Choose a finite proper color E of eligible old-shell raw links B_old\B. Distinct selected raw links share no plaquette; Y=raw complement of E contains B. All claims below are in this actual geometry, not a conditional product of arbitrary exterior marginal observations. Given Y, selected links are independent true normalized Wilson rows
    ρ_e(dq|Y) ∝ exp(β H_e(Y)·q) dσ(q),
where σ is normalized S³ Haar, H_e is the sum of six genuine oriented staples, κ_e=β|H_e|≤6β. Fix orthonormal left Killing generators D_e,a q=A_a q, a=1,2,3. Define true scores S_e,a=β H_e·A_a q (log row derivative), and actual source derivatives m_e,a(Y)=E[D_e,a f|Y]. The bounded canonical old posterior is smooth in any finite selected q coordinates from the finite Wilson interactions in its conditional Bayes quotient; the all-time version has the same derivative bounds for finitely many varied links by DLR. We use the actual smooth versions and actual integrable derivative moments, not differentiating a hard conditioned restriction.

Conditional Haar integration by parts gives E[S_e,a|Y]=0 and
    E[(f−g) S_e,a|Y] = E[f S_e,a|Y] = −m_e,a(Y).
The first identity uses g being Y-measurable. For a single row, quaternion A_a rotations give D_b S_a=β H·A_a A_b q. Its symmetric part is −δ_ab β H·q. Integration by parts and symmetry of the covariance matrix consequently give
    E[S_e S_e^T|Y]=c_e(Y) I_3,
    c_e=β E[H_e·q_e|Y]=κ_e E[q_e·u_e|Y], u_e=H_e/|H_e|.
When κ_e=0, set c_e=0 and S_e=0. For κ_e>0, c_e>0 (the increasing positive derivative of the symmetric Haar log moment generating function). Also c_e≤κ_e≤6β. Conditional independence and zero means give exact cross-orthogonality between distinct e. These are full-complement row scores, not scores of the exterior mixture given B.

## 2. Exact amplitude-optimized gain

Allow an arbitrary Y-measurable vector coefficient a_e(Y) for each selected score. This is a legitimate frozen coefficient for *all* varied raw links, even if it depends on the canonical source function through a conditional expectation. No derivative of the coefficient occurs under any selected D_e. Require Σ E[c_e|a_e|²]<∞, and let
    T_a=Σ_e a_e(Y)·S_e,
    ||T_a||²=Σ_e E[c_e|a_e|²],
    ⟨f−g,T_a⟩=−Σ_e E[a_e·m_e].

For c_e>0 choose a_e=−m_e/c_e; use only c_e≥ε and |a_e|≤M initially, and set zero when c_e=0. Conditional Cauchy with the exact Gram gives |m_e|²/c_e≤E[(f−E[f|Y])²|Y] individually; finite row orthogonality gives the summed version (or optimize the finite truncations first). Thus the infinite coefficients in the weighted L² sense cause no singularity. In the c_e=0 case m_e=0 by the true IBP. Let
    K_E = Σ_e E[1_{c_e>0}|m_e(Y)|²/c_e(Y)].
The truncated optimal scores converge in L² to T_* with norm²=K_E and inner pairing K_E. Moreover f−g−T_* is orthogonal to all finite weighted score combinations, hence to their closed linear span. Therefore the actual projection identity and decrement lower are
    ||Proj_(closed weighted score span)(f−g)||² = K_E,
    D ≥ K_E ≥ (6β)^−1 Σ_e E|m_e(Y)|².                       (1)

This also holds for countable proper colors by finite sums and monotone convergence of orthogonal projections, using the genuine conditional product of the countable selected rows. There is no loss proportional to the number of links. Conditional on B, the same optimization can be stated as E[(f−g)T_*|B]=E[T_*²|B]=E[Σ |m_e|²/c_e|B]; the conditional expectation is well defined whenever the preceding finite-energy condition holds.

Contrast with the already established unit complement-frame statistic
    U_E = Σ_e || E[|m_e(Y)| |B] ||².
By Jensen, U_E≤Σ_e E|m_e|², with equality iff each magnitude is B-measurable. Weighting by c_e^-1 gives (1), which does not require unit frames or that all magnitudes survive a B-conditioned mean. Thus a sufficient alternative source-relative target is Σ E|m_e|²≥κ β J, or directly K_E≥κ' J, with genuine compatible selected shells. This is not a proof of the target: it is an exact attainable stronger score test rather than a guessed conditional alignment. The coefficients use actual f and actual row-law conditional derivatives, so do not require any unverified source proxy. Since Y may include the hidden private inward t, this is compatible with actual gauge-covariant alignment and does not claim B-only connector observability. The scalar score pairing is invariant under rotations of the left coordinate frame with its corresponding vector coefficient.

For physical interpretation, conditional ρ_e is rotationally symmetric about its actual u_e. The three linear functions (A_a u_e)·q are an orthonormal tangent-coordinate system at u_e, and
    S_e,a=−κ_e (A_a u_e)·q.
Hence K_E is precisely the energy of the first transverse linear-row component of the true canonical residual, not generic gradient energy or independent private thermal variance. It is zero for a row residual orthogonal to these coordinates (as a Hilbert-space statement, not an assertion that the actual canonical residual has that form). At κ_e=0 the selected score space is zero. Logical's actual private-staple result separately proves qualitative nonzero for one eligible old link with genuine old dependence; (1) upgrades score optimization without claiming uniform quantitative inverse of the shifted-sphere transform.

## 3. Conditional thermal mixed-jet criterion

There is a second explicit way to estimate the right side of (1) without first assuming conditional alignment. Use the checked actual all-strength one-link vMF inequality [45fe83dd](https://github.com/wwwourstudio/Axiom/commit/45fe83dd) Var_ρ h≤C/(1+κ) E_ρ|∇h|², unit S³, C universal. Conditional on Y the rows are genuinely independent, so variance tensorizes as an inequality over the selected row variables. For clarity, this is the elementary independent-product variance bound: reveal independent coordinates successively, express variance as the sum of martingale increments, and compare each increment's variance to the averaged conditional single-coordinate variance by Jensen with the other coordinates fixed. No statement about the physical interacting exterior product or its mixing. Applying the resulting bound to each actual scalar D_e,a f and summing gives
    Σ_e E|m_e(Y)|²
      = E Σ_e,a |D_e,a f|² − E Σ_e,a Var(D_e,a f|Y)
      ≥ ℰ_old − C Q_old,                                     (2)
where
    ℰ_old = Σ_e E|∇_e f|²,
    Q_old = Σ_(e,z in E) E[ (1+κ_z(Y))^-1 Σ_(a,b)|D_z,b D_e,a f|² ].

The z=e term uses ordinary derivatives of the scalar Killing component, not an identification with a covariant Hessian; no missing connection term. For z≠e the generators act in distinct factors and commute. The inequality is exact for finite E and smooth f. The conditional tensor bound may be used for a subset of the selected derivative indices or for Y-measurable nonnegative weights on their summation, since these weights remain fixed during selected row updates. Countable sums require actual finiteness of the energies; do not subtract infinity from infinity. Equation (2) is therefore an actual source-specific *sufficient mixed-jet budget*, with all factors and cross derivatives displayed; in particular, under the separate genuine conditions
    ℰ_old ≥ r β J,       C Q_old ≤ (1−δ) ℰ_old
for r>0, 0<δ≤1, (1) gives D≥δ r J/6. There is no requirement to lower bound J/A_h, nor any rare event subtracted at absolute source amplitude. Conversely if the actual weighted first transverse test fails by K_E≤ε J but ℰ_old>6βε J, (1)-(2) imply
    C Q_old ≥ ℰ_old−6βε J.
This is a precise necessary obstruction to the simple thermal jet argument on that very actual canonical source: the product-row mixed derivative variation must then be strong relative the old energy. It is not a constructed counterexample. One cannot replace Q_old by a sum of only diagonal second derivatives or discard low κ rows; both omissions would need proof. For a true finite proper E, all these quantities are in the original actual law and old-source posterior. Even with individual thermal concentration and bounds on diagonal derivatives, no volume-uniform summed mixed Hessian estimate is supplied by them.

## 4. Limits and open physical interface

The weighted score subspace replaces unit alignment only, not the entire shell conditional L² space. The exact Pythagorean identity D=K_E+||f−g−T_*||² also exhibits the remaining orthogonal part, including canonical dependence on exterior Y not accounted for by these selected coordinates. Neither a common physical decay exponent nor cumulative shell coverage follows from a nonzero K_E. The mixed-jet test (2) provides a noncircular sufficient inequality on actual old derivatives rather than postulating sign alignment; however neither ℰ_old/J≥rβ nor the required mixed-jet relative budget is proved for the actual canonical source at increasing physical radius. There may be large cross derivatives due to actual hidden connections; the conditional product of E given Y alone does not control them. No absolute J/A_h floor, arbitrarily pinned model, new surrogate source or restricted-law reflection assumption. β and original physical time/geometric shell matching unchanged. Actual q>3 cumulative profile, cap/hidden/continuum gates remain open. No training or native Lean proof. Independent review requested.
