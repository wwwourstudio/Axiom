import C12NeoSourceEnergyPrerequisites
import Lean.Meta.Tactic.LibrarySearch
open Lean Meta Elab Tactic
/-- Native exact retained constructor/lemma application to a goal with two proof
    residuals, then exact retained premises in order. Only existing local assumptions
    may close any further residual, and the whole transaction must close. -/
elab "verified_two_premises " c:ident " using " a:ident "," b:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let remaining ← goal.applyConst c.getId
      unless remaining.length == 2 do throwError "verified_two_premises: expected two native residuals, got {remaining.length}"
      for (g, n) in remaining.zip [a.getId, b.getId] do
        unless ← g.isAssigned do
          let more ← g.applyConst n
          for m in more do
            unless ← m.isAssigned do m.assumption
      let assigned ← instantiateMVars (mkMVar goal)
      if assigned.hasMVar then throwError "verified_two_premises: unresolved metavariables"
      return []
    catch ex =>
      saved.restore
      throw ex
/-- Native retained theorem application, diagnostic only; state rollback on all paths. -/
elab "inspect_retained " n:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let remaining ← goal.applyConst n.getId
      let diagnostics ← remaining.mapM fun g => do return toString (← Meta.ppGoal g)
      let rendered := String.intercalate "\n---\n" diagnostics
      saved.restore
      throwError "diagnostic only: {remaining.length} residual goals, rollback\n{rendered}"
    catch ex =>
      saved.restore
      throw ex
/-- Native Iff.mpr specialization of a graph-retained declaration, diagnostic only. -/
elab "inspect_retained_iff_mpr " n:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let candidate ← Meta.LibrarySearch.mkLibrarySearchLemma n.getId .mpr
      let remaining ← goal.apply candidate
      let diagnostics ← remaining.mapM fun g => do return toString (← Meta.ppGoal g)
      let rendered := String.intercalate "\n---\n" diagnostics
      saved.restore
      throwError "diagnostic only: {remaining.length} residual goals, rollback\n{rendered}"
    catch ex =>
      saved.restore
      throw ex
namespace AxiomFiniteNeutralSourceTyping
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open AxiomWilsonStationaryCandidate
open scoped ENNReal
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
theorem preferredTrace_continuous (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  verified_two_premises Continuous.sub using continuous_const, AxiomWilsonStationaryCandidate.finitePlaquetteDefect_continuous
#print axioms preferredTrace_continuous
set_option maxHeartbeats 100000 in
theorem preferredTrace_continuous_reversed (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : Continuous (preferredTrace k t x d e hde) := by
  verified_two_premises Continuous.sub using AxiomWilsonStationaryCandidate.finitePlaquetteDefect_continuous, continuous_const
#print axioms preferredTrace_continuous_reversed
set_option maxHeartbeats 100000 in
theorem preferredTrace_abs_le_one (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : |preferredTrace k t x d e hde u| ≤ (1 : ℝ) := by
  inspect_retained_iff_mpr abs_le
#print axioms preferredTrace_abs_le_one
set_option maxHeartbeats 100000 in
theorem componentEnergy_continuous (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  inspect_retained continuous_finsetSum
#print axioms componentEnergy_continuous
end
end AxiomFiniteNeutralSourceTyping
namespace AxiomNativeTwoPremiseFixture
set_option maxHeartbeats 100000 in
theorem positive : Continuous (fun x : ℝ => x + x) := by
  verified_two_premises Continuous.add using continuous_id, continuous_id
#print axioms positive
set_option maxHeartbeats 100000 in
theorem negative : False := by
  verified_two_premises Continuous.add using continuous_id, continuous_id
#print axioms negative
end AxiomNativeTwoPremiseFixture
