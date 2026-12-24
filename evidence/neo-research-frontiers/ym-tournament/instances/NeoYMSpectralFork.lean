import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
namespace NeoYMSpectralFork
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
variable {d : ℕ} {T : E →ₗ[ℝ] E} (hT : T.IsSymmetric) (hn : Module.finrank ℝ E = d) (i j : Fin d)


set_option maxHeartbeats 100000 in
theorem neo_ordered_retry_retrieval : Antitone (hT.eigenvalues hn) := by
  exact?
#print axioms neo_ordered_retry_retrieval

set_option maxHeartbeats 100000 in
theorem neo_ordered_retry_simp_retry : Antitone (hT.eigenvalues hn) := by
  simp_all
#print axioms neo_ordered_retry_simp_retry

set_option maxHeartbeats 100000 in
theorem neo_ordered_retry_automation_retry : Antitone (hT.eigenvalues hn) := by
  intros; aesop
#print axioms neo_ordered_retry_automation_retry

set_option maxHeartbeats 100000 in
theorem neo_ordered_retry_algebra_retry : Antitone (hT.eigenvalues hn) := by
  intros; gcongr
#print axioms neo_ordered_retry_algebra_retry

set_option maxHeartbeats 100000 in
theorem neo_square_nonnegative_retrieval : ∀ a : ℝ, 0 ≤ a^2 := by
  exact?
#print axioms neo_square_nonnegative_retrieval

set_option maxHeartbeats 100000 in
theorem neo_square_nonnegative_simp_retry : ∀ a : ℝ, 0 ≤ a^2 := by
  simp_all
#print axioms neo_square_nonnegative_simp_retry

set_option maxHeartbeats 100000 in
theorem neo_square_nonnegative_automation_retry : ∀ a : ℝ, 0 ≤ a^2 := by
  intros; aesop
#print axioms neo_square_nonnegative_automation_retry

set_option maxHeartbeats 100000 in
theorem neo_square_nonnegative_algebra_retry : ∀ a : ℝ, 0 ≤ a^2 := by
  intros; gcongr
#print axioms neo_square_nonnegative_algebra_retry

set_option maxHeartbeats 100000 in
theorem neo_multiply_bound_retrieval : ∀ a b z : ℝ, a ≤ b → 0 ≤ z → a*z ≤ b*z := by
  exact?
#print axioms neo_multiply_bound_retrieval

set_option maxHeartbeats 100000 in
theorem neo_multiply_bound_simp_retry : ∀ a b z : ℝ, a ≤ b → 0 ≤ z → a*z ≤ b*z := by
  simp_all
#print axioms neo_multiply_bound_simp_retry

set_option maxHeartbeats 100000 in
theorem neo_multiply_bound_automation_retry : ∀ a b z : ℝ, a ≤ b → 0 ≤ z → a*z ≤ b*z := by
  intros; aesop
#print axioms neo_multiply_bound_automation_retry

set_option maxHeartbeats 100000 in
theorem neo_multiply_bound_algebra_retry : ∀ a b z : ℝ, a ≤ b → 0 ≤ z → a*z ≤ b*z := by
  intros; nlinarith
#print axioms neo_multiply_bound_algebra_retry

set_option maxHeartbeats 100000 in
theorem neo_weighted_join_retrieval : ∀ a b l0 l1 : ℝ, l0*a^2 ≤ l1*a^2 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  exact?
#print axioms neo_weighted_join_retrieval

set_option maxHeartbeats 100000 in
theorem neo_weighted_join_simp_retry : ∀ a b l0 l1 : ℝ, l0*a^2 ≤ l1*a^2 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  simp_all
#print axioms neo_weighted_join_simp_retry

set_option maxHeartbeats 100000 in
theorem neo_weighted_join_automation_retry : ∀ a b l0 l1 : ℝ, l0*a^2 ≤ l1*a^2 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; aesop
#print axioms neo_weighted_join_automation_retry

set_option maxHeartbeats 100000 in
theorem neo_weighted_join_algebra_retry : ∀ a b l0 l1 : ℝ, l0*a^2 ≤ l1*a^2 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; gcongr
#print axioms neo_weighted_join_algebra_retry

end NeoYMSpectralFork
