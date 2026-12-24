import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
namespace NeoYMAssemblyInstances
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
variable {d : ℕ} {T : E →ₗ[ℝ] E} (hT : T.IsSymmetric) (hn : Module.finrank ℝ E = d) (i j : Fin d)


theorem sq_step : ∀ a : ℝ, 0 ≤ a^2 := by
  exact?
#print axioms sq_step

theorem mul_step : ∀ a b z : ℝ, a ≤ b → 0 ≤ z → a*z ≤ b*z := by
  intros; nlinarith
#print axioms mul_step

theorem join_step : ∀ a b l0 l1 : ℝ, l0*a^2 ≤ l1*a^2 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; rw [mul_add]; exact? 
#print axioms join_step

set_option maxHeartbeats 100000 in
theorem neo_assembled_retrieval : ∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; exact?
#print axioms neo_assembled_retrieval

set_option maxHeartbeats 100000 in
theorem neo_assembled_dependency_search : ∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; solve_by_elim [join_step,mul_step,sq_step]
#print axioms neo_assembled_dependency_search

set_option maxHeartbeats 100000 in
theorem neo_assembled_guided_search : ∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; apply join_step; solve_by_elim [mul_step,sq_step]
#print axioms neo_assembled_guided_search

set_option maxHeartbeats 100000 in
theorem neo_assembled_rewriting : ∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; rw [mul_add]; gcongr
#print axioms neo_assembled_rewriting

set_option maxHeartbeats 100000 in
theorem neo_assembled_positivity_search : ∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; apply join_step; apply mul_step <;> first | assumption | positivity
#print axioms neo_assembled_positivity_search

set_option maxHeartbeats 100000 in
theorem neo_assembled_normal_form : ∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; ring_nf at *; linarith
#print axioms neo_assembled_normal_form

set_option maxHeartbeats 100000 in
theorem neo_assembled_nonlinear : ∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; nlinarith
#print axioms neo_assembled_nonlinear

set_option maxHeartbeats 100000 in
theorem neo_assembled_automation : ∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; aesop (add safe apply join_step) (add safe apply mul_step) (add safe apply sq_step)
#print axioms neo_assembled_automation

end NeoYMAssemblyInstances