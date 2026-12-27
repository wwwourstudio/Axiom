import C03NeoMirrorIndexContext

namespace AxiomWilsonStationaryCandidate
open MassGapArchive.ConstructedDomain
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem finiteSiteMirrorRaw_twice (k : Fin 3 → Nat) (t : Nat) (l : FiniteRawLink k t) : finiteReflectRawLink k t (finiteTimeReflectSite t) (finiteReflectRawLink k t (finiteTimeReflectSite t) l) = l := by
  exact?
#print axioms finiteSiteMirrorRaw_twice
end AxiomWilsonStationaryCandidate
