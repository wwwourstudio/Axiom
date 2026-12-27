import C12NeoPreferredProofBoundsAccepted
import Mathlib.Tactic.SplitIfs
open Lean Meta Elab Tactic
/-- Diagnostic-only repeated typed application; each step introduces only its
    actual universally quantified residual. Rollback all state. -/
elab "inspect_repeated_sum " n:ident " count " depth:num : tactic =>
  do
    let saved ← Tactic.saveState
    try
      let mut g ← getMainGoal
      for i in [:depth.getNat] do
        let rs ← g.applyConst n.getId
        unless rs.length == 1 do throwError "step {i}: expected one native residual, got {rs.length}"
        let (_, g') ← rs.head!.intros
        g := g'
      setGoals [g]
      evalTactic (← `(tactic| split_ifs))
      let goals ← getGoals
      let diagnostics ← goals.mapM fun g => do return toString (← Meta.ppGoal g)
      let rendered := String.intercalate "\n---\n" diagnostics
      saved.restore
      throwError "diagnostic only; rollback; {goals.length} native residuals:\n{rendered}"
    catch ex =>
      saved.restore
      throw ex
namespace AxiomFiniteNeutralSourceTyping
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open AxiomWilsonStationaryCandidate
noncomputable section
open scoped Classical
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩
local instance : CompactSpace SU2 := su2_compactSpace
local instance : IsTopologicalGroup SU2 := su2_topological_group
local instance : SecondCountableTopology Mat2 :=
  inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → ℂ))
local instance : SecondCountableTopology SU2 :=
  Topology.IsInducing.subtypeVal.secondCountableTopology
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem componentEnergy_continuous_atomicDiagnostic (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  inspect_repeated_sum continuous_finsetSum count 3
#print axioms componentEnergy_continuous_atomicDiagnostic
end
end AxiomFiniteNeutralSourceTyping
