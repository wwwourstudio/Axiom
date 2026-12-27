import C04NeoKernelContinuityContext
open Lean Elab Command
syntax "#practice" "{" command* "}" : command
elab_rules : command
  | `(#practice { $cs:command* }) => Lean.withoutModifyingEnv do
      for c in cs do
        elabCommand c
set_option maxHeartbeats 100000
set_option profiler true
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

#practice {
theorem transferStep_aestronglyMeasurable (k : Fin 3 → Nat) (β : ℝ) : ∀ (x : Omega k × Omega k), AEStronglyMeasurable (fun a => stepWeight k β x.1 a x.2) (temporalHaar k) := by
  grind [stepWeight_integrable, stepWeight_section_continuous, Integrable.aestronglyMeasurable]
#print axioms transferStep_aestronglyMeasurable
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aestronglyMeasurable then throwError "LEAF ISOLATION FAIL transferStep_aestronglyMeasurable"

#practice {
theorem transferStep_aeNorm_le_one (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) : ∀ (x : Omega k × Omega k), ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, ‖stepWeight k β x.1 a x.2‖ ≤ (1 : ℝ) := by
  grind [stepWeight_bounds, transferFloor_pos, Filter.Eventually.of_forall]
#print axioms transferStep_aeNorm_le_one
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeNorm_le_one then throwError "LEAF ISOLATION FAIL transferStep_aeNorm_le_one"

#practice {
theorem transferStep_bound_integrable (k : Fin 3 → Nat) : Integrable (fun _ : TemporalSlice k => (1 : ℝ)) (temporalHaar k) := by
  grind [integrable_const]
#print axioms transferStep_bound_integrable
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_bound_integrable then throwError "LEAF ISOLATION FAIL transferStep_bound_integrable"

#practice {
theorem transferStep_aeContinuous (k : Fin 3 → Nat) (β : ℝ) : ∀ᵐ (a : TemporalSlice k) ∂temporalHaar k, Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  grind [Filter.Eventually.of_forall, Continuous.comp]
#print axioms transferStep_aeContinuous
}
run_cmd do if (← getEnv).contains `AxiomWilsonStationaryCandidate.transferStep_aeContinuous then throwError "LEAF ISOLATION FAIL transferStep_aeContinuous"

end
end AxiomWilsonStationaryCandidate
