import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

theorem lesson_rule_0 : ∀ a m₁ m₂ k : ℝ, 0 < a → 0 < k → m₁ ≤ m₂ → (1-Real.exp (-a*m₁*k))/a ≤ (1-Real.exp (-a*m₂*k))/a := by
  intro a m₁ m₂ k ha hk hm; apply (div_le_div_iff_of_pos_right ha).mpr; have h : Real.exp (-a*m₂*k) ≤ Real.exp (-a*m₁*k) := Real.exp_le_exp.mpr (by nlinarith [mul_nonneg (sub_nonneg.mpr hm) (mul_nonneg ha.le hk.le)]); linarith
#print axioms lesson_rule_0

theorem lesson_rule_1 : ∀ a m₁ m₂ k : ℝ, 0 < a → 0 < k → m₁ ≤ m₂ → Real.exp (-a*m₂*k) ≤ Real.exp (-a*m₁*k) := by
  intro a m₁ m₂ k ha hk hm; apply Real.exp_le_exp.mpr; nlinarith [mul_nonneg (sub_nonneg.mpr hm) (mul_nonneg ha.le hk.le)]
#print axioms lesson_rule_1
