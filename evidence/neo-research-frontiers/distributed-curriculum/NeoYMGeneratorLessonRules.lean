import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith

theorem generator_rule_0 : ∀ x k : ℝ, 0 ≤ x → 0 < k → 1 - Real.exp (-(x*k)) ≤ x*k := by
  intro x k hx hk; have h := Real.add_one_le_exp (-(x*k)); linarith
#print axioms generator_rule_0

theorem generator_rule_1 : ∀ x k : ℝ, 0 ≤ x → 0 < k → 1 + -(x*k) ≤ Real.exp (-(x*k)) := by
  intro x k hx hk; simpa [add_comm] using Real.add_one_le_exp (-(x*k))
#print axioms generator_rule_1
