/-! FIN-C03.link.invariance: Wilson-measure invariance for every orientation-reversing time
involution, including the link reflection. Invariance only, not link-reflection positivity. -/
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

theorem finiteReflection_haar_preserving (k : Fin 3 → Nat) (t : Nat)
    (r : FiniteTime t → FiniteTime t) (hr : Function.Involutive r)
    (hrev : ∀ x, finiteTimeNext t (r (finiteTimeNext t x)) = r x) :
    MeasurePreserving (finiteReflectConfiguration k t r)
      (finiteProductHaar k t) (finiteProductHaar k t) := by
  let e : FiniteRawLink k t ≃ FiniteRawLink k t :=
    Function.Involutive.toPerm _ (finiteReflectRawLink_involutive k t r hr hrev)
  have hp := MeasurePreserving.symm _ (measurePreserving_piCongrLeft
    (α := fun _ : FiniteRawLink k t => SU2) (fun _ => su2NormalizedHaar) e)
  exact (finiteTemporalInversion_haar_preserving k t).comp hp

theorem finiteWilsonMeasure_reflection_preserving (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (r : FiniteTime t → FiniteTime t) (hr : Function.Involutive r)
    (hrev : ∀ x, finiteTimeNext t (r (finiteTimeNext t x)) = r x) :
    MeasurePreserving (finiteReflectConfiguration k t r)
      (finiteWilsonMeasure k t β) (finiteWilsonMeasure k t β) := by
  have hp := finiteReflection_haar_preserving k t r hr hrev
  refine ⟨hp.measurable, ?_⟩
  ext s hs
  rw [Measure.map_apply hp.measurable hs]
  simp only [finiteWilsonMeasure, smul_apply, withDensity_apply _ (hp.measurable hs),
    withDensity_apply _ hs]
  congr 1
  simpa only [finiteWilsonWeight_reflect k t β r hr hrev] using
    hp.setLIntegral_comp_preimage hs (finiteWilsonWeight_measurable k t β)

theorem finiteLinkWilsonMeasure_reflection_preserving (k : Fin 3 → Nat) (t : Nat) (β : ℝ) :
    MeasurePreserving (finiteReflectConfiguration k t (finiteTimeReflectLink t))
      (finiteWilsonMeasure k t β) (finiteWilsonMeasure k t β) :=
  finiteWilsonMeasure_reflection_preserving k t β _ (finiteTimeReflectLink_involutive t)
    (finiteTimeReflectLink_reverse_next t)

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

theorem stepAction_symm (k : Fin 3 → Nat) (a : Omega k) (V : TemporalSlice k) (b : Omega k) :
    stepAction k a V⁻¹ b = stepAction k b V a := by
  unfold stepAction
  refine Finset.sum_congr rfl (fun z _ => Finset.sum_congr rfl (fun i _ => ?_))
  exact su2Defect_step_symm (a (z, i)) (b (z, i)) (V z) (V (spatialNext k z i))

/-- The one-step kernel is symmetric. -/
theorem transferKernel_symm (k : Fin 3 → Nat) (β : ℝ) (a b : Omega k) :
    transferKernel k β a b = transferKernel k β b a := by
  have hp : MeasurePreserving (fun V : TemporalSlice k => V⁻¹) (temporalHaar k) (temporalHaar k) :=
    measurePreserving_pi (fun _ => su2NormalizedHaar) (fun _ => su2NormalizedHaar)
      (fun _ => su2NormalizedHaar_inv_preserving)
  unfold transferKernel
  nth_rewrite 1 [← hp.map_eq]
  rw [integral_map hp.measurable.aemeasurable
    (stepWeight_section_continuous k β a b).measurable.aestronglyMeasurable]
  refine integral_congr_ae (Filter.Eventually.of_forall (fun V => ?_))
  change stepWeight k β a V⁻¹ b = stepWeight k β b V a
  unfold stepWeight
  rw [stepAction_symm]
  generalize sliceAction k a = x
  generalize sliceAction k b = y
  generalize stepAction k b V a = z
  exact congrArg Real.exp (by ring)

/-- Gauge transformation of one time slice. -/
def sliceGauge (k : Fin 3 → Nat) (g : TemporalSlice k) (a : Omega k) : Omega k :=
  fun l => g l.1 * a l * (g (spatialNext k l.1 l.2))⁻¹

theorem sliceAction_gauge (k : Fin 3 → Nat) (g : TemporalSlice k) (a : Omega k) :
    sliceAction k (sliceGauge k g a) = sliceAction k a := by
  unfold sliceAction
  refine Finset.sum_congr rfl (fun z _ => Finset.sum_congr rfl (fun i _ =>
    Finset.sum_congr rfl (fun j _ => ?_)))
  by_cases h : i.val < j.val
  · have hij : i ≠ j := fun he => (Nat.ne_of_lt h) (congrArg Fin.val he)
    simp only [ite_eq_left h]
    simp only [sliceGauge, spatialNext_commute k z i j hij]
    exact su2Defect_word_gauge (g z) (g (spatialNext k z i)) (g (spatialNext k z j))
      (g (spatialNext k (spatialNext k z j) i)) _ _ _ _
  · simp only [ite_eq_right h]

/-- The kernel is separately gauge invariant in each slice, so it acts through gauge-invariant
states. -/
theorem transferKernel_gauge (k : Fin 3 → Nat) (β : ℝ) (g h : TemporalSlice k) (a b : Omega k) :
    transferKernel k β (sliceGauge k g a) (sliceGauge k h b) = transferKernel k β a b := by
  have hp : MeasurePreserving (fun V : TemporalSlice k => fun z => g z * V z * (h z)⁻¹)
      (temporalHaar k) (temporalHaar k) :=
    measurePreserving_pi (fun _ => su2NormalizedHaar) (fun _ => su2NormalizedHaar)
      (f := fun z v => g z * v * (h z)⁻¹)
      (fun z => (measurePreserving_mul_right su2NormalizedHaar (h z)⁻¹).comp
        (measurePreserving_mul_left su2NormalizedHaar (g z)))
  unfold transferKernel
  nth_rewrite 1 [← hp.map_eq]
  rw [integral_map hp.measurable.aemeasurable
    (stepWeight_section_continuous k β _ _).measurable.aestronglyMeasurable]
  refine integral_congr_ae (Filter.Eventually.of_forall (fun V => ?_))
  have hs : stepAction k (sliceGauge k g a) (fun z => g z * V z * (h z)⁻¹) (sliceGauge k h b) =
      stepAction k a V b := by
    unfold stepAction
    refine Finset.sum_congr rfl (fun z _ => Finset.sum_congr rfl (fun i _ => ?_))
    exact su2Defect_word_gauge (g z) (g (spatialNext k z i)) (h z)
      (h (spatialNext k z i)) (a (z, i)) (V (spatialNext k z i)) (b (z, i)) (V z)
  change stepWeight k β _ _ _ = stepWeight k β a V b
  unfold stepWeight
  rw [hs, sliceAction_gauge, sliceAction_gauge]

theorem transferKernel_measurable (k : Fin 3 → Nat) (β : ℝ) :
    Measurable (fun q : Omega k × Omega k => transferKernel k β q.1 q.2) :=
  (StronglyMeasurable.integral_prod_right' (ν := temporalHaar k)
    (stepWeight_continuous k β).measurable.stronglyMeasurable).measurable

/-! FIN-C04.TM02 The finite partition function is the cyclic trace of the kernel. -/
def assembleField (k : Fin 3 → Nat) (t : Nat)
    (q : (FiniteTime t → Omega k) × (FiniteTime t → TemporalSlice k)) : FiniteRawLink k t → SU2 :=
  fun l => match l.2 with
    | .inl i => q.1 l.1.1 (l.1.2, i)
    | .inr _ => q.2 l.1.1 l.1.2

theorem assembleField_measurable (k : Fin 3 → Nat) (t : Nat) : Measurable (assembleField k t) := by
  refine Measurable.of_eval (fun l => ?_)
  rcases l with ⟨⟨j, z⟩, i | v⟩
  · exact (measurable_pi_apply (z, i)).comp ((measurable_pi_apply j).comp measurable_fst)
  · exact (measurable_pi_apply z).comp ((measurable_pi_apply j).comp measurable_snd)

theorem assembleField_haar_preserving (k : Fin 3 → Nat) (t : Nat) :
    MeasurePreserving (assembleField k t)
      ((Measure.pi (fun _ : FiniteTime t => sliceHaar k)).prod
        (Measure.pi (fun _ : FiniteTime t => temporalHaar k))) (finiteProductHaar k t) := by
  refine ⟨assembleField_measurable k t, ?_⟩
  unfold finiteProductHaar
  symm
  refine Measure.pi_eq (fun s hs => ?_)
  rw [Measure.map_apply (assembleField_measurable k t) (MeasurableSet.univ_pi hs)]
  have hp : assembleField k t ⁻¹' (Set.univ.pi s) =
      (Set.univ.pi (fun j => Set.univ.pi (fun l : SpatialLink k => s ((j, l.1), .inl l.2)))) ×ˢ
      (Set.univ.pi (fun j => Set.univ.pi (fun z : SpatialSite k => s ((j, z), .inr ())))) := by
    ext q
    simp only [Set.mem_preimage, Set.mem_univ_pi, Set.mem_prod]
    constructor
    · exact fun h => ⟨fun j l => h ((j, l.1), .inl l.2), fun j z => h ((j, z), .inr ())⟩
    · rintro ⟨h1, h2⟩ ⟨⟨j, z⟩, i | v⟩
      · exact h1 j (z, i)
      · exact h2 j z
  rw [hp, Measure.prod_prod]
  simp only [Measure.pi_pi]
  rw [← Finset.prod_mul_distrib, Fintype.prod_prod_type, Fintype.prod_prod_type]
  refine Finset.prod_congr rfl (fun j _ => ?_)
  rw [Fintype.prod_prod_type, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl (fun z _ => ?_)
  rw [Fintype.prod_sum_type, Fintype.prod_unique (fun v : Unit => _)]

theorem finiteTimeNext_bijective (t : Nat) : Function.Bijective (finiteTimeNext t) := by
  refine Finite.injective_iff_bijective.mp (fun x y h => ?_)
  apply (finiteTimeReflectSite_involutive t).injective
  rw [← finiteTimeReflectSite_reverse_next t x, ← finiteTimeReflectSite_reverse_next t y, h]

theorem wilsonWeight_step_product (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (q : (FiniteTime t → Omega k) × (FiniteTime t → TemporalSlice k)) :
    Real.exp (-β * finiteWilsonAction k t (assembleField k t q)) =
      ∏ j, stepWeight k β (q.1 j) (q.2 j) (q.1 (finiteTimeNext t j)) := by
  have hn : ∑ j, sliceAction k (q.1 (finiteTimeNext t j)) = ∑ j, sliceAction k (q.1 j) :=
    (finiteTimeNext_bijective t).sum_comp (fun j => sliceAction k (q.1 j))
  unfold stepWeight
  rw [← Real.exp_sum, ← Finset.mul_sum, finiteWilsonAction_time_slices]
  congr 2
  change ∑ j, (sliceAction k (q.1 j) + stepAction k (q.1 j) (q.2 j) (q.1 (finiteTimeNext t j))) = _
  simp only [Finset.sum_add_distrib, ← Finset.sum_div, hn]
  ring

/-- **Transfer-matrix formula**: the actual partition function is the cyclic product integral of
the one-step kernel over one configuration per time slice. -/
theorem finiteWilsonZ_eq_transfer_trace (k : Fin 3 → Nat) (t : Nat) (β : ℝ) :
    (finiteWilsonZ k t β).toReal =
      ∫ A : FiniteTime t → Omega k, ∏ j, transferKernel k β (A j) (A (finiteTimeNext t j))
        ∂Measure.pi (fun _ : FiniteTime t => sliceHaar k) := by
  have hc : Continuous (fun u : FiniteRawLink k t → SU2 => Real.exp (-β * finiteWilsonAction k t u)) :=
    Real.continuous_exp.comp (continuous_const.mul (finiteWilsonAction_continuous k t))
  have h1 : (finiteWilsonZ k t β).toReal =
      ∫ u, Real.exp (-β * finiteWilsonAction k t u) ∂finiteProductHaar k t := by
    rw [integral_eq_lintegral_of_nonneg_ae (Filter.Eventually.of_forall (fun u => (Real.exp_pos _).le))
      hc.measurable.aestronglyMeasurable]
    rfl
  have hp := assembleField_haar_preserving k t
  obtain ⟨B, hB⟩ := (isCompact_range hc).isBounded.exists_norm_le
  rw [h1, ← hp.map_eq, integral_map hp.measurable.aemeasurable hc.measurable.aestronglyMeasurable,
    integral_prod (fun q => Real.exp (-β * finiteWilsonAction k t (assembleField k t q)))
      (Integrable.of_bound (hc.measurable.comp hp.measurable).aestronglyMeasurable B
        (Filter.Eventually.of_forall (fun q => hB _ ⟨_, rfl⟩)))]
  refine integral_congr_ae (Filter.Eventually.of_forall (fun A => ?_))
  change ∫ W, Real.exp (-β * finiteWilsonAction k t (assembleField k t (A, W))) ∂_ = _
  simp only [wilsonWeight_step_product]
  exact integral_fintype_prod_eq_prod
    (fun j (V : TemporalSlice k) => stepWeight k β (A j) V (A (finiteTimeNext t j)))
end
end AxiomWilsonStationaryCandidate

/-! Generic bounded symmetric integral operators on complex L² of a probability space. -/
namespace AxiomWilsonStationaryCandidate.SymmetricKernelOperator
open MeasureTheory
open scoped ENNReal ComplexConjugate InnerProductSpace
noncomputable section
variable {X : Type*} [MeasurableSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

theorem integral_norm_le_norm (f : Lp ℂ 2 μ) : ∫ x, ‖f x‖ ∂μ ≤ ‖f‖ := by
  have h := eLpNorm_le_eLpNorm_of_exponent_le (p := 1) (q := 2) (f := fun x => f x) (μ := μ) (by norm_num)
  rw [integral_norm_eq_lintegral_eNorm (Lp.aestronglyMeasurable f), ← eLpNorm_one_eq_lintegral_eNorm (Lp.aestronglyMeasurable f),
    Lp.norm_def]
  exact ENNReal.toReal_mono (Lp.eLpNorm_ne_top f) h

theorem kernel_joint_integrable (K : X → X → ℝ) (hK : Measurable (Function.uncurry K))
    (hb : ∀ x y, |K x y| ≤ 1) (g f : Lp ℂ 2 μ) :
    Integrable (fun q : X × X => (K q.1 q.2 : ℂ) * (conj (g q.1) * f q.2)) (μ.prod μ) := by
  have hg : Integrable (fun x => conj (g x)) μ :=
    Complex.conjCLE.toContinuousLinearMap.integrable_comp ((Lp.memLp g).integrable (by norm_num))
  have hf : Integrable (fun x => f x) μ := (Lp.memLp f).integrable (by norm_num)
  refine (hg.mul_prod hf).bdd_mul (c := 1) (Complex.measurable_ofReal.comp hK).aestronglyMeasurable
    (Filter.Eventually.of_forall (fun q => ?_))
  change ‖(K q.1 q.2 : ℂ)‖ ≤ 1
  rw [Complex.norm_real]
  exact hb _ _

theorem kernel_section_integrable (K : X → X → ℝ) (hK : Measurable (Function.uncurry K))
    (hb : ∀ x y, |K x y| ≤ 1) (f : Lp ℂ 2 μ) (x : X) :
    Integrable (fun y => (K x y : ℂ) * f y) μ := by
  refine ((Lp.memLp f).integrable (by norm_num)).bdd_mul (c := 1)
    (Complex.measurable_ofReal.comp (hK.comp (measurable_const.prodMk measurable_id))).aestronglyMeasurable
    (Filter.Eventually.of_forall (fun y => ?_))
  change ‖(K x y : ℂ)‖ ≤ 1
  rw [Complex.norm_real]
  exact hb _ _

def apply (K : X → X → ℝ) (f : Lp ℂ 2 μ) (x : X) : ℂ := ∫ y, (K x y : ℂ) * f y ∂μ

theorem norm_apply_le (K : X → X → ℝ) (hb : ∀ x y, |K x y| ≤ 1) (f : Lp ℂ 2 μ) (x : X) :
    ‖apply μ K f x‖ ≤ ‖f‖ := by
  refine (norm_integral_le_integral_norm _).trans (le_trans ?_ (integral_norm_le_norm μ f))
  refine integral_mono_of_nonneg (Filter.Eventually.of_forall (fun y => norm_nonneg _))
    ((Lp.memLp f).integrable (by norm_num)).norm (Filter.Eventually.of_forall (fun y => ?_))
  change ‖(K x y : ℂ) * f y‖ ≤ ‖f y‖
  rw [norm_mul, Complex.norm_real]
  exact mul_le_of_le_one_left (norm_nonneg _) (hb x y)

theorem apply_memLp (K : X → X → ℝ) (hK : Measurable (Function.uncurry K))
    (hb : ∀ x y, |K x y| ≤ 1) (f : Lp ℂ 2 μ) : MemLp (apply μ K f) 2 μ := by
  refine MemLp.of_bound ?_ ‖f‖ (Filter.Eventually.of_forall (norm_apply_le μ K hb f))
  exact AEStronglyMeasurable.integral_prod_right' (f := fun q : X × X => (K q.1 q.2 : ℂ) * f q.2)
    ((Complex.measurable_ofReal.comp hK).aestronglyMeasurable.mul (Lp.aestronglyMeasurable f).comp_snd)

/-- The bounded operator with kernel `K` on `L²(μ; ℂ)`. -/
def operator (K : X → X → ℝ) (hK : Measurable (Function.uncurry K)) (hb : ∀ x y, |K x y| ≤ 1) :
    Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ :=
  LinearMap.mkContinuous
    { toFun := fun f => (apply_memLp μ K hK hb f).toLp _
      map_add' := fun f g => by
        rw [← MemLp.toLp_add]
        refine MemLp.toLp_congr _ _ (Filter.Eventually.of_forall (fun x => ?_))
        change apply μ K (f + g) x = apply μ K f x + apply μ K g x
        unfold apply
        rw [← integral_add (kernel_section_integrable μ K hK hb f x)
          (kernel_section_integrable μ K hK hb g x)]
        refine integral_congr_ae ((Lp.coeFn_add f g).mono (fun y hy => ?_))
        simp only [hy, Pi.add_apply, mul_add]
      map_smul' := fun c f => by
        rw [RingHom.id_apply, ← MemLp.toLp_const_smul]
        refine MemLp.toLp_congr _ _ (Filter.Eventually.of_forall (fun x => ?_))
        change apply μ K (c • f) x = c * apply μ K f x
        unfold apply
        rw [← integral_const_mul]
        refine integral_congr_ae ((Lp.coeFn_smul c f).mono (fun y hy => ?_))
        simp only [hy, Pi.smul_apply, smul_eq_mul]
        ring }
    1 (fun f => by
      change ‖(apply_memLp μ K hK hb f).toLp _‖ ≤ 1 * ‖f‖
      rw [one_mul, Lp.norm_toLp]
      refine ENNReal.toReal_le_of_le_ofReal (norm_nonneg f) ?_
      refine (eLpNorm_le_of_ae_bound (apply_memLp μ K hK hb f).aestronglyMeasurable
        (Filter.Eventually.of_forall (norm_apply_le μ K hb f))).trans ?_
      simp)

theorem operator_coe (K : X → X → ℝ) (hK : Measurable (Function.uncurry K))
    (hb : ∀ x y, |K x y| ≤ 1) (f : Lp ℂ 2 μ) :
    operator μ K hK hb f =ᵐ[μ] fun x => ∫ y, (K x y : ℂ) * f y ∂μ :=
  (apply_memLp μ K hK hb f).coeFn_toLp

theorem operator_norm_le (K : X → X → ℝ) (hK : Measurable (Function.uncurry K))
    (hb : ∀ x y, |K x y| ≤ 1) : ‖operator μ K hK hb‖ ≤ 1 :=
  LinearMap.mkContinuous_norm_le _ zero_le_one _

/-- The quadratic form is the double kernel integral. -/
theorem inner_operator (K : X → X → ℝ) (hK : Measurable (Function.uncurry K))
    (hb : ∀ x y, |K x y| ≤ 1) (g f : Lp ℂ 2 μ) :
    ⟪g, operator μ K hK hb f⟫_ℂ = ∫ x, ∫ y, (K x y : ℂ) * (conj (g x) * f y) ∂μ ∂μ := by
  rw [L2.inner_def]
  refine integral_congr_ae ((operator_coe μ K hK hb f).mono (fun x hx => ?_))
  simp only [hx, RCLike.inner_apply]
  rw [← integral_mul_const]
  refine integral_congr_ae (Filter.Eventually.of_forall (fun y => ?_))
  simp only
  ring

theorem operator_selfAdjoint (K : X → X → ℝ) (hK : Measurable (Function.uncurry K))
    (hb : ∀ x y, |K x y| ≤ 1) (hs : ∀ x y, K x y = K y x) :
    IsSelfAdjoint (operator μ K hK hb) := by
  rw [ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric]
  intro f g
  change ⟪operator μ K hK hb f, g⟫_ℂ = ⟪f, operator μ K hK hb g⟫_ℂ
  rw [← inner_conj_symm, inner_operator, inner_operator, ← integral_conj]
  rw [integral_integral_swap (kernel_joint_integrable μ K hK hb f g)]
  refine integral_congr_ae (Filter.Eventually.of_forall (fun x => ?_))
  simp only
  rw [← integral_conj]
  refine integral_congr_ae (Filter.Eventually.of_forall (fun y => ?_))
  simp only [map_mul, Complex.conj_ofReal, Complex.conj_conj, hs x y]
  ring
end
end AxiomWilsonStationaryCandidate.SymmetricKernelOperator

/-! FIN-C04.TM03 The actual one-step transfer operator on one time slice. Self-adjointness and
norm bound only: positivity, a ground state and a spectral gap are not asserted. -/
namespace AxiomWilsonStationaryCandidate
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open scoped ENNReal ComplexConjugate InnerProductSpace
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

theorem transferKernel_abs_le_one (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (a b : Omega k) :
    |transferKernel k β a b| ≤ 1 := by
  have h := transferKernel_bounds k β hβ a b
  rw [abs_of_nonneg ((transferFloor_pos k β).le.trans h.1)]
  exact h.2

/-- The one-step transfer operator of the finite SU(2) Wilson theory on `L²` of a time slice. -/
def transferOperator (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) :
    Lp ℂ 2 (sliceHaar k) →L[ℂ] Lp ℂ 2 (sliceHaar k) :=
  SymmetricKernelOperator.operator (sliceHaar k) (transferKernel k β)
    (transferKernel_measurable k β) (transferKernel_abs_le_one k β hβ)
theorem transferOperator_selfAdjoint (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) :
    IsSelfAdjoint (transferOperator k β hβ) :=
  SymmetricKernelOperator.operator_selfAdjoint _ _ _ _ (transferKernel_symm k β)
theorem transferOperator_norm_le_one (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) :
    ‖transferOperator k β hβ‖ ≤ 1 :=
  SymmetricKernelOperator.operator_norm_le _ _ _ _
theorem transferOperator_apply (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (f : Lp ℂ 2 (sliceHaar k)) :
    transferOperator k β hβ f =ᵐ[sliceHaar k]
      fun a => ∫ b, (transferKernel k β a b : ℂ) * f b ∂sliceHaar k :=
  SymmetricKernelOperator.operator_coe _ _ _ _ f
#print axioms finiteLinkWilsonMeasure_reflection_preserving
#print axioms finiteWilsonAction_time_slices
#print axioms transferKernel_symm
#print axioms transferKernel_bounds
#print axioms transferKernel_gauge
#print axioms finiteWilsonZ_eq_transfer_trace
#print axioms transferOperator_selfAdjoint
#print axioms transferOperator_norm_le_one
end
end AxiomWilsonStationaryCandidate
