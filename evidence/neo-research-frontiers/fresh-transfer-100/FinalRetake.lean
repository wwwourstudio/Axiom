import Lean

set_option maxHeartbeats 50000 in
theorem neo_final_capacity : ∀ tasks slots spare : Nat, tasks ≤ slots → tasks + spare ≤ slots + spare := by
  grind
#print axioms neo_final_capacity

set_option maxHeartbeats 50000 in
theorem neo_final_budget_split : ∀ a b cap : Nat, a + b ≤ cap → a ≤ cap ∧ b ≤ cap := by
  grind
#print axioms neo_final_budget_split

set_option maxHeartbeats 50000 in
theorem neo_final_critical_path : ∀ a b c : Nat, a ≤ b → b + 2 ≤ c → a + 2 ≤ c := by
  grind
#print axioms neo_final_critical_path

set_option maxHeartbeats 50000 in
theorem neo_final_integer_packing : ∀ n : Nat, n % 3 = 0 → 3 * (n / 3) = n := by
  grind
#print axioms neo_final_integer_packing

set_option maxHeartbeats 50000 in
theorem neo_final_dependency : ∀ P Q R : Prop, (P → Q) → (Q → R) → P → R := by
  grind
#print axioms neo_final_dependency

set_option maxHeartbeats 50000 in
theorem neo_final_nonlinear_cost : ∀ a b : Nat, (a+b)^2 = a^2 + 2*a*b + b^2 := by
  grind
#print axioms neo_final_nonlinear_cost

