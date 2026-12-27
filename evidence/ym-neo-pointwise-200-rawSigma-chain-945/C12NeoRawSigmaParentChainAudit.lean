import C12NeoRawSigmaAcceptedPrerequisites
open Lean Meta Elab Tactic
/-- Generic two retained premise native retrieval. No custom proof term or assumptions.
    All residuals must close by the second retained declaration or rollback. -/
elab "verified_chain " n:ident " via " p:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let remaining ← goal.applyConst n.getId
      let mut residual : List MVarId := []
      for g in remaining do
        let (_, nextGoal) ← g.intros
        residual := residual ++ (← nextGoal.applyConst p.getId)
      unless residual.isEmpty do
        throwError "verified_chain: {residual.length} unresolved goals"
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
theorem rawSigma_le (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t)) : rawSigma k t E ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  verified_chain AxiomFiniteNeutralSourceTyping.rawSigma_le_of_rawRestrict_measurable via AxiomFiniteNeutralSourceTyping.rawRestrict_measurable
#print axioms rawSigma_le
#print rawRestrict_coordinate_measurable
#print rawRestrict_measurable
#print rawSigma_le_of_rawRestrict_measurable
#print rawSigma_le
end
end AxiomFiniteNeutralSourceTyping
namespace AxiomFiniteNeutralSourceChainFixture
set_option maxHeartbeats 100000 in
theorem unrelatedPositive (a : Nat) : a = a := by
  verified_chain Nat.succ.inj via Eq.refl
#print axioms unrelatedPositive
set_option maxHeartbeats 100000 in
theorem unrelatedNegative (a b : Nat) : a = b := by
  verified_chain Nat.succ.inj via Eq.refl
#print axioms unrelatedNegative
end AxiomFiniteNeutralSourceChainFixture
