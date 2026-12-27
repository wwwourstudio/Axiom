import C12FiniteNeutralSourceTypingV4
import C03NeoRawExistingRetrieval
import Lean.Meta.Tactic.LibrarySearch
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

open Lean Meta Elab Tactic
/-- Generic checked Iff.mpr library retrieval, using only graph-retained names.
    Native library direction elaboration, structural forall intros and second premise
    application. Transaction rolls back if any residual remains. -/
elab "verified_iff_mpr " n:ident " via " p:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let candidate ← Meta.LibrarySearch.mkLibrarySearchLemma n.getId .mpr
      let remaining ← goal.apply candidate
      let mut residual : List MVarId := []
      for g in remaining do
        let (_, nextGoal) ← g.intros
        residual := residual ++ (← nextGoal.applyConst p.getId)
      unless residual.isEmpty do
        let diagnostics ← residual.mapM fun g => do return toString (← Meta.ppGoal g)
        throwError "verified_iff_mpr: {residual.length} residuals: {String.intercalate "\n---\n" diagnostics}"
      return []
    catch ex =>
      saved.restore
      throw ex

namespace AxiomFiniteNeutralSourceTyping
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open AxiomWilsonStationaryCandidate
noncomputable section
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem rawRestrict_measurable (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t)) : Measurable (fun u : Config k t => fun l : {l // l ∈ E} => u l.1) := by
  verified_iff_mpr measurable_pi_iff via AxiomFiniteNeutralSourceTyping.rawRestrict_coordinate_measurable
#print axioms rawRestrict_measurable
end
end AxiomFiniteNeutralSourceTyping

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
