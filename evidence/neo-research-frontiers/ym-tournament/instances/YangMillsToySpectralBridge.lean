import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Author: Uncle Ted.
Atomic two-eigenvector variational comparison used in the finite-chain
model. Spectral expansion and lowest-eigenvalue variational inputs are
explicit, standard linear algebra obligations; no mass-gap assumption.
-/
namespace YangMillsToySpectralBridge

theorem cancel_coordinate (u v : ℝ) : v*u+(-u)*v=0 := by ring

theorem coefficient_nonzero (u v : ℝ) (hu : u ≠ 0) :
    0 < v^2+(-u)^2 := by
  have hp : 0 < u^2 := sq_pos_of_ne_zero hu
  nlinarith [sq_nonneg v]

theorem weighted_upper (a b l0 l1 : ℝ) (h : l0 ≤ l1) :
    l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  have hm := mul_le_mul_of_nonneg_right h (sq_nonneg a)
  nlinarith

theorem lower_second_eigenvalue (u v l0 l1 c : ℝ)
    (hord : l0 ≤ l1)
    (hform : ∀ a b : ℝ, a*u+b*v=0 →
      c*(a^2+b^2) ≤ l0*a^2+l1*b^2) :
    c ≤ l1 := by
  by_cases hu : u=0
  · have h := hform 1 0 (by simp [hu])
    norm_num at h
    exact h.trans hord
  · have h := hform v (-u) (cancel_coordinate u v)
    have hupper := weighted_upper v (-u) l0 l1 hord
    exact le_of_mul_le_mul_right (h.trans hupper) (coefficient_nonzero u v hu)

theorem bound_ground_from_trial (l0 : ℝ)
    (htrial : l0*(1+(151/500:ℝ)^2) ≤
      3*(151/500:ℝ)^2-2*(151/500:ℝ)) :
    l0 ≤ -(82597/272801:ℝ) := by
  apply le_of_mul_le_mul_right _ (show 0 < 1+(151/500:ℝ)^2 by norm_num)
  norm_num at htrial ⊢
  linarith

theorem conditional_finite_gap (u v l0 l1 : ℝ)
    (hord : l0 ≤ l1)
    (hform : ∀ a b : ℝ, a*u+b*v=0 →
      (14/5:ℝ)*(a^2+b^2) ≤ l0*a^2+l1*b^2)
    (htrial : l0*(1+(151/500:ℝ)^2) ≤
      3*(151/500:ℝ)^2-2*(151/500:ℝ)) :
    (4232199/1364005:ℝ) ≤ l1-l0 := by
  have h1 := lower_second_eigenvalue u v l0 l1 (14/5) hord hform
  have h0 := bound_ground_from_trial l0 htrial
  linarith

#print axioms cancel_coordinate
#print axioms coefficient_nonzero
#print axioms weighted_upper
#print axioms lower_second_eigenvalue
#print axioms bound_ground_from_trial
#print axioms conditional_finite_gap
end YangMillsToySpectralBridge
