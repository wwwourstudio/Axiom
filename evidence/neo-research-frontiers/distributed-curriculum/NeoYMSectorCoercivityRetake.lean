import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
theorem neo_sector_retake : ∀ a b c x y : ℝ, c ≤ a → c ≤ b → c*(x^2+y^2) ≤ a*x^2+b*y^2 := by
  intros; rw [mul_add]; gcongr
#print axioms neo_sector_retake
