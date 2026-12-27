import C12FiniteNeutralSourceTypingV4

namespace AxiomFiniteNeutralSourceTyping
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open AxiomWilsonStationaryCandidate
noncomputable section
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩

set_option maxHeartbeats 100000 in
set_option profiler true in
theorem rawSigma_le_of_rawRestrict_measurable (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t)) (hm : Measurable (fun u : Config k t => fun l : {l // l ∈ E} => u l.1)) : rawSigma k t E ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  grind [measurable_iff_comap_le, rawSigma]
#print axioms rawSigma_le_of_rawRestrict_measurable
end
end AxiomFiniteNeutralSourceTyping
