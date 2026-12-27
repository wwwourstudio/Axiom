import C03NeoMirrorIndexContext

namespace AxiomWilsonStationaryCandidate
open MassGapArchive.ConstructedDomain
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem finiteSiteMirrorMaps_left_raw (k : Fin 3 → Nat) (t : Nat) (f : FiniteSitePositiveIndex k t → FiniteSiteNegativeIndex k t) (g : FiniteSiteNegativeIndex k t → FiniteSitePositiveIndex k t) (hf : ∀ l, (f l).1.1 = finiteReflectRawLink k t (finiteTimeReflectSite t) l.1.1) (hg : ∀ l, (g l).1.1 = finiteReflectRawLink k t (finiteTimeReflectSite t) l.1.1) (l : FiniteSitePositiveIndex k t) : (g (f l)).1.1 = l.1.1 := by
  simp [finiteSiteRawReflection_involutive, hf, hg]
#print axioms finiteSiteMirrorMaps_left_raw
end AxiomWilsonStationaryCandidate
