namespace AxiomWilsonStationaryCandidate
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open scoped ENNReal ComplexConjugate InnerProductSpace Uniformity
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
theorem transferKernel_complex_continuous_of_joint (k : Fin 3 → Nat) (β : ℝ)
    (hJoint : Continuous (fun q : Omega k × Omega k => transferKernel k β q.1 q.2)) :
    Continuous (fun q : Omega k × Omega k => (transferKernel k β q.1 q.2 : ℂ)) :=
  Continuous.comp' (f := fun q : Omega k × Omega k => transferKernel k β q.1 q.2)
    (g := fun x : ℝ => (x : ℂ)) Complex.continuous_ofReal hJoint
#print axioms transferKernel_complex_continuous_of_joint

set_option maxHeartbeats 100000 in
def transferKernel_complex_curry (k : Fin 3 → Nat) (β : ℝ)
    (hJoint : Continuous (fun q : Omega k × Omega k => (transferKernel k β q.1 q.2 : ℂ))) :
    C(Omega k, C(Omega k, ℂ)) :=
  (⟨fun q : Omega k × Omega k => (transferKernel k β q.1 q.2 : ℂ), hJoint⟩ :
    C(Omega k × Omega k, ℂ)).curry

theorem transferKernel_complex_curry_apply (k : Fin 3 → Nat) (β : ℝ)
    (hJoint : Continuous (fun q : Omega k × Omega k => (transferKernel k β q.1 q.2 : ℂ)))
    (u v : Omega k) :
    transferKernel_complex_curry k β hJoint u v = (transferKernel k β u v : ℂ) :=
  rfl
#print axioms transferKernel_complex_curry
#print axioms transferKernel_complex_curry_apply

set_option maxHeartbeats 100000 in
theorem transferKernel_L2row_continuous (k : Fin 3 → Nat)
    (K : C(Omega k, C(Omega k, ℂ))) :
    Continuous (fun u : Omega k =>
      ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))) := by
  have hK : Continuous (fun u : Omega k => star (K u)) := K.continuous.star
  exact Continuous.comp' (f := fun u : Omega k => star (K u))
    (g := ContinuousMap.toLp 2 (sliceHaar k) ℂ)
    (ContinuousMap.toLp 2 (sliceHaar k) ℂ).continuous hK
#print axioms transferKernel_L2row_continuous

set_option maxHeartbeats 100000 in
theorem transferKernel_integralRep_continuous (k : Fin 3 → Nat)
    (K : C(Omega k, C(Omega k, ℂ)))
    (hRow : Continuous (fun u : Omega k =>
      ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))))
    (f : Lp ℂ 2 (sliceHaar k)) :
    Continuous (fun u : Omega k =>
      inner ℂ (ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))) f) :=
  hRow.inner continuous_const
#print axioms transferKernel_integralRep_continuous

set_option maxHeartbeats 100000 in
theorem transferKernel_integralRep_unit_norm_bound (k : Fin 3 → Nat)
    (K : C(Omega k, C(Omega k, ℂ))) (u : Omega k)
    (f : Lp ℂ 2 (sliceHaar k)) (hf : ‖f‖ ≤ 1) :
    ‖inner ℂ (ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))) f‖ ≤
      ‖ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))‖ := by
  calc
    _ ≤ ‖ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))‖ * ‖f‖ :=
      norm_inner_le_norm _ _
    _ ≤ ‖ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))‖ * 1 :=
      mul_le_mul_of_nonneg_left hf (norm_nonneg _)
    _ = _ := mul_one _
#print axioms transferKernel_integralRep_unit_norm_bound

set_option maxHeartbeats 100000 in
theorem transferKernel_L2row_uniform_bound (k : Fin 3 → Nat)
    (K : C(Omega k, C(Omega k, ℂ)))
    (hRow : Continuous (fun u : Omega k =>
      ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u)))) :
    ∃ M : ℝ, 0 ≤ M ∧ ∀ u : Omega k,
      ‖ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))‖ ≤ M := by
  have hc := isCompact_range hRow.norm
  obtain ⟨M, hM⟩ := hc.bddAbove
  refine ⟨max M 0, le_max_right _ _, fun u => ?_⟩
  exact (hM ⟨u, rfl⟩).trans (le_max_left _ _)
