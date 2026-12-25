import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
theorem neo_exp_retake : ∀ t m : ℝ, 0 ≤ t → 0 ≤ m → Real.exp (-t*m) ≤ 1 := by
  intro t m ht hm; rw [← Real.exp_zero]; apply Real.exp_le_exp.mpr; nlinarith [mul_nonneg ht hm]
#print axioms neo_exp_retake
