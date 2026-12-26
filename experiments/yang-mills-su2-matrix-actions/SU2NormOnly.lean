/- Lumenary Academy Apache-2.0, MatrixGroups.lean blob bb9c95c01ddbebd0763e43440c274c9dfe493a2e.
Exact local h' proof body extracted into a standalone test, narrowed imports. -/
import Mathlib.Basic.Complex.Basic
theorem su2_norm_source (a b : ℂ) (h : Complex.normSq a + Complex.normSq b = 1) :
    a * (starRingEnd ℂ) a + b * (starRingEnd ℂ) b = 1 := by
  rw [Complex.mul_conj, Complex.mul_conj, ← Complex.ofReal_add, h, Complex.ofReal_one]
#print axioms su2_norm_source
