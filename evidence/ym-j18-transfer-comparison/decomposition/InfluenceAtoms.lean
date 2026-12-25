import CoarseProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Author: Uncle Ted.
Finite scalar atoms for block influence and TV mixed-oscillation comparison.
No assertion about actual Wilson measures is made. -/
namespace YMTransfer.Influence

theorem likelihood_envelope (l h x : ℝ)
    (hl : l ≤ 1) (hh : 1 ≤ h) (hlx : l ≤ x) (hxh : x ≤ h) :
    max 0 (x-1)*(h-l) ≤ (h-1)*(x-l) := by
  by_cases hx : x ≤ 1
  · rw [max_eq_left (show x-1 ≤ 0 by linarith), zero_mul]
    exact mul_nonneg (sub_nonneg.mpr hh) (sub_nonneg.mpr hlx)
  · rw [max_eq_right (show 0 ≤ x-1 by linarith)]
    nlinarith [mul_nonneg (sub_nonneg.mpr hl) (sub_nonneg.mpr hxh)]

theorem likelihood_ratio_tv_bound (l h r : ℝ)
    (hl : 0 < l) (hl1 : l ≤ 1) (hh : 1 ≤ h) (hlh : l < h)
    (hr : 1 < r) (hratio : h ≤ r^2*l) :
    (1-l)*(h-1)/(h-l) ≤ (r-1)/(r+1) := by
  have hwidth : l < r^2*l := hlh.trans_le hratio
  have hcross : (h-1)*(r^2*l-l) ≤ (r^2*l-1)*(h-l) := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hl1) (sub_nonneg.mpr hratio)]
  have hmono := (div_le_div_iff₀ (sub_pos.mpr hlh) (sub_pos.mpr hwidth)).2 hcross
  calc
    _ = (1-l)*((h-1)/(h-l)) := by ring
    _ ≤ (1-l)*((r^2*l-1)/(r^2*l-l)) :=
      mul_le_mul_of_nonneg_left hmono (sub_nonneg.mpr hl1)
    _ = (1-l)*(r^2*l-1)/(r^2*l-l) := by ring
    _ ≤ (r-1)/(r+1) := by
      apply (div_le_div_iff₀ (sub_pos.mpr hwidth) (by linarith : 0 < r+1)).2
      nlinarith [mul_nonneg (by linarith : 0 ≤ r+1) (sq_nonneg (r*l-1))]

theorem block_weighted_elimination (a b p D : ℝ) (ha : a < 1)
    (h : p ≤ a*p+b*D) :
    p ≤ (b/(1-a))*D := by
  calc
    _ ≤ (b*D)/(1-a) := (le_div_iff₀ (by linarith : 0 < 1-a)).2 (by nlinarith)
    _ = _ := by ring

theorem two_projection_variance (F2 U2 V2 UV2 ρ : ℝ)
    (hF : 0 ≤ F2) (hU : 0 ≤ U2) (hV : 0 ≤ V2) (hρ : 0 ≤ ρ)
    (hUV : UV2 ≤ (1+ρ)*(U2+V2))
    (hcs : (U2+V2)^2 ≤ F2*UV2) :
    (1-ρ)*F2 ≤ 2*F2-U2-V2 := by
  by_cases hz : U2+V2 = 0
  · nlinarith [mul_nonneg hρ hF]
  · have hp : 0 < U2+V2 :=
      lt_of_le_of_ne (add_nonneg hU hV) (Ne.symm hz)
    have hprod : (U2+V2)*(U2+V2) ≤ ((1+ρ)*F2)*(U2+V2) := by
      nlinarith [mul_le_mul_of_nonneg_left hUV hF]
    have hsum : U2+V2 ≤ (1+ρ)*F2 := by
      by_contra! hh
      exact (not_lt_of_ge hprod) (mul_lt_mul_of_pos_right hh hp)
    nlinarith

theorem min_sq_le_product (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (min a b)^2 ≤ a*b := by
  by_cases h : a ≤ b
  · rw [min_eq_left h]
    nlinarith [mul_le_mul_of_nonneg_left h ha]
  · have h' : b ≤ a := le_of_not_ge h
    rw [min_eq_right h']
    nlinarith [mul_le_mul_of_nonneg_right h' hb]

end YMTransfer.Influence

#print axioms YMTransfer.Influence.likelihood_envelope
#print axioms YMTransfer.Influence.likelihood_ratio_tv_bound
#print axioms YMTransfer.Influence.block_weighted_elimination
#print axioms YMTransfer.Influence.two_projection_variance
#print axioms YMTransfer.Influence.min_sq_le_product
