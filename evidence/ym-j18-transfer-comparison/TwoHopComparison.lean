import CoarseProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Author: Uncle Ted.
Finite two-hop Dirichlet comparison. The physical mediator
marginal congestion assumptions are explicit and not inferred
from the Wilson action. -/
open scoped BigOperators
namespace YMTransfer

theorem finite_mediator_bound {X : Type*} [Fintype X]
    (q M : X → X → ℝ) (g : X → X → X → ℝ) (f : X → ℝ) (c : ℝ)
    (hg : ∀ x y z, 0 ≤ g x y z)
    (hm : ∀ x y, (∑ z, g x y z) = q x y)
    (hl : ∀ x z, (∑ y, g x y z) ≤ c * M x z)
    (hr : ∀ y z, (∑ x, g x y z) ≤ c * M y z) :
    (∑ x, ∑ y, q x y * (f x - f y)^2) ≤ 4*c*(∑ x, ∑ z, M x z * (f x - f z)^2) := by
  let l := ∑ x, ∑ y, ∑ z, g x y z * (f x - f z)^2
  let r := ∑ x, ∑ y, ∑ z, g x y z * (f y - f z)^2
  let d := ∑ x, ∑ z, M x z * (f x - f z)^2
  have hq : (∑ x, ∑ y, q x y * (f x-f y)^2) = ∑ x, ∑ y, ∑ z, g x y z * (f x-f y)^2 := by
    apply Finset.sum_congr rfl
    intro x _
    apply Finset.sum_congr rfl
    intro y _
    rw [← hm x y, Finset.sum_mul]
  have htri : ∀ x y z, g x y z * (f x-f y)^2 ≤ 2*(g x y z*(f x-f z)^2 + g x y z*(f y-f z)^2) := by
    intro x y z
    have h : (f x-f y)^2 ≤ 2*((f x-f z)^2+(f y-f z)^2) := by
      nlinarith [sq_nonneg (f x+f y-2*f z)]
    calc
      _ ≤ g x y z * (2*((f x-f z)^2+(f y-f z)^2)) :=
        mul_le_mul_of_nonneg_left h (hg x y z)
      _ = _ := by ring
  have hpath : (∑ x, ∑ y, ∑ z, g x y z * (f x-f y)^2) ≤ 2*(l+r) := by
    calc
      _ ≤ ∑ x, ∑ y, ∑ z, 2*(g x y z*(f x-f z)^2 + g x y z*(f y-f z)^2) :=
        Finset.sum_le_sum fun x _ => Finset.sum_le_sum fun y _ =>
          Finset.sum_le_sum fun z _ => htri x y z
      _ = _ := by simp only [l,r,Finset.mul_sum,Finset.sum_add_distrib,mul_add]
  have hlf : l = ∑ x, ∑ z, (∑ y, g x y z)*(f x-f z)^2 := by
    dsimp [l]
    apply Finset.sum_congr rfl
    intro x _
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro z _
    rw [Finset.sum_mul]
  have hrf : r = ∑ y, ∑ z, (∑ x, g x y z)*(f y-f z)^2 := by
    dsimp [r]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro y _
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro z _
    rw [Finset.sum_mul]
  have hla : l ≤ c*d := by
    rw [hlf]
    dsimp [d]
    simp only [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro x _
    apply Finset.sum_le_sum
    intro z _
    calc
      _ ≤ (c*M x z)*(f x-f z)^2 := mul_le_mul_of_nonneg_right (hl x z) (sq_nonneg _)
      _ = _ := by ring
  have hra : r ≤ c*d := by
    rw [hrf]
    dsimp [d]
    simp only [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro x _
    apply Finset.sum_le_sum
    intro z _
    calc
      _ ≤ (c*M x z)*(f x-f z)^2 := mul_le_mul_of_nonneg_right (hr x z) (sq_nonneg _)
      _ = _ := by ring
  rw [hq]
  calc
    _ ≤ 2*(l+r) := hpath
    _ ≤ 2*(c*d+c*d) := by linarith
    _ = _ := by unfold d; ring

theorem r2_energy_bound (f2 k2 cross : ℝ) (h : 0 ≤ f2+k2-2*cross) :
    f2-k2 ≤ 2*(f2-cross) := by linarith

end YMTransfer

#print axioms YMTransfer.finite_mediator_bound
#print axioms YMTransfer.r2_energy_bound
