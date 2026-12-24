import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
set_option maxHeartbeats 100000
theorem neo_conductance_team_2 : ∀ (e p q flow : ℝ), 0 < e → 0 ≤ p → p ≤ 1/2 → q = 1-p → e*p*q ≤ flow → (e/2)*p ≤ flow := by
  intro e p q flow he hp hp2 hq hflow
  first
    | (ring_nf at *; linarith; done)
    | (rw [hq] at *; nlinarith [mul_nonneg (mul_nonneg he.le hp) (sub_nonneg.mpr hp2)]; done)
    | (exact?; done)
    | (apply?; done)
    | (grind; done)
    | (positivity; done)
#print axioms neo_conductance_team_2
