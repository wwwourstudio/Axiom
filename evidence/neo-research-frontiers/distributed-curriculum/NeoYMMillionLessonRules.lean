import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
namespace NeoYMMillionLessonRules

theorem rule_0_0 : ∀ t m k : ℝ, 0 ≤ t → 0 ≤ m → 0 < k → Real.exp (-(k*t*m)) ≤ 1 := by
  intro t m k ht hm hk; rw [← Real.exp_zero]; apply Real.exp_le_exp.mpr; exact neg_nonpos.mpr (by positivity)
#print axioms rule_0_0

theorem rule_0_1 : ∀ t m k : ℝ, 0 ≤ t → 0 ≤ m → 0 < k → Real.exp (-(k*t*m)) ≤ Real.exp 0 := by
  intro t m k ht hm hk; apply Real.exp_le_exp.mpr; exact neg_nonpos.mpr (by positivity)
#print axioms rule_0_1

theorem rule_1_0 : ∀ t m k : ℝ, 0 ≤ t → 0 ≤ m → 0 < k → Real.exp (-(t*m*k)) ≤ 1 := by
  intro t m k ht hm hk; rw [← Real.exp_zero]; apply Real.exp_le_exp.mpr; exact neg_nonpos.mpr (by positivity)
#print axioms rule_1_0

theorem rule_1_1 : ∀ t m k : ℝ, 0 ≤ t → 0 ≤ m → 0 < k → Real.exp (-(t*m*k)) ≤ Real.exp 0 := by
  intro t m k ht hm hk; apply Real.exp_le_exp.mpr; exact neg_nonpos.mpr (by positivity)
#print axioms rule_1_1

theorem rule_2_0 : ∀ t m k : ℝ, 0 ≤ t → 0 ≤ m → 0 < k → Real.exp (-(t*m/k)) ≤ 1 := by
  intro t m k ht hm hk; rw [← Real.exp_zero]; apply Real.exp_le_exp.mpr; exact neg_nonpos.mpr (by positivity)
#print axioms rule_2_0

theorem rule_2_1 : ∀ t m k : ℝ, 0 ≤ t → 0 ≤ m → 0 < k → Real.exp (-(t*m/k)) ≤ Real.exp 0 := by
  intro t m k ht hm hk; apply Real.exp_le_exp.mpr; exact neg_nonpos.mpr (by positivity)
#print axioms rule_2_1

theorem rule_3_0 : ∀ t m k : ℝ, 0 ≤ t → 0 ≤ m → 0 < k → Real.exp (-((t+m)*k)) ≤ 1 := by
  intro t m k ht hm hk; rw [← Real.exp_zero]; apply Real.exp_le_exp.mpr; exact neg_nonpos.mpr (by positivity)
#print axioms rule_3_0

theorem rule_3_1 : ∀ t m k : ℝ, 0 ≤ t → 0 ≤ m → 0 < k → Real.exp (-((t+m)*k)) ≤ Real.exp 0 := by
  intro t m k ht hm hk; apply Real.exp_le_exp.mpr; exact neg_nonpos.mpr (by positivity)
#print axioms rule_3_1

end NeoYMMillionLessonRules