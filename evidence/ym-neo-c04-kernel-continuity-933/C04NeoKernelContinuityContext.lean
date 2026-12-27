import C03NeoMirrorIndexContext
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.Prod
namespace AxiomWilsonStationaryCandidate
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open scoped ENNReal ComplexConjugate
local instance : CompactSpace SU2 := su2_compactSpace
local instance : IsTopologicalGroup SU2 := su2_topological_group
local instance : SecondCountableTopology Mat2 :=
  inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → ℂ))
local instance : SecondCountableTopology SU2 :=
  Topology.IsInducing.subtypeVal.secondCountableTopology
noncomputable section
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩
local instance : IsProbabilityMeasure su2NormalizedHaar := ⟨su2NormalizedHaar_univ⟩
local instance : Measure.IsMulLeftInvariant su2NormalizedHaar := by
  unfold su2NormalizedHaar
  infer_instance
local instance : Measure.IsMulRightInvariant su2NormalizedHaar := su2NormalizedHaar_right_invariant
/-! FIN-C04.TM01 One-step transfer kernel on a single time slice, tied to the actual action. -/

/-- Temporal links leaving one time slice. -/
abbrev TemporalSlice (k : Fin 3 → Nat) := SpatialSite k → SU2

/-- Normalized plaquette defect of a group element. -/
def su2Defect (U : SU2) : ℝ := 1 - (Matrix.trace (U : Mat2)).re / 2

theorem su2Defect_continuous : Continuous su2Defect :=
  continuous_const.sub ((Complex.continuous_re.comp continuous_subtypeVal.matrix_trace).div_const 2)
theorem su2Defect_inv (U : SU2) : su2Defect U⁻¹ = su2Defect U := by
  unfold su2Defect
  rw [finiteSU2_trace_re_inv]
theorem su2Defect_conj (G U : SU2) : su2Defect (G * U * G⁻¹) = su2Defect U := by
  unfold su2Defect
  rw [finiteSU2_trace_conj]

theorem su2Defect_word_continuous {X : Type*} [TopologicalSpace X] {f g h l : X → SU2}
    (hf : Continuous f) (hg : Continuous g) (hh : Continuous h) (hl : Continuous l) :
    Continuous (fun x => su2Defect (f x * g x * (h x)⁻¹ * (l x)⁻¹)) :=
  su2Defect_continuous.comp (((hf.mul hg).mul hh.inv).mul hl.inv)
/-- Reversing a temporal plaquette exchanges its two spatial links. -/
theorem su2Defect_step_symm (x y v w : SU2) :
    su2Defect (x * w⁻¹ * y⁻¹ * (v⁻¹)⁻¹) = su2Defect (y * w * x⁻¹ * v⁻¹) := by
  have h : v * (x * w⁻¹ * y⁻¹ * (v⁻¹)⁻¹)⁻¹ * v⁻¹ = y * w * x⁻¹ * v⁻¹ := by group
  rw [← h, su2Defect_conj, su2Defect_inv]
theorem su2Defect_word_gauge (g p q r a b c d : SU2) :
    su2Defect (g * a * p⁻¹ * (p * b * r⁻¹) * (q * c * r⁻¹)⁻¹ * (g * d * q⁻¹)⁻¹) =
      su2Defect (a * b * c⁻¹ * d⁻¹) := by
  have h : g * a * p⁻¹ * (p * b * r⁻¹) * (q * c * r⁻¹)⁻¹ * (g * d * q⁻¹)⁻¹ =
      g * (a * b * c⁻¹ * d⁻¹) * g⁻¹ := by group
  rw [h, su2Defect_conj]

/-- Spatial plaquette action inside one slice. -/
def sliceAction (k : Fin 3 → Nat) (a : Omega k) : ℝ :=
  ∑ z : SpatialSite k, ∑ i : Fin 3, ∑ j : Fin 3,
    if i.val < j.val then
      su2Defect (a (z, i) * a (spatialNext k z i, j) * (a (spatialNext k z j, i))⁻¹ * (a (z, j))⁻¹)
    else 0

/-- Temporal plaquette action between consecutive slices `a`, `b` joined by temporal links `V`. -/
def stepAction (k : Fin 3 → Nat) (a : Omega k) (V : TemporalSlice k) (b : Omega k) : ℝ :=
  ∑ z : SpatialSite k, ∑ i : Fin 3,
    su2Defect (a (z, i) * V (spatialNext k z i) * (b (z, i))⁻¹ * (V z)⁻¹)

