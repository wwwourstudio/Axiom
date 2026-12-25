import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

theorem lesson_rule_0 : ∀ a b r s m k : ℝ, 0 ≤ a → 0 ≤ b → a ≤ 1 → b ≤ 1 → 0 ≤ m → 0 ≤ r → 0 ≤ s → (a*b)*(k*m)-s-r ≤ a*(b*(k*m)-r)-s := by
  intro a b r s m k h0a h0b ha hb hm hr hs; have h := mul_le_mul_of_nonneg_right ha hr; nlinarith
#print axioms lesson_rule_0

theorem lesson_rule_1 : ∀ a b r s m k : ℝ, 0 ≤ a → 0 ≤ b → a ≤ 1 → b ≤ 1 → 0 ≤ m → 0 ≤ r → 0 ≤ s → (a*b)*(k*m)-s-r ≤ (a*b)*(k*m)-a*r-s := by
  intro a b r s m k h0a h0b ha hb hm hr hs; have h := mul_le_mul_of_nonneg_right ha hr; linarith
#print axioms lesson_rule_1
