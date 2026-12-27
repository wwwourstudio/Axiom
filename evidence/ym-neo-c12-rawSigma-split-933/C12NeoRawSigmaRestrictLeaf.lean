import C12FiniteNeutralSourceTypingV4

namespace AxiomFiniteNeutralSourceTyping
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open AxiomWilsonStationaryCandidate
noncomputable section
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩

set_option maxHeartbeats 100000 in
set_option profiler true in
theorem rawRestrict_measurable (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t)) : Measurable (fun u : Config k t => fun l : {l // l ∈ E} => u l.1) := by
  grind [measurable_pi_iff]
#print axioms rawRestrict_measurable
end
end AxiomFiniteNeutralSourceTyping
