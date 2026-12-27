import C12FiniteNeutralSourceTypingV4
open Lean Meta Elab Tactic
/-- Diagnostic-only retained premise application: no proof is returned. -/
elab "inspect_verified_premise " n:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let remaining ← goal.applyConst n.getId
      let diagnostics ← remaining.mapM fun g => do
        return toString (← Meta.ppGoal g)
      let rendered := String.intercalate "\n---\n" diagnostics
      saved.restore
      throwError "diagnostic only: {remaining.length} residual goals, transaction rolled back\n{rendered}"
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
  inspect_verified_premise measurable_pi_iff
#print axioms rawRestrict_measurable
end
end AxiomFiniteNeutralSourceTyping
