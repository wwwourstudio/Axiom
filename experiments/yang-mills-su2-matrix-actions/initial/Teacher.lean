/- Lumenary Academy Apache-2.0, MatrixGroups.lean blob bb9c95c01ddbebd0763e43440c274c9dfe493a2e.
Exact matrix-product subgoal and its tactic extracted from native verified su2_mem; no heldout basis relations. -/
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
open Matrix
theorem source_entry_reduction (a b : ℂ)
  (h' : a * (starRingEnd ℂ) a + b * (starRingEnd ℂ) b = 1) :
  (!![a, -(starRingEnd ℂ) b; b, (starRingEnd ℂ) a] : Matrix (Fin 2) (Fin 2) ℂ) *
  star (!![a, -(starRingEnd ℂ) b; b, (starRingEnd ℂ) a] : Matrix (Fin 2) (Fin 2) ℂ) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.star_apply] <;>
    first | ring1 | linear_combination h'
#print axioms source_entry_reduction
