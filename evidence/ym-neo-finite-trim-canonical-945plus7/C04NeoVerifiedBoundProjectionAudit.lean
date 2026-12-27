import C04NeoKernelContinuityContext
open Lean Meta Elab Tactic
/-- Native conjunction projection of a retained declaration, both directions explicitly testable. -/
elab "verified_project_left " n:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let thm ← mkConstWithFreshMVarLevels n.getId
      let candidate ← mapForallTelescope (fun e => mkAppM ``And.left #[e]) thm
      let remaining ← goal.apply candidate
      for g in remaining do g.assumption
      let assigned ← instantiateMVars (mkMVar goal)
      if assigned.hasMVar then throwError "verified_project_left: unassigned metavariables"
      return []
    catch ex =>
      saved.restore
      throw ex
elab "verified_project_right " n:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let thm ← mkConstWithFreshMVarLevels n.getId
      let candidate ← mapForallTelescope (fun e => mkAppM ``And.right #[e]) thm
      let remaining ← goal.apply candidate
      for g in remaining do g.assumption
      let assigned ← instantiateMVars (mkMVar goal)
      if assigned.hasMVar then throwError "verified_project_right: unassigned metavariables"
      return []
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
theorem stepWeight_upper_projection (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : stepWeight k β x.1 a x.2 ≤ 1 := by
  verified_project_right AxiomWilsonStationaryCandidate.stepWeight_bounds
#print axioms stepWeight_upper_projection
set_option maxHeartbeats 100000 in
theorem stepWeight_upper_projection_other (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : stepWeight k β x.1 a x.2 ≤ 1 := by
  verified_project_left AxiomWilsonStationaryCandidate.stepWeight_bounds
#print axioms stepWeight_upper_projection_other
set_option maxHeartbeats 100000 in
theorem stepWeight_lower_projection (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : transferFloor k β ≤ stepWeight k β x.1 a x.2 := by
  verified_project_left AxiomWilsonStationaryCandidate.stepWeight_bounds
#print axioms stepWeight_lower_projection
set_option maxHeartbeats 100000 in
theorem stepWeight_lower_projection_other (k : Fin 3 → Nat) (β : ℝ) (hβ : 0 ≤ β) (x : Omega k × Omega k) (a : TemporalSlice k) : transferFloor k β ≤ stepWeight k β x.1 a x.2 := by
  verified_project_right AxiomWilsonStationaryCandidate.stepWeight_bounds
#print axioms stepWeight_lower_projection_other
end
end AxiomWilsonStationaryCandidate
namespace AxiomNativeProjectionFixture
set_option maxHeartbeats 100000 in
theorem positive (p q : Prop) (hp : p) (hq : q) : q := by
  verified_project_right And.intro
#print axioms positive
set_option maxHeartbeats 100000 in
theorem negative (p q : Prop) (hp : p) : q := by
  verified_project_right And.intro
#print axioms negative
end AxiomNativeProjectionFixture
