import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
theorem neo_final_retake : ∀ a b r s m : ℝ, 0 ≤ a → 0 ≤ b → a ≤ 1 → b ≤ 1 → 0 ≤ m → 0 ≤ r → 0 ≤ s → (a*b)*m-s-r ≤ a*(b*m-r)-s := by
  intro a b r s m h0a h0b ha hb hm hr hs; have h := mul_le_mul_of_nonneg_right ha hr; nlinarith
#print axioms neo_final_retake
