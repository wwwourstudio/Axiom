import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
namespace NeoYMJoinInstances
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
variable {d : ℕ} {T : E →ₗ[ℝ] E} (hT : T.IsSymmetric) (hn : Module.finrank ℝ E = d) (i j : Fin d)


set_option maxHeartbeats 100000 in
theorem neo_join_nonlinear : ∀ a b l0 l1 : ℝ, l0*a^2 ≤ l1*a^2 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; nlinarith
#print axioms neo_join_nonlinear

set_option maxHeartbeats 100000 in
theorem neo_join_normalization : ∀ a b l0 l1 : ℝ, l0*a^2 ≤ l1*a^2 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; ring_nf at *; linarith
#print axioms neo_join_normalization

set_option maxHeartbeats 100000 in
theorem neo_join_rewriting : ∀ a b l0 l1 : ℝ, l0*a^2 ≤ l1*a^2 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; rw [mul_add]; gcongr
#print axioms neo_join_rewriting

set_option maxHeartbeats 100000 in
theorem neo_join_retrieval : ∀ a b l0 l1 : ℝ, l0*a^2 ≤ l1*a^2 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; rw [mul_add]; exact? 
#print axioms neo_join_retrieval

end NeoYMJoinInstances