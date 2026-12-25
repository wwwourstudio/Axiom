import Lean
set_option maxHeartbeats 50000 in
theorem neo_budget_retake : ∀ a b cap : Nat, a + b ≤ cap → a ≤ cap ∧ b ≤ cap := by
  grind
#print axioms neo_budget_retake

