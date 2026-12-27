import C12NeoRawSigmaAcceptedPrerequisites
namespace AxiomFiniteNeutralSourceTyping
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open AxiomWilsonStationaryCandidate
noncomputable section
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem rawSigma_le (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t)) : rawSigma k t E ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [rawSigma_le_of_rawRestrict_measurable, rawRestrict_measurable]
#print axioms rawSigma_le
end
end AxiomFiniteNeutralSourceTyping
