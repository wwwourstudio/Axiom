import C12NeoMinimalRawSigmaStandaloneBeta
import Mathlib.MeasureTheory.Measure.Trim
open Lean Meta Elab Tactic
/-- Native specialization of one graph-retained theorem using exact named local binders,
    checked propositional local assumption, or registered typeclass resolution only. -/
partial def specializeRetainedInContext (e : Expr) (ty : Expr) : MetaM Expr := do
  let ty ← whnf ty
  match ty with
  | .forallE name domain body bi =>
    let arg ← do
      if let some decl := (← getLCtx).findFromUserName? name then
        if ← isDefEq decl.type domain then
          pure decl.toExpr
        else throwError "retained instance: named local binder type mismatch"
      else if bi.isInstImplicit then synthInstance domain
      else if ← isProp domain then
        let m ← mkFreshExprMVar domain
        m.mvarId!.assumption
        instantiateMVars m
      else throwError "retained instance: missing exact named binder {name}"
    specializeRetainedInContext (mkApp e arg) (body.instantiate1 arg)
  | _ => pure e
/-- Register only a proved class witness from a graph-retained theorem. Native synthesis
    must close the actual target with no metavariables, otherwise restore the transaction. -/
elab "verified_class_via " n:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      goal.withContext do
        let c ← mkConstWithFreshMVarLevels n.getId
        let proof ← specializeRetainedInContext c (← inferType c)
        let proof ← instantiateMVars proof
        if proof.hasMVar then throwError "retained instance: unresolved premise metavariables"
        let cls ← inferType proof
        let target ← goal.getType
        let fn ← withLocalDecl `retainedInstance BinderInfo.instImplicit cls fun inst => do
          let instanceProof ← synthInstance target
          mkLambdaFVars #[inst] instanceProof
        let candidate ← instantiateMVars (mkApp fn proof)
        if candidate.hasMVar then throwError "retained instance: unresolved result metavariables"
        unless ← goal.checkedAssign candidate do throwError "retained instance: native assignment rejected"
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
theorem finiteMu_probability (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) : IsProbabilityMeasure (mu k t β) := by
  grind [finiteWilsonMeasure_probability, mu]
#print axioms finiteMu_probability
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem rawSigmaTrim_sigmaFinite (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) (E : Finset (FiniteRawLink k t)) : @SigmaFinite (Config k t) (rawSigma k t E) (@Measure.trim (Config k t) (rawSigma k t E) (inferInstance : MeasurableSpace (Config k t)) (mu k t β) (rawSigma_le k t E)) := by
  verified_class_via AxiomFiniteNeutralSourceTyping.finiteMu_probability
#print axioms rawSigmaTrim_sigmaFinite
#print rawSigmaTrim_sigmaFinite
end
end AxiomFiniteNeutralSourceTyping
namespace AxiomNativeClassFixture
set_option maxHeartbeats 100000 in
theorem positive (p : Prop) (hp : p) : Fact p := by
  verified_class_via Fact.mk
#print axioms positive
set_option maxHeartbeats 100000 in
theorem negative (p q : Prop) (hp : p) : Fact q := by
  verified_class_via Fact.mk
#print axioms negative
end AxiomNativeClassFixture