def sliceAt (k : Fin 3 → Nat) (t : Nat) (u : FiniteRawLink k t → SU2) (j : FiniteTime t) : Omega k :=
  fun l => u ((j, l.1), .inl l.2)
def temporalAt (k : Fin 3 → Nat) (t : Nat) (u : FiniteRawLink k t → SU2) (j : FiniteTime t) :
    TemporalSlice k := fun z => u ((j, z), .inr ())

theorem finitePlaquetteDefect_word (k : Fin 3 → Nat) (t : Nat) (u : FiniteRawLink k t → SU2)
    (x : FiniteOrigin k t) (d e : FiniteDirection) (h : d ≠ e) :
    finitePlaquetteDefect k t u x d e h = su2Defect (u (x, d) * u (finiteNext k t x d, e) *
      (u (finiteNext k t x e, d))⁻¹ * (u (x, e))⁻¹) := by
  have hh : finitePlaquetteHolonomy k t u x d e h = u (x, d) * u (finiteNext k t x d, e) *
      (u (finiteNext k t x e, d))⁻¹ * (u (x, e))⁻¹ := by
    simp only [finitePlaquetteHolonomy, finitePlaquette, List.foldl,
      one_mul, ite_true, Bool.false_eq_true, ite_false]
  unfold finitePlaquetteDefect su2Defect
  rw [hh]

/-- Sum over increasing direction pairs: spatial pairs, then each spatial direction with time. -/
theorem direction_pair_sum (D : FiniteDirection → FiniteDirection → ℝ) :
    (∑ d : FiniteDirection, ∑ e : FiniteDirection,
      if finiteDirectionRank d < finiteDirectionRank e then D d e else 0) =
    (∑ i : Fin 3, ∑ j : Fin 3, if i.val < j.val then D (.inl i) (.inl j) else 0) +
      ∑ i : Fin 3, D (.inl i) (.inr ()) := by
  have h1 : ∀ i j : Fin 3, (finiteDirectionRank (.inl i) < finiteDirectionRank (.inl j)) =
      (i.val < j.val) := fun _ _ => rfl
  have h2 : ∀ i : Fin 3, finiteDirectionRank (.inl i) < finiteDirectionRank (.inr ()) :=
    fun i => i.isLt
  have h3 : ∀ i : Fin 3, ¬ finiteDirectionRank (.inr ()) < finiteDirectionRank (.inl i) :=
    fun i => Nat.not_lt.mpr (Nat.le_of_lt i.isLt)
  simp only [Fintype.sum_sum_type, Finset.univ_unique, PUnit.default_eq_unit,
    Finset.sum_singleton, h1, h2, h3, ite_true, ite_false, lt_irrefl, Finset.sum_const_zero,
    add_zero, Finset.sum_add_distrib]

/-- Defect word of the plaquette at `x` in directions `d`, `e`. -/
def plaquetteWordDefect (k : Fin 3 → Nat) (t : Nat) (u : FiniteRawLink k t → SU2)
    (x : FiniteOrigin k t) (d e : FiniteDirection) : ℝ :=
  su2Defect (u (x, d) * u (finiteNext k t x d, e) * (u (finiteNext k t x e, d))⁻¹ * (u (x, e))⁻¹)

theorem finiteWilsonAction_word (k : Fin 3 → Nat) (t : Nat) (u : FiniteRawLink k t → SU2) :
    finiteWilsonAction k t u = ∑ x : FiniteOrigin k t, ∑ d : FiniteDirection, ∑ e : FiniteDirection,
      if finiteDirectionRank d < finiteDirectionRank e then plaquetteWordDefect k t u x d e else 0 := by
  unfold finiteWilsonAction
  refine Finset.sum_congr rfl (fun x _ => Finset.sum_congr rfl (fun d _ =>
    Finset.sum_congr rfl (fun e _ => ?_)))
  by_cases h : finiteDirectionRank d < finiteDirectionRank e
  · rw [dite_eq_left h, ite_eq_left h]
    exact finitePlaquetteDefect_word k t u x d e _
  · rw [dite_eq_right h, ite_eq_right h]

