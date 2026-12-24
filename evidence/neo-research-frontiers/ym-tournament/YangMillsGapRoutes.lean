import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
Author: Uncle Ted.
Four algebraic candidate routes for the *shifted* regulated form gap.
These are conditional bridges, not proofs of the Yang–Mills estimates.
K,V are expectations of the kinetic and magnetic terms, E0 is vacuum energy,
N is squared norm. All estimates must hold on the physical excitation domain
uniformly in the actual regulators. No physical bound is assumed proved.
-/
namespace YangMillsGapRoutes

theorem route_kinetic_domination {K V E0 N δ ε : ℝ}
    (hK : δ * N ≤ K) (hV : -ε * N ≤ V - E0 * N) :
    (δ - ε) * N ≤ K + V - E0 * N := by
  nlinarith

theorem route_relative_form {K V E0 N δ a b : ℝ}
    (hK : δ * N ≤ K) (ha : 0 ≤ 1 - a)
    (hV : -(a * K + b * N) ≤ V - E0 * N) :
    ((1 - a) * δ - b) * N ≤ K + V - E0 * N := by
  have h := mul_le_mul_of_nonneg_left hK ha
  nlinarith

theorem route_vacuum_shift {K V E0 N δ k0 v0 : ℝ}
    (hE : E0 = k0 + v0)
    (hK : δ * N ≤ K - k0 * N)
    (hV : 0 ≤ V - v0 * N) :
    δ * N ≤ K + V - E0 * N := by
  rw [hE]
  nlinarith

theorem route_sector_decomposition {K V E0 N N1 N2 δ : ℝ}
    (hN : N = N1 + N2)
    (hK : δ * N1 ≤ K)
    (hV : δ * N2 ≤ V - E0 * N) :
    δ * N ≤ K + V - E0 * N := by
  have hadd : δ * N1 + δ * N2 ≤ K + (V - E0 * N) := add_le_add hK hV
  have heq : δ * N = δ * N1 + δ * N2 := by rw [hN, mul_add]
  rw [heq]
  linarith

-- Exact two-level counterexample: H0=diag(0,1), V=diag(1,0).
-- Both V eigenvalues are nonnegative, but H0+V=diag(1,1).
-- Excitation above the shifted vacuum energy is exactly zero.
theorem positive_perturbation_can_close_gap :
    (0 : ℝ) ≤ 1 ∧ (0 : ℝ) ≤ 0 ∧
      (0 : ℝ) < 1 - 0 ∧ (1 : ℝ) + 0 - (0 + 1) = 0 := by
  norm_num

#print axioms route_kinetic_domination
#print axioms route_relative_form
#print axioms route_vacuum_shift
#print axioms route_sector_decomposition
#print axioms positive_perturbation_can_close_gap
end YangMillsGapRoutes