#print axioms transferKernel_L2row_uniform_bound

set_option maxHeartbeats 100000 in
theorem transferKernel_integralRep_unit_difference_bound (k : Fin 3 → Nat)
    (K : C(Omega k, C(Omega k, ℂ))) (u v : Omega k)
    (f : Lp ℂ 2 (sliceHaar k)) (hf : ‖f‖ ≤ 1) :
    ‖inner ℂ (ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))) f -
      inner ℂ (ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K v))) f‖ ≤
      ‖ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u)) -
        ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K v))‖ := by
  rw [← inner_sub_left]
  exact (norm_inner_le_norm _ _).trans
    ((mul_le_mul_of_nonneg_left hf (norm_nonneg _)).trans_eq (mul_one _))
#print axioms transferKernel_integralRep_unit_difference_bound

set_option maxHeartbeats 100000 in
theorem transferKernel_integralRep_uniformEquicontinuous (k : Fin 3 → Nat)
    (K : C(Omega k, C(Omega k, ℂ)))
    (hRow : Continuous (fun u : Omega k =>
      ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))))
    (hDiff : ∀ (u v : Omega k) (f : Lp ℂ 2 (sliceHaar k)), ‖f‖ ≤ 1 →
      ‖inner ℂ (ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))) f -
      inner ℂ (ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K v))) f‖ ≤
      ‖ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u)) -
        ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K v))‖) :
    UniformEquicontinuous (fun (f : {f : Lp ℂ 2 (sliceHaar k) // ‖f‖ ≤ 1})
      (u : Omega k) => inner ℂ (ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))) f.1) := by
  have hU := CompactSpace.uniformContinuous_of_continuous hRow
  rw [Metric.uniformEquicontinuous_iff_right]
  intro ε hε
  have h := uniformContinuous_iff_eventually.mp hU _ (Metric.dist_mem_uniformity hε)
  filter_upwards [h] with uv huv f
  change dist (ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K uv.1)))
    (ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K uv.2))) < ε at huv
  rw [dist_eq_norm] at huv ⊢
  exact (hDiff uv.1 uv.2 f.1 f.2).trans_lt huv
#print axioms transferKernel_integralRep_uniformEquicontinuous

