import NeoPrior22Final
set_option linter.all false
set_option maxHeartbeats 500000

theorem neo_Q22castRhs : ∀ n : ℕ, (((4^n):ℕ):ℝ) = (4:ℝ)^(n:ℝ) := by
  intro n; simp [← Real.rpow_natCast]
#print axioms neo_Q22castRhs

theorem neo_Q22realJoin : ∀ n : ℕ, 512 ≤ n → ((n * (2*n)^(Nat.sqrt (2*n)) * 4^(2*n/3):ℕ):ℝ) ≤ (4:ℝ)^(n:ℝ) := by
  intro n hn; exact le_trans (neo_Q22cast n hn) (neo_Q22real n (by exact_mod_cast hn))
#print axioms neo_Q22realJoin

theorem neo_Q22natLift : ∀ a b : ℕ, (a:ℝ) ≤ (b:ℝ) → a ≤ b := by
  intro a b h; exact_mod_cast h
#print axioms neo_Q22natLift

theorem neo_Q22 : ∀ n : ℕ, 512 ≤ n → n * (2*n)^(Nat.sqrt (2*n)) * 4^(2*n/3) ≤ 4^n := by
  intro n hn; apply neo_Q22natLift; rw [neo_Q22castRhs]; exact neo_Q22realJoin n hn
#print axioms neo_Q22
