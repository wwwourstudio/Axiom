import CoarseProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Author: Uncle Ted.
Structural training templates. These are local algebra and finite-sum
building blocks, not held-out exam questions or a physical Wilson estimate. -/
open scoped BigOperators
namespace YMTransfer.Training

-- ORDER_SPLIT_MIN + LINEAR_ARITH
theorem reciprocal_floor (v u L : ℝ)
    (hvu : v ≤ L*u) (huv : u ≤ L*v) :
    u+v ≤ (1+L)*min u v := by
  by_cases huv' : u ≤ v
  · rw [min_eq_left huv']
    nlinarith
  · rw [min_eq_right (le_of_not_ge huv')]
    nlinarith

-- FINITE_SUM_MONOTONE + SUM_ADD + SCALAR_FACTOR
theorem restricted_mass_floor {Z : Type*} [Fintype Z]
    (L s : ℝ) (v u : Z → ℝ)
    (hstay₂ : s ≤ ∑ z, v z)
    (hstay₁ : s ≤ ∑ z, u z)
    (hratio₂ : ∀ z, v z ≤ L*u z)
    (hratio₁ : ∀ z, u z ≤ L*v z) :
    2*s ≤ (1+L)*(∑ z, min (u z) (v z)) := by
  calc
    _ ≤ (∑ z, u z)+(∑ z, v z) := by linarith
    _ = ∑ z, (u z + v z) := by rw [Finset.sum_add_distrib]
    _ ≤ ∑ z, (1+L)*min (u z) (v z) :=
      Finset.sum_le_sum fun z _ => reciprocal_floor (v z) (u z) L (hratio₂ z) (hratio₁ z)
    _ = _ := by rw [Finset.mul_sum]

-- ZERO_MASS + SINGLE_LE_SUM
theorem zero_loading {Z : Type*} [Fintype Z]
    (z : Z) (m : Z → ℝ)
    (hs : (∑ j, m j) = 0) (hm : ∀ j, 0 ≤ m j) :
    m z = 0 := by
  have h : m z ≤ ∑ j, m j :=
    Finset.single_le_sum (fun j _ => hm j) (Finset.mem_univ z)
  rw [hs] at h
  exact le_antisymm h (hm z)

-- POSITIVE_DENOMINATORS + CROSS_PRODUCT + NONNEG_MULTIPLIER
theorem ratio_payload_bound (cap mass α total payload : ℝ)
    (hmass : 0 ≤ mass) (hcap : 0 ≤ cap)
    (hα : 0 < α) (hαtotal : α ≤ total)
    (hp : payload ≤ cap) :
    mass*(payload/total) ≤ mass*(cap/α) := by
  have htotal : 0 < total := hα.trans_le hαtotal
  have hcross : payload*α ≤ cap*total :=
    (mul_le_mul_of_nonneg_right hp hα.le).trans
      (mul_le_mul_of_nonneg_left hαtotal hcap)
  exact mul_le_mul_of_nonneg_left ((div_le_div_iff₀ htotal hα).2 hcross) hmass

-- FINITE_SUM_MONOTONE + NONNEG_MULTIPLIER + SCALAR_FACTOR
theorem edge_weight_budget {E : Type*} [Fintype E]
    (load weight budget : E → ℝ) (C : ℝ)
    (hw : ∀ e, 0 ≤ weight e)
    (hcap : ∀ e, load e ≤ C * budget e) :
    (∑ e, weight e * load e) ≤ C*(∑ e, weight e * budget e) := by
  calc
    _ ≤ ∑ e, weight e*(C*budget e) :=
      Finset.sum_le_sum fun e _ => mul_le_mul_of_nonneg_left (hcap e) (hw e)
    _ = _ := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro e _
      ring

-- FINITE_SUM_MONOTONE + SQUARE_NONNEG + LINEAR_ARITH
theorem weighted_midpoint_budget {Z : Type*} [Fintype Z]
    (right mid left weight : Z → ℝ)
    (hw : ∀ z, 0 ≤ weight z) :
    (∑ z, weight z*(left z-right z)^2) ≤
      2*(∑ z, weight z*((left z-mid z)^2+(mid z-right z)^2)) := by
  calc
    _ ≤ ∑ z, weight z*(2*((left z-mid z)^2+(mid z-right z)^2)) := by
      apply Finset.sum_le_sum
      intro z _
      apply mul_le_mul_of_nonneg_left _ (hw z)
      nlinarith [sq_nonneg (left z+right z-2*mid z)]
    _ = _ := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro z _
      ring

end YMTransfer.Training

#print axioms YMTransfer.Training.reciprocal_floor
#print axioms YMTransfer.Training.restricted_mass_floor
#print axioms YMTransfer.Training.zero_loading
#print axioms YMTransfer.Training.ratio_payload_bound
#print axioms YMTransfer.Training.edge_weight_budget
#print axioms YMTransfer.Training.weighted_midpoint_budget
