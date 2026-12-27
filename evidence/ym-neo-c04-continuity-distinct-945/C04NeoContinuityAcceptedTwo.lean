import C04NeoKernelContinuityContext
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

theorem transferStep_aestronglyMeasurable (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  simp [stepWeight_integrable, Integrable.aestronglyMeasurable]
#print axioms transferStep_aestronglyMeasurable

theorem transferStep_bound_integrable (k : Fin 3 → Nat) : Integrable (fun _ : TemporalSlice k => (1 : ℝ)) (temporalHaar k) := by
  simp
#print axioms transferStep_bound_integrable

end
end AxiomWilsonStationaryCandidate
