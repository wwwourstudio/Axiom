import TwoHopComparison

/-! Author: Uncle Ted.
Construct a finite mediator path measure directly from row overlap.
The uniform lower overlap bound remains a model-specific hypothesis. -/
open scoped BigOperators

namespace YMTransfer

theorem overlap_mediator_exists {X : Type*} [Fintype X]
    (q K : X → X → ℝ) (μ : X → ℝ) (α : ℝ)
    (hα : 0 < α)
    (hq : ∀ x y, 0 ≤ q x y)
    (hK : ∀ x z, 0 ≤ K x z)
    (hrow : ∀ x, (∑ y, q x y) = μ x)
    (hcol : ∀ y, (∑ x, q x y) = μ y)
    (hs : ∀ x y, 0 < q x y → α ≤ ∑ z, min (K x z) (K y z)) :
    ∃ g : X → X → X → ℝ,
      (∀ x y z, 0 ≤ g x y z) ∧
      (∀ x y, (∑ z, g x y z) = q x y) ∧
      (∀ x z, (∑ y, g x y z) ≤ (1/α)*(μ x*K x z)) ∧
      (∀ y z, (∑ x, g x y z) ≤ (1/α)*(μ y*K y z)) := by
  let m := fun x y z => min (K x z) (K y z)
  let s := fun x y => ∑ z, m x y z
  let g := fun x y z => q x y * (m x y z / s x y)
  have hm : ∀ x y z, 0 ≤ m x y z := by
    intro x y z
    exact le_min (hK x z) (hK y z)
  have hsn : ∀ x y, 0 ≤ s x y := fun x y =>
    Finset.sum_nonneg (fun z _ => hm x y z)
  have hg : ∀ x y z, 0 ≤ g x y z := fun x y z =>
    mul_nonneg (hq x y) (div_nonneg (hm x y z) (hsn x y))
  have hsp : ∀ x y, q x y ≠ 0 → 0 < s x y := by
    intro x y hn
    have hp : 0 < q x y := lt_of_le_of_ne (hq x y) (Ne.symm hn)
    exact hα.trans_le (hs x y hp)
  have hsum : ∀ x y, (∑ z, g x y z) = q x y := by
    intro x y
    by_cases hz : q x y = 0
    · simp [g, hz]
    · simp only [g]
      rw [← Finset.mul_sum, ← Finset.sum_div]
      change q x y * (s x y / s x y) = q x y
      rw [div_self (ne_of_gt (hsp x y hz)), mul_one]
  have hgl : ∀ x y z, g x y z ≤ q x y*(K x z/α) := by
    intro x y z
    by_cases hz : q x y = 0
    · simp [g,hz]
    · have hp : 0 < q x y := lt_of_le_of_ne (hq x y) (Ne.symm hz)
      have hle : m x y z * α ≤ K x z * s x y :=
        (mul_le_mul_of_nonneg_right (min_le_left (K x z) (K y z)) hα.le).trans
          (mul_le_mul_of_nonneg_left (hs x y hp) (hK x z))
      exact mul_le_mul_of_nonneg_left
        ((div_le_div_iff₀ (hsp x y hz) hα).2 hle) (hq x y)
  have hgr : ∀ x y z, g x y z ≤ q x y*(K y z/α) := by
    intro x y z
    by_cases hz : q x y = 0
    · simp [g,hz]
    · have hp : 0 < q x y := lt_of_le_of_ne (hq x y) (Ne.symm hz)
      have hle : m x y z * α ≤ K y z * s x y :=
        (mul_le_mul_of_nonneg_right (min_le_right (K x z) (K y z)) hα.le).trans
          (mul_le_mul_of_nonneg_left (hs x y hp) (hK y z))
      exact mul_le_mul_of_nonneg_left
        ((div_le_div_iff₀ (hsp x y hz) hα).2 hle) (hq x y)
  refine ⟨g, hg, hsum, ?_, ?_⟩
  · intro x z
    calc
      _ ≤ ∑ y, q x y * (K x z / α) :=
        Finset.sum_le_sum fun y _ => hgl x y z
      _ = (∑ y, q x y) * (K x z / α) := by rw [Finset.sum_mul]
      _ = _ := by rw [hrow x]; ring
  · intro y z
    calc
      _ ≤ ∑ x, q x y * (K y z / α) :=
        Finset.sum_le_sum fun x _ => hgr x y z
      _ = (∑ x, q x y) * (K y z / α) := by rw [Finset.sum_mul]
      _ = _ := by rw [hcol y]; ring

theorem finite_overlap_comparison {X : Type*} [Fintype X]
    (q K : X → X → ℝ) (μ f : X → ℝ) (α : ℝ)
    (hα : 0 < α)
    (hq : ∀ x y, 0 ≤ q x y)
    (hK : ∀ x z, 0 ≤ K x z)
    (hrow : ∀ x, (∑ y, q x y) = μ x)
    (hcol : ∀ y, (∑ x, q x y) = μ y)
    (hs : ∀ x y, 0 < q x y → α ≤ ∑ z, min (K x z) (K y z)) :
    (∑ x, ∑ y, q x y * (f x - f y)^2) ≤
      4*(1/α)*(∑ x, ∑ z, (μ x*K x z)*(f x-f z)^2) := by
  obtain ⟨g,hg,hm,hl,hr⟩ := overlap_mediator_exists q K μ α hα hq hK hrow hcol hs
  exact finite_mediator_bound q (fun x z => μ x * K x z) g f (1/α) hg hm hl hr

end YMTransfer

#print axioms YMTransfer.overlap_mediator_exists
#print axioms YMTransfer.finite_overlap_comparison
