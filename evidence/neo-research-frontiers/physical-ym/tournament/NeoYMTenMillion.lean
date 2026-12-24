import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
open Filter Topology
namespace NeoYMTenMillion


set_option linter.unusedTactic false
set_option linter.unreachableTactic false

set_option maxHeartbeats 100000 in
theorem dep_convergence : Tendsto (fun n : ℕ => (1/2:ℝ)^n) atTop (𝓝 0) := by
  first
    | (intros; grind; done)
    | (intros; nlinarith; done)
    | (intros; positivity; done)
    | (intros; norm_num; done)
    | (exact?; done)
    | (intros; exact?; done)
    | (intros; simp; done)
    | (intros; rw [← div_pow]; norm_num; done)
#print axioms dep_convergence

set_option maxHeartbeats 70000 in
theorem dep_threshold : ∀ (f : ℕ → ℝ) (e : ℝ), Tendsto f atTop (𝓝 0) → 0 < e → ∀ᶠ n in atTop, f n < e := by
  first
    | (intros; exact?; done)
    | (exact?; done)
    | (apply?; done)
    | (solve_by_elim; done)
    | (intros; apply?; done)
#print axioms dep_threshold

set_option maxHeartbeats 70000 in
theorem dep_witness : ∀ (P : ℕ → Prop), (∀ᶠ n in atTop, P n) → ∃ n, P n := by
  first
    | (intros; aesop; done)
    | (exact?; done)
    | (apply?; done)
    | (solve_by_elim; done)
    | (intros; exact?; done)
    | (intros; first | aesop | exact?; done)
#print axioms dep_witness

set_option maxHeartbeats 75000 in
theorem neo_assembly_finalist_1 : ∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e := by
  first
    | (intros; aesop (add safe apply dep_witness) (add safe apply dep_threshold) (add safe apply dep_convergence); done)
    | (intros; exact?; done)
    | (intros; apply?; done)
    | (intros; simp_all; done)
    | (intros; positivity; done)
    | (intros; first | simp_all | exact?; done)
#print axioms neo_assembly_finalist_1

set_option maxHeartbeats 75000 in
theorem neo_assembly_finalist_2 : ∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e := by
  first
    | (intros; linarith; done)
    | (intros; exact?; done)
    | (intros; apply?; done)
    | (intros; simp_all; done)
    | (intros; positivity; done)
    | (intros; first | positivity | exact?; done)
#print axioms neo_assembly_finalist_2

set_option maxHeartbeats 75000 in
theorem neo_assembly_finalist_3 : ∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e := by
  first
    | (intros; first | exact? | assumption; done)
    | (intros; exact?; done)
    | (intros; apply?; done)
    | (intros; simp_all; done)
    | (intros; positivity; done)
    | (intros; first | positivity | exact?; done)
#print axioms neo_assembly_finalist_3

set_option maxHeartbeats 75000 in
theorem neo_assembly_finalist_4 : ∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e := by
  first
    | (intros; solve_by_elim; done)
    | (intros; exact?; done)
    | (intros; apply?; done)
    | (intros; simp_all; done)
    | (intros; positivity; done)
    | (intros; first | exact? | assumption; done)
#print axioms neo_assembly_finalist_4

set_option maxHeartbeats 75000 in
theorem neo_assembly_finalist_5 : ∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e := by
  first
    | (intros; first | grind | exact?; done)
    | (intros; exact?; done)
    | (intros; apply?; done)
    | (intros; simp_all; done)
    | (intros; positivity; done)
    | (intros; apply dep_witness; apply dep_threshold <;> first | assumption | exact?; done)
#print axioms neo_assembly_finalist_5

set_option maxHeartbeats 75000 in
theorem neo_assembly_finalist_6 : ∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e := by
  first
    | (intros; first | apply? | solve_by_elim; done)
    | (intros; exact?; done)
    | (intros; apply?; done)
    | (intros; simp_all; done)
    | (intros; positivity; done)
    | (intros; apply dep_witness; exact?; done)
#print axioms neo_assembly_finalist_6

set_option maxHeartbeats 75000 in
theorem neo_assembly_finalist_7 : ∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e := by
  first
    | (intros; simp_all; done)
    | (intros; exact?; done)
    | (intros; apply?; done)
    | (intros; positivity; done)
    | (intros; apply dep_witness; exact?; done)
#print axioms neo_assembly_finalist_7

set_option maxHeartbeats 75000 in
theorem neo_assembly_finalist_8 : ∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e := by
  first
    | (intros; apply dep_witness; solve_by_elim [dep_threshold,dep_convergence]; done)
    | (intros; exact?; done)
    | (intros; apply?; done)
    | (intros; simp_all; done)
    | (intros; positivity; done)
    | (intros; first | exact? | assumption; done)
#print axioms neo_assembly_finalist_8

set_option maxHeartbeats 75000 in
theorem neo_assembly_finalist_9 : ∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e := by
  first
    | (intros; exact?; done)
    | (intros; apply?; done)
    | (intros; solve_by_elim; done)
    | (intros; simp_all; done)
    | (intros; positivity; done)
#print axioms neo_assembly_finalist_9

set_option maxHeartbeats 75000 in
theorem neo_assembly_finalist_10 : ∀ e : ℝ, 0 < e → ∃ n : ℕ, (1/2:ℝ)^n < e := by
  first
    | (intros; aesop; done)
    | (intros; exact?; done)
    | (intros; apply?; done)
    | (intros; simp_all; done)
    | (intros; positivity; done)
    | (intros; apply dep_witness; solve_by_elim [dep_threshold,dep_convergence] (maxDepth := 6); done)
#print axioms neo_assembly_finalist_10

end NeoYMTenMillion