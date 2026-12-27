import C12FiniteNeutralSourceTypingV4
import C03NeoRawExistingRetrieval
namespace AxiomFiniteNeutralSourceTyping
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open AxiomWilsonStationaryCandidate
noncomputable section
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem rawRestrict_coordinate_measurable (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t)) (l : {l // l ∈ E}) : Measurable (fun u : Config k t => u l.1) := by
  verified_premise measurable_pi_apply
#print axioms rawRestrict_coordinate_measurable
end
end AxiomFiniteNeutralSourceTyping
