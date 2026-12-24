import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.Convex.SpecificFunctions.Deriv
import Mathlib.Data.Nat.Sqrt
import Mathlib.Data.Nat.Choose.Factorization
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
