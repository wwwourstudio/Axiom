import CoarseProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
Author: Uncle Ted.
Representative exact conditional W3 lesson forms. The actual physical
stationary cell approximate tensorization is not asserted.
-/
open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal BigOperators
noncomputable section
namespace NeoWilsonW3Atoms

section ActualCell
variable {X I : Type*} {exterior : MeasurableSpace X} [ambient : MeasurableSpace X] [Fintype I]
variable {μ : Measure X} [IsProbabilityMeasure μ]
variable (C : YM.Variance.Cells μ I)

omit [Fintype I] [IsProbabilityMeasure μ] in
theorem actual_cell_law (i : I) (A : Set X) :
    C.law i A = (μ (C.cell i))⁻¹ * μ (C.cell i ∩ A) := by
  exact ProbabilityTheory.cond_apply (C.meas i) μ A

omit [Fintype I] in
theorem actual_cell_support (i : I) : C.law i (C.cell i) = 1 := by
  unfold YM.Variance.Cells.law
  exact ProbabilityTheory.cond_apply_self (C.pos i).ne' (measure_ne_top _ _)

omit [Fintype I] in

theorem actual_cell_total_variance (hle : exterior ≤ ambient)
    (i : I) (f : X → ℝ) (hf : MemLp f 2 (C.law i)) :
    YM.Variance.variance (C.law i) f =
      (∫ x, YM.Variance.conditionalVariance (C.law i) exterior f x ∂C.law i) +
      YM.Variance.variance (C.law i) ((C.law i)[f | exterior]) := by
  exact YM.Variance.total_variance hle hf

end ActualCell

/-- Finite two-sample representative of the actual conditional-fiber identity. -/
theorem binary_fiber_variance (p q u v : ℝ) (h : p+q=1) :
    p*u^2+q*v^2-(p*u+q*v)^2 = p*q*(u-v)^2 := by
  rw [show q=1-p by linarith]
  ring

/-- Bayes normalization cancellation with explicit positive conditional masses. -/
theorem conditioning_ratio_cancel (c d n : ℝ) (hc : 0<c) (hd : 0<d) :
    (n/c)/(d/c) = n/d := by
  field_simp

section MeasureOrder
variable {X : Type*} [MeasurableSpace X]
variable (m ν : Measure X)

/-- A nonnegative actual residual integrand can be transported by genuine
    measure domination; no model-specific density bound is assumed proved. -/
theorem residual_integral_upper (g : X → ℝ) {b : ℝ} (hb : 0 ≤ b)
    (hdom : m ≤ ENNReal.ofReal b • ν)
    (hgn : 0 ≤ᵐ[ENNReal.ofReal b • ν] g)
    (hg : Integrable g (ENNReal.ofReal b • ν)) :
    (∫ x,g x ∂m) ≤ b*(∫ x,g x ∂ν) := by
  have h := integral_mono_measure hdom hgn hg
  rw [integral_smul_measure, ENNReal.toReal_ofReal hb, smul_eq_mul] at h
  exact h
end MeasureOrder

/-- Correct direction to transport AT through two-sided conditional
    density comparison after the individual residual infima are bounded. -/
theorem atomization_constant_compare {J : Type*} [Fintype J]
    (Rn Rm : J → ℝ) {Vn Vm a b c : ℝ}
    (ha : 0<a) (hb : 0≤b) (hc : 0≤c)
    (hv : Vm ≤ b*Vn) (hAT : Vn ≤ c*(∑ j,Rn j))
    (hres : ∀ j, a*Rn j ≤ Rm j) :
    Vm ≤ (b/a*c)*(∑ j,Rm j) := by
  have hs : a*(∑ j,Rn j) ≤ ∑ j,Rm j := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun j _ => hres j
  have hquot : (∑ j,Rn j) ≤ (∑ j,Rm j)/a := by
    apply (le_div_iff₀ ha).2
    simpa [mul_comm] using hs
  calc
    _ ≤ b*Vn := hv
    _ ≤ b*(c*(∑ j,Rn j)) := mul_le_mul_of_nonneg_left hAT hb
    _ ≤ b*(c*((∑ j,Rm j)/a)) := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hquot hc) hb
    _ = _ := by ring

/-- Actual conditional projection sweep norm contraction and telescoping
    implies this scalar closure; contraction itself remains a physical input. -/
theorem block_residual_sweep_closure {J : Type*} [Fintype J]
    (r : J → ℝ) {N ρ : ℝ} (hN : 0≤N) (hρ : ρ<1)
    (ht : (1-ρ)*N ≤ ∑ j,r j) :
    (1-ρ)^2*N^2 ≤ (Fintype.card J : ℝ)*(∑ j,(r j)^2) := by
  have hz : 0≤(1-ρ)*N := mul_nonneg (by linarith) hN
  have hs := pow_le_pow_left₀ hz ht 2
  have hcs := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun _ : J => (1:ℝ)) r
  simp only [one_mul,one_pow,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one] at hcs
  rw [mul_pow] at hs
  exact hs.trans hcs

theorem uniform_sweep_constant {l L ρ R : ℝ}
    (hl : 0≤l) (hL : l≤L) (hρ : ρ≤R) (hR : R<1) :
    l/(1-ρ)^2 ≤ L/(1-R)^2 := by
  have hden : 0<(1-R)^2 := sq_pos_of_pos (by linarith)
  have hd : (1-R)^2 ≤ (1-ρ)^2 := by
    apply pow_le_pow_left₀ (by linarith)
    linarith
  exact (div_le_div_of_nonneg_left hl hden hd).trans
    (div_le_div_of_nonneg_right hL hden.le)

/-- Exact arithmetic for the full-support correlated-bit obstruction:
    variance 4(1-δ), sum of the two conditional residuals 8δ(1-δ).
    This is not a Wilson example. -/
theorem correlated_bit_AT_ratio (δ : ℝ) (hδ : 0<δ) (hδ1 : δ<1) :
    (4*(1-δ))/(8*δ*(1-δ)) = 1/(2*δ) := by
  have h : 1-δ ≠ 0 := by linarith
  field_simp
  norm_num

#print axioms actual_cell_law
#print axioms actual_cell_support
#print axioms actual_cell_total_variance
#print axioms binary_fiber_variance
#print axioms conditioning_ratio_cancel
#print axioms residual_integral_upper
#print axioms atomization_constant_compare
#print axioms block_residual_sweep_closure
#print axioms uniform_sweep_constant
#print axioms correlated_bit_AT_ratio
end NeoWilsonW3Atoms

