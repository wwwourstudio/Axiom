import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Ring
theorem neo_semigroup_retake : ∀ s t m : ℝ, Real.exp (-(s+t)*m) = Real.exp (-s*m) * Real.exp (-t*m) := by
  intros; rw [← Real.exp_add]; congr 1 <;> ring
#print axioms neo_semigroup_retake
