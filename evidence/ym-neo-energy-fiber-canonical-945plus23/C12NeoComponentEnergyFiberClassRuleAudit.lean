import C12NeoPreferredProofBoundsAccepted
import Mathlib.Tactic.SplitIfs
open Lean Meta Elab Tactic
/-- Generic native finite-sum/case structural retrieval. The caller supplies an
    exact retained finite-sum rule, number of actual observed nested sums, and
    exact retained leaf rules. Every leaf is tried with every retained rule
    transactionally; nothing is accepted unless all native residuals close.
    Native split_ifs may expose fixed guard cases; no case-specific witness is
    supplied. -/
elab "verified_fixed_sum_cases " n:ident " count " depth:num " using " a:ident "," b:ident : tactic =>
  do
    let original ← Tactic.saveState
    try
      let start ← getMainGoal
      let mut g := start
      for i in [:depth.getNat] do
        let rs ← g.applyConst n.getId
        unless rs.length == 1 do throwError "step {i}: expected one native residual, got {rs.length}"
        let (_, g') ← rs.head!.intros
        g := g'
      setGoals [g]
      evalTactic (← `(tactic| try split_ifs))
      evalTactic (← `(tactic| all_goals (try dsimp only; try split_ifs)))
      let goals ← getGoals
      for branch in goals do
        let diagnostic ← Meta.ppGoal branch
        logInfo m!"NATIVE_BRANCH\n{diagnostic}"
        let mut accepted := false
        let mut failures : List String := []
        for name in [a.getId,b.getId] do
          if !accepted then
            let before ← Meta.saveState
            try
              let rs ← branch.applyConst name
              for m in rs do unless ← m.isAssigned do m.assumption
              let assigned ← instantiateMVars (mkMVar branch)
              if assigned.hasMVar then throwError "leaf has residual metavariables"
              accepted := true
              logInfo m!"RETAINED_LEAF {name}"
            catch ex =>
              failures := failures ++ [← ex.toMessageData.toString]
              before.restore
        unless accepted do throwError "no retained exact premise closes this native branch:\n{diagnostic}\n{String.intercalate "\n---\n" failures}"
      let assigned ← instantiateMVars (mkMVar start)
      if assigned.hasMVar then throwError "root still has residual metavariables"
      setGoals []
    catch ex =>
      original.restore
      throw ex
/-- Specialize only syntactic declaration binders; do not unfold the terminal proposition. -/
partial def specializeRetainedStrict (e : Expr) (ty : Expr) : MetaM Expr := do
  match ty.consumeMData with
  | .forallE name domain body bi =>
    let arg ← do
      if let some decl := (← getLCtx).findFromUserName? name then
        if ← isDefEq decl.type domain then pure decl.toExpr
        else throwError "retained strict: local binder type mismatch"
      else if bi.isInstImplicit then synthInstance domain
      else if ← isProp domain then
        let m ← mkFreshExprMVar domain
        m.mvarId!.assumption
        instantiateMVars m
      else throwError "retained strict: missing exact named binder {name}"
    specializeRetainedStrict (mkApp e arg) (body.instantiate1 arg)
  | _ => pure e
/-- Generic exact native Exists constructor using target's actual dependent predicate,
    and exact proof terms only from two retained declarations. Transactional checks. -/
elab "verified_exists " w:ident " via " p:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      goal.withContext do
        let target ← whnf (← goal.getType)
        let args := target.getAppArgs
        unless target.getAppFn.isConstOf ``Exists && args.size == 2 do
          throwError "verified_exists: target not existential"
        let wc ← mkConstWithFreshMVarLevels w.getId
        let witness ← specializeRetainedStrict wc (← inferType wc)
        let pc ← mkConstWithFreshMVarLevels p.getId
        let proof ← specializeRetainedStrict pc (← inferType pc)
        unless ← isDefEq (← inferType witness) args[0]! do throwError "verified_exists: witness type mismatch"
        unless ← isDefEq (← inferType proof) (mkApp args[1]! witness) do throwError "verified_exists: dependent proof mismatch"
        let ctor ← mkConstWithFreshMVarLevels ``Exists.intro
        let candidate := mkAppN ctor #[args[0]!, args[1]!, witness, proof]
        unless ← isDefEq (← inferType candidate) target do throwError "verified_exists: constructor result type mismatch"
        let candidate ← instantiateMVars candidate
        if candidate.hasMVar then throwError "verified_exists: unresolved metavariables"
        unless ← goal.checkedAssign candidate do throwError "verified_exists: native assignment rejected"
        return []
    catch ex =>
      saved.restore
      throw ex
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
/-- Register only a proved class witness from a graph-retained theorem. Native synthesis
    must close the actual target with no metavariables, otherwise restore the transaction. -/
elab "verified_class_rule_via " r:ident " using " n:ident : tactic =>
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
          let pending ← mkFreshExprMVar target
          let rs ← pending.mvarId!.applyConst r.getId
          for m in rs do
            unless ← m.isAssigned do
              let p ← m.withContext do synthInstance (← m.getType)
              unless ← m.checkedAssign p do throwError "retained class rule: residual class assignment rejected"
          let instanceProof ← instantiateMVars pending
          if instanceProof.hasMVar then throwError "retained class rule: unresolved class result"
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
theorem componentEnergy_continuous (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Continuous (componentEnergy k t m) := by
  verified_fixed_sum_cases continuous_finsetSum count 3 using AxiomFiniteNeutralSourceTyping.preferredTrace_continuous, continuous_const
#print axioms componentEnergy_continuous
set_option maxHeartbeats 100000 in
theorem componentEnergy_measurable (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Measurable (componentEnergy k t m) := by
  verified_chain_local Continuous.measurable via AxiomFiniteNeutralSourceTyping.componentEnergy_continuous
#print axioms componentEnergy_measurable
set_option maxHeartbeats 100000 in
theorem energyFiberSigma_le (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) := by
  verified_chain_local AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_of_measurable via AxiomFiniteNeutralSourceTyping.componentEnergy_measurable
#print axioms energyFiberSigma_le
set_option maxHeartbeats 100000 in
theorem energyFiberSigmaTrim_sigmaFinite (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) (m : Masks k t) : @SigmaFinite (Config k t) (energyFiberSigma k t m) (@Measure.trim (Config k t) (energyFiberSigma k t m) (inferInstance : MeasurableSpace (Config k t)) (mu k t β) (energyFiberSigma_le k t m)) := by
  verified_class_rule_via MeasureTheory.IsFiniteMeasure.toSigmaFinite using AxiomFiniteNeutralSourceTyping.finiteMu_probability
#print axioms energyFiberSigmaTrim_sigmaFinite
set_option maxHeartbeats 100000 in
theorem finiteSigmaValid_energyFiberSigma (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) (m : Masks k t) : finiteSigmaValid k t β (energyFiberSigma k t m) := by
  verified_exists AxiomFiniteNeutralSourceTyping.energyFiberSigma_le via AxiomFiniteNeutralSourceTyping.energyFiberSigmaTrim_sigmaFinite
#print axioms finiteSigmaValid_energyFiberSigma
set_option pp.beta true in
set_option pp.coercions.types true in
set_option pp.funBinderTypes true in
#print componentEnergy_continuous
set_option pp.beta true in
set_option pp.coercions.types true in
set_option pp.funBinderTypes true in
#print componentEnergy_measurable
set_option pp.beta true in
set_option pp.coercions.types true in
set_option pp.funBinderTypes true in
#print energyFiberSigma_le
set_option pp.beta true in
set_option pp.coercions.types true in
set_option pp.funBinderTypes true in
set_option pp.explicit true in
#print energyFiberSigmaTrim_sigmaFinite
set_option pp.beta true in
set_option pp.coercions.types true in
set_option pp.funBinderTypes true in
#print finiteSigmaValid_energyFiberSigma

end
end AxiomFiniteNeutralSourceTyping


namespace AxiomNativeClassRuleFixture
theorem positive (p : Prop) (hp : p) : p := by
  verified_class_rule_via Fact.out using Fact.mk
#print axioms positive
end AxiomNativeClassRuleFixture
#practice {
namespace AxiomNativeClassRuleFixture
theorem negative (p q : Prop) (hp : p) : q := by
  verified_class_rule_via Fact.out using Fact.mk
#print axioms negative
end AxiomNativeClassRuleFixture
}
