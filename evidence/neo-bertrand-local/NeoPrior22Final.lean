import NeoPrior22
set_option linter.all false
set_option maxHeartbeats 500000

theorem neo_Q22real : ∀ x : ℝ, 512 ≤ x → (x * (2*x)^(Real.sqrt (2*x))) * ((4:ℝ)^(2*x/3)) ≤ (4:ℝ)^x := by
  intro x hx; rw [← neo_Q22exp x]; exact neo_Q22mul x hx
#print axioms neo_Q22real

theorem neo_Q22sqrt : ∀ n : ℕ, ((Nat.sqrt (2*n):ℕ):ℝ) ≤ Real.sqrt 2 * Real.sqrt (n:ℝ) := by
  intro n; simpa [Nat.cast_mul, Real.sqrt_mul (by norm_num : 0 ≤ (2:ℝ))] using (Real.nat_sqrt_le_real_sqrt (a := 2*n))
#print axioms neo_Q22sqrt

theorem neo_Q22div : ∀ n : ℕ, ((2*n/3:ℕ):ℝ) ≤ 2*(n:ℝ)/3 := by
  intro n; simpa using (Nat.cast_div_le (α := ℝ) (m := 2*n) (n := 3))
#print axioms neo_Q22div

theorem neo_Q22baseCast : ∀ n : ℕ, 512 ≤ n → (512:ℝ) ≤ (n:ℝ) := by
  intro n hn; exact_mod_cast hn
#print axioms neo_Q22baseCast

theorem neo_Q22base : ∀ n : ℕ, 512 ≤ n → (1:ℝ) ≤ 2*(n:ℝ) := by
  intro n hn; linarith [neo_Q22baseCast n hn]
#print axioms neo_Q22base

theorem neo_Q22sqrtBridge : ∀ n : ℕ, ((Nat.sqrt (2*n):ℕ):ℝ) ≤ Real.sqrt (2*(n:ℝ)) := by
  intro n; simpa only [Nat.cast_mul, Nat.cast_ofNat] using (Real.nat_sqrt_le_real_sqrt (a := 2*n))
#print axioms neo_Q22sqrtBridge

theorem neo_Q22cast : ∀ n : ℕ, 512 ≤ n → ((n * (2*n)^(Nat.sqrt (2*n)) * 4^(2*n/3):ℕ):ℝ) ≤ (n:ℝ) * (2*(n:ℝ))^(Real.sqrt (2*(n:ℝ))) * (4:ℝ)^(2*(n:ℝ)/3) := by
  intro n hn; push_cast; simp only [← Real.rpow_natCast]; gcongr <;> first | exact neo_Q22base n hn | exact neo_Q22sqrtBridge n | exact neo_Q22sqrt n | exact neo_Q22div n | positivity | norm_num
#print axioms neo_Q22cast