/-- The actual finite Wilson action is the sum over time steps of slice and step actions. -/
theorem finiteWilsonAction_time_slices (k : Fin 3 → Nat) (t : Nat) (u : FiniteRawLink k t → SU2) :
    finiteWilsonAction k t u = ∑ j : FiniteTime t, (sliceAction k (sliceAt k t u j) +
      stepAction k (sliceAt k t u j) (temporalAt k t u j) (sliceAt k t u (finiteTimeNext t j))) := by
  rw [finiteWilsonAction_word, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl (fun j _ => ?_)
  have hx : ∀ z : SpatialSite k, (∑ d : FiniteDirection, ∑ e : FiniteDirection,
      if finiteDirectionRank d < finiteDirectionRank e then
        plaquetteWordDefect k t u (j, z) d e else 0) = _ :=
    fun z => direction_pair_sum (plaquetteWordDefect k t u (j, z))
  simp only [hx, Finset.sum_add_distrib]
  rfl

theorem sliceAction_continuous (k : Fin 3 → Nat) : Continuous (sliceAction k) := by
  unfold sliceAction
  refine continuous_finsetSum _ (fun z _ => continuous_finsetSum _ (fun i _ =>
    continuous_finsetSum _ (fun j _ => ?_)))
  by_cases h : i.val < j.val
  · simp only [ite_eq_left h]
    exact su2Defect_word_continuous (continuous_apply (z, i)) (continuous_apply (spatialNext k z i, j))
      (continuous_apply (spatialNext k z j, i)) (continuous_apply (z, j))
  · simp only [ite_eq_right h]
    exact continuous_const
theorem stepAction_continuous (k : Fin 3 → Nat) :
    Continuous (fun q : (Omega k × Omega k) × TemporalSlice k => stepAction k q.1.1 q.2 q.1.2) := by
  unfold stepAction
  refine continuous_finsetSum _ (fun z _ => continuous_finsetSum _ (fun i _ => ?_))
  exact su2Defect_word_continuous
    ((continuous_apply (z, i)).comp (continuous_fst.comp continuous_fst))
    ((continuous_apply (spatialNext k z i)).comp continuous_snd)
    ((continuous_apply (z, i)).comp (continuous_snd.comp continuous_fst))
    ((continuous_apply z).comp continuous_snd)

theorem sliceAction_bounds (k : Fin 3 → Nat) (a : Omega k) :
    0 ≤ sliceAction k a ∧ sliceAction k a ≤
      ∑ _z : SpatialSite k, ∑ _i : Fin 3, ∑ _j : Fin 3, (2 : ℝ) := by
  unfold sliceAction
  constructor
  · refine Finset.sum_nonneg (fun z _ => Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => ?_)))
    split_ifs
    · exact (su2_trace_defect_bounded _).1
    · exact le_rfl
  · refine Finset.sum_le_sum (fun z _ => Finset.sum_le_sum (fun i _ => Finset.sum_le_sum (fun j _ => ?_)))
    split_ifs
    · exact (su2_trace_defect_bounded _).2
    · norm_num
theorem stepAction_bounds (k : Fin 3 → Nat) (a : Omega k) (V : TemporalSlice k) (b : Omega k) :
    0 ≤ stepAction k a V b ∧ stepAction k a V b ≤ ∑ _z : SpatialSite k, ∑ _i : Fin 3, (2 : ℝ) := by
  unfold stepAction
  exact ⟨Finset.sum_nonneg (fun z _ => Finset.sum_nonneg (fun i _ => (su2_trace_defect_bounded _).1)),
    Finset.sum_le_sum (fun z _ => Finset.sum_le_sum (fun i _ => (su2_trace_defect_bounded _).2))⟩

abbrev sliceHaar (k : Fin 3 → Nat) : Measure (Omega k) := Measure.pi (fun _ => su2NormalizedHaar)
abbrev temporalHaar (k : Fin 3 → Nat) : Measure (TemporalSlice k) :=
  Measure.pi (fun _ => su2NormalizedHaar)

/-- One-step Boltzmann weight, splitting each slice action symmetrically between its two steps. -/
def stepWeight (k : Fin 3 → Nat) (β : ℝ) (a : Omega k) (V : TemporalSlice k) (b : Omega k) : ℝ :=
  Real.exp (-β * (sliceAction k a / 2 + stepAction k a V b + sliceAction k b / 2))

