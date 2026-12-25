import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! Author: Uncle Ted.
Spectral/correlation curriculum: exact nonnegative finite spectral mixtures.
These lemmas are not the Wilson correlation estimate or a Yang–Mills gap.
Only autocovariance/positive spectral weights are used; cancellation in
signed cross-correlations cannot justify a spectral lower edge. -/
open Filter Topology
open scoped BigOperators
namespace NeoYMSpectralCurriculum

/-- A positive spectral coefficient cannot hide a slower geometric rate
behind an arbitrary finite prefactor, provided the bound holds for all n. -/
theorem one_mode_rate {w eig r C : ℝ} (hw : 0 < w) (hr : 0 ≤ r)
    (h : ∀ n : ℕ, w * eig^n ≤ C * r^n) : eig ≤ r := by
  by_contra! hlt
  have heig : 0 < eig := hr.trans_lt hlt
  have hratio : r / eig < 1 := (div_lt_one heig).mpr hlt
  have hlim := tendsto_pow_atTop_nhds_zero_of_lt_one (div_nonneg hr heig.le) hratio
  have hlimC : Tendsto (fun n : ℕ => C * (r / eig)^n) atTop (𝓝 0) := by
    simpa using tendsto_const_nhds.mul hlim
  have hlo (n : ℕ) : w ≤ C * (r / eig)^n := by
    rw [div_pow, ← mul_div_assoc]
    exact (le_div_iff₀ (pow_pos heig n)).mpr (h n)
  exact hw.not_ge (le_of_tendsto_of_tendsto tendsto_const_nhds hlimC (Eventually.of_forall hlo))

theorem one_mode_eventual_rate {w eig r C : ℝ} (hw : 0 < w) (hr : 0 ≤ r)
    (h : ∀ᶠ n : ℕ in atTop, w * eig^n ≤ C * r^n) : eig ≤ r := by
  by_contra! hlt
  have heig : 0 < eig := hr.trans_lt hlt
  have hratio : r / eig < 1 := (div_lt_one heig).mpr hlt
  have hlim := tendsto_pow_atTop_nhds_zero_of_lt_one (div_nonneg hr heig.le) hratio
  have hlimC : Tendsto (fun n : ℕ => C * (r / eig)^n) atTop (𝓝 0) := by
    simpa using tendsto_const_nhds.mul hlim
  have hlo : ∀ᶠ n : ℕ in atTop, w ≤ C * (r / eig)^n := by
    filter_upwards [h] with n hn
    rw [div_pow, ← mul_div_assoc]
    exact (le_div_iff₀ (pow_pos heig n)).mpr hn
  exact hw.not_ge (le_of_tendsto_of_tendsto tendsto_const_nhds hlimC hlo)

/-- Every positive-weight eigencomponent inherits a common covariance
decay envelope; no assumption that every eigencomponent has positive weight. -/
theorem finite_power_mixture_rate {I : Type*} [Fintype I]
    (w eig : I → ℝ) (r C : ℝ) (hw : ∀ i, 0 ≤ w i)
    (heig : ∀ i, 0 ≤ eig i) (hr : 0 ≤ r)
    (h : ∀ n : ℕ, (∑ i, w i * (eig i)^n) ≤ C * r^n) :
    ∀ i, 0 < w i → eig i ≤ r := by
  classical
  intro i hi
  apply one_mode_rate hi hr
  intro n
  exact (Finset.single_le_sum (f := fun j => w j * (eig j)^n)
    (fun j _ => mul_nonneg (hw j) (pow_nonneg (heig j) _))
    (Finset.mem_univ i)).trans (h n)

/-- Converse: total spectral weight is a valid prefactor. -/
theorem finite_power_mixture_envelope {I : Type*} [Fintype I]
    (w eig : I → ℝ) (r : ℝ) (hw : ∀ i, 0 ≤ w i)
    (heig : ∀ i, 0 ≤ eig i) (_hr : 0 ≤ r)
    (h : ∀ i, 0 < w i → eig i ≤ r) (n : ℕ) :
    (∑ i, w i * (eig i)^n) ≤ (∑ i, w i) * r^n := by
  classical
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i _
  by_cases hz : w i = 0
  · simp [hz]
  · exact mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (heig i) (h i (lt_of_le_of_ne (hw i) (Ne.symm hz))) n) (hw i)

/-- Equivalent finite transfer spectral criterion, exact all-time decay. -/
theorem finite_power_mixture_iff {I : Type*} [Fintype I]
    (w eig : I → ℝ) (r : ℝ) (hw : ∀ i, 0 ≤ w i)
    (heig : ∀ i, 0 ≤ eig i) (hr : 0 ≤ r) :
    (∃ C : ℝ, ∀ n : ℕ, (∑ i, w i * (eig i)^n) ≤ C * r^n) ↔
    (∀ i, 0 < w i → eig i ≤ r) := by
  constructor
  · rintro ⟨C, h⟩
    exact finite_power_mixture_rate w eig r C hw heig hr h
  · intro h
    exact ⟨∑ i, w i, finite_power_mixture_envelope w eig r hw heig hr h⟩

/-- Euclidean physical-time 2na autocovariances and nonnegative spectral
weights: a common exponential mass rate excludes all visible lower energies. -/
theorem finite_energy_covariance_iff {I : Type*} [Fintype I]
    (w E : I → ℝ) (a m : ℝ) (ha : 0 < a) (hw : ∀ i, 0 ≤ w i) :
    (∃ C : ℝ, ∀ n : ℕ,
      (∑ i, w i * Real.exp ((n:ℝ) * (-(2*a*E i)))) ≤
        C * Real.exp ((n:ℝ) * (-(2*a*m)))) ↔
    (∀ i, 0 < w i → m ≤ E i) := by
  simp only [Real.exp_natCast_mul]
  rw [finite_power_mixture_iff w (fun i => Real.exp (-(2*a*E i)))
    (Real.exp (-(2*a*m))) hw (fun _ => (Real.exp_pos _).le) (Real.exp_pos _).le]
  constructor
  · intro h i hi
    have he := Real.exp_le_exp.mp (h i hi)
    by_contra! hn
    have hh := mul_pos (show 0 < 2*a by positivity) (sub_pos.mpr hn)
    nlinarith
  · intro h i hi
    apply Real.exp_le_exp.mpr
    have hh := mul_nonneg (show 0 ≤ 2*a by positivity) (sub_nonneg.mpr (h i hi))
    nlinarith

#print axioms one_mode_eventual_rate
#print axioms one_mode_rate
#print axioms finite_power_mixture_rate
#print axioms finite_power_mixture_envelope
#print axioms finite_power_mixture_iff
#print axioms finite_energy_covariance_iff
end NeoYMSpectralCurriculum

