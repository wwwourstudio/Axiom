import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
/-!
Author: Uncle Ted.
Exact scalar certificate from four competing numerical searches.
H' = diag(k(k+2)) - adjacency, with A=B=1.
This certifies the local inequalities of the finite character-chain test model.
It does NOT establish a spectral theorem for the actual four-dimensional theory.
-/
namespace YangMillsToyGapCertificate

theorem young_first (x y : ℝ) :
    2*x*y ≤ (1/5:ℝ)*x^2 + 5*y^2 := by
  nlinarith [sq_nonneg (x - 5*y)]

theorem young_tail (x y : ℝ) : 2*x*y ≤ x^2+y^2 := by
  nlinarith [sq_nonneg (x-y)]

theorem first_row : (14/5:ℝ) = 3-1/5 := by norm_num

theorem second_row : (14/5:ℝ) ≤ 8-5-1/5 := by norm_num

theorem third_row : (14/5:ℝ) ≤ 15-5-1 := by norm_num

theorem later_rows (k : ℝ) (hk : 4 ≤ k) :
    (14/5:ℝ) ≤ k*(k+2)-2 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hk) (show 0 ≤ k+6 by linarith)]

theorem vacuum_trial :
    (3*(151/500:ℝ)^2-2*(151/500:ℝ))/(1+(151/500:ℝ)^2)
      = -(82597/272801:ℝ) := by norm_num

theorem exact_candidate :
    (14/5:ℝ) - (-(82597/272801:ℝ)) = (4232199/1364005:ℝ) := by
  norm_num

theorem candidate_exceeds_three : (3:ℝ) < (4232199/1364005:ℝ) := by
  norm_num

#print axioms young_first
#print axioms young_tail
#print axioms first_row
#print axioms second_row
#print axioms third_row
#print axioms later_rows
#print axioms vacuum_trial
#print axioms exact_candidate
#print axioms candidate_exceeds_three
end YangMillsToyGapCertificate
