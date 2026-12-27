import C04NeoKernelContinuityContext
import Lean.Meta.Tactic.LibrarySearch
open Lean Meta Elab Tactic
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
namespace AxiomWilsonStationaryCandidate
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open scoped ENNReal ComplexConjugate
local instance : CompactSpace SU2 := su2_compactSpace
local instance : IsTopologicalGroup SU2 := su2_topological_group
local instance : SecondCountableTopology Mat2 :=
  inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → ℂ))
local instance : SecondCountableTopology SU2 :=
  Topology.IsInducing.subtypeVal.secondCountableTopology
noncomputable section
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩
local instance : IsProbabilityMeasure su2NormalizedHaar := ⟨su2NormalizedHaar_univ⟩
local instance : Measure.IsMulLeftInvariant su2NormalizedHaar := by
  unfold su2NormalizedHaar
  infer_instance
local instance : Measure.IsMulRightInvariant su2NormalizedHaar := su2NormalizedHaar_right_invariant

#check abs_le
#check Continuous.comp'
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem transferStep_norm_le_one (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  simp
  inspect_retained_iff_mpr abs_le
#print axioms transferStep_norm_le_one
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem transferStep_parameter_continuous (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  inspect_retained Continuous.comp'
#print axioms transferStep_parameter_continuous
end
end AxiomWilsonStationaryCandidate