set_option maxHeartbeats 180000 in
theorem transferOperator_compact_of_integral_formula (k : Fin 3 → Nat) (β : ℝ)
    (K : C(Omega k, C(Omega k, ℂ)))
    (hK : ∀ u v : Omega k, K u v = (transferKernel k β u v : ℂ))
    (hRep : ∀ f : Lp ℂ 2 (sliceHaar k), Continuous (fun u : Omega k =>
      inner ℂ (ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))) f))
    (hEq : UniformEquicontinuous (fun
      (f : {f : Lp ℂ 2 (sliceHaar k) // ‖f‖ ≤ 1}) (u : Omega k) =>
      inner ℂ (ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))) f.1))
    (M : ℝ) (hBound : ∀ (u : Omega k) (f : Lp ℂ 2 (sliceHaar k)), ‖f‖ ≤ 1 →
      ‖inner ℂ (ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))) f‖ ≤ M)
    (T : Lp ℂ 2 (sliceHaar k) →L[ℂ] Lp ℂ 2 (sliceHaar k))
    (hT : ∀ f : Lp ℂ 2 (sliceHaar k), T f =ᵐ[sliceHaar k]
      fun u => ∫ v, (transferKernel k β u v : ℂ) * f v ∂sliceHaar k) :
    IsCompactOperator T := by
  let B : {f : Lp ℂ 2 (sliceHaar k) // ‖f‖ ≤ 1} → BoundedContinuousFunction (Omega k) ℂ :=
    fun f => ContinuousMap.linearIsometryBoundedOfCompact (Omega k) ℂ ℂ
      (⟨fun u => inner ℂ (ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))) f.1,
        hRep f.1⟩ : C(Omega k, ℂ))
  have hB : ∀ f u, B f u =
      inner ℂ (ContinuousMap.toLp 2 (sliceHaar k) ℂ (star (K u))) f.1 := fun _ _ => rfl
  have hEqB : Equicontinuous ((↑) : Set.range B → Omega k → ℂ) := by
    apply UniformEquicontinuous.equicontinuous
    rw [Metric.uniformEquicontinuous_iff_right] at hEq ⊢
    intro ε hε
    filter_upwards [hEq ε hε] with uv huv g
    obtain ⟨f, hf⟩ := g.2
    rw [← hf, hB, hB]
    exact huv f
  have hDisk : ∀ (g : BoundedContinuousFunction (Omega k) ℂ) (u : Omega k),
      g ∈ Set.range B → g u ∈ Metric.closedBall (0 : ℂ) M := by
    rintro g u ⟨f, rfl⟩
    rw [Metric.mem_closedBall, dist_zero_right, hB]
    exact hBound u f.1 f.2
  have hC : IsCompact (closure (Set.range B)) :=
    BoundedContinuousFunction.arzela_ascoli _ (isCompact_closedBall _ _) _ hDisk hEqB
  let L : BoundedContinuousFunction (Omega k) ℂ →L[ℂ] Lp ℂ 2 (sliceHaar k) :=
    BoundedContinuousFunction.toLp 2 (sliceHaar k) ℂ
  refine (isCompactOperator_iff_image_closedBall_subset_compact
    T.toLinearMap (r := 1) zero_lt_one).mpr
    ⟨L '' closure (Set.range B), hC.image L.continuous, ?_⟩
  rintro z ⟨f, hf, rfl⟩
  have hf' : ‖f‖ ≤ 1 := by simpa only [Metric.mem_closedBall, dist_zero_right] using hf
  let g := B ⟨f, hf'⟩
  refine ⟨g, subset_closure ⟨⟨f, hf'⟩, rfl⟩, ?_⟩
  apply Lp.ext
  refine (BoundedContinuousFunction.coeFn_toLp 2 (sliceHaar k) ℂ g).trans ?_
  have hIntegral : ∀ u : Omega k, g u = ∫ v,
      (transferKernel k β u v : ℂ) * f v ∂sliceHaar k := by
    intro u
    rw [hB, L2.inner_def]
    apply integral_congr_ae
    filter_upwards [ContinuousMap.coeFn_toLp (p := 2) (𝕜 := ℂ) (sliceHaar k) (star (K u))] with v hv
    rw [hv]
    change f v * star (star (K u v)) = _
    rw [star_star, hK, mul_comm]
  have hAE : (fun u => g u) =ᵐ[sliceHaar k] fun u =>
      ∫ v, (transferKernel k β u v : ℂ) * f v ∂sliceHaar k :=
    Filter.Eventually.of_forall hIntegral
  exact hAE.trans (hT f).symm
#print axioms transferOperator_compact_of_integral_formula

/- The actual finite Wilson one-step transfer operator is compact at fixed regulator
and nonnegative coupling. This does not establish positivity, a spectral gap,
or a continuum limit. -/
set_option maxHeartbeats 180000 in
theorem transferOperator_compact (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) :
    IsCompactOperator (transferOperator k β hβ) := by
  let hJoint := transferKernel_complex_continuous_of_joint k β
    (transferKernel_joint_continuous k β hβ)
  let K := transferKernel_complex_curry k β hJoint
  have hK := transferKernel_complex_curry_apply k β hJoint
  have hRow := transferKernel_L2row_continuous k K
  have hRep := transferKernel_integralRep_continuous k K hRow
  have hEq := transferKernel_integralRep_uniformEquicontinuous k K hRow
    (transferKernel_integralRep_unit_difference_bound k K)
  obtain ⟨M, _hM0, hM⟩ := transferKernel_L2row_uniform_bound k K hRow
  exact transferOperator_compact_of_integral_formula k β K hK hRep hEq M
    (fun u f hf => (transferKernel_integralRep_unit_norm_bound k K u f hf).trans (hM u))
    (transferOperator k β hβ) (transferOperator_apply k β hβ)
#print axioms transferOperator_compact
end
end AxiomWilsonStationaryCandidate
