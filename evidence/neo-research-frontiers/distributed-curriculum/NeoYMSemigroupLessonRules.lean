import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Ring

theorem semigroup_rule_0 : ∀ s t m k : ℝ, Real.exp (-(s+t)*m*k) = Real.exp (-s*m*k) * Real.exp (-t*m*k) := by
  intros; rw [← Real.exp_add]; congr 1 <;> ring
#print axioms semigroup_rule_0

theorem semigroup_rule_1 : ∀ s t m k : ℝ, Real.exp ((-s*m*k)+(-t*m*k)) = Real.exp (-s*m*k)*Real.exp (-t*m*k) := by
  intros; rw [Real.exp_add]
#print axioms semigroup_rule_1
