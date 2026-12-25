# Ground-state row tilt: obstruction and weaker actual escape criteria

Author: Uncle Ted.

**Status:** exact finite/measure algebra under stated hypotheses, not new native Lean declarations and not a proof of the physical Wilson uniform bound or continuum Yang--Mills gap. The source row identity and elementary forward moment escape are independently native in NeoWilsonDoobEscape and NeoWilsonRowMoment. This note isolates what remains needed.

## 1. Matching source law

Let a positive symmetric physical transfer kernel k(x,y) have top eigenfunction Ω>0 and top eigenvalue normalized to 1. Let μ be base Haar/quotient measure, Z_x=∫k(x,y)dμ(y) finite positive, and r_x(dy)=k(x,y)dμ(y)/Z_x. Then P(x,dy)=Ω(y)k(x,y)dμ(y)/Ω(x), E_{r_x}Ω=Ω(x)/Z_x. The exact stationary law π is normalized Ω² μ. Thus L(x,y)=Ω(y)/E_{r_x}Ω=dP(x,·)/dr_x, and M_x=E_{r_x}L². These ratios are invariant under scaling Ω and k by positive constants when eigenvalue normalization is accounted for.

## 2. Why global row M need not be uniform, even with gap

Finite real matrix T_s = [[1/2,s],[s,1]], 0<s<1/4. Trace 3/2, determinant 1/2−s²>0. Both entries and eigenvalues positive; top λ=3/4+sqrt(1/16+s²) satisfies 1≤λ≤1+s (maximum row sum). Ground state proportional to Ω=(u,1), u=s/(λ−1/2)≤2s. Raw row at state 0 has probability p=s/(1/2+s) to state 1, E_{r_0}Ω=λu/(1/2+s), and E_{r_0}Ω²≥p. Therefore
M_0 ≥ s(1/2+s)/(λ²u²) ≥ 1/[8(1+s)²s] →∞.
But the other eigenvalue λ_-=3/2−λ≤1/2. Normalized Doob transition has eigenvalues 1 and λ_-/λ, centered gap≥1/2. Reflection-positive finite transfer follows from symmetric positive definiteness (e.g. reflected boundary form ⟨f,T_s f⟩≥0), and each bth root is positive-entry symmetric positive definite: off-diagonal is s(λ^{1/b}−λ_-^{1/b})/(λ−λ_-)>0, diagonals positive by spectral positivity. Hence for any chosen integer b, the blocked step T_s=(T_s^{1/b})^b has this same obstruction. A trivial independent gauge-orbit variable can be included without changing the quotient. These facts show positivity, symmetry, gauge invariance considered alone, eigenrelation and step normalization do not imply uniform M or make it necessary for spectral gap. This is an abstract finite transfer, not an actual connected 4D Yang--Mills counterexample.

A stronger extensive-product obstruction: let any fixed one-copy strictly positive transfer T with nonconstant continuous positive Ω have normalized centered gap g>0. For any full-support raw row r_x, strict Cauchy gives M_x>1. Independent copies T^(⊗N), Ω^(⊗N), r_x^(⊗N) then have M_N=M_x^N, but normalized positive transfer gap exactly g (each non-vacuum eigenvalue product bounded by largest one-copy subleading ratio, realized with one excitation).

This occurs in disjoint copies of Wilson-form transfer T=S C S where S is nonconstant positive spatial half-weight and C strictly positive normalized symmetric convolution. If Ω constant, S·CS must be constant. Since S continuous on compact state space with full-support Haar law, take extrema 0<t<s. Strict positivity gives CS>t at the maximizer and CS<s at the minimizer, implying incompatible S·CS>st and <st. Same proof after gauge quotient if normalized C preserves gauge invariants and has full support. A disconnected independent collection is not the connected four-dimensional cubic continuum trajectory, but it disproves any general uniform row-M inference from those transfer properties, even at fixed coupling/step.

## 3. Cell-averaged actual escape, not all-row supremum

Let X_i be a bad projected cell and π_i normalized stationary conditional law. Let B be union of bad target cells and G its complement. Define
R_i(dx,dy)=π_i(dx)r_x(dy), D_i(dx,dy)=π_i(dx)P(x,dy).
Then dD_i/dR_i=L, E_{R_i}L=1, M_i=E_{R_i}L²=E_{π_i}M_x. Actual projected row probability q_bad=D_i(B), raw p=R_i(B). The exact centered covariance identity q_bad−p=E_R[(L−1)(1_B−p)] gives
q_bad ≤ p+sqrt((M_i−1)p(1−p)).
In particular if M_i p≤κ<1 and p≤p0<1 uniformly, q_bad<1 uniformly (even plain CS q_bad≤sqrt(κ)). Existence of a bad cell with rare massive Ω outliers does not automatically require pointwise sup over x. However M_i itself can still be extensive.

