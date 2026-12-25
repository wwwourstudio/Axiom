import CoarseProjection
import DoobKernel
import PlaquetteAction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr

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

#print axioms cellUnion_measurable
#print axioms projected_row_mass
#print axioms projected_row_disintegration
#print axioms projected_escape_of_integrated_bound
#print axioms projected_escape_of_ae_bound
#print axioms doob_weighted_row_identity
#print axioms doob_escape_of_relative_weighted_row
#print axioms projected_doob_edge_ratio
#print axioms projected_doob_disintegration
#print axioms projected_doob_escape_of_relative_rows
#print axioms defect_threshold_mass
#print axioms stationary_good_mass_of_defect
#print axioms projected_escape_of_defect
#print axioms lowTraceFraction_gauge_invariant
#print axioms gauge_does_not_escape_bad_fraction

end NeoWilsonDoobEscape

