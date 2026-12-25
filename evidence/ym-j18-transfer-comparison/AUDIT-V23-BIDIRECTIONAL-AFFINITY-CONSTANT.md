# Independent check: v23 bidirectional Jensen constant refinement

Author: Uncle Ted.

**PASS, scoped constant refinement only.** Independently checked **§5 only** of [8f05485fce24b9a39abd3e4f8fd5c9320a6cee31](https://github.com/wwwourstudio/Axiom/blob/8f05485fce24b9a39abd3e4f8fd5c9320a6cee31/evidence/ym-j18-transfer-comparison/AUDIT-TEACHER-COLLAPSED-SPATIAL-AVERAGED-KL-PAIR-ENERGY.md), the optional CHIP bidirectional-affinity extension; not self-review of 41769513 or a new physical result.

The exact symmetric affinity H_aff=∫√(p_s p_s′) for the actual normalized adjacent-slab laws satisfies both Jensen bounds H_aff≥exp(−KL(p_s||p_s′)/2) and H_aff≥exp(−KL(p_s′||p_s)/2), by writing the same integral as expectation under either normalized law. True posterior CS gives K≥H_aff². If J is the sum of the two finite nonnegative directed KL terms, min≤J/2, so K≥exp(−min KL)≥exp(−J/2), with no factor reversal. Hence K^-2a≤exp(aJ), preserving the previously checked actual annealed exponential moment, and P(K<exp(−L))≤C exp(−2aL).

With fixed finite source moment order p>1, actual pair amplitude E[(|Δg|²/2)^p]^(1/p)≤C_{p,r}A_h, Hölder on K<exp(−L) gives discarded energy ≤C_{p,r}A_h exp[−2a(1−1/p)L]. Taking L≥0 to make this ≤e_s/2 yields nonlinear exponent
q_local=1+1/[2a(1−1/p)].
At a₀=1/16, a=a₀/32=1/512 and p=2 (fixed L⁴), q_local=1+512=513. For fixed a₀<1/8 and finite p, a=a₀/32<1/256 and 1−1/p<1, so q_local>129. By choosing fixed a₀ increasingly close to 1/8 from below and fixed finite p arbitrarily large, exponent approaches 129 from above. Constants depend on these choices and can deteriorate; no uniform limiting source moment, exponent 129 at finite choices or physical-cutoff assertion. The same convex aggregate comparison applies; retain max of valid bounds if this is weaker for tiny energies.

This is a small exact constant improvement to the already shared annealed inverse-overlap mechanism. It is not a new independent physical advance, uniform linear marginal comparison, collective localized variance estimate or spatial decay result. No new gain serially counted, no training or native Lean.
