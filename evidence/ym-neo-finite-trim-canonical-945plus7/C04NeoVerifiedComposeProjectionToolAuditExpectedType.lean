import C04NeoKernelContinuityContext
import C03NeoRawExistingRetrieval
open Lean Meta Elab Tactic
/-- Generic exact native term elaboration of two graph-retained premises. Explicit
    argument holes are mechanically derived from retained declaration binder metadata.
    No authored specialization; exact native expected-type checking and rollback. -/
def retainedTermHoles (n : TSyntax `ident) : TacticM (TSyntax `term) := withMainContext do
  let info ← getConstInfo n.getId
  let count ← forallTelescopeReducing info.type fun xs _ => do
    let mut c := 0
    for x in xs do
      if (← x.fvarId!.getDecl).binderInfo.isExplicit then c := c + 1
    return c
  let mut term ← `(term| $n:ident)
  for _ in [:count] do
    term ← `(term| $term _)
  return term
elab "verified_compose " c:ident " using " a:ident "," b:ident : tactic => do
  let saved ← Tactic.saveState
  try
    let outer ← retainedTermHoles a
    let inner ← retainedTermHoles b
    let term ← `(term| $c:ident $outer $inner)
    closeMainGoalUsing `verified_compose fun target _ => elabTermEnsuringType term target
  catch ex =>
    saved.restore
    throw ex
/-- Native conjunction projection of a retained declaration, both directions explicitly testable. -/
elab "verified_project_left " n:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let thm ← mkConstWithFreshMVarLevels n.getId
      let candidate ← mapForallTelescope (fun e => mkAppM ``And.left #[e]) thm
      let remaining ← goal.apply candidate
      unless remaining.isEmpty do throwError "verified_project_left: {remaining.length} residual goals"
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
      unless remaining.isEmpty do throwError "verified_project_right: {remaining.length} residual goals"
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

#check Real.continuous_exp
#check Continuous.prodMk_left
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem transferExp_continuous : Continuous Real.exp := by
  verified_premise Real.continuous_exp
#print axioms transferExp_continuous
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem transferStep_parameter_continuous (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  verified_compose Continuous.comp' using AxiomWilsonStationaryCandidate.stepWeight_continuous, Continuous.prodMk_left
#print axioms transferStep_parameter_continuous
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem transferStep_parameter_continuous_reversed (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  verified_compose Continuous.comp' using Continuous.prodMk_left, AxiomWilsonStationaryCandidate.stepWeight_continuous
#print axioms transferStep_parameter_continuous_reversed
set_option maxHeartbeats 100000 in
theorem transferStep_parameter_continuous_comp (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  verified_compose Continuous.comp using AxiomWilsonStationaryCandidate.stepWeight_continuous, Continuous.prodMk_left
#print axioms transferStep_parameter_continuous_comp
set_option maxHeartbeats 100000 in
theorem transferStep_parameter_continuous_comp_reversed (k : Fin 3 → Nat) (β : ℝ) (a : TemporalSlice k) : Continuous fun x : Omega k × Omega k => stepWeight k β x.1 a x.2 := by
  verified_compose Continuous.comp using Continuous.prodMk_left, AxiomWilsonStationaryCandidate.stepWeight_continuous
#print axioms transferStep_parameter_continuous_comp_reversed
end
end AxiomWilsonStationaryCandidate
namespace AxiomNativeCompositionFixture
set_option maxHeartbeats 100000 in
theorem positive : Continuous (fun x : ℝ => x) := by
  verified_compose Continuous.comp' using continuous_id, continuous_id
#print axioms positive
set_option maxHeartbeats 100000 in
theorem negative : False := by
  verified_compose Continuous.comp' using continuous_id, continuous_id
#print axioms negative
end AxiomNativeCompositionFixture
