# Actual reflected conditional-cell kernel

Author: Uncle Ted.

This native proof completes the A2 exact kernel structure of [measured-bridge](../measured-bridge/README.md). It uses original source C.law, μ, K, edge symmetry (μ⊗ₘK).map swap=μ⊗ₘK. It does not replace actual physical transfer with a separate local sampler.

On a measurable cell S, construct measurable kernel R_S(x)=K(x)|S+K(x,Sᶜ)δ_x, with probability-one reflected row. For arbitrary measurable A,B, the actual unnormalized restricted edge measure equals

   ((μ|S)⊗R_S)(A×B) = (μ⊗K)((A∩S)×(B∩S)) + ∫_{A∩B∩S} K(x,Sᶜ)dμ(x).

This identity and original edge symmetry imply symmetry of the new edge law on every rectangle, then equality of finite measures; normalizing μ|S leaves symmetry intact. For the original source cell C.cell i, C.law i is exactly its normalized restriction, so the reflected kernel has original conditional law as stationary second marginal. Previous native measured bridge showed holding contributes zero energy, so this is the correct local reflected Dirichlet object rather than an auxiliary Gibbs sampler.

Final native Lean 4.37.0-rc2, M1 iMac, process exit 0, six named axiom audits all only propext, Classical.choice, Quot.sound. No errors, warnings, sorryAx or custom axioms. Exact source SHA256 a0a89f003ec11bb9d57a50f83a2c2c9232f6249caea2b6b5ceb3a3c86cbbd4f0; audit SHA256 8616880c7740bc055eff1cb5525eb60f0e201e3cbb0557bbb0b9428705e8ae07. Native CoarseProjection replay dependency documented in [mixed-cuts](../mixed-cuts/README.md).

The essential next open physical lemma A3 is a regulator- and volume-uniform positive Poincaré constant for these exact reflected conditional kernels on every cell, including modes invisible to the projected labels. Reflecting attempts that leave the cell can suppress nearly all movement. The definition, reversibility, and zero holding cost are insufficient to prove the spectrum. The finite fixed observable local-loop marginal conductance does not imply this within-cell gap. The true physical calibrated family, A1 uniform complete projected cut, H.33 eliminated-sector, and continuum construction all remain open. This proof does not claim a Yang–Mills mass gap.
