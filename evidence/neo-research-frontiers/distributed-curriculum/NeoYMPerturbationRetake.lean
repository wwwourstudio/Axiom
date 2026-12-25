import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
theorem neo_final_retake : ∀ a r b x : ℝ, r < a → 0 ≤ x → a*x ≤ b → (a-r)*x ≤ b-r*x := by
  intros; rw [sub_mul]; linarith
#print axioms neo_final_retake
