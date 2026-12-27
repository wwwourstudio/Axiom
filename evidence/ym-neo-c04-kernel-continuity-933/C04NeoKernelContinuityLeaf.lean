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
#check stepWeight_continuous
#check stepWeight_bounds
#check MeasureTheory.continuous_of_dominated
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem transferKernel_continuous (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : Continuous (fun q : Omega k × Omega k => transferKernel k β q.1 q.2) := by
  grind [stepWeight_continuous, stepWeight_bounds, MeasureTheory.continuous_of_dominated]
#print axioms transferKernel_continuous
end
end AxiomWilsonStationaryCandidate
