import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
theorem neo_corrected_retake : ∀ w p q : ℝ, 0 < p → 0 < q → p*(w/p) = q*(w/q) := by
  intros; field_simp <;> ring
#print axioms neo_corrected_retake
