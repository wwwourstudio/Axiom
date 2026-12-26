/- Lumenary Academy Apache-2.0, MatrixGroups.lean blob bb9c95c01ddbebd0763e43440c274c9dfe493a2e.
Exact matrix-product subgoal and its tactic extracted from native verified su2_mem; no heldout basis relations. -/
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
open Matrix

theorem held_i_sq : (!![Complex.I, 0; 0, -Complex.I] : Matrix (Fin 2) (Fin 2) ℂ) * (!![Complex.I, 0; 0, -Complex.I] : Matrix (Fin 2) (Fin 2) ℂ) = -1 := by
  rw [Complex.mul_conj, Complex.mul_conj, ← Complex.ofReal_add, h, Complex.ofReal_one]
#print axioms held_i_sq
