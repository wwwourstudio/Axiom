import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
theorem neo_generator_retake : ∀ x : ℝ, 0 ≤ x → 1 - Real.exp (-x) ≤ x := by
  intro x hx; have h := Real.add_one_le_exp (-x); linarith
#print axioms neo_generator_retake
