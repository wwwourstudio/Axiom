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

set_option maxHeartbeats 100000 in
theorem transferStep_parameterInsert_continuous (k : Fin 3 → Nat) (V : TemporalSlice k) :
    Continuous (fun q : Omega k × Omega k => ((q, V) : (Omega k × Omega k) × TemporalSlice k)) :=
  (continuous_id : Continuous (fun q : Omega k × Omega k => q)).prodMk
    (continuous_const : Continuous (fun _ : Omega k × Omega k => V))
#print axioms transferStep_parameterInsert_continuous

set_option maxHeartbeats 100000 in
theorem transferStep_pairSection_continuous (k : Fin 3 → Nat) (β : ℝ) (V : TemporalSlice k) :
    Continuous (fun q : Omega k × Omega k => stepWeight k β q.1 V q.2) := by
  have hF : Continuous (fun q : (Omega k × Omega k) × TemporalSlice k =>
      stepWeight k β q.1.1 q.2 q.1.2) := stepWeight_continuous k β
  have hG : Continuous (fun q : Omega k × Omega k =>
      ((q, V) : (Omega k × Omega k) × TemporalSlice k)) :=
    (continuous_id : Continuous (fun q : Omega k × Omega k => q)).prodMk
      (continuous_const : Continuous (fun _ : Omega k × Omega k => V))
  exact Continuous.comp' (f := fun q : Omega k × Omega k => (q, V))
    (g := fun q : (Omega k × Omega k) × TemporalSlice k => stepWeight k β q.1.1 q.2 q.1.2)
    hF hG
#print axioms transferStep_pairSection_continuous

set_option maxHeartbeats 100000 in
theorem transferKernel_joint_continuous (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) :
    Continuous (fun x : Omega k × Omega k => transferKernel k β x.1 x.2) := by
  have hMeas : ∀ x : Omega k × Omega k,
      AEStronglyMeasurable (fun V : TemporalSlice k => stepWeight k β x.1 V x.2)
        (temporalHaar k) := transferStep_aestronglyMeasurable k β
  have hBound : ∀ x : Omega k × Omega k, ∀ᵐ V ∂(temporalHaar k),
      ‖stepWeight k β x.1 V x.2‖ ≤ (1 : ℝ) := by
    intro x
    exact Filter.Eventually.of_forall fun V => by
      rw [Real.norm_eq_abs,
        abs_of_nonneg ((transferFloor_pos k β).le.trans (stepWeight_bounds k β hβ x.1 V x.2).1)]
      exact (stepWeight_bounds k β hβ x.1 V x.2).2
  have hSection : ∀ᵐ V ∂(temporalHaar k),
      Continuous (fun q : Omega k × Omega k => stepWeight k β q.1 V q.2) :=
    Filter.Eventually.of_forall fun V => by
      have hF : Continuous (fun q : (Omega k × Omega k) × TemporalSlice k =>
          stepWeight k β q.1.1 q.2 q.1.2) := stepWeight_continuous k β
      have hG : Continuous (fun q : Omega k × Omega k =>
          ((q, V) : (Omega k × Omega k) × TemporalSlice k)) :=
        (continuous_id : Continuous (fun q : Omega k × Omega k => q)).prodMk
          (continuous_const : Continuous (fun _ : Omega k × Omega k => V))
      exact Continuous.comp' (f := fun q : Omega k × Omega k => (q, V))
        (g := fun q : (Omega k × Omega k) × TemporalSlice k => stepWeight k β q.1.1 q.2 q.1.2)
        hF hG
  have hIntegral : Continuous (fun q : Omega k × Omega k =>
      ∫ V : TemporalSlice k, stepWeight k β q.1 V q.2 ∂temporalHaar k) :=
    MeasureTheory.continuous_of_dominated
      (F := fun q : Omega k × Omega k => fun V : TemporalSlice k => stepWeight k β q.1 V q.2)
      (μ := temporalHaar k) (bound := fun _ : TemporalSlice k => (1 : ℝ))
      hMeas hBound (transferStep_bound_integrable k) hSection
  exact hIntegral
#print axioms transferKernel_joint_continuous
end
end AxiomWilsonStationaryCandidate
