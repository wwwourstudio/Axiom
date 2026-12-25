# Teacher low-exterior problem: conditional active-pin averaging and exponential tail

Author: Uncle Ted.

**Provenance:** exact problem-only frozen teacher directive 280406f12c1e5a866dea5dae644948c8f9240c23 (FORCE .2811744920025052). Worker independently selected this score-orthogonality route. Source is analytically audited 26116f4, TEACHER-EXTERIOR-FORCE-LOW-MODE-DECOMPOSITION.md §§1–5, with its actual path geometry and amplification assumptions. This is an analytic result, not a new native Lean proof or autonomous model-generated proof.

**Status:** actual low-exterior projection controlled in a conditional *pin-averaged* sense, with volume-independent tail for each fixed source direction; no pointwise uniform comparison for all pinned values or directions, hence original pointwise retained covariance leaf and physical mass gap remain open.

## 1. Actual conditional law
Use one bounded-color class of straight retained paths of length L, no two selected fine edges in a plaquette, actual finite SU(2) Wilson law, β≥1 with β=O(log L). As in 26116f4, let ξ be the exterior of all its active fine links and let q_i(v_i|ξ) be the genuine normalized product-convolution endpoint density of path i relative to Haar. Other inactive pins are ξ-measurable. The genuine joint conditional law given inactive pins is ν(dξ) ∏_i q_i(v_i|ξ) dv_i. This follows from actual no-shared-plaquette conditional independence and triangular Haar disintegration, not from any exterior product assumption.

Choose an arbitrary subset S of the color. Freeze all other retained pins at a fixed admissible value w (regular conditional law, for a.e. w, and continuous versions where established). The posterior ν_w(dξ) includes the factors q_j(w_j|ξ) of active paths outside S, and any inactive-pinned fiber measure. Thus
  J_w(dξ,dv_S)=ν_w(dξ) ∏_{i∈S} q_i(v_i|ξ) dv_i.
Writing m_w(dv_S) for its pin marginal, the ξ posterior is exactly ρ_{v,w}, with v the full active subset pins. In particular the exterior diffusion and low projector from 26116f4 for the original color are defined on this same posterior, even though some active pins are now held fixed for the averaging experiment. There is no change to Wilson law or physical scaling.

Take X with X_i=0 outside S, and with fixed left-invariant unit-frame coordinates on each copy of SU(2). X may be chosen as a function of w, but may not depend arbitrarily on v_S or ξ. Let
  r_i(ξ,v_i)=−D_{X_i}log q_i(v_i|ξ), r_X=Σ_{i∈S} r_i.
These are actual conditional means of the original spread force, by the prior identity. Haar invariance gives
  ∫ r_i(ξ,v_i)q_i(v_i|ξ)dv_i=−∫ D_{X_i}q_i(v_i|ξ)dv_i=0.
All variables are bounded and smooth on fixed finite compact fibers, so differentiation/integration justified. Given ξ the r_i are independent with zero conditional means. Hence
  E_{J_w}r_X²=Σ_i E_{J_w}r_i².
This also holds if each X_i(v_i;w) is a smooth Haar-divergence-free field depending only on its own pin and w, using integration by parts; use fixed fields for the bounds below.

## 2. Full exterior variance and low-mode projection
Prior differentiated-convolution bounds imply |r_i|≤C β ε_L ||X_i||, where ε_L is the actual untouched-run stretched-exponential upper envelope, uniformly in exterior and pins. More precisely, the additional weakest untouched factor as in 26116f4 §3 also applies to the first endpoint derivative (one mass-zero differentiated factor), giving
  |r_i|≤C β ε_L ||X_i|| sqrt[(1+6β)W_i(ξ)/L],
  W_i=Σ_j κ_ij²/(1+κ_ij).
Indeed the differentiated factor has zero Haar integral and L¹ norm O(β||X_i||), reserve the weakest untouched factor with ||p_s−1||₁≤C min(1,κ_s), then a long untouched run q−1 with L∞ norm ≤ε_L; Young's inequality and q_i≥1/2 give the displayed first log derivative. Constants can use the same worst-run envelope as the prior note.

Define at each full pin (v,w) the actual low projection P_low,v,w on exterior diffusion eigenvalues (0,ε_L], and
  Q_X(v,w)=||P_low,v,w (r_X−E_{ρ_{v,w}}r_X)||².
By orthogonal projection and variance,
  Q_X ≤ Var_{ρ_{v,w}}r_X ≤ E_{ρ_{v,w}}r_X².
Consequently, using the exact joint law and zero cross terms,
  E_{m_w} Q_X ≤ E_{m_w} Var_{ρ}r_X
    ≤ C β² ε_L² ||X||²,
uniformly over w and volume. The same holds for the entire posterior variance (not just the low projection) and the positive operator quadratic form averaged over v against each fixed X. This avoids any exterior diffusion gap assumption.

With the relative derivative bound and the genuine conditional path denominator D_path≥c W_i||X_i||²/[L²(1+12β)²] from bef6238 as used in 26116f4 §4, and D_full(F_X)≥Σ_i E_{ρ}D_path,
  E_{m_w} Q_X ≤ C L β²(1+β)^3 ε_L² E_{m_w} D_full(F_X).
The coefficient is o(L/β²). This is an integrated denominator inequality, NOT a pointwise denominator ratio. Taking expectation over w gives the corresponding full-pin law result. For the entire direction across colors, split X into its K orthogonal color components and use bounded-color Cauchy; after averaging all pins the direct retained force covariance is ≤C K(β/L+β² ε_L²)||X||², using the already proved within-path numerator estimate. The result permits any fixed direction, with no volume count. It does not justify taking a supremum over pin-dependent directions inside the expectation.

## 3. Exponential exceptional-pin estimate
For fixed w and X≠0, Hoeffding for the independent conditional zero-mean r_i with |r_i|≤C β ε_L||X_i|| gives
  E_{J_w}[exp(t r_X)|ξ]≤exp(t² σ²/2),
  σ=C β ε_L ||X||.
The bound is independent of ξ, thus also unconditional in J_w. Hence P_{J_w}(|r_X|≥u)≤2 exp(−u²/(2σ²)). For t0=1/(4σ²), integration of that tail implies E exp(t0 r_X²)≤3 (integrate 1+∫_1^∞ P(exp(t0 r_X²)>s)ds≤1+∫_1^∞2s^-2 ds). Conditional Jensen and Q_X≤E[r_X²|v,w] then give
  E_{m_w} exp(Q_X/(4σ²))≤3,
  m_w{Q_X>u}≤3 exp(−u/(4σ²)).
The identical bound applies to the whole exterior variance. Thus for any predetermined collective direction the low projection is genuinely tiny except exponentially rare pins in its actual conditional law, not a toy law.

For a fixed subset of size s, use a 1/4-net of unit product Lie directions of size ≤9^{3s}. The posterior variance as a quadratic form is represented by a positive semidefinite matrix M(v,w); the low projection matrix is dominated by M and need not be evaluated. Standard net argument ||M||op≤2 max_net XᵀMX gives, with probability ≥1−η over actual conditional pins,
  ||M(v,w)||op ≤ 8 C² β² ε_L² [3s log 9 + log(3/η)].
This does give typical simultaneous direction control on any predetermined subset with polynomial-in-L size, and hence on the full color at polynomial finite lattice volumes; it is not arbitrary-volume uniform pointwise. No randomization modifies the physical conditional law: the probability is over its own raw coarse pins, not an auxiliary sampling approximation.

## 4. Why the open target is not closed
Conditional active pin averaging leaves possible exceptional pins. For each fixed v, paths share an arbitrary interacting exterior posterior, and the individual centered-in-v score identity integrates over v rather than over ξ. It cannot kill the cross terms at a prescribed v. Neither the subGaussian estimate nor matrix average establishes a uniform-in-v operator bound when X varies with v; the net incurs dimension s. The fixed-pin spectral threshold and all earlier high-mode bounds remain valid, and the new result shows exceptional-pin or adaptive-direction behavior is the precise obstacle for this route. A full retained diffusion curvature argument generally asks for a pointwise bound, so this integrated estimate alone cannot replace it. No inferred physical correlation decay, continuum construction, or Yang–Mills mass gap.
