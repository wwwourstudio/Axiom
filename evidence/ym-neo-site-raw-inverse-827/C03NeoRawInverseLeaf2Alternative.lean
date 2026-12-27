import C03NeoMirrorIndexContext

namespace AxiomWilsonStationaryCandidate
open MassGapArchive.ConstructedDomain
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem finiteSiteMirrorMaps_right_raw (k : Fin 3 → Nat) (t : Nat) (f : FiniteSitePositiveIndex k t → FiniteSiteNegativeIndex k t) (g : FiniteSiteNegativeIndex k t → FiniteSitePositiveIndex k t) (hf : ∀ l, (f l).1.1 = finiteReflectRawLink k t (finiteTimeReflectSite t) l.1.1) (hg : ∀ l, (g l).1.1 = finiteReflectRawLink k t (finiteTimeReflectSite t) l.1.1) (l : FiniteSiteNegativeIndex k t) : (f (g l)).1.1 = l.1.1 := by
  simp [finiteSiteRawReflection_involutive, hf, hg]
#print axioms finiteSiteMirrorMaps_right_raw
end AxiomWilsonStationaryCandidate
