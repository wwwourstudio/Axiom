import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr

theorem sector_rule_0 : ∀ a b c x y k : ℝ, c ≤ a → c ≤ b → c*((k*x)^2+y^2) ≤ a*(k*x)^2+b*y^2 := by
  intros; rw [mul_add]; gcongr
#print axioms sector_rule_0

theorem sector_rule_1 : ∀ a b c x y k : ℝ, c ≤ a → c ≤ b → c*(k*x)^2+c*y^2 ≤ a*(k*x)^2+b*y^2 := by
  intros; gcongr
#print axioms sector_rule_1
