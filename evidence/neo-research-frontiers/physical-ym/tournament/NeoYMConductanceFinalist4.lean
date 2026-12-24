import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
set_option maxHeartbeats 100000
theorem neo_conductance_team_4 : ∀ (e p q flow : ℝ), 0 < e → 0 ≤ p → p ≤ 1/2 → q = 1-p → e*p*q ≤ flow → (e/2)*p ≤ flow := by
  intro e p q flow he hp hp2 hq hflow
  first
    | (grind; done)
    | (have hz : 0 ≤ e*p := by positivity; nlinarith [mul_nonneg hz (sub_nonneg.mpr hp2)]; done)
    | (exact?; done)
    | (apply?; done)
    | (positivity; done)
#print axioms neo_conductance_team_4
