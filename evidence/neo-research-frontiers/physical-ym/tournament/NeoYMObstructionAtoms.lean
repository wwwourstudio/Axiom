import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
open Filter Topology
namespace NeoYMObstructionAtoms


set_option maxHeartbeats 100000 in
theorem neo_threshold_eventual : ∀ (f : ℕ → ℝ) (e : ℝ), Tendsto f atTop (𝓝 0) → 0 < e → ∀ᶠ n in atTop, f n < e := by
  first
    | (intros; solve_by_elim; done)
    | (intros; aesop; done)
    | (intros; first | solve_by_elim | exact?; done)
    | (intros; exact?; done)
    | (intros; apply?; done)
    | (intros; first | exact? | assumption; done)
    | (intros; grind; done)
    | (intros; simp_all; done)
#print axioms neo_threshold_eventual

set_option maxHeartbeats 100000 in
theorem neo_eventual_witness : ∀ (P : ℕ → Prop), (∀ᶠ n in atTop, P n) → ∃ n, P n := by
  first
    | (intros; exact?; done)
    | (intros; apply?; done)
    | (intros; first | exact? | assumption; done)
    | (intros; solve_by_elim; done)
    | (intros; aesop; done)
    | (intros; first | solve_by_elim | exact?; done)
    | (intros; grind; done)
    | (intros; simp_all; done)
#print axioms neo_eventual_witness

end NeoYMObstructionAtoms