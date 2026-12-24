import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
open Filter Topology
namespace NeoYMVolumeRetake


set_option maxHeartbeats 100000 in
theorem neo_positive_each : ∀ n : ℕ, 0 < (1/2:ℝ)^n := by
  first
    | (intros; positivity; done)
    | (intros; norm_num; done)
    | (intros; simp; done)
    | (intros; rw [← div_pow]; norm_num; done)
    | (intros; grind; done)
    | (intros; nlinarith; done)
    | (exact?; done)
    | (intros; exact?; done)
#print axioms neo_positive_each

set_option maxHeartbeats 100000 in
theorem neo_vanishing_ratio : Tendsto (fun n : ℕ => (1/2:ℝ)^n) atTop (𝓝 0) := by
  first
    | (intros; grind; done)
    | (intros; nlinarith; done)
    | (intros; positivity; done)
    | (intros; norm_num; done)
    | (exact?; done)
    | (intros; exact?; done)
    | (intros; simp; done)
    | (intros; rw [← div_pow]; norm_num; done)
#print axioms neo_vanishing_ratio

set_option maxHeartbeats 100000 in
theorem neo_ratio_formula : ∀ n : ℕ, (1/4:ℝ)^n / (1/2:ℝ)^n = (1/2:ℝ)^n := by
  first
    | (intros; positivity; done)
    | (intros; norm_num; done)
    | (intros; nlinarith; done)
    | (intros; simp; done)
    | (intros; rw [← div_pow]; norm_num; done)
    | (intros; grind; done)
    | (exact?; done)
    | (intros; exact?; done)
#print axioms neo_ratio_formula

set_option maxHeartbeats 75000 in
theorem retry_no_uniform_floor_0 : ∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e := by
  intros; solve_by_elim
#print axioms retry_no_uniform_floor_0

set_option maxHeartbeats 75000 in
theorem retry_no_uniform_floor_1 : ∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e := by
  intros; aesop
#print axioms retry_no_uniform_floor_1

set_option maxHeartbeats 75000 in
theorem retry_no_uniform_floor_2 : ∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e := by
  intros; apply?
#print axioms retry_no_uniform_floor_2

set_option maxHeartbeats 75000 in
theorem retry_no_uniform_floor_3 : ∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e := by
  intros; norm_num at *; exact?
#print axioms retry_no_uniform_floor_3

end NeoYMVolumeRetake
