import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
namespace NeoYMVerifiedInstances
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
variable {d : ℕ} {T : E →ₗ[ℝ] E} (hT : T.IsSymmetric) (hn : Module.finrank ℝ E = d) (i j : Fin d)


theorem verified_eigenvector_action : T (hT.eigenvectorBasis hn i) = (hT.eigenvalues hn i : ℝ) • hT.eigenvectorBasis hn i := by
  aesop
#print axioms verified_eigenvector_action

theorem verified_unit_eigenvector : ‖hT.eigenvectorBasis hn i‖ = 1 := by
  aesop
#print axioms verified_unit_eigenvector

theorem verified_orthogonal_pair : i ≠ j → @inner ℝ E _ (hT.eigenvectorBasis hn i) (hT.eigenvectorBasis hn j) = 0 := by
  aesop
#print axioms verified_orthogonal_pair

theorem verified_coordinate_cancel : ∀ u v : ℝ, v*u+(-u)*v=0 := by
  intros; ring
#print axioms verified_coordinate_cancel

theorem verified_sorted_spectrum : Antitone (hT.eigenvalues hn) := by
  exact?
#print axioms verified_sorted_spectrum

theorem sq_step : ∀ a : ℝ, 0 ≤ a^2 := by
  exact?
#print axioms sq_step

theorem mul_step : ∀ a b z : ℝ, a ≤ b → 0 ≤ z → a*z ≤ b*z := by
  intros; nlinarith
#print axioms mul_step

theorem join_step : ∀ a b l0 l1 : ℝ, l0*a^2 ≤ l1*a^2 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; rw [mul_add]; exact? 
#print axioms join_step


theorem verified_weighted_upper : ∀ a b l0 l1 : ℝ, l0 ≤ l1 → l0*a^2+l1*b^2 ≤ l1*(a^2+b^2) := by
  intros; solve_by_elim [join_step,mul_step,sq_step]
#print axioms verified_weighted_upper

end NeoYMVerifiedInstances
