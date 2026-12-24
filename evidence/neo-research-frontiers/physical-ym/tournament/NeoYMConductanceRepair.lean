import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
namespace NeoYMConductanceRepair

set_option maxHeartbeats 60000 in
theorem neo_complement_half : ∀ p q : ℝ, p ≤ 1/2 → q = 1-p → 1/2 ≤ q := by
  first
    | (intros; gcongr; done)
    | (intros; linarith; done)
    | (intros; nlinarith; done)
    | (intros; positivity; done)
    | (intros; ring; done)
#print axioms neo_complement_half

set_option maxHeartbeats 60000 in
theorem neo_product_nonnegative : ∀ e p : ℝ, 0 < e → 0 ≤ p → 0 ≤ e*p := by
  first
    | (intros; positivity; done)
    | (intros; ring; done)
    | (intros; gcongr; done)
    | (intros; linarith; done)
    | (intros; nlinarith; done)
#print axioms neo_product_nonnegative

set_option maxHeartbeats 60000 in
theorem neo_monotone_half : ∀ r q : ℝ, 0 ≤ r → 1/2 ≤ q → r/2 ≤ r*q := by
  first
    | (intros; gcongr; done)
    | (intros; linarith; done)
    | (intros; nlinarith; done)
    | (intros; positivity; done)
    | (intros; ring; done)
#print axioms neo_monotone_half

set_option maxHeartbeats 60000 in
theorem neo_half_reassociate : ∀ e p : ℝ, (e/2)*p = (e*p)/2 := by
  first
    | (intros; gcongr; done)
    | (intros; positivity; done)
    | (intros; linarith; done)
    | (intros; nlinarith; done)
    | (intros; ring; done)
#print axioms neo_half_reassociate

set_option maxHeartbeats 60000 in
theorem neo_flow_chain : ∀ a b c : ℝ, a ≤ b → b ≤ c → a ≤ c := by
  first
    | (intros; gcongr; done)
    | (intros; linarith; done)
    | (intros; nlinarith; done)
    | (intros; positivity; done)
    | (intros; ring; done)
#print axioms neo_flow_chain

end NeoYMConductanceRepair