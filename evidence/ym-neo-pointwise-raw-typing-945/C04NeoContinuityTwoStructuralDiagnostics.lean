import C04NeoContinuityAcceptedTwo
open Lean Meta Elab Tactic
/-- Diagnostic-only retained premise application: no proof is returned. -/
elab "inspect_verified_premise " n:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let (_, focused) ← goal.intros
      let remaining ← focused.applyConst n.getId
      let diagnostics ← remaining.mapM fun g => do
        return toString (← Meta.ppGoal g)
      let rendered := String.intercalate "\n---\n" diagnostics
      saved.restore
      throwError "diagnostic only: {remaining.length} residual goals, transaction rolled back\n{rendered}"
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
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem transferStep_aeNorm_le_one (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  inspect_verified_premise Filter.Eventually.of_forall
#print axioms transferStep_aeNorm_le_one
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem transferStep_aeContinuous (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  inspect_verified_premise Filter.Eventually.of_forall
#print axioms transferStep_aeContinuous

end
end AxiomWilsonStationaryCandidate