/-- The one-step transfer kernel: temporal links integrated against normalized Haar measure. -/
def transferKernel (k : Fin 3 → Nat) (β : ℝ) (a b : Omega k) : ℝ :=
  ∫ V, stepWeight k β a V b ∂temporalHaar k

theorem stepWeight_continuous (k : Fin 3 → Nat) (β : ℝ) :
    Continuous (fun q : (Omega k × Omega k) × TemporalSlice k => stepWeight k β q.1.1 q.2 q.1.2) :=
  Real.continuous_exp.comp (continuous_const.mul
    ((((sliceAction_continuous k).comp (continuous_fst.comp continuous_fst)).div_const 2 |>.add
      (stepAction_continuous k)).add
      (((sliceAction_continuous k).comp (continuous_snd.comp continuous_fst)).div_const 2)))
theorem stepWeight_section_continuous (k : Fin 3 → Nat) (β : ℝ) (a b : Omega k) :
    Continuous (fun V => stepWeight k β a V b) :=
  (stepWeight_continuous k β).comp (f := fun V : TemporalSlice k => ((a, b), V))
    ((continuous_const (y := (a, b))).prodMk continuous_id)

/-- Strictly positive lower bound for the one-step weight. It decays with the spatial volume. -/
def transferFloor (k : Fin 3 → Nat) (β : ℝ) : ℝ :=
  Real.exp (-β * ((∑ _z : SpatialSite k, ∑ _i : Fin 3, ∑ _j : Fin 3, (2 : ℝ)) +
    ∑ _z : SpatialSite k, ∑ _i : Fin 3, (2 : ℝ)))
theorem transferFloor_pos (k : Fin 3 → Nat) (β : ℝ) : 0 < transferFloor k β := Real.exp_pos _

theorem stepWeight_bounds (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (a : Omega k)
    (V : TemporalSlice k) (b : Omega k) :
    transferFloor k β ≤ stepWeight k β a V b ∧ stepWeight k β a V b ≤ 1 := by
  have ha := sliceAction_bounds k a
  have hb := sliceAction_bounds k b
  have hs := stepAction_bounds k a V b
  constructor
  · unfold transferFloor stepWeight
    generalize (∑ _z : SpatialSite k, ∑ _i : Fin 3, ∑ _j : Fin 3, (2 : ℝ)) = P at *
    generalize (∑ _z : SpatialSite k, ∑ _i : Fin 3, (2 : ℝ)) = T at *
    apply Real.exp_le_exp.mpr
    apply mul_le_mul_of_nonpos_left _ (neg_nonpos.mpr hβ)
    linarith [ha.2, hb.2, hs.2]
  · apply Real.exp_le_one_iff.mpr
    apply mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hβ)
    linarith [ha.1, hb.1, hs.1]

theorem stepWeight_integrable (k : Fin 3 → Nat) (β : ℝ) (a b : Omega k) :
    Integrable (fun V => stepWeight k β a V b) (temporalHaar k) := by
  obtain ⟨B, hB⟩ := (isCompact_range (stepWeight_section_continuous k β a b)).isBounded.exists_norm_le
  exact Integrable.of_bound (stepWeight_section_continuous k β a b).measurable.aestronglyMeasurable B
    (Filter.Eventually.of_forall (fun V => hB _ ⟨V, rfl⟩))

/-- Uniform two-sided bounds at fixed spatial volume. -/
theorem transferKernel_bounds (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (a b : Omega k) :
    transferFloor k β ≤ transferKernel k β a b ∧ transferKernel k β a b ≤ 1 := by
  constructor
  · calc transferFloor k β = ∫ _V, transferFloor k β ∂temporalHaar k := by simp
      _ ≤ _ := integral_mono (integrable_const _) (stepWeight_integrable k β a b)
        (fun V => (stepWeight_bounds k β hβ a V b).1)
  · calc transferKernel k β a b ≤ ∫ _V, (1 : ℝ) ∂temporalHaar k :=
        integral_mono (stepWeight_integrable k β a b) (integrable_const _)
          (fun V => (stepWeight_bounds k β hβ a V b).2)
      _ = 1 := by simp

end
end AxiomWilsonStationaryCandidate
