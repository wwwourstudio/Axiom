import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

theorem lesson_rule_0 : ∀ a r b x k : ℝ, r < a → 0 ≤ x → a*(k*x) ≤ b → (a-r)*(k*x) ≤ b-r*(k*x) := by
  intros; rw [sub_mul]; linarith
#print axioms lesson_rule_0

theorem lesson_rule_1 : ∀ a r b x k : ℝ, r < a → 0 ≤ x → a*(k*x) ≤ b → a*(k*x)-r*(k*x) ≤ b-r*(k*x) := by
  intros; linarith
#print axioms lesson_rule_1
