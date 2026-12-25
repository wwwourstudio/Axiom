import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
theorem neo_corrected_retake : ∀ a m₁ m₂ : ℝ, 0 < a → m₁ ≤ m₂ → (1-Real.exp (-a*m₁))/a ≤ (1-Real.exp (-a*m₂))/a := by
  intro a m₁ m₂ ha hm; apply (div_le_div_iff_of_pos_right ha).mpr; have h : Real.exp (-a*m₂) ≤ Real.exp (-a*m₁) := Real.exp_le_exp.mpr (by nlinarith [mul_nonneg (sub_nonneg.mpr hm) ha.le]); linarith
#print axioms neo_corrected_retake
