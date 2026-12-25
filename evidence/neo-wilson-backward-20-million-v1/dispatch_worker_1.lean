import CoarseProjection
import DoobKernel
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.Fin
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Topology.Order.OrderClosed
import PlaquetteAction

/-! Author: Uncle Ted.
Structural training templates. These are local algebra and finite-sum
building blocks, not held-out exam questions or a physical Wilson estimate. -/
open scoped BigOperators
namespace YMTransfer.Training

-- ORDER_SPLIT_MIN + LINEAR_ARITH
theorem reciprocal_floor (v u L : ℝ)
    (hvu : v ≤ L*u) (huv : u ≤ L*v) :
    u+v ≤ (1+L)*min u v := by
  by_cases huv' : u ≤ v
  · rw [min_eq_left huv']
    nlinarith
  · rw [min_eq_right (le_of_not_ge huv')]
    nlinarith

-- FINITE_SUM_MONOTONE + SUM_ADD + SCALAR_FACTOR
theorem restricted_mass_floor {Z : Type*} [Fintype Z]
    (L s : ℝ) (v u : Z → ℝ)
    (hstay₂ : s ≤ ∑ z, v z)
    (hstay₁ : s ≤ ∑ z, u z)
    (hratio₂ : ∀ z, v z ≤ L*u z)
    (hratio₁ : ∀ z, u z ≤ L*v z) :
    2*s ≤ (1+L)*(∑ z, min (u z) (v z)) := by
  calc
    _ ≤ (∑ z, u z)+(∑ z, v z) := by linarith
    _ = ∑ z, (u z + v z) := by rw [Finset.sum_add_distrib]
    _ ≤ ∑ z, (1+L)*min (u z) (v z) :=
      Finset.sum_le_sum fun z _ => reciprocal_floor (v z) (u z) L (hratio₂ z) (hratio₁ z)
    _ = _ := by rw [Finset.mul_sum]

-- ZERO_MASS + SINGLE_LE_SUM
theorem zero_loading {Z : Type*} [Fintype Z]
    (z : Z) (m : Z → ℝ)
    (hs : (∑ j, m j) = 0) (hm : ∀ j, 0 ≤ m j) :
    m z = 0 := by
  have h : m z ≤ ∑ j, m j :=
    Finset.single_le_sum (fun j _ => hm j) (Finset.mem_univ z)
  rw [hs] at h
  exact le_antisymm h (hm z)

-- POSITIVE_DENOMINATORS + CROSS_PRODUCT + NONNEG_MULTIPLIER
theorem ratio_payload_bound (cap mass α total payload : ℝ)
    (hmass : 0 ≤ mass) (hcap : 0 ≤ cap)
    (hα : 0 < α) (hαtotal : α ≤ total)
    (hp : payload ≤ cap) :
    mass*(payload/total) ≤ mass*(cap/α) := by
  have htotal : 0 < total := hα.trans_le hαtotal
  have hcross : payload*α ≤ cap*total :=
    (mul_le_mul_of_nonneg_right hp hα.le).trans
      (mul_le_mul_of_nonneg_left hαtotal hcap)
  exact mul_le_mul_of_nonneg_left ((div_le_div_iff₀ htotal hα).2 hcross) hmass

-- FINITE_SUM_MONOTONE + NONNEG_MULTIPLIER + SCALAR_FACTOR
theorem edge_weight_budget {E : Type*} [Fintype E]
    (load weight budget : E → ℝ) (C : ℝ)
    (hw : ∀ e, 0 ≤ weight e)
    (hcap : ∀ e, load e ≤ C * budget e) :
    (∑ e, weight e * load e) ≤ C*(∑ e, weight e * budget e) := by
  calc
    _ ≤ ∑ e, weight e*(C*budget e) :=
      Finset.sum_le_sum fun e _ => mul_le_mul_of_nonneg_left (hcap e) (hw e)
    _ = _ := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro e _
      ring

-- FINITE_SUM_MONOTONE + SQUARE_NONNEG + LINEAR_ARITH
theorem weighted_midpoint_budget {Z : Type*} [Fintype Z]
    (right mid left weight : Z → ℝ)
    (hw : ∀ z, 0 ≤ weight z) :
    (∑ z, weight z*(left z-right z)^2) ≤
      2*(∑ z, weight z*((left z-mid z)^2+(mid z-right z)^2)) := by
  calc
    _ ≤ ∑ z, weight z*(2*((left z-mid z)^2+(mid z-right z)^2)) := by
      apply Finset.sum_le_sum
      intro z _
      apply mul_le_mul_of_nonneg_left _ (hw z)
      nlinarith [sq_nonneg (left z+right z-2*mid z)]
    _ = _ := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro z _
      ring

end YMTransfer.Training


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

end NeoYMSpectralCurriculum


/-!
Author: Uncle Ted.
Actual archived Wilson reference Doob row and projected-cell escape formula.
The missing physical lower bound is left explicit; these are conditional
deductions on the original kernel, not a synthetic replacement.
-/
open MeasureTheory ProbabilityTheory Set Filter
open scoped ProbabilityTheory ENNReal BigOperators
noncomputable section
namespace NeoWilsonDoobEscape

section Projected
variable {X I : Type*} [MeasurableSpace X] [Fintype I] [DecidableEq I]
variable {π : Measure X} [IsProbabilityMeasure π]
variable (C : YM.Variance.Cells π I) (K : Kernel X X) [IsMarkovKernel K]

/-- Actual set of configurations belonging to selected matching cells. -/
def cellUnion (G : Finset I) : Set X := C.label ⁻¹' (G : Set I)

omit [Fintype I] [DecidableEq I] [IsProbabilityMeasure π] in
theorem cellUnion_measurable (G : Finset I) : MeasurableSet (cellUnion C G) := by
  unfold cellUnion
  rw [C.label_preimage]
  exact G.measurableSet_biUnion fun i _ => C.meas i

omit [Fintype I] [DecidableEq I] in
/-- Exact archive projected mass-flow formula with no division by a point mass. -/
theorem projected_row_mass (i : I) (G : Finset I) :
    C.mass i * (∑ j ∈ G, C.projected K i j) =
      (π ⊗ₘ K).real (C.cell i ×ˢ cellUnion C G) := by
  have h := C.union_flow K ({i} : Finset I) G
  simp only [Finset.coe_singleton, C.label_fiber, Finset.sum_singleton, ← Finset.mul_sum] at h
  exact h.symm

omit [Fintype I] [DecidableEq I] in
/-- Disintegrate the true edge law over the positive-mass conditioning cell. -/
theorem projected_row_disintegration (i : I) (G : Finset I) :
    (∑ j ∈ G, C.projected K i j) =
      (∫⁻ x in C.cell i, K x (cellUnion C G) ∂π).toReal / C.mass i := by
  have h := projected_row_mass C K i G
  unfold Measure.real at h
  rw [Measure.compProd_apply_prod (C.meas i) (cellUnion_measurable C G)] at h
  apply (eq_div_iff (C.mass_pos i).ne').2
  linarith [mul_comm (C.mass i) (∑ j ∈ G, C.projected K i j)]

omit [Fintype I] [DecidableEq I] in
/-- The weakest convenient input is the conditional integrated row bound;
    no lower bound on individual fine states is necessary. -/
theorem projected_escape_of_integrated_bound (i : I) (G : Finset I) {ε : ℝ}
    (hε : 0 ≤ ε)
    (h : ENNReal.ofReal ε * π (C.cell i) ≤
      ∫⁻ x in C.cell i, K x (cellUnion C G) ∂π) :
    ε ≤ ∑ j ∈ G, C.projected K i j := by
  rw [← Measure.compProd_apply_prod (C.meas i) (cellUnion_measurable C G)] at h
  have hr := ENNReal.toReal_mono (measure_ne_top (π ⊗ₘ K) _) h
  rw [ENNReal.toReal_mul, ENNReal.toReal_ofReal hε] at hr
  change ε * C.mass i ≤ (π ⊗ₘ K).real (C.cell i ×ˢ cellUnion C G) at hr
  rw [← projected_row_mass C K i G] at hr
  exact le_of_mul_le_mul_right (by simpa [mul_comm] using hr) (C.mass_pos i)

omit [Fintype I] [DecidableEq I] in
theorem projected_escape_of_ae_bound (i : I) (G : Finset I) {ε : ℝ}
    (hε : 0 ≤ ε)
    (h : ∀ᵐ x ∂π.restrict (C.cell i), ENNReal.ofReal ε ≤ K x (cellUnion C G)) :
    ε ≤ ∑ j ∈ G, C.projected K i j := by
  apply projected_escape_of_integrated_bound C K i G hε
  calc
    _ = ∫⁻ _ in C.cell i, ENNReal.ofReal ε ∂π := by rw [lintegral_const, Measure.restrict_apply_univ]
    _ ≤ _ := lintegral_mono_ae h

end Projected

section Doob
variable {X I : Type*} [MeasurableSpace X] [Fintype I] [DecidableEq I]
variable (μ : Measure X) [IsProbabilityMeasure μ]
variable (Ω : X → ℝ) (k : X × X → ℝ)
variable (hΩ : Measurable Ω) (hk : Measurable k)
variable [IsProbabilityMeasure (YM.Doob.law μ Ω)]

/-- Actual destination-ground-state-weighted Wilson row measure. -/
def weightedRow (x : X) (D : Set X) : ℝ≥0∞ :=
  ∫⁻ y in D, ENNReal.ofReal (Ω y * k (x,y)) ∂μ

omit [IsProbabilityMeasure μ] [IsProbabilityMeasure (YM.Doob.law μ Ω)] in
include hΩ hk in
/-- The source-state Ω(x) cancels in ratios within a row. The destination
    Ω(y) remains, so gauge invariance/strict positivity alone is insufficient. -/
theorem doob_weighted_row_identity (x : X) (D : Set X) (hx : 0 < Ω x) :
    (∫⁻ y in D, YM.Doob.transitionDensity Ω k x y ∂μ) =
      ENNReal.ofReal (1 / Ω x) * weightedRow μ Ω k x D := by
  have hm : Measurable (fun y => ENNReal.ofReal (Ω y * k (x,y))) :=
    (hΩ.mul (hk.comp measurable_prodMk_left)).ennreal_ofReal
  unfold weightedRow
  rw [← lintegral_const_mul _ hm]
  apply lintegral_congr
  intro y
  rw [YM.Doob.transitionDensity, ← ENNReal.ofReal_mul (by positivity : 0 ≤ 1 / Ω x)]
  congr 1
  ring

omit [IsProbabilityMeasure μ] [IsProbabilityMeasure (YM.Doob.law μ Ω)] in
include hΩ hk in
/-- A destination-weighted relative-row lower bound implies the original
    Doob row probability lower bound, with source amplitude cancelled. -/
theorem doob_escape_of_relative_weighted_row (x : X) (D : Set X) (hx : 0 < Ω x)
    (hnorm : (∫⁻ y, YM.Doob.transitionDensity Ω k x y ∂μ) = 1)
    (e : ℝ≥0∞)
    (hrel : e * weightedRow μ Ω k x Set.univ ≤ weightedRow μ Ω k x D) :
    e ≤ ∫⁻ y in D, YM.Doob.transitionDensity Ω k x y ∂μ := by
  have htot := doob_weighted_row_identity μ Ω k hΩ hk x Set.univ hx
  rw [Measure.restrict_univ, hnorm] at htot
  calc
    e = e * 1 := by simp
    _ = e * (ENNReal.ofReal (1 / Ω x) * weightedRow μ Ω k x Set.univ) := by rw [← htot]
    _ = ENNReal.ofReal (1 / Ω x) * (e * weightedRow μ Ω k x Set.univ) := by ac_rfl
    _ ≤ ENNReal.ofReal (1 / Ω x) * weightedRow μ Ω k x D := by gcongr
    _ = _ := (doob_weighted_row_identity μ Ω k hΩ hk x D hx).symm

variable (rows : ∀ᵐ x ∂μ, (∫⁻ y, YM.Doob.transitionDensity Ω k x y ∂μ) = 1)
variable (pos : ∀ᵐ x ∂μ, 0 < Ω x)
variable (C : YM.Variance.Cells (YM.Doob.law μ Ω) I)

omit [Fintype I] [DecidableEq I] in
include rows pos in
/-- Exact source Doob edge density / stationary cell mass ratio. -/
theorem projected_doob_edge_ratio (i : I) (G : Finset I) :
    (∑ j ∈ G, C.projected (YM.Doob.transition μ Ω k hΩ hk) i j) =
      (((μ.prod μ).withDensity (YM.Doob.edgeDensity Ω k)).real
        (C.cell i ×ˢ cellUnion C G)) / C.mass i := by
  have h := projected_row_mass C (YM.Doob.transition μ Ω k hΩ hk) i G
  rw [YM.Doob.transition_edge μ Ω k hΩ hk rows pos] at h
  apply (eq_div_iff (C.mass_pos i).ne').2
  linarith [mul_comm (C.mass i) (∑ j ∈ G, C.projected (YM.Doob.transition μ Ω k hΩ hk) i j)]

omit [Fintype I] [DecidableEq I] in
include rows in
/-- Actual cell-averaged Doob row: the fallback rows are a.e. irrelevant
    under the vacuum law because it is absolutely continuous to base Haar. -/
theorem projected_doob_disintegration (i : I) (G : Finset I) :
    (∑ j ∈ G, C.projected (YM.Doob.transition μ Ω k hΩ hk) i j) =
      (∫⁻ x in C.cell i, ∫⁻ y in cellUnion C G,
        YM.Doob.transitionDensity Ω k x y ∂μ ∂YM.Doob.law μ Ω).toReal / C.mass i := by
  rw [projected_row_disintegration C (YM.Doob.transition μ Ω k hΩ hk) i G]
  congr 2
  apply lintegral_congr_ae
  have h := (YM.Doob.law_ac μ Ω).ae_le (YM.Doob.transition_ae μ Ω k hΩ hk rows)
  filter_upwards [ae_restrict_of_ae h] with x hx
  rw [hx, withDensity_apply _ (cellUnion_measurable C G)]

omit [Fintype I] [DecidableEq I] in
include rows pos in
/-- Physical sufficient condition as an actual source row inequality,
    allowing any regulator-dependent good-cell set G. -/
theorem projected_doob_escape_of_relative_rows (i : I) (G : Finset I) {ε : ℝ}
    (hε : 0 ≤ ε)
    (hrel : ∀ᵐ x ∂(YM.Doob.law μ Ω).restrict (C.cell i),
      ENNReal.ofReal ε * weightedRow μ Ω k x Set.univ ≤
        weightedRow μ Ω k x (cellUnion C G)) :
    ε ≤ ∑ j ∈ G, C.projected (YM.Doob.transition μ Ω k hΩ hk) i j := by
  apply projected_escape_of_ae_bound C (YM.Doob.transition μ Ω k hΩ hk) i G hε
  have hrow := (YM.Doob.law_ac μ Ω).ae_le rows
  have hpos := (YM.Doob.law_ac μ Ω).ae_le pos
  have hae := (YM.Doob.law_ac μ Ω).ae_le (YM.Doob.transition_ae μ Ω k hΩ hk rows)
  filter_upwards [ae_restrict_of_ae hrow, ae_restrict_of_ae hpos, ae_restrict_of_ae hae, hrel]
    with x hn hp ht hr
  rw [ht, withDensity_apply _ (cellUnion_measurable C G)]
  exact doob_escape_of_relative_weighted_row μ Ω k hΩ hk x (cellUnion C G) hp hn _ hr

end Doob

section DefectThreshold
variable {I : Type*} [Fintype I] [DecidableEq I]

/-- Cells with bounded nonnegative defect fraction; not the vanishingly rare
    event that every plaquette is good. -/
def goodCells (d : I → ℝ) (s : ℝ) : Finset I :=
  Finset.univ.filter fun j => d j ≤ s

/-- Finite probability Markov inequality in the actual cell weights. -/
theorem defect_threshold_mass (w d : I → ℝ) (s u : ℝ)
    (hw : ∀ j, 0 ≤ w j) (hn : ∑ j, w j = 1)
    (hd : ∀ j, 0 ≤ d j) (hs : 0 < s)
    (hu : ∑ j, w j * d j ≤ u) :
    1-u/s ≤ ∑ j ∈ goodCells d s, w j := by
  classical
  let G := goodCells d s
  have hsplit : (∑ j ∈ G, w j)+(∑ j ∈ Gᶜ, w j) = 1 := by
    rw [Finset.sum_add_sum_compl, hn]
  have hbad : s*(∑ j ∈ Gᶜ, w j) ≤ ∑ j, w j*d j := by
    rw [Finset.mul_sum]
    calc
      _ ≤ ∑ j ∈ Gᶜ, w j*d j := by
        apply Finset.sum_le_sum
        intro j hj
        have hjs : s < d j := by
          simpa [G,goodCells] using hj
        rw [mul_comm s]
        exact mul_le_mul_of_nonneg_left hjs.le (hw j)
      _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun j _ _ =>
        mul_nonneg (hw j) (hd j)
  have hdiv : (∑ j ∈ Gᶜ, w j) ≤ u/s := by
    apply (le_div_iff₀ hs).2
    simpa only [mul_comm s] using hbad.trans hu
  change 1-u/s ≤ ∑ j ∈ G, w j
  linarith

variable {X : Type*} [MeasurableSpace X] {π : Measure X} [IsProbabilityMeasure π]
variable (C : YM.Variance.Cells π I)

/-- Uniform expected defect density controls the stationary mass of a
    threshold good region, conditional on the genuine regulated measure. -/
theorem stationary_good_mass_of_defect (d : I → ℝ) (s r : ℝ)
    (hd : ∀ j, 0 ≤ d j) (hs : 0 < s) (hr : ∑ j, C.mass j * d j ≤ r) :
    1-r/s ≤ ∑ j ∈ goodCells d s, C.mass j :=
  defect_threshold_mass C.mass d s r (fun j => (C.mass_pos j).le) C.mass_sum hd hs hr

/-- An exact conditional expected-defect estimate for the actual projected
    row supplies the bad-cell escape premise, not just a marginal rarity. -/
theorem projected_escape_of_defect (K : Kernel X X) [IsMarkovKernel K]
    (symm : (π ⊗ₘ K).map Prod.swap = π ⊗ₘ K)
    (i : I) (d : I → ℝ) (s u : ℝ)
    (hd : ∀ j, 0 ≤ d j) (hs : 0 < s)
    (hu : ∑ j, C.projected K i j * d j ≤ u) :
    1-u/s ≤ ∑ j ∈ goodCells d s, C.projected K i j := by
  have hp := C.projected_reversible K symm
  exact defect_threshold_mass (C.projected K i) d s u (hp.nonneg i) (hp.rows i) hd hs hu

end DefectThreshold

section Gauge
open YM.Wilson YM.Blocking
variable {G V X E I : Type*} [Group G] [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [FiniteDimensional ℂ V] [Fintype I]
    (ρ : G →* (V ≃ₗᵢ[ℂ] V)) (s t : E → X)
    (base : I → X) (loops : ∀ i : I, Path (bothDirections s t) (base i) (base i))

/-- Number of low-trace Wilson plaquettes divided by number of plaquettes.
    Threshold choice and link to physical controlled patches remain open. -/
def lowTraceFraction (cut : ℝ) (U : E → G) : ℝ :=
    (∑ i, if plaquetteTrace ρ s t base loops U i false < cut then (1 : ℝ) else 0) /
      (Fintype.card I : ℝ)

/-- Exact trace conjugacy makes this genuine Wilson defect fraction gauge
    invariant. A gauge transform of a bad configuration cannot make it good. -/
theorem lowTraceFraction_gauge_invariant (cut : ℝ) (g : X → G) (U : E → G) :
    lowTraceFraction ρ s t base loops cut (fun e => g (s e) * U e * (g (t e))⁻¹) =
      lowTraceFraction ρ s t base loops cut U := by
  unfold lowTraceFraction
  simp only [plaquette_trace_eq, closed_loop_gauge, character_conjugate]

theorem gauge_does_not_escape_bad_fraction (cut threshold : ℝ) (g : X → G) (U : E → G)
    (hb : threshold < lowTraceFraction ρ s t base loops cut U) :
    threshold < lowTraceFraction ρ s t base loops cut (fun e => g (s e) * U e * (g (t e))⁻¹) := by
  rw [lowTraceFraction_gauge_invariant]
  exact hb

end Gauge


end NeoWilsonDoobEscape


/-! Author: Uncle Ted.
Finite scalar atoms for block influence and TV mixed-oscillation comparison.
No assertion about actual Wilson measures is made. -/
namespace YMTransfer.Influence

theorem likelihood_envelope (l h x : ℝ)
    (hl : l ≤ 1) (hh : 1 ≤ h) (hlx : l ≤ x) (hxh : x ≤ h) :
    max 0 (x-1)*(h-l) ≤ (h-1)*(x-l) := by
  by_cases hx : x ≤ 1
  · rw [max_eq_left (show x-1 ≤ 0 by linarith), zero_mul]
    exact mul_nonneg (sub_nonneg.mpr hh) (sub_nonneg.mpr hlx)
  · rw [max_eq_right (show 0 ≤ x-1 by linarith)]
    nlinarith [mul_nonneg (sub_nonneg.mpr hl) (sub_nonneg.mpr hxh)]

theorem likelihood_ratio_tv_bound (l h r : ℝ)
    (hl : 0 < l) (hl1 : l ≤ 1) (hh : 1 ≤ h) (hlh : l < h)
    (hr : 1 < r) (hratio : h ≤ r^2*l) :
    (1-l)*(h-1)/(h-l) ≤ (r-1)/(r+1) := by
  have hwidth : l < r^2*l := hlh.trans_le hratio
  have hcross : (h-1)*(r^2*l-l) ≤ (r^2*l-1)*(h-l) := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hl1) (sub_nonneg.mpr hratio)]
  have hmono := (div_le_div_iff₀ (sub_pos.mpr hlh) (sub_pos.mpr hwidth)).2 hcross
  calc
    _ = (1-l)*((h-1)/(h-l)) := by ring
    _ ≤ (1-l)*((r^2*l-1)/(r^2*l-l)) :=
      mul_le_mul_of_nonneg_left hmono (sub_nonneg.mpr hl1)
    _ = (1-l)*(r^2*l-1)/(r^2*l-l) := by ring
    _ ≤ (r-1)/(r+1) := by
      apply (div_le_div_iff₀ (sub_pos.mpr hwidth) (by linarith : 0 < r+1)).2
      nlinarith [mul_nonneg (by linarith : 0 ≤ r+1) (sq_nonneg (r*l-1))]

theorem block_weighted_elimination (a b p D : ℝ) (ha : a < 1)
    (h : p ≤ a*p+b*D) :
    p ≤ (b/(1-a))*D := by
  calc
    _ ≤ (b*D)/(1-a) := (le_div_iff₀ (by linarith : 0 < 1-a)).2 (by nlinarith)
    _ = _ := by ring

theorem two_projection_variance (F2 U2 V2 UV2 ρ : ℝ)
    (hF : 0 ≤ F2) (hU : 0 ≤ U2) (hV : 0 ≤ V2) (hρ : 0 ≤ ρ)
    (hUV : UV2 ≤ (1+ρ)*(U2+V2))
    (hcs : (U2+V2)^2 ≤ F2*UV2) :
    (1-ρ)*F2 ≤ 2*F2-U2-V2 := by
  by_cases hz : U2+V2 = 0
  · nlinarith [mul_nonneg hρ hF]
  · have hp : 0 < U2+V2 :=
      lt_of_le_of_ne (add_nonneg hU hV) (Ne.symm hz)
    have hprod : (U2+V2)*(U2+V2) ≤ ((1+ρ)*F2)*(U2+V2) := by
      nlinarith [mul_le_mul_of_nonneg_left hUV hF]
    have hsum : U2+V2 ≤ (1+ρ)*F2 := by
      by_contra! hh
      exact (not_lt_of_ge hprod) (mul_lt_mul_of_pos_right hh hp)
    nlinarith

theorem min_sq_le_product (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (min a b)^2 ≤ a*b := by
  by_cases h : a ≤ b
  · rw [min_eq_left h]
    nlinarith [mul_le_mul_of_nonneg_left h ha]
  · have h' : b ≤ a := le_of_not_ge h
    rw [min_eq_right h']
    nlinarith [mul_le_mul_of_nonneg_right h' hb]

end YMTransfer.Influence

open MeasureTheory ProbabilityTheory Set Filter Topology
open scoped BigOperators ProbabilityTheory ENNReal
noncomputable section
set_option linter.unusedSectionVars false
set_option maxHeartbeats 180000
def AM {I:Type*}(m:I→ℝ)(i:I):ℝ:=m i
def AF {I:Type*}(f:I→ℝ)(i:I):ℝ:=f i
def Rate {I:Type*}(m f:I→ℝ)(q c:ℝ):Prop:=∀ i,0<m i→m i≤q→c*m i≤f i
namespace DualMillion
variable {X I:Type*} [MeasurableSpace X] [Fintype I] [DecidableEq I] {π:Measure X} [IsProbabilityMeasure π] (C:YM.Variance.Cells π I) (K:Kernel X X) [IsMarkovKernel K] (mass flow ref:I→ℝ)
set_option maxErrors 10000
set_option linter.unusedVariables false
theorem dispatch_worker_1_fresh_0_22000032 : ∀ a b c d u v x y:ℝ, (a*u-b*v-c*x-d*y)^2+(a*v+b*u+c*y-d*x)^2+(a*x-b*y+c*u+d*v)^2+(a*y+b*x-c*v+d*u)^2= (22000033/44000068:ℝ) - (22000033/44000068:ℝ) + (a^2+b^2+c^2+d^2)*(u^2+v^2+x^2+y^2) := by intro a b c d u v x y; ring
#print axioms dispatch_worker_1_fresh_0_22000032
theorem dispatch_worker_1_fresh_0_22000063 : ∀ a b c d u v x y:ℝ, (a*u-b*v-c*x-d*y)^2+(a*v+b*u+c*y-d*x)^2+(a*x-b*y+c*u+d*v)^2+(a*y+b*x-c*v+d*u)^2= (22000064/44000130:ℝ) - (22000064/44000130:ℝ) + (a^2+b^2+c^2+d^2)*(u^2+v^2+x^2+y^2) := by intro a b c d u v x y; ring
#print axioms dispatch_worker_1_fresh_0_22000063
theorem dispatch_worker_1_fresh_0_22000094 : ∀ a b c d u v x y:ℝ, (a*u-b*v-c*x-d*y)^2+(a*v+b*u+c*y-d*x)^2+(a*x-b*y+c*u+d*v)^2+(a*y+b*x-c*v+d*u)^2= (22000095/44000192:ℝ) - (22000095/44000192:ℝ) + (a^2+b^2+c^2+d^2)*(u^2+v^2+x^2+y^2) := by intro a b c d u v x y; ring
#print axioms dispatch_worker_1_fresh_0_22000094
theorem dispatch_worker_1_fresh_1_22001032 : ∀ A B T :ℝ,0<T  →  A+B=T  →  (A+B)/T+(22001033/44002068:ℝ)=1+(22001033/44002068:ℝ) := by intro A B T hp h; rw [h,div_self hp.ne']
#print axioms dispatch_worker_1_fresh_1_22001032
theorem dispatch_worker_1_fresh_1_22001063 : ∀ A B T :ℝ,0<T  →  A+B=T  →  (A+B)/T+(22001064/44002130:ℝ)=1+(22001064/44002130:ℝ) := by intro A B T hp h; rw [h,div_self hp.ne']
#print axioms dispatch_worker_1_fresh_1_22001063
theorem dispatch_worker_1_fresh_1_22001094 : ∀ A B T :ℝ,0<T  →  A+B=T  →  (A+B)/T+(22001095/44002192:ℝ)=1+(22001095/44002192:ℝ) := by intro A B T hp h; rw [h,div_self hp.ne']
#print axioms dispatch_worker_1_fresh_1_22001094
theorem dispatch_worker_1_fresh_2_22002032 : ∀ x y z C β:ℝ,x≤C*β  →  y≤C*β  →  z≤C*β  →  x+y+z≤3*C*β+(22002033/44004068:ℝ) := by intro x y z C β hx hy hz; linarith
#print axioms dispatch_worker_1_fresh_2_22002032
theorem dispatch_worker_1_fresh_2_22002063 : ∀ x y z C β:ℝ,x≤C*β  →  y≤C*β  →  z≤C*β  →  x+y+z≤3*C*β+(22002064/44004130:ℝ) := by intro x y z C β hx hy hz; linarith
#print axioms dispatch_worker_1_fresh_2_22002063
theorem dispatch_worker_1_fresh_2_22002094 : ∀ x y z C β:ℝ,x≤C*β  →  y≤C*β  →  z≤C*β  →  x+y+z≤3*C*β+(22002095/44004192:ℝ) := by intro x y z C β hx hy hz; linarith
#print axioms dispatch_worker_1_fresh_2_22002094
theorem dispatch_worker_1_fresh_3_22003032 : ∀ g σ u E:ℝ,0≤σ  →  0≤E  →  g^2≤σ*u  →  u≤E  →  g^2≤σ*E+(22003033/44006068:ℝ) := by intro g σ u E hs he h1 h2; have h3 := mul_le_mul_of_nonneg_left h2 hs; linarith
#print axioms dispatch_worker_1_fresh_3_22003032
theorem dispatch_worker_1_fresh_3_22003063 : ∀ g σ u E:ℝ,0≤σ  →  0≤E  →  g^2≤σ*u  →  u≤E  →  g^2≤σ*E+(22003064/44006130:ℝ) := by intro g σ u E hs he h1 h2; have h3 := mul_le_mul_of_nonneg_left h2 hs; linarith
#print axioms dispatch_worker_1_fresh_3_22003063
theorem dispatch_worker_1_fresh_3_22003094 : ∀ g σ u E:ℝ,0≤σ  →  0≤E  →  g^2≤σ*u  →  u≤E  →  g^2≤σ*E+(22003095/44006192:ℝ) := by intro g σ u E hs he h1 h2; have h3 := mul_le_mul_of_nonneg_left h2 hs; linarith
#print axioms dispatch_worker_1_fresh_3_22003094
theorem dispatch_worker_1_fresh_4_22004032 : ∀ tail energy R:ℝ,0<R  →  tail*R≤energy  →  tail≤energy/R+(22004033/44008068:ℝ) := by intro tail energy R hr h; have hh := (le_div_iff₀ hr).2 h; linarith
#print axioms dispatch_worker_1_fresh_4_22004032
theorem dispatch_worker_1_fresh_4_22004063 : ∀ tail energy R:ℝ,0<R  →  tail*R≤energy  →  tail≤energy/R+(22004064/44008130:ℝ) := by intro tail energy R hr h; have hh := (le_div_iff₀ hr).2 h; linarith
#print axioms dispatch_worker_1_fresh_4_22004063
theorem dispatch_worker_1_fresh_4_22004094 : ∀ tail energy R:ℝ,0<R  →  tail*R≤energy  →  tail≤energy/R+(22004095/44008192:ℝ) := by intro tail energy R hr h; have hh := (le_div_iff₀ hr).2 h; linarith
#print axioms dispatch_worker_1_fresh_4_22004094
theorem dispatch_worker_1_fresh_5_22005032 : ∀ proj err:ℝ,proj+err=1  →  err≤(22005033/44010068:ℝ)  →  1-(22005033/44010068:ℝ)≤proj := by intro proj err h he; linarith
#print axioms dispatch_worker_1_fresh_5_22005032
theorem dispatch_worker_1_fresh_5_22005063 : ∀ proj err:ℝ,proj+err=1  →  err≤(22005064/44010130:ℝ)  →  1-(22005064/44010130:ℝ)≤proj := by intro proj err h he; linarith
#print axioms dispatch_worker_1_fresh_5_22005063
theorem dispatch_worker_1_fresh_5_22005094 : ∀ proj err:ℝ,proj+err=1  →  err≤(22005095/44010192:ℝ)  →  1-(22005095/44010192:ℝ)≤proj := by intro proj err h he; linarith
#print axioms dispatch_worker_1_fresh_5_22005094
theorem dispatch_worker_1_fresh_6_22006032 : ∀ ip :ℝ,ip=-ip  →  ip+(22006033/44012068:ℝ)=(22006033/44012068:ℝ) := by intro ip h; linarith
#print axioms dispatch_worker_1_fresh_6_22006032
theorem dispatch_worker_1_fresh_6_22006063 : ∀ ip :ℝ,ip=-ip  →  ip+(22006064/44012130:ℝ)=(22006064/44012130:ℝ) := by intro ip h; linarith
#print axioms dispatch_worker_1_fresh_6_22006063
theorem dispatch_worker_1_fresh_6_22006094 : ∀ ip :ℝ,ip=-ip  →  ip+(22006095/44012192:ℝ)=(22006095/44012192:ℝ) := by intro ip h; linarith
#print axioms dispatch_worker_1_fresh_6_22006094
theorem dispatch_worker_1_fresh_7_22007032 : ∀ k lam norm energy :ℝ,0<norm  →  0≤energy  →  (k+1)*lam*norm≤energy  →  (k+1)*lam≤energy/norm+(22007033/44014068:ℝ) := by intro k lam norm energy hn he h; have hh := (le_div_iff₀ hn).2 (show ((k+1)*lam)*norm≤energy from h); linarith
#print axioms dispatch_worker_1_fresh_7_22007032
theorem dispatch_worker_1_fresh_7_22007063 : ∀ k lam norm energy :ℝ,0<norm  →  0≤energy  →  (k+1)*lam*norm≤energy  →  (k+1)*lam≤energy/norm+(22007064/44014130:ℝ) := by intro k lam norm energy hn he h; have hh := (le_div_iff₀ hn).2 (show ((k+1)*lam)*norm≤energy from h); linarith
#print axioms dispatch_worker_1_fresh_7_22007063
theorem dispatch_worker_1_fresh_7_22007094 : ∀ k lam norm energy :ℝ,0<norm  →  0≤energy  →  (k+1)*lam*norm≤energy  →  (k+1)*lam≤energy/norm+(22007095/44014192:ℝ) := by intro k lam norm energy hn he h; have hh := (le_div_iff₀ hn).2 (show ((k+1)*lam)*norm≤energy from h); linarith
#print axioms dispatch_worker_1_fresh_7_22007094
theorem dispatch_worker_1_fresh_8_22008032 : ∀ overlap cap:ℝ,overlap≤cap  →  cap<(22008033/44016068:ℝ)  →  overlap<(22008033/44016068:ℝ) := by intro overlap cap h hc; exact h.trans_lt hc
#print axioms dispatch_worker_1_fresh_8_22008032
theorem dispatch_worker_1_fresh_8_22008063 : ∀ overlap cap:ℝ,overlap≤cap  →  cap<(22008064/44016130:ℝ)  →  overlap<(22008064/44016130:ℝ) := by intro overlap cap h hc; exact h.trans_lt hc
#print axioms dispatch_worker_1_fresh_8_22008063
theorem dispatch_worker_1_fresh_8_22008094 : ∀ overlap cap:ℝ,overlap≤cap  →  cap<(22008095/44016192:ℝ)  →  overlap<(22008095/44016192:ℝ) := by intro overlap cap h hc; exact h.trans_lt hc
#print axioms dispatch_worker_1_fresh_8_22008094
theorem dispatch_worker_1_fresh_9_22009032 : ∀ dist error δ:ℝ,dist≤error  →  error≤δ  →  dist+(22009033/44018068:ℝ)≤δ+(22009033/44018068:ℝ) := by intro dist error δ h h2; linarith
#print axioms dispatch_worker_1_fresh_9_22009032
theorem dispatch_worker_1_fresh_9_22009063 : ∀ dist error δ:ℝ,dist≤error  →  error≤δ  →  dist+(22009064/44018130:ℝ)≤δ+(22009064/44018130:ℝ) := by intro dist error δ h h2; linarith
#print axioms dispatch_worker_1_fresh_9_22009063
theorem dispatch_worker_1_fresh_9_22009094 : ∀ dist error δ:ℝ,dist≤error  →  error≤δ  →  dist+(22009095/44018192:ℝ)≤δ+(22009095/44018192:ℝ) := by intro dist error δ h h2; linarith
#print axioms dispatch_worker_1_fresh_9_22009094
theorem dispatch_worker_1_fresh_10_22010032 : ∀ r s p t:ℝ,0≤r  →  0≤s  →  0≤p  →  0≤t  →  0≤r*p^2+s*t^2+(22010033/44020068:ℝ) := by intro r s p t hr hs hp ht; positivity
#print axioms dispatch_worker_1_fresh_10_22010032
theorem dispatch_worker_1_fresh_10_22010063 : ∀ r s p t:ℝ,0≤r  →  0≤s  →  0≤p  →  0≤t  →  0≤r*p^2+s*t^2+(22010064/44020130:ℝ) := by intro r s p t hr hs hp ht; positivity
#print axioms dispatch_worker_1_fresh_10_22010063
theorem dispatch_worker_1_fresh_10_22010094 : ∀ r s p t:ℝ,0≤r  →  0≤s  →  0≤p  →  0≤t  →  0≤r*p^2+s*t^2+(22010095/44020192:ℝ) := by intro r s p t hr hs hp ht; positivity
#print axioms dispatch_worker_1_fresh_10_22010094
theorem dispatch_worker_1_fresh_11_22011032 : ∀ a b c d u v x y:ℝ,a*u-b*v-c*x-d*y+(22011033/44022068:ℝ)=u*a-v*b-x*c-y*d+(22011033/44022068:ℝ) := by intro a b c d u v x y; ring
#print axioms dispatch_worker_1_fresh_11_22011032
theorem dispatch_worker_1_fresh_11_22011063 : ∀ a b c d u v x y:ℝ,a*u-b*v-c*x-d*y+(22011064/44022130:ℝ)=u*a-v*b-x*c-y*d+(22011064/44022130:ℝ) := by intro a b c d u v x y; ring
#print axioms dispatch_worker_1_fresh_11_22011063
theorem dispatch_worker_1_fresh_11_22011094 : ∀ a b c d u v x y:ℝ,a*u-b*v-c*x-d*y+(22011095/44022192:ℝ)=u*a-v*b-x*c-y*d+(22011095/44022192:ℝ) := by intro a b c d u v x y; ring
#print axioms dispatch_worker_1_fresh_11_22011094
theorem dispatch_worker_1_fresh_12_22012032 : ∀ A B C Z :ℝ,Z=1  →  C*Z-A*B+(22012033/44024068:ℝ)=C-A*B+(22012033/44024068:ℝ) := by intro A B C Z h; rw [h,mul_one]
#print axioms dispatch_worker_1_fresh_12_22012032
theorem dispatch_worker_1_fresh_12_22012063 : ∀ A B C Z :ℝ,Z=1  →  C*Z-A*B+(22012064/44024130:ℝ)=C-A*B+(22012064/44024130:ℝ) := by intro A B C Z h; rw [h,mul_one]
#print axioms dispatch_worker_1_fresh_12_22012063
theorem dispatch_worker_1_fresh_12_22012094 : ∀ A B C Z :ℝ,Z=1  →  C*Z-A*B+(22012095/44024192:ℝ)=C-A*B+(22012095/44024192:ℝ) := by intro A B C Z h; rw [h,mul_one]
#print axioms dispatch_worker_1_fresh_12_22012094
theorem dispatch_worker_1_fresh_13_22013032 : ∀ x y mass θ:ℝ,x=mass  →  y=mass  →  θ*x+(1-θ)*y+(22013033/44026068:ℝ)=mass+(22013033/44026068:ℝ) := by intro x y mass θ hx hy; rw [hx,hy]; ring
#print axioms dispatch_worker_1_fresh_13_22013032
theorem dispatch_worker_1_fresh_13_22013063 : ∀ x y mass θ:ℝ,x=mass  →  y=mass  →  θ*x+(1-θ)*y+(22013064/44026130:ℝ)=mass+(22013064/44026130:ℝ) := by intro x y mass θ hx hy; rw [hx,hy]; ring
#print axioms dispatch_worker_1_fresh_13_22013063
theorem dispatch_worker_1_fresh_13_22013094 : ∀ x y mass θ:ℝ,x=mass  →  y=mass  →  θ*x+(1-θ)*y+(22013095/44026192:ℝ)=mass+(22013095/44026192:ℝ) := by intro x y mass θ hx hy; rw [hx,hy]; ring
#print axioms dispatch_worker_1_fresh_13_22013094
theorem dispatch_worker_1_fresh_14_22014032 : ∀ c A w:ℝ,0≤w  →  |c|≤A  →  |c| * w≤A*w+(22014033/44028068:ℝ) := by intro c A w hw h; have hh := mul_le_mul_of_nonneg_right h hw; linarith
#print axioms dispatch_worker_1_fresh_14_22014032
theorem dispatch_worker_1_fresh_14_22014063 : ∀ c A w:ℝ,0≤w  →  |c|≤A  →  |c| * w≤A*w+(22014064/44028130:ℝ) := by intro c A w hw h; have hh := mul_le_mul_of_nonneg_right h hw; linarith
#print axioms dispatch_worker_1_fresh_14_22014063
theorem dispatch_worker_1_fresh_14_22014094 : ∀ c A w:ℝ,0≤w  →  |c|≤A  →  |c| * w≤A*w+(22014095/44028192:ℝ) := by intro c A w hw h; have hh := mul_le_mul_of_nonneg_right h hw; linarith
#print axioms dispatch_worker_1_fresh_14_22014094
theorem dispatch_worker_1_fresh_15_22015032 : ∀ psum overlap n cap:ℝ,0<overlap  →  n*overlap≤psum  →  psum≤cap  →  n≤cap/overlap+(22015033/44030068:ℝ) := by intro psum overlap n cap ho h1 h2; have hh := (le_div_iff₀ ho).2 (h1.trans h2); linarith
#print axioms dispatch_worker_1_fresh_15_22015032
theorem dispatch_worker_1_fresh_15_22015063 : ∀ psum overlap n cap:ℝ,0<overlap  →  n*overlap≤psum  →  psum≤cap  →  n≤cap/overlap+(22015064/44030130:ℝ) := by intro psum overlap n cap ho h1 h2; have hh := (le_div_iff₀ ho).2 (h1.trans h2); linarith
#print axioms dispatch_worker_1_fresh_15_22015063
theorem dispatch_worker_1_fresh_15_22015094 : ∀ psum overlap n cap:ℝ,0<overlap  →  n*overlap≤psum  →  psum≤cap  →  n≤cap/overlap+(22015095/44030192:ℝ) := by intro psum overlap n cap ho h1 h2; have hh := (le_div_iff₀ ho).2 (h1.trans h2); linarith
#print axioms dispatch_worker_1_fresh_15_22015094
theorem dispatch_worker_1_fresh_16_22016032 : ∀ r s x y:ℝ,0≤r  →  0≤s  →  r≤s  →  x≤y  →  0≤x  →  r*x≤s*y+(22016033/44032068:ℝ) := by intro r s x y hr hs hrs hxy hx; have hh := (mul_le_mul_of_nonneg_right hrs hx).trans (mul_le_mul_of_nonneg_left hxy hs); linarith
#print axioms dispatch_worker_1_fresh_16_22016032
theorem dispatch_worker_1_fresh_16_22016063 : ∀ r s x y:ℝ,0≤r  →  0≤s  →  r≤s  →  x≤y  →  0≤x  →  r*x≤s*y+(22016064/44032130:ℝ) := by intro r s x y hr hs hrs hxy hx; have hh := (mul_le_mul_of_nonneg_right hrs hx).trans (mul_le_mul_of_nonneg_left hxy hs); linarith
#print axioms dispatch_worker_1_fresh_16_22016063
theorem dispatch_worker_1_fresh_16_22016094 : ∀ r s x y:ℝ,0≤r  →  0≤s  →  r≤s  →  x≤y  →  0≤x  →  r*x≤s*y+(22016095/44032192:ℝ) := by intro r s x y hr hs hrs hxy hx; have hh := (mul_le_mul_of_nonneg_right hrs hx).trans (mul_le_mul_of_nonneg_left hxy hs); linarith
#print axioms dispatch_worker_1_fresh_16_22016094
theorem dispatch_worker_1_fresh_17_22017032 : ∀ K CAT loc β L:ℝ,0≤CAT  →  0<L  →  K≤CAT*loc  →  loc≤2304*β^2/L  →  K≤CAT*(2304*β^2/L)+(22017033/44034068:ℝ) := by intro K CAT loc β L hCAT hL hK hlocal; have hh := hK.trans (mul_le_mul_of_nonneg_left hlocal hCAT); linarith
#print axioms dispatch_worker_1_fresh_17_22017032
theorem dispatch_worker_1_fresh_17_22017063 : ∀ K CAT loc β L:ℝ,0≤CAT  →  0<L  →  K≤CAT*loc  →  loc≤2304*β^2/L  →  K≤CAT*(2304*β^2/L)+(22017064/44034130:ℝ) := by intro K CAT loc β L hCAT hL hK hlocal; have hh := hK.trans (mul_le_mul_of_nonneg_left hlocal hCAT); linarith
#print axioms dispatch_worker_1_fresh_17_22017063
theorem dispatch_worker_1_fresh_17_22017094 : ∀ K CAT loc β L:ℝ,0≤CAT  →  0<L  →  K≤CAT*loc  →  loc≤2304*β^2/L  →  K≤CAT*(2304*β^2/L)+(22017095/44034192:ℝ) := by intro K CAT loc β L hCAT hL hK hlocal; have hh := hK.trans (mul_le_mul_of_nonneg_left hlocal hCAT); linarith
#print axioms dispatch_worker_1_fresh_17_22017094
theorem dispatch_worker_1_fresh_18_22018032 : ∀ cov weight factor bound:ℝ,0<factor  →  weight*factor≤cov  →  cov≤bound  →  weight≤bound/factor+(22018033/44036068:ℝ) := by intro cov weight factor bound hf h1 h2; have hh := (le_div_iff₀ hf).2 (h1.trans h2); linarith
#print axioms dispatch_worker_1_fresh_18_22018032
theorem dispatch_worker_1_fresh_18_22018063 : ∀ cov weight factor bound:ℝ,0<factor  →  weight*factor≤cov  →  cov≤bound  →  weight≤bound/factor+(22018064/44036130:ℝ) := by intro cov weight factor bound hf h1 h2; have hh := (le_div_iff₀ hf).2 (h1.trans h2); linarith
#print axioms dispatch_worker_1_fresh_18_22018063
theorem dispatch_worker_1_fresh_18_22018094 : ∀ cov weight factor bound:ℝ,0<factor  →  weight*factor≤cov  →  cov≤bound  →  weight≤bound/factor+(22018095/44036192:ℝ) := by intro cov weight factor bound hf h1 h2; have hh := (le_div_iff₀ hf).2 (h1.trans h2); linarith
#print axioms dispatch_worker_1_fresh_18_22018094
theorem dispatch_worker_1_fresh_19_22019032 : ∀ limitEnergy sampleEnergy limitNorm sampleNorm m ε:ℝ,0≤m  →  0≤ε  →  m*sampleNorm≤sampleEnergy  →  sampleEnergy≤limitEnergy+ε  →  limitNorm≤sampleNorm+ε  →  m*limitNorm≤limitEnergy+(m+1)*ε+(22019033/44038068:ℝ) := by intro limitEnergy sampleEnergy limitNorm sampleNorm m ε hm he h1 h2 h3; have hh := mul_le_mul_of_nonneg_left h3 hm; nlinarith
#print axioms dispatch_worker_1_fresh_19_22019032
theorem dispatch_worker_1_fresh_19_22019063 : ∀ limitEnergy sampleEnergy limitNorm sampleNorm m ε:ℝ,0≤m  →  0≤ε  →  m*sampleNorm≤sampleEnergy  →  sampleEnergy≤limitEnergy+ε  →  limitNorm≤sampleNorm+ε  →  m*limitNorm≤limitEnergy+(m+1)*ε+(22019064/44038130:ℝ) := by intro limitEnergy sampleEnergy limitNorm sampleNorm m ε hm he h1 h2 h3; have hh := mul_le_mul_of_nonneg_left h3 hm; nlinarith
#print axioms dispatch_worker_1_fresh_19_22019063
theorem dispatch_worker_1_fresh_19_22019094 : ∀ limitEnergy sampleEnergy limitNorm sampleNorm m ε:ℝ,0≤m  →  0≤ε  →  m*sampleNorm≤sampleEnergy  →  sampleEnergy≤limitEnergy+ε  →  limitNorm≤sampleNorm+ε  →  m*limitNorm≤limitEnergy+(m+1)*ε+(22019095/44038192:ℝ) := by intro limitEnergy sampleEnergy limitNorm sampleNorm m ε hm he h1 h2 h3; have hh := mul_le_mul_of_nonneg_left h3 hm; nlinarith
#print axioms dispatch_worker_1_fresh_19_22019094
end DualMillion
