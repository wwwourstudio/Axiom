import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Function.LpSeminorm.Indicator
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Author: Uncle Ted.
Measure-level row-tilt moment lesson for the actual Doob escape route.
It is conditional; the genuine raw Wilson conditional measure and uniform
moments must be supplied separately.
-/
open MeasureTheory Set Filter
open scoped ENNReal
noncomputable section
namespace NeoWilsonRowMoment
variable {X : Type*} [MeasurableSpace X]
variable (r : Measure X) [IsProbabilityMeasure r]
variable (f : X → ℝ)

theorem weighted_cut_square (B : Set X) (hB : MeasurableSet B)
    (hf : MemLp f 2 r) (hn : 0 ≤ᵐ[r] f) :
    (∫ x in B, f x ∂r)^2 ≤ (∫ x, (f x)^2 ∂r) * r.real B := by
  let g : X → ℝ := B.indicator (fun _ => 1)
  have hg : MemLp g 2 r :=
    memLp_indicator_const _ hB.nullMeasurableSet _ (.inr (measure_ne_top _ _))
  have hgn : 0 ≤ᵐ[r] g := .of_forall fun x => by
    by_cases hx : x ∈ B <;> simp [g,hx]
  have h := integral_mul_le_Lp_mul_Lq_of_nonneg Real.HolderConjugate.two_two hn hgn
    (show MemLp f (ENNReal.ofReal 2) r by simpa using hf)
    (show MemLp g (ENNReal.ofReal 2) r by simpa using hg)
  have he : (fun x => f x * g x) = B.indicator f := by
    funext x
    by_cases hx : x ∈ B <;> simp [g,hx]
  have hg2 : (fun x => g x^2) = g := by
    funext x
    by_cases hx : x ∈ B <;> simp [g,hx]
  have hgi : (∫ x, g x ∂r) = r.real B := by
    simp [g, integral_indicator hB, measureReal_def]
  rw [he, integral_indicator hB] at h
  simp only [Real.rpow_two, hg2, hgi, ← Real.sqrt_eq_rpow] at h
  have h0 : 0 ≤ ∫ x in B, f x ∂r := integral_nonneg_of_ae (ae_restrict_of_ae hn)
  have hF : 0 ≤ ∫ x, (f x)^2 ∂r := integral_nonneg fun x => sq_nonneg _
  have hp := pow_le_pow_left₀ h0 h 2
  rw [mul_pow, Real.sq_sqrt hF, Real.sq_sqrt measureReal_nonneg] at hp
  exact hp

/-- The conditional weighted probability of bad configurations is controlled
    by a relative L² moment and an unweighted reference tail. -/
theorem tilted_bad_probability_le (B : Set X) (hB : MeasurableSet B)
    (hf : MemLp f 2 r) (hn : 0 ≤ᵐ[r] f) {M p : ℝ}
    (hmean : 0 < ∫ x, f x ∂r)
    (hM0 : 0 ≤ M) (hp0 : 0 ≤ p)
    (hM : (∫ x, (f x)^2 ∂r) ≤ M*(∫ x, f x ∂r)^2)
    (hp : r.real B ≤ p) :
    (∫ x in B, f x ∂r)/(∫ x, f x ∂r) ≤ Real.sqrt (M*p) := by
  have hsq := weighted_cut_square r f B hB hf hn
  have hprod := mul_le_mul hM hp measureReal_nonneg (mul_nonneg hM0 (sq_nonneg _))
  have h2 : ((∫ x in B, f x ∂r)/(∫ x, f x ∂r))^2 ≤ M*p := by
    rw [div_pow]
    apply (div_le_iff₀ (sq_pos_of_pos hmean)).2
    have hh := hsq.trans hprod
    nlinarith
  have ha : 0 ≤ (∫ x in B, f x ∂r)/(∫ x, f x ∂r) :=
    div_nonneg (integral_nonneg_of_ae (ae_restrict_of_ae hn)) hmean.le
  apply (sq_le_sq₀ ha (Real.sqrt_nonneg _)).mp
  rw [Real.sq_sqrt (mul_nonneg hM0 hp0)]
  exact h2

/-- Positive escape constant when the relative moment times the raw tail
    stays strictly below one. -/
theorem positive_escape_constant {M p : ℝ} (hM : 0 ≤ M) (hp : 0 ≤ p)
    (hsmall : M*p < 1) : 0 < 1-Real.sqrt (M*p) := by
  have hsq := Real.sq_sqrt (mul_nonneg hM hp)
  have h0 := Real.sqrt_nonneg (M*p)
  nlinarith

#print axioms weighted_cut_square
#print axioms tilted_bad_probability_le
#print axioms positive_escape_constant
end NeoWilsonRowMoment

