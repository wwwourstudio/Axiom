import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
namespace NeoYMSpectralInstances
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
variable {d : ℕ} {T : E →ₗ[ℝ] E} (hT : T.IsSymmetric) (hn : Module.finrank ℝ E = d) (i j : Fin d)

set_option maxHeartbeats 100000 in
theorem neo_sorted_spectrum_retrieval : Antitone (hT.eigenvalues hn) := by
  solve_by_elim
#print axioms neo_sorted_spectrum_retrieval

set_option maxHeartbeats 100000 in
theorem neo_sorted_spectrum_simplification : Antitone (hT.eigenvalues hn) := by
  simp
#print axioms neo_sorted_spectrum_simplification

set_option maxHeartbeats 100000 in
theorem neo_sorted_spectrum_automation : Antitone (hT.eigenvalues hn) := by
  aesop
#print axioms neo_sorted_spectrum_automation

set_option maxHeartbeats 100000 in
theorem neo_sorted_spectrum_algebra : Antitone (hT.eigenvalues hn) := by
  intros; linarith
#print axioms neo_sorted_spectrum_algebra

set_option maxHeartbeats 100000 in
theorem neo_eigenvector_action_retrieval : T (hT.eigenvectorBasis hn i) = (hT.eigenvalues hn i : ℝ) • hT.eigenvectorBasis hn i := by
  solve_by_elim
#print axioms neo_eigenvector_action_retrieval

set_option maxHeartbeats 100000 in
theorem neo_eigenvector_action_simplification : T (hT.eigenvectorBasis hn i) = (hT.eigenvalues hn i : ℝ) • hT.eigenvectorBasis hn i := by
  simp
#print axioms neo_eigenvector_action_simplification

set_option maxHeartbeats 100000 in
theorem neo_eigenvector_action_automation : T (hT.eigenvectorBasis hn i) = (hT.eigenvalues hn i : ℝ) • hT.eigenvectorBasis hn i := by
  aesop
#print axioms neo_eigenvector_action_automation

set_option maxHeartbeats 100000 in
theorem neo_eigenvector_action_algebra : T (hT.eigenvectorBasis hn i) = (hT.eigenvalues hn i : ℝ) • hT.eigenvectorBasis hn i := by
  intros; linarith
#print axioms neo_eigenvector_action_algebra

set_option maxHeartbeats 100000 in
theorem neo_unit_eigenvector_retrieval : ‖hT.eigenvectorBasis hn i‖ = 1 := by
  solve_by_elim
#print axioms neo_unit_eigenvector_retrieval

set_option maxHeartbeats 100000 in
theorem neo_unit_eigenvector_simplification : ‖hT.eigenvectorBasis hn i‖ = 1 := by
  simp
#print axioms neo_unit_eigenvector_simplification

set_option maxHeartbeats 100000 in
theorem neo_unit_eigenvector_automation : ‖hT.eigenvectorBasis hn i‖ = 1 := by
  aesop
#print axioms neo_unit_eigenvector_automation

set_option maxHeartbeats 100000 in
theorem neo_unit_eigenvector_algebra : ‖hT.eigenvectorBasis hn i‖ = 1 := by
  intros; linarith
#print axioms neo_unit_eigenvector_algebra

set_option maxHeartbeats 100000 in
theorem neo_orthogonal_pair_retrieval : i ≠ j → @inner ℝ E _ (hT.eigenvectorBasis hn i) (hT.eigenvectorBasis hn j) = 0 := by
  solve_by_elim
#print axioms neo_orthogonal_pair_retrieval

set_option maxHeartbeats 100000 in
theorem neo_orthogonal_pair_simplification : i ≠ j → @inner ℝ E _ (hT.eigenvectorBasis hn i) (hT.eigenvectorBasis hn j) = 0 := by
  simp
#print axioms neo_orthogonal_pair_simplification

set_option maxHeartbeats 100000 in
theorem neo_orthogonal_pair_automation : i ≠ j → @inner ℝ E _ (hT.eigenvectorBasis hn i) (hT.eigenvectorBasis hn j) = 0 := by
  aesop
#print axioms neo_orthogonal_pair_automation

set_option maxHeartbeats 100000 in
theorem neo_orthogonal_pair_algebra : i ≠ j → @inner ℝ E _ (hT.eigenvectorBasis hn i) (hT.eigenvectorBasis hn j) = 0 := by
  intros; linarith
#print axioms neo_orthogonal_pair_algebra

set_option maxHeartbeats 100000 in
theorem neo_coordinate_cancel_retrieval : ∀ u v : ℝ, v*u+(-u)*v=0 := by
  solve_by_elim
#print axioms neo_coordinate_cancel_retrieval

set_option maxHeartbeats 100000 in
theorem neo_coordinate_cancel_simplification : ∀ u v : ℝ, v*u+(-u)*v=0 := by
  simp
#print axioms neo_coordinate_cancel_simplification

set_option maxHeartbeats 100000 in
theorem neo_coordinate_cancel_automation : ∀ u v : ℝ, v*u+(-u)*v=0 := by
  aesop
#print axioms neo_coordinate_cancel_automation

set_option maxHeartbeats 100000 in
theorem neo_coordinate_cancel_algebra : ∀ u v : ℝ, v*u+(-u)*v=0 := by
  intros; ring
#print axioms neo_coordinate_cancel_algebra

set_option maxHeartbeats 100000 in
theorem neo_weighted_upper_retrieval : ∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  solve_by_elim
#print axioms neo_weighted_upper_retrieval

set_option maxHeartbeats 100000 in
theorem neo_weighted_upper_simplification : ∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  simp
#print axioms neo_weighted_upper_simplification

set_option maxHeartbeats 100000 in
theorem neo_weighted_upper_automation : ∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  aesop
#print axioms neo_weighted_upper_automation

set_option maxHeartbeats 100000 in
theorem neo_weighted_upper_algebra : ∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; linarith
#print axioms neo_weighted_upper_algebra

end NeoYMSpectralInstances