### Reverse KL direction, and event-specific weakening

Assume R_i≪D_i (automatic under Ω>0) and raw good mass g_i=R_i(G)≥g0>0. Let e_i=D_i(G). Data processing for the binary good/bad event yields
H_i = D_KL(R_i || D_i) ≥ d(g_i || e_i)
= g_i log(1/e_i)+(1−g_i)log(1/(1−e_i))−h(g_i)
≥ g_i log(1/e_i)−log 2,
where h(g)=−g log g−(1−g)log(1−g). If H_i≤H0 uniformly, then
e_i≥exp(−(H0+log 2)/g0)>0.
The correct entropy direction is raw relative to physical (R||D), not physical relative to raw. Forward KL also works with a stricter numeric budget (must stay below −log p, the limiting binary divergence at q_bad=1). KL of the induced defect observable alone suffices when the good event is measurable in that observable; data processing makes this weaker than full-row KL. Binary event-only KL bound essentially encodes escape; one still needs an independent actual model estimate.

### Restricted Hellinger affinity, weaker than global overlap

Let A_G=E_{R_i}[sqrt(L)1_G]. Cauchy implies e_i≥A_G²/g_i (when g_i>0). Uniform A_G≥a0 alone implies e_i≥a0². If all-space affinity a_i=E_R sqrt L is bounded below by a0>sqrt(p0) and raw p≤p0, then A_G≥a0−sqrt(p0), hence e_i≥(a0−sqrt(p0))². Again global affinity can decay for independent copies; only event-specific affinity or direct weighted ratio matters. The true weakest sufficient gate is actual e_i≥ε for every bad projected cell. All auxiliary moment/entropy bounds are routes toward it, not replacements for proving something physical.

## 4. Local actual Wilson derivative route (conditional useful estimate)

Use finite compact-group one-step transfer (temporal gauge, or integrate temporal gauge links), intended Wilson normalization S_W=β∑p d(U_p), d(U)=1−Re tr(U)/N for SU(N). Spatial plaquettes in endpoint x carry half-weight. Along differentiable local link path x_e(t)=exp(t ξ)x_e, ξ anti-Hermitian, each incident plaquette derivative is unitarily conjugate to ±ξ multiplication. Since Re tr ξ=0,
|∂ξ Re tr U|=|Re tr(ξ(U−I))|≤||ξ||_F ||U−I||_F=||ξ||_F sqrt(2N d(U)).
Differentiate the finite positive eigenrelation under integral (smooth compact kernel); constants from eigenvalue scaling disappear:
∂_e log Ω(x)=E_{P_1(x,dy)}[∂_e log k(x,y)].
If temporal gauge links integrated inside k, differentiate log integral to get posterior expectation as well. Therefore
|∂_e log Ω(x)| ≤ β sqrt(2/N)||ξ||_F [ (1/2)∑_{incident spatial p} sqrt(d(U_p)) + ∑_{incident temporal p} E_{physical posterior} sqrt(d(U_p)) ].
The expectation here is not bare Haar or unconditioned temporal law. If along specified path each incident spatial defect and expected temporal defect is bounded C/β, Jensen yields gradient O(sqrt β) with constant controlled by incidence. A local move of length c/sqrt β then has bounded log Ω change, independent of total number of links. The bound is conditional on actual local conditional defect energies uniformly **along that path**, not obtained from mere finite compactness. At lattice fixed coordination it avoids a worst-row exp(O(β times volume)) Harnack constant.

What it can supply: compare Ω on paired local neighborhoods within one fixed exterior. For raw conditional law ν and a useful good-move event A, if Ω varies by ratio at most C0 across its entire relevant conditional support (or if normalization of outside part is separately controlled), then Doob ν_Ω(A)≥ν(A)/C0. To use only a local neighborhood, its physical conditional mass must also be bounded; local ratio inside the neighborhood alone is insufficient. A uniform event-specific A_G or reverse KL of actual local defect distributions could serve instead.

Still RED: prove actual Wilson conditional local energy bound along the needed moves, matching raw good probability and physical mass per bad cell, and how local defect reductions form true G (multi-site path, projection leakage and calibrated τ). The averaged stationary plaquette energy is not a per-bad-cell conditional bound. A local move of length O(β^-1/2) is not automatically a fixed physical-scale change of coarse fields. These are the genuine missing physical inequalities.

Source context: actual transfer construction, spatial half-weights and gauge sector must follow the pinned Wilson archive; M. Lüscher, [Les Houches lectures](https://luscher.web.cern.ch/luscher/lectures/LesHouches88.pdf); [Spectral Convergence and Continuum Gap Persistence in Yang--Mills Theory](https://arxiv.org/abs/2612.30552), conditional preprint. See BOTTOM-UP-LEDGER.md A8b for dependency and gate. This note is independent algebra, not evidence of checking the actual matching action.
