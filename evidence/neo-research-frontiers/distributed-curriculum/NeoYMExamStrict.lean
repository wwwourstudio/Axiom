import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.FieldSimp
namespace NeoYMExamStrict

set_option maxHeartbeats 35000 in
theorem exam_cut_complement_invariance : ∀ p q c : ℝ, q = 1-p → p+q=1 → c*p*q = c*q*p := by
  intros; grind
#print axioms exam_cut_complement_invariance

set_option maxHeartbeats 35000 in
theorem exam_exp_positivity : ∀ t m : ℝ, 0 < Real.exp (-t*m) := by
  intros; exact?
#print axioms exam_exp_positivity

set_option maxHeartbeats 35000 in
theorem exam_scaled_gap_positive : ∀ a m : ℝ, 0 < a → 0 < m → 0 < (1-Real.exp (-a*m))/a := by
  intros; aesop
#print axioms exam_scaled_gap_positive

set_option maxHeartbeats 35000 in
theorem exam_variance_translation : ∀ x y z : ℝ, (x+z-(y+z))^2 = (x-y)^2 := by
  intros; linarith
#print axioms exam_variance_translation

theorem exam_exponential_contraction : ∀ t m : ℝ, 0 ≤ t → 0 ≤ m → Real.exp (-t*m) ≤ 1 := by
  intro t m ht hm; rw [← Real.exp_zero]; apply Real.exp_le_exp.mpr; nlinarith [mul_nonneg ht hm]
#print axioms exam_exponential_contraction

theorem exam_transfer_semigroup : ∀ s t m : ℝ, Real.exp (-(s+t)*m) = Real.exp (-s*m) * Real.exp (-t*m) := by
  intros; rw [← Real.exp_add]; congr 1 <;> ring
#print axioms exam_transfer_semigroup

theorem exam_generator_dominance : ∀ x : ℝ, 0 ≤ x → 1 - Real.exp (-x) ≤ x := by
  intro x hx; have h := Real.add_one_le_exp (-x); linarith
#print axioms exam_generator_dominance

theorem exam_sector_norm_coercivity : ∀ a b c x y : ℝ, c ≤ a → c ≤ b → c*(x^2+y^2) ≤ a*x^2+b*y^2 := by
  intros; rw [mul_add]; gcongr
#print axioms exam_sector_norm_coercivity

theorem exam_perturbation_margin : ∀ a r b x : ℝ, r < a → 0 ≤ x → a*x ≤ b → (a-r)*x ≤ b-r*x := by
  intros; rw [sub_mul]; linarith
#print axioms exam_perturbation_margin

theorem exam_two_step_loss : ∀ a b r s m : ℝ, 0 ≤ a → 0 ≤ b → a ≤ 1 → b ≤ 1 → 0 ≤ m → 0 ≤ r → 0 ≤ s → (a*b)*m-s-r ≤ a*(b*m-r)-s := by
  intro a b r s m h0a h0b ha hb hm hr hs; have h := mul_le_mul_of_nonneg_right ha hr; nlinarith
#print axioms exam_two_step_loss

theorem exam_reversible_balance : ∀ w p q : ℝ, 0 < p → 0 < q → p*(w/p) = q*(w/q) := by
  intros; field_simp <;> ring
#print axioms exam_reversible_balance

theorem exam_scaled_time_order : ∀ a m₁ m₂ : ℝ, 0 < a → m₁ ≤ m₂ → (1-Real.exp (-a*m₁))/a ≤ (1-Real.exp (-a*m₂))/a := by
  intro a m₁ m₂ ha hm; apply (div_le_div_iff_of_pos_right ha).mpr; have h : Real.exp (-a*m₂) ≤ Real.exp (-a*m₁) := Real.exp_le_exp.mpr (by nlinarith [mul_nonneg (sub_nonneg.mpr hm) ha.le]); linarith
#print axioms exam_scaled_time_order

end NeoYMExamStrict