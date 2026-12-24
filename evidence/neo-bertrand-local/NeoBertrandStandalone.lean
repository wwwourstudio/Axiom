import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.Convex.SpecificFunctions.Deriv
import Mathlib.Data.Nat.Sqrt
import Mathlib.Data.Nat.Choose.Factorization
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.NormNum.Prime
import Mathlib.NumberTheory.Primorial
/-!
# Bertrand Postulate — Neo reference-assisted reconstruction
Author: Uncle Ted.
Known theorem; number-theory route adapted from Mathlib/NumberTheory/Bertrand.lean, Patrick Stevens and Bolton Bailey (Apache-2.0).
This is a verified reconstruction, not an independent discovery or unaided model exam.
-/
set_option linter.all false
set_option maxHeartbeats 500000
open scoped Finset

theorem neo_Q18a : ∀ x : ℝ, 0 < x → 0 < x * (2*x)^(Real.sqrt (2*x)) / (4:ℝ)^(x/3) := by
  intros; positivity
#print axioms neo_Q18a

theorem neo_Q18b : ∀ x : ℝ, 0<x → Real.log ((x*((2*x)^(Real.sqrt (2*x))))/((4:ℝ)^(x/3))) = Real.log (x*((2*x)^(Real.sqrt (2*x)))) - Real.log ((4:ℝ)^(x/3)) := by
  intros; apply Real.log_div <;> positivity
#print axioms neo_Q18b

theorem neo_Q18c : ∀ x : ℝ, 0<x → Real.log (x*((2*x)^(Real.sqrt (2*x)))) = Real.log x + Real.log ((2*x)^(Real.sqrt (2*x))) := by
  intros; apply Real.log_mul <;> positivity
#print axioms neo_Q18c

theorem neo_Q18d : ∀ x : ℝ, 0<x → Real.log ((2*x)^(Real.sqrt (2*x))) = Real.sqrt (2*x)*Real.log (2*x) := by
  intros; apply Real.log_rpow <;> positivity
#print axioms neo_Q18d

theorem neo_Q18e : ∀ x : ℝ, 0<x → Real.log ((4:ℝ)^(x/3)) = (x/3)*Real.log 4 := by
  intros; apply Real.log_rpow <;> positivity
#print axioms neo_Q18e

theorem neo_Q18f : ∀ x : ℝ, Real.log x + Real.sqrt (2*x)*Real.log (2*x) - Real.log 4/3*x = Real.log x + Real.sqrt (2*x)*Real.log (2*x) - (x/3)*Real.log 4 := by
  intros; ring
#print axioms neo_Q18f

theorem neo_Q18g : ∀ x : ℝ, 0<x → Real.log x + Real.sqrt (2*x)*Real.log (2*x) - Real.log 4/3*x = Real.log ((x*((2*x)^(Real.sqrt (2*x))))/((4:ℝ)^(x/3))) := by
  intros; grind [neo_Q18b, neo_Q18c, neo_Q18d, neo_Q18e, neo_Q18f]
#print axioms neo_Q18g

theorem neo_Q18 : ∀ x : ℝ, 0<x → 0 < ((x*((2*x)^(Real.sqrt (2*x))))/((4:ℝ)^(x/3))) ∧ Real.log x + Real.sqrt (2*x)*Real.log (2*x) - Real.log 4/3*x = Real.log ((x*((2*x)^(Real.sqrt (2*x))))/((4:ℝ)^(x/3))) := by
  intros; constructor <;> solve_by_elim [neo_Q18a, neo_Q18g]
#print axioms neo_Q18

theorem neo_Q19strictlog : StrictConcaveOn ℝ (Set.Ioi (0:ℝ)) Real.log := by
  exact strictConcaveOn_log_Ioi
#print axioms neo_Q19strictlog

theorem neo_Q19log0 : ConcaveOn ℝ (Set.Ioi (0:ℝ)) Real.log := by
  intros; apply StrictConcaveOn.concaveOn <;> first | solve_by_elim [neo_Q19strictlog] | assumption | exact? | positivity | norm_num | linarith
#print axioms neo_Q19log0

theorem neo_Q19subset : (Set.Ioi (0.5:ℝ)) ⊆ Set.Ioi (0:ℝ) := by
  intros; first | (apply convexOn_id; exact?) | (apply convex_Ioi) | (apply Set.Ioi_subset_Ioi; norm_num)
#print axioms neo_Q19subset

theorem neo_Q19convexdomain : Convex ℝ (Set.Ioi (0.5:ℝ)) := by
  intros; first | (apply convexOn_id; exact?) | (apply convex_Ioi) | (apply Set.Ioi_subset_Ioi; norm_num)
#print axioms neo_Q19convexdomain

theorem neo_Q19fun : ((fun x : ℝ => Real.sqrt x * Real.log x) ∘ ((2:ℝ) • (LinearMap.id : ℝ →ₗ[ℝ] ℝ))) = (fun x : ℝ => Real.sqrt (2*x) * Real.log (2*x)) := by
  intros; ext x; simp [LinearMap.smul_apply]; try linarith
#print axioms neo_Q19fun

theorem neo_Q19nonneg : 0 ≤ Real.log (4:ℝ) / 3 := by
  intros; positivity
#print axioms neo_Q19nonneg

theorem neo_Q19preimage : ((2:ℝ) • (LinearMap.id : ℝ →ₗ[ℝ] ℝ)) ⁻¹' Set.Ioi (1:ℝ) = (Set.Ioi (0.5:ℝ)) := by
  intros; ext x; simp only [Set.mem_preimage, Set.mem_Ioi, LinearMap.smul_apply, LinearMap.id_apply, smul_eq_mul]; constructor <;> intro h <;> linarith
#print axioms neo_Q19preimage

theorem neo_Q19strictsqrt : StrictConcaveOn ℝ (Set.Ioi (1:ℝ)) (fun x : ℝ => Real.sqrt x * Real.log x) := by
  exact strictConcaveOn_sqrt_mul_log_Ioi
#print axioms neo_Q19strictsqrt

theorem neo_Q19sqrt1 : ConcaveOn ℝ (Set.Ioi (1:ℝ)) (fun x : ℝ => Real.sqrt x * Real.log x) := by
  intros; apply StrictConcaveOn.concaveOn <;> first | exact neo_Q19strictsqrt | assumption | solve_by_elim only [neo_Q19strictsqrt]
#print axioms neo_Q19sqrt1

theorem neo_Q19comp : ConcaveOn ℝ (((2:ℝ) • (LinearMap.id : ℝ →ₗ[ℝ] ℝ)) ⁻¹' Set.Ioi (1:ℝ)) ((fun x : ℝ => Real.sqrt x * Real.log x) ∘ ((2:ℝ) • (LinearMap.id : ℝ →ₗ[ℝ] ℝ))) := by
  intros; apply ConcaveOn.comp_linearMap <;> first | exact neo_Q19sqrt1 | assumption | solve_by_elim only [neo_Q19sqrt1]
#print axioms neo_Q19comp

theorem neo_Q19log : ConcaveOn ℝ (Set.Ioi (0.5:ℝ)) Real.log := by
  exact ConcaveOn.subset neo_Q19log0 neo_Q19subset neo_Q19convexdomain
#print axioms neo_Q19log

theorem neo_Q19sqrtlog : ConcaveOn ℝ (Set.Ioi (0.5:ℝ)) (fun x : ℝ => Real.sqrt (2*x) * Real.log (2*x)) := by
  rw [← neo_Q19fun, ← neo_Q19preimage]; exact neo_Q19comp
#print axioms neo_Q19sqrtlog

theorem neo_Q19sum : ConcaveOn ℝ (Set.Ioi (0.5:ℝ)) (fun x : ℝ => Real.log x + Real.sqrt (2*x) * Real.log (2*x)) := by
  exact ConcaveOn.add neo_Q19log neo_Q19sqrtlog
#print axioms neo_Q19sum

theorem neo_Q19id : ConvexOn ℝ (Set.Ioi (0.5:ℝ)) (id : ℝ → ℝ) := by
  exact convexOn_id neo_Q19convexdomain
#print axioms neo_Q19id

theorem neo_Q19lin : ConvexOn ℝ (Set.Ioi (0.5:ℝ)) (fun x : ℝ => Real.log 4 / 3 * x) := by
  exact ConvexOn.smul neo_Q19nonneg neo_Q19id
#print axioms neo_Q19lin

theorem neo_Q19 : ConcaveOn ℝ (Set.Ioi (0.5:ℝ)) (fun x : ℝ => Real.log x + Real.sqrt (2*x) * Real.log (2*x) - Real.log 4 / 3 * x) := by
  exact ConcaveOn.sub neo_Q19sum neo_Q19lin
#print axioms neo_Q19

theorem neo_Q20sqrt18 : Real.sqrt (2*(18:ℝ)) = 6 := by
  apply (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).2; norm_num
#print axioms neo_Q20sqrt18

theorem neo_Q20log18 : 0 ≤ Real.log (18:ℝ) := by
  apply Real.log_nonneg; norm_num
#print axioms neo_Q20log18

theorem neo_Q20order : Real.log (4:ℝ) ≤ Real.log (2*(18:ℝ)) := by
  apply Real.log_le_log <;> norm_num
#print axioms neo_Q20order

theorem neo_Q20sqrt512 : Real.sqrt (2*(512:ℝ)) = 32 := by
  apply (Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)).2; norm_num
#print axioms neo_Q20sqrt512

theorem neo_Q20log512 : Real.log (512:ℝ) = 9 * Real.log (2:ℝ) := by
  rw [show (512:ℝ) = (2:ℝ)^9 by norm_num, Real.log_pow]; ring
#print axioms neo_Q20log512

theorem neo_Q20log4 : Real.log (4:ℝ) = 2 * Real.log (2:ℝ) := by
  rw [show (4:ℝ) = (2:ℝ)^2 by norm_num, Real.log_pow]; ring
#print axioms neo_Q20log4

theorem neo_Q20log2 : 0 ≤ Real.log (2:ℝ) := by
  apply Real.log_nonneg; norm_num
#print axioms neo_Q20log2

theorem neo_Q20left : 0 ≤ (Real.log (18:ℝ) + Real.sqrt (2*(18:ℝ)) * Real.log (2*(18:ℝ)) - Real.log 4 / 3 * (18:ℝ)) := by
  rw [neo_Q20sqrt18]; have h0 := neo_Q20log18; have h1 := neo_Q20order; norm_num1 at *; linarith
#print axioms neo_Q20left

theorem neo_Q20log1024 : Real.log (2*(512:ℝ)) = 10 * Real.log (2:ℝ) := by
  rw [show (2*(512:ℝ)) = (2:ℝ)^10 by norm_num, Real.log_pow]; ring
#print axioms neo_Q20log1024

theorem neo_Q20right : (Real.log (512:ℝ) + Real.sqrt (2*(512:ℝ)) * Real.log (2*(512:ℝ)) - Real.log 4 / 3 * (512:ℝ)) ≤ 0 := by
  rw [neo_Q20sqrt512, neo_Q20log512, neo_Q20log1024, neo_Q20log4]; have h0 := neo_Q20log2; norm_num1 at *; linarith
#print axioms neo_Q20right

theorem neo_Q20 : 0 ≤ (Real.log (18:ℝ) + Real.sqrt (2*(18:ℝ)) * Real.log (2*(18:ℝ)) - Real.log 4 / 3 * (18:ℝ)) ∧ (Real.log (512:ℝ) + Real.sqrt (2*(512:ℝ)) * Real.log (2*(512:ℝ)) - Real.log 4 / 3 * (512:ℝ)) ≤ 0 := by
  constructor <;> first | exact neo_Q20left | exact neo_Q20right
#print axioms neo_Q20

theorem neo_Q21domain18 : (18:ℝ) ∈ Set.Ioi (0.5:ℝ) := by
  norm_num
#print axioms neo_Q21domain18

theorem neo_Q21domainX : ∀ x : ℝ, 512 ≤ x → x ∈ Set.Ioi (0.5:ℝ) := by
  intros; simp only [Set.mem_Ioi] at *; linarith
#print axioms neo_Q21domainX

theorem neo_Q21order : (18:ℝ) < 512 := by
  norm_num
#print axioms neo_Q21order

theorem neo_Q21anchorCompare : (fun x : ℝ => Real.log x + Real.sqrt (2*x)*Real.log (2*x) - Real.log 4/3*x) 512 ≤ (fun x : ℝ => Real.log x + Real.sqrt (2*x)*Real.log (2*x) - Real.log 4/3*x) 18 := by
  exact le_trans neo_Q20.2 neo_Q20.1
#print axioms neo_Q21anchorCompare

theorem neo_Q21at512 : (fun x : ℝ => Real.log x + Real.sqrt (2*x)*Real.log (2*x) - Real.log 4/3*x) 512 ≤ 0 := by
  exact neo_Q20.2
#print axioms neo_Q21at512

theorem neo_Q21tail : ∀ x : ℝ, 512 ≤ x → (fun x : ℝ => Real.log x + Real.sqrt (2*x)*Real.log (2*x) - Real.log 4/3*x) x ≤ (fun x : ℝ => Real.log x + Real.sqrt (2*x)*Real.log (2*x) - Real.log 4/3*x) 512 := by
  intro x hx; exact ConcaveOn.right_le_of_le_left'' neo_Q19 neo_Q21domain18 (neo_Q21domainX x hx) neo_Q21order hx neo_Q21anchorCompare
#print axioms neo_Q21tail

theorem neo_Q21 : ∀ x : ℝ, 512 ≤ x → (fun x : ℝ => Real.log x + Real.sqrt (2*x)*Real.log (2*x) - Real.log 4/3*x) x ≤ 0 := by
  intro x hx; exact le_trans (neo_Q21tail x hx) neo_Q21at512
#print axioms neo_Q21

theorem neo_Q22pos : ∀ x : ℝ, 512 ≤ x → 0 < x := by
  intro x hx; linarith
#print axioms neo_Q22pos

theorem neo_Q22ratio : ∀ x : ℝ, 512 ≤ x → (x * (2*x)^(Real.sqrt (2*x)))/((4:ℝ)^(x/3)) ≤ 1 := by
  intro x hx; rw [← Real.log_nonpos_iff (neo_Q18 x (neo_Q22pos x hx)).1.le, ← (neo_Q18 x (neo_Q22pos x hx)).2]; exact neo_Q21 x hx
#print axioms neo_Q22ratio

theorem neo_Q22exp : ∀ x : ℝ, ((4:ℝ)^(x/3)) * ((4:ℝ)^(2*x/3)) = (4:ℝ)^x := by
  intro x; rw [← Real.rpow_add (by norm_num : 0 < (4:ℝ))]; congr 1; ring
#print axioms neo_Q22exp

theorem neo_Q22prod : ∀ x : ℝ, 512 ≤ x → (x * (2*x)^(Real.sqrt (2*x))) ≤ ((4:ℝ)^(x/3)) := by
  intro x hx; exact (div_le_one (by positivity)).mp (neo_Q22ratio x hx)
#print axioms neo_Q22prod

theorem neo_Q22mul : ∀ x : ℝ, 512 ≤ x → (x * (2*x)^(Real.sqrt (2*x))) * ((4:ℝ)^(2*x/3)) ≤ ((4:ℝ)^(x/3)) * ((4:ℝ)^(2*x/3)) := by
  intro x hx; exact mul_le_mul_of_nonneg_right (neo_Q22prod x hx) (by positivity)
#print axioms neo_Q22mul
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
set_option linter.all false
set_option maxHeartbeats 500000

theorem neo_Q23_0prime : Nat.Prime 2 := by
  norm_num
#print axioms neo_Q23_0prime

theorem neo_Q23_0less : ∀ n : ℕ, 1 ≤ n → n ≤ 1 → n < 2 := by
  intros; exact?
#print axioms neo_Q23_0less

theorem neo_Q23_1prime : Nat.Prime 3 := by
  decide
#print axioms neo_Q23_1prime

theorem neo_Q23_0twice : ∀ n : ℕ, 1 ≤ n → n ≤ 1 → 2 ≤ 2*n := by
  intros; exact?
#print axioms neo_Q23_0twice

theorem neo_Q23_1less : ∀ n : ℕ, 2 ≤ n → n ≤ 2 → n < 3 := by
  intros; omega
#print axioms neo_Q23_1less

theorem neo_Q23_0 : ∀ n : ℕ, 1 ≤ n → n ≤ 1 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨2, neo_Q23_0prime, neo_Q23_0less n ha hb, neo_Q23_0twice n ha hb⟩
#print axioms neo_Q23_0

theorem neo_Q23_1twice : ∀ n : ℕ, 2 ≤ n → n ≤ 2 → 3 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_1twice

theorem neo_Q23_2prime : Nat.Prime 5 := by
  norm_num
#print axioms neo_Q23_2prime

theorem neo_Q23_2less : ∀ n : ℕ, 3 ≤ n → n ≤ 4 → n < 5 := by
  intros; exact?
#print axioms neo_Q23_2less

theorem neo_Q23_2twice : ∀ n : ℕ, 3 ≤ n → n ≤ 4 → 5 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_2twice

theorem neo_Q23_3prime : Nat.Prime 7 := by
  norm_num
#print axioms neo_Q23_3prime

theorem neo_Q23_3less : ∀ n : ℕ, 5 ≤ n → n ≤ 6 → n < 7 := by
  intros; omega
#print axioms neo_Q23_3less

theorem neo_Q23_4prime : Nat.Prime 13 := by
  decide
#print axioms neo_Q23_4prime

theorem neo_Q23_3twice : ∀ n : ℕ, 5 ≤ n → n ≤ 6 → 7 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_3twice

theorem neo_Q23_4twice : ∀ n : ℕ, 7 ≤ n → n ≤ 12 → 13 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_4twice

theorem neo_Q23_4less : ∀ n : ℕ, 7 ≤ n → n ≤ 12 → n < 13 := by
  intros; omega
#print axioms neo_Q23_4less

theorem neo_Q23_5less : ∀ n : ℕ, 13 ≤ n → n ≤ 22 → n < 23 := by
  intros; omega
#print axioms neo_Q23_5less

theorem neo_Q23_5prime : Nat.Prime 23 := by
  norm_num
#print axioms neo_Q23_5prime

theorem neo_Q23_5twice : ∀ n : ℕ, 13 ≤ n → n ≤ 22 → 23 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_5twice

theorem neo_Q23_6prime : Nat.Prime 43 := by
  decide
#print axioms neo_Q23_6prime

theorem neo_Q23_6twice : ∀ n : ℕ, 23 ≤ n → n ≤ 42 → 43 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_6twice

theorem neo_Q23_6less : ∀ n : ℕ, 23 ≤ n → n ≤ 42 → n < 43 := by
  intros; exact?
#print axioms neo_Q23_6less

theorem neo_Q23_7less : ∀ n : ℕ, 43 ≤ n → n ≤ 82 → n < 83 := by
  intros; omega
#print axioms neo_Q23_7less

theorem neo_Q23_7prime : Nat.Prime 83 := by
  decide
#print axioms neo_Q23_7prime

theorem neo_Q23_7twice : ∀ n : ℕ, 43 ≤ n → n ≤ 82 → 83 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_7twice

theorem neo_Q23_8prime : Nat.Prime 163 := by
  norm_num
#print axioms neo_Q23_8prime

theorem neo_Q23_8twice : ∀ n : ℕ, 83 ≤ n → n ≤ 162 → 163 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_8twice

theorem neo_Q23_8less : ∀ n : ℕ, 83 ≤ n → n ≤ 162 → n < 163 := by
  intros; omega
#print axioms neo_Q23_8less

theorem neo_Q23_9less : ∀ n : ℕ, 163 ≤ n → n ≤ 316 → n < 317 := by
  intros; exact?
#print axioms neo_Q23_9less

theorem neo_Q23_9prime : Nat.Prime 317 := by
  norm_num
#print axioms neo_Q23_9prime

theorem neo_Q23_9twice : ∀ n : ℕ, 163 ≤ n → n ≤ 316 → 317 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_9twice

theorem neo_Q23_10prime : Nat.Prime 631 := by
  norm_num
#print axioms neo_Q23_10prime

theorem neo_Q23_10twice : ∀ n : ℕ, 317 ≤ n → n ≤ 511 → 631 ≤ 2*n := by
  intros; omega
#print axioms neo_Q23_10twice

theorem neo_Q23_10less : ∀ n : ℕ, 317 ≤ n → n ≤ 511 → n < 631 := by
  intros; omega
#print axioms neo_Q23_10less

theorem neo_Q23_1 : ∀ n : ℕ, 2 ≤ n → n ≤ 2 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨3, neo_Q23_1prime, neo_Q23_1less n ha hb, neo_Q23_1twice n ha hb⟩
#print axioms neo_Q23_1

theorem neo_Q23_2 : ∀ n : ℕ, 3 ≤ n → n ≤ 4 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨5, neo_Q23_2prime, neo_Q23_2less n ha hb, neo_Q23_2twice n ha hb⟩
#print axioms neo_Q23_2

theorem neo_Q23_4 : ∀ n : ℕ, 7 ≤ n → n ≤ 12 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨13, neo_Q23_4prime, neo_Q23_4less n ha hb, neo_Q23_4twice n ha hb⟩
#print axioms neo_Q23_4

theorem neo_Q23_3 : ∀ n : ℕ, 5 ≤ n → n ≤ 6 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨7, neo_Q23_3prime, neo_Q23_3less n ha hb, neo_Q23_3twice n ha hb⟩
#print axioms neo_Q23_3

theorem neo_Q23_5 : ∀ n : ℕ, 13 ≤ n → n ≤ 22 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨23, neo_Q23_5prime, neo_Q23_5less n ha hb, neo_Q23_5twice n ha hb⟩
#print axioms neo_Q23_5

theorem neo_Q23_6 : ∀ n : ℕ, 23 ≤ n → n ≤ 42 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨43, neo_Q23_6prime, neo_Q23_6less n ha hb, neo_Q23_6twice n ha hb⟩
#print axioms neo_Q23_6

theorem neo_Q23_7 : ∀ n : ℕ, 43 ≤ n → n ≤ 82 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨83, neo_Q23_7prime, neo_Q23_7less n ha hb, neo_Q23_7twice n ha hb⟩
#print axioms neo_Q23_7

theorem neo_Q23_8 : ∀ n : ℕ, 83 ≤ n → n ≤ 162 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨163, neo_Q23_8prime, neo_Q23_8less n ha hb, neo_Q23_8twice n ha hb⟩
#print axioms neo_Q23_8

theorem neo_Q23_10 : ∀ n : ℕ, 317 ≤ n → n ≤ 511 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨631, neo_Q23_10prime, neo_Q23_10less n ha hb, neo_Q23_10twice n ha hb⟩
#print axioms neo_Q23_10

theorem neo_Q23_9 : ∀ n : ℕ, 163 ≤ n → n ≤ 316 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n ha hb; exact ⟨317, neo_Q23_9prime, neo_Q23_9less n ha hb, neo_Q23_9twice n ha hb⟩
#print axioms neo_Q23_9

theorem neo_Q23 : ∀ n : ℕ, n ≠ 0 → n < 512 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n hn hlt
  by_cases h0 : n ≤ 1
  · exact neo_Q23_0 n (by omega) h0
  ·
    by_cases h1 : n ≤ 2
    · exact neo_Q23_1 n (by omega) h1
    ·
      by_cases h2 : n ≤ 4
      · exact neo_Q23_2 n (by omega) h2
      ·
        by_cases h3 : n ≤ 6
        · exact neo_Q23_3 n (by omega) h3
        ·
          by_cases h4 : n ≤ 12
          · exact neo_Q23_4 n (by omega) h4
          ·
            by_cases h5 : n ≤ 22
            · exact neo_Q23_5 n (by omega) h5
            ·
              by_cases h6 : n ≤ 42
              · exact neo_Q23_6 n (by omega) h6
              ·
                by_cases h7 : n ≤ 82
                · exact neo_Q23_7 n (by omega) h7
                ·
                  by_cases h8 : n ≤ 162
                  · exact neo_Q23_8 n (by omega) h8
                  ·
                    by_cases h9 : n ≤ 316
                    · exact neo_Q23_9 n (by omega) h9
                    ·
                      exact neo_Q23_10 n (by omega) (by omega)
#print axioms neo_Q23
set_option linter.all false
open Nat Finset
open scoped Finset

theorem neo_Q24partition : ∀ n : ℕ, (∏ p ∈ ((Finset.range (2*n/3+1)).filter Nat.Prime), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) = (∏ p ∈ (((Finset.range (2*n/3+1)).filter Nat.Prime).filter (fun p => p ≤ Nat.sqrt (2*n))), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) * (∏ p ∈ (((Finset.range (2*n/3+1)).filter Nat.Prime).filter (fun p => ¬ p ≤ Nat.sqrt (2*n))), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) := by
  intro n; symm; exact Finset.prod_filter_mul_prod_filter_not _ _ _
#print axioms neo_Q24partition

theorem neo_Q24noFactor : ∀ n p : ℕ, ¬ p.Prime → p ^ (n.centralBinom).factorization p = 1 := by
  intro n p hp; rw [Nat.factorization_eq_zero_of_not_prime n.centralBinom hp, Nat.pow_zero]
#print axioms neo_Q24noFactor

theorem neo_Q24smallPoint : ∀ n p : ℕ, 0 < n → p ^ n.centralBinom.factorization p ≤ 2*n := by
  intro n p hn; exact pow_factorization_choose_le (mul_pos two_pos hn)
#print axioms neo_Q24smallPoint

theorem neo_Q24count : ∀ n : ℕ, (((Finset.range (2*n/3+1)).filter Nat.Prime).filter (fun p => p ≤ Nat.sqrt (2*n))).card ≤ Nat.sqrt (2*n) := by
  intro n
  have h : #(Finset.Icc 1 (Nat.sqrt (2*n))) = Nat.sqrt (2*n) := by rw [Nat.card_Icc, Nat.add_sub_cancel]
  refine (Finset.card_le_card fun x hx => ?_).trans h.le
  obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hx
  exact Finset.mem_Icc.mpr ⟨(Finset.mem_filter.1 h1).2.one_lt.le, h2⟩
#print axioms neo_Q24count

theorem neo_Q24filter : ∀ n : ℕ, (∏ p ∈ ((Finset.range (2*n/3+1)).filter Nat.Prime), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) = (∏ p ∈ (Finset.range (2*n/3+1)), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) := by
  intro n
  refine Finset.prod_filter_of_ne fun p _ h => ?_
  contrapose h
  exact neo_Q24noFactor n p h
#print axioms neo_Q24filter

theorem neo_Q24positive : ∀ n : ℕ, 2 < n → 0 < n := by
  intros; omega
#print axioms neo_Q24positive

theorem neo_Q24lower : ∀ n : ℕ, 512 ≤ n → 4^n < n * n.centralBinom := by
  intro n hn; exact Nat.four_pow_lt_mul_centralBinom n (by omega)
#print axioms neo_Q24lower

theorem neo_Q24largePoint : ∀ n p : ℕ, p.Prime → Nat.sqrt (2*n) < p → p ^ n.centralBinom.factorization p ≤ p := by
  intro n p hp hs
  refine (pow_right_mono₀ hp.one_lt.le ?_).trans (pow_one p).le
  exact Nat.factorization_choose_le_one (sqrt_lt'.mp hs)
#print axioms neo_Q24largePoint

theorem neo_Q24range : ∀ n : ℕ, 2 < n → (∀ p : ℕ, p.Prime → n < p → 2*n < p) → n.centralBinom = (∏ p ∈ (Finset.range (2*n/3+1)), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) := by
  intro n n_large no_prime
  refine (Eq.trans ?_ n.prod_pow_factorization_centralBinom).symm
  apply Finset.prod_subset
  · grw [Nat.div_le_self]
  intro x hx h2x
  rw [Finset.mem_range, Nat.lt_succ_iff] at hx h2x
  rw [not_le, div_lt_iff_lt_mul three_pos, mul_comm x] at h2x
  obtain h | h : ¬ x.Prime ∨ x ≤ n := by simpa [imp_iff_not_or, hx.not_gt] using no_prime x
  · exact neo_Q24noFactor n x h
  · rw [factorization_centralBinom_of_two_mul_self_lt_three_mul n_large h h2x, Nat.pow_zero]
#print axioms neo_Q24range

theorem neo_Q24largeProduct : ∀ n : ℕ, (∏ p ∈ (((Finset.range (2*n/3+1)).filter Nat.Prime).filter (fun p => ¬ p ≤ Nat.sqrt (2*n))), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) ≤ 4^(2*n/3) := by
  intro n
  refine le_trans ?_ (primorial_le_four_pow (2*n/3))
  refine (Finset.prod_le_prod fun p hp => (?_ : p ^ n.centralBinom.factorization p ≤ p)).trans ?_
  · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hp
    exact neo_Q24largePoint n p (Finset.mem_filter.1 h1).2 (not_le.1 h2)
  refine Finset.prod_le_prod_of_subset_of_one_le (Finset.filter_subset _ _) ?_
  exact fun p hp _ => (Finset.mem_filter.1 hp).2.one_lt.le
#print axioms neo_Q24largeProduct

theorem neo_Q24smallProduct : ∀ n : ℕ, 2 < n → (∏ p ∈ (((Finset.range (2*n/3+1)).filter Nat.Prime).filter (fun p => p ≤ Nat.sqrt (2*n))), (fun p : ℕ => p ^ (Nat.centralBinom n).factorization p) p) ≤ (2*n)^Nat.sqrt (2*n) := by
  intro n hn
  refine (Finset.prod_le_prod fun p _ => neo_Q24smallPoint n p (neo_Q24positive n hn)).trans ?_
  rw [Finset.prod_const]
  exact pow_right_mono₀ (by omega : 1 ≤ 2*n) (neo_Q24count n)
#print axioms neo_Q24smallProduct

theorem neo_Q24upper : ∀ n : ℕ, 2 < n → (∀ p : ℕ, p.Prime → n < p → 2*n < p) → n.centralBinom ≤ (2*n)^Nat.sqrt (2*n) * 4^(2*n/3) := by
  intro n hn hprime
  rw [neo_Q24range n hn hprime, ← neo_Q24filter n, neo_Q24partition n]
  exact Nat.mul_le_mul (neo_Q24smallProduct n hn) (neo_Q24largeProduct n)
#print axioms neo_Q24upper

theorem neo_Q24large : ∀ n : ℕ, 512 ≤ n → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n hn
  have hlow := neo_Q24lower n hn
  by_contra h
  push Not at h
  have hup := neo_Q24upper n (by omega) (fun p hp hnp => h p hp hnp)
  have hmul := Nat.mul_le_mul_left n hup
  rw [← Nat.mul_assoc] at hmul
  exact (not_lt_of_ge (hmul.trans (neo_Q22 n hn))) hlow
#print axioms neo_Q24large

theorem neo_Q24 : ∀ n : ℕ, n ≠ 0 → ∃ p : ℕ, p.Prime ∧ n < p ∧ p ≤ 2*n := by
  intro n hn
  rcases lt_or_ge n 512 with h | h
  · exact neo_Q23 n hn h
  · exact neo_Q24large n h
#print axioms neo_Q24
