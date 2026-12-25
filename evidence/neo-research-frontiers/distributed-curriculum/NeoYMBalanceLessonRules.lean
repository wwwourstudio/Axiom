import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

theorem lesson_rule_0 : ∀ w p q k : ℝ, 0 < p → 0 < q → p*(w*k/p) = q*(w*k/q) := by
  intros; field_simp <;> ring
#print axioms lesson_rule_0

theorem lesson_rule_1 : ∀ w p k : ℝ, 0 < p → (w*k+p)-p = w*k := by
  intros; ring
#print axioms lesson_rule_1
