# JEPA v21: averaged actual matrix loss from the signed dipole of the canonical parity evolution

Author: Uncle Ted.

**Exact machine-selected problem:** [v21 decision 434084fa](https://github.com/wwwourstudio/Axiom/blob/434084fabfc5c90103d48816f8f01036b4a851cc/evidence/neo-research-frontiers/physical-ym/teacher-next-problem-routing-v21/teacher-averaged-dissipation-problem-decision.json). Independent worker method: same-endpoint Gram control, rank-three tangent overlap, and Fourier of the *signed* arithmetic endpoint dipole. No prescribed method, training, numerical Wilson simulation or native Lean run.

**Result:** averaged true conditional loss persists for a growing sequence of actual parity updates (not just a fixed finite number) in a pre-winding weak-coupling window. For exact canonical r5 followed by one parity cleanup and t complete parity half-sweeps, sufficiently large fixed t_* ≤ t ≤ β^(1/6−δ) and all finite transverse periods > 2(D0+t+2), actual loss at the next half-sweep satisfies

    ||r_t||² − ||r_(t+1)||² ≥ c_r |h|⁴ β^-4 (1+t)^-5.

This uses real Wilson DLR/no-log moments and deterministic signed coefficient Fourier, not a scalar pointwise loss floor. It gives a strictly positive but summable time-dependent fractional lower bound. The full physical-scale q>3 residual rate remains red. Arbitrary winding is covered only by the exact Gram criterion below, without a new positive lower bound.

## 1. Actual setup and averaged Gram criterion

Use exact canonical initial and five-step branch b7586c2/c56efe00 (not serially combined with alternative clean r8), stationary unpinned raw SU(2) Wilson μ on fixed even dyadic spatial periods, original Euclidean-time stationary limit. For fixed bounded real |h|≤r, F_i=M_i(h)−Eμ M_i(h), γ=25h²/(108β), h=0 trivial. Actual r5=E_f0 E_g E_f E_i E_e F_i; initial scaled leading centered Φ=||Y||²/2 with Y=Σ cπ Rπ q_end, one coefficient +1 at +ν and five coefficients −1/5 at the other nearest transverse vertices. Actual scaled error O_r(β^-2) for this finite sequence in the relative-contractible filling regime. Path maps are genuine orthogonal quaternion left/right transports; coefficients deterministic, total signed sum zero, absolute mass ≤2.

For any genuine finite same-parity block B of parallel raw links, actual normalized DLR product conditional on outside B, A_y=Σ_{π→y}cπRπ, a_y=Σ_{π→y}cπ, C_y=Σ_{π→y}|cπ|. Let P_y be rank-three orthogonal tangent projection for the actual conditional vMF axis (any fixed axis at zero field); Σ_y≽c β^-1 P_y uniformly β≥1, since κ_y≤6β. V_y=A_yΣ_yA_y^T. Prior proved exact centered conditional ANOVA gives

    D_B=E Var_B Φ ≥ E Σ_{y<z} Tr(V_y V_z).
    
Define **actual random** e_y=||A_y^T A_y−a_y² I||op and λ_y=(a_y²−e_y)_+. If λ_y>0, all eigenvalues of A_y^T A_y are ≥λ_y, so A_y invertible, and the three nonzero eigenvalues of A_y P_y A_y^T are ≥λ_y (same as compression P_y A_y^T A_y P_y on tangent range, via Gram). Therefore A_y P_y A_y^T ≽ λ_y Π_y where Π_y is orthogonal projector onto its rank-three range. If λ_y=0 the inequality is trivial with any rank-three Π_y. For any rank-three projections Π_y,Π_z in ℝ⁴, dimensions imply Tr(Π_y Π_z) = 2+(n_y·n_z)^2≥2, where n_y,n_z unit normal vectors. **No alignment of distinct conditional axes or distinct endpoint matrix frames is needed.** Twice using PSD trace monotonicity proves

    D_B ≥ 2c² β^-2 Σ_{y<z} E[λ_y λ_z].                       (1)

This is winding-safe as an exact criterion: e_y is the actual Gram discrepancy including every loop and winding. No pointwise scalar-mass lower bound is implied. In particular, 1ec9dd0c's admissible angular cancellation A_y real-axis projector with a_y=1 has λ_y=0, consistent with (1).

Since λ_y≥0, λ_y≤a_y², a_y²−λ_y≤e_y, elementary product subtraction yields

    E[λ_y λ_z] ≥ a_y² a_z² − a_y² E e_z − a_z² E e_y.

Summing unordered pairs and ignoring beneficial diagonal terms gives

    D_B ≥ 2c² β^-2 [½((Σ_B a_y²)²−Σ_B a_y⁴)
                       − (Σ_B a_y²)(Σ_B E e_y)].            (2)

Use positive part if expression negative. This is an averaged estimate with **pair-summed** errors; neither union over all active sites nor independent exterior is required. For arbitrary winding (2) uses actual E e_y, not replacement by a scalar upper bound assumed small.

Where each relevant same-endpoint relative pair has actual common lift/contractible plaquette filling area n(π,τ), the earlier actual no-log plaquette moments and orthogonal identity Sym(O−I)=−(O−I)^T(O−I)/2 yield

    E e_y ≤ C Σ_{π,τ→y}|cπ cτ| min(1,n(π,τ)^2/β).
    
Indeed A_y^T A_y−a_y²I = Σ cπ cτ Sym(Rπ^T Rτ−I), and ||Rπ^T Rτ−I||_{L²}≤C n(π,τ)/sqrt(β) by telescoping the actual Wilson plaquette word on both endpoint sheets, while ||O−I||≤2 pointwise. The symmetric identity squares this bound. Use the constant cap for winding pairs without a filling, not a fake n. In a nonwrapping lifted box of path length≤D, commuting coordinate letters yields uniform n≤C D² for all relative pairs, giving E e_y≤C C_y²(D+1)^4/β. This same-endpoint use of earlier Gram estimate is distinct from deducing cross-site overlap by aligning individual vMF axes. In particular if |a_y|≥θ C_y and |a_z|≥θ C_z with (D+1)^4/(β θ²) sufficiently small, the pair contribution in (2) is ≥a_y²a_z²/2. The sum form below does not require an individual ratio condition.

## 2. Exact signed endpoint evolution: canonical nonzero dipole

Work in an unwrapped transverse three-dimensional coordinate lift, with all finite transverse periods greater than twice the absolute bound on current walk length (given below). All endpoints then uniquely represented by the lift. If a temporal transverse axis is infinite in stationary limit, no size condition is needed there. Arithmetic extension replaces c at y by six c/6 at its neighbors; exact inverse-segment cancellation and exact word combination preserve sum and signed first moment. In ℤ³ initial total mass zero and dipole

    d=Σ_y a_y y = (6/5) ν ≠0.

The update preserves d since (1/6)Σ_{z~y} z=y. Every canonical five arithmetic update preserves this in the common lift. Perform one additional **true** same-color block of all leading endpoints of one parity (take even), whose arithmetic update moves those endpoints to the other parity while existing odd endpoints stay. Actual previous error contracts; finite extra error remains O_r(β^-2) for this bounded initial stencil. All remaining leading paths now have endpoints odd; call signed endpoint field a_0 (actual r_0 is exact additional update on r5). It has finite support and deterministic signed dipole d; any cancellations preserve both.

Then each consecutive half-sweep truly updates all current leading support (choose deterministic finite support of the arithmetic envelope, one parity; may include zero coefficients harmlessly). The exact arithmetic path update has signed endpoint evolution a_(t+1)=P a_t with P simple nearest-neighbor walk convolution on ℤ³. Every actual conditional product is only on one parity, not an independence claim for the unconditional spin law. The path maps are not flattened: equality here is for **scalar endpoint coefficient sums only**. Absolute path masses C_(t,y) satisfy C_(t+1)≤P C_t, total≤2. In finite periodic geometry impose N_min>2(D0+t+2) where D0 bounds all initial actual path lengths/footprint, ensuring all paths up through t+1 updates stay in unique lift, supports do not wrap, same-endpoint relative fill exists. Thus arithmetic computation agrees exactly with ℤ³, while all actual measures and moments on finite torus/stationary time remain unchanged. This avoids a hidden passage to infinite spatial volume.

Fourier for the signed a_t: λ(k)=(cos k1+cos k2+cos k3)/3, â_t=λ(k)^t â_0. Since a_0 has finite support, real coefficients, zero mass and dipole d, near k=0:
    
    â_0(k) = ±i d·k+O(|k|²),   Im â_0(k)=±d·k+O(|k|³).

All initial endpoints same parity, so â_0(π⃗+k)=±â_0(k), where π⃗=(π,π,π). Near the two unique |λ|=1 points, |â_0(k)|≤C |k−k_*|, |λ(k)|≤exp(−c |k−k_*|²), elsewhere |λ|≤1−c'. Parseval yields upper Σ a_t²≤C(1+t)^-5/2; Fourier inversion gives max |a_t|≤C(1+t)^-2 (integral of |k| exp(−ct|k|²) in 3D). For lower bound near zero take fixed cone |d·k|≥|d||k|/2 and annulus c1/sqrt(t+1)≤|k|≤c2/sqrt(t+1) with c2 small. For sufficiently large t, imaginary remainder ≤|d||k|/4, λ(k)^(2t)≥c>0 in that annulus. Integrating |â_0|² yields ≥c(1+t)^-5/2. All constants depend only on the fixed initial canonical list/cleanup, not β/volume. These prove

    c(1+t)^-5/2 ≤ S_t=Σ a_t² ≤ C(1+t)^-5/2,
    Σ a_t⁴ ≤ (max |a_t|²) S_t ≤ C(1+t)^-4 S_t.

Consequently for t≥fixed t_* (increase until C(1+t)^-4≤S_t/2),

    Σ_{y<z} a_y² a_z² ≥ S_t²/4 ≥ c(1+t)^-5.

The known absolute mass convolution gives Σ C_(t,y)²≤C(1+t)^-3/2 from the usual scalar return p_(2t)(0,0). This scalar dipole is bookkeeping with actual path matrices preserved separately, not physical spin diffusion.

## 3. Actual averaged repeated loss and cumulative error

Apply (2) to the t-th true block B_t. With D≤D0+t, nonwrapping same-endpoint filling and true averaged Gram moments,

    Σ E e_y ≤ C β^-1(1+t)^4 Σ C_(t,y)²
             ≤ C β^-1(1+t)^(5/2).

The pair-error term S_t Σ E e_y ≤ C β^-1. Relative to the proved signed pair mass ≥c(1+t)^-5, this is small provided (1+t)^5/β is sufficiently small. This verifies

    D_t ≥ c β^-2(1+t)^-5            (t≥t_*, (1+t)^5 ≤ c' β). (3)

No exterior pointwise floor, no presumption all transported matrices have good singular values, and no global all-sites good event. The expectation cost is explicit and geometric.

For the exact residual r_t after true canonical r5, cleanup and t half-sweeps, use full centered covariance as error (not simultaneously retaining an augmented transverse field). The already accepted v20 contractible-path block estimates 4d3f3ffb apply here: true centered mean correction ≤C β^-2(D+1)^2 by sum-zero radial cancellation and bounded absolute mass, centered covariance correction ≤C β^-2(D+1)^4 Σ C_(t,y)² (subtract deterministic Σ a_y²/(4β) before bounding). Thus actual previous errors contract through E_B and accumulated norm

    r_t/γ=tilde Φ_t+ε_t,
    ||ε_t||₂≤ C_r β^-2[1+Σ_{j<t}((1+j)^2+(1+j)^(5/2))]
             ≤ C_r β^-2(1+t)^(7/2).                         (4)

This is the perturbative, relative-contractible branch of the v20 bound, no later winding substitution. Compared to √D_t≥c β^-1(1+t)^-5/2, the ratio in (4) is ≤C_r (1+t)^6/β. For any fixed 0<δ<1/6, when β large enough and fixed t_*≤t≤β^(1/6−δ), this ratio≤1/2 and the condition for (3) also holds. True orthogonal conditional projection Q_B=I−E_B is a contraction, so reverse triangle and Pythagoras prove

    ||r_t||²−||r_(t+1)||²
       = ||Q_B r_t||²
       ≥ γ² (max(0,√D_t−||ε_t||₂))²
       ≥ c_r |h|⁴ β^-4 (1+t)^-5.                            (5)

Every update is an actual normalized conditional on finite support; no arithmetic approximation is applied as if it were a physical update. All previous errors explicitly included. Since initial true Var F_i≤C_r |h|⁴β^-4 and preceding projections contract, (5) also implies a fractional lower bound η_t≥c'_r(1+t)^-5 relative to current true residual norm squared within this window (h≠0; (5) ensures nonzero). Choose c'_r≤1. Spatial support reaches at most t+D0 plus raw incident halo; actual correctors are the preceding exact local conditional compositions, not unknown shell conditional expectations. Uniform in allowed periods/cutoff and h range, not in unrestricted growing t.

## 4. What remains red

The time-dependent fractional estimate is **summable**; it yields no vanishing residual even if extrapolated without justification. It is new proof of averaged actual conditional dissipation over a growing perturbative window, not a physical q>3 profile. The β^(1/6−δ) half-sweep count and corresponding raw-site radius are far smaller than the required physical scale when β grows logarithmically in inverse lattice spacing. Short/mixed saturated periods and winding are not covered by the signed Fourier+filling estimate; exact criterion (1) remains valid but needs true averaged Gram control. Frozen exterior and accumulated transverse-only covariance fields are not assumed negligible; our nonkilled arithmetic window includes all active leading endpoints and bounds every covariance in error, whose eventual growth is explicitly why the proof stops. No global auxiliary gap or flat transports assumed. No continuum construction, CT, physical gap or mass-gap proof.

Accepted inputs: b7586c2/c56efe00 canonical transported class; v20 d890a650 winding matrix field, 4d3f3ffb/ca085962 actual parity ANOVA and endpoint diffusion (shared count once), 1ec9dd0c angular loss and actual pointwise scalar-mass obstruction. The new rank-three trace lower and signed dipole Fourier control are applied to the exact canonical arithmetic list within genuine true conditional evolution. No alternate path serial combination or new learner feedback.
