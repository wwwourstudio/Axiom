import C03NeoMirrorIndexContext

open Lean Meta Elab Tactic

/-- Generic native retrieval of a graph-authorized, already-verified premise.
    The caller supplies the exact fully qualified retained declaration name.
    There is no handwritten term construction, search list, or residual solver. -/
elab "verified_premise " n:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let remaining ← goal.applyConst n.getId
      unless remaining.isEmpty do
        throwError "verified_premise: candidate leaves {remaining.length} unresolved goals"
      return []
    catch ex =>
      saved.restore
      throw ex

namespace AxiomWilsonStationaryCandidate
open MassGapArchive.ConstructedDomain
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem finiteSiteMirrorRaw_twice (k : Fin 3 → Nat) (t : Nat) (l : FiniteRawLink k t) : finiteReflectRawLink k t (finiteTimeReflectSite t) (finiteReflectRawLink k t (finiteTimeReflectSite t) l) = l := by
  verified_premise MassGapArchive.ConstructedDomain.finiteSiteRawReflection_involutive
#print axioms finiteSiteMirrorRaw_twice
end AxiomWilsonStationaryCandidate
