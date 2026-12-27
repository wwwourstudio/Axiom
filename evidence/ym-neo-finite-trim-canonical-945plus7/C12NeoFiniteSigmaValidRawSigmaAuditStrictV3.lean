import C12NeoFiniteTrimAcceptedPrerequisites
open Lean Meta Elab Tactic Command
syntax "#practice" "{" command* "}" : command
elab_rules : command
  | `(#practice { $cs:command* }) => Lean.withoutModifyingEnv do
      for c in cs do
        elabCommand c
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
namespace AxiomFiniteNeutralSourceTyping
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open AxiomWilsonStationaryCandidate
noncomputable section
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩
def finiteSigmaValid (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (s : MeasurableSpace (Config k t)) : Prop :=
  let m0 : MeasurableSpace (Config k t) :=
    @MeasurableSpace.pi (FiniteRawLink k t) (fun _ => SU2) (fun _ => borel SU2)
  ∃ hs : s ≤ m0,
    @SigmaFinite (Config k t) s (@Measure.trim (Config k t) s m0 (mu k t β) hs)

set_option maxHeartbeats 100000
set_option profiler true
theorem finiteSigmaValid_rawSigma (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) (E : Finset (FiniteRawLink k t)) : finiteSigmaValid k t β (rawSigma k t E) := by
  verified_exists AxiomFiniteNeutralSourceTyping.rawSigma_le via AxiomFiniteNeutralSourceTyping.rawSigmaTrim_sigmaFinite
#print axioms finiteSigmaValid_rawSigma
set_option pp.beta true in
set_option pp.coercions.types true in
set_option pp.funBinderTypes true in
#print finiteSigmaValid_rawSigma
end
end AxiomFiniteNeutralSourceTyping
namespace AxiomNativeExistsFixture
set_option maxHeartbeats 100000 in
theorem positive (n : Nat) : ∃ h : 0 ≤ n, True := by
  verified_exists Nat.zero_le via True.intro
#print axioms positive
set_option maxHeartbeats 100000 in
theorem negative (n : Nat) : ∃ h : 0 ≤ n, False := by
  verified_exists Nat.zero_le via True.intro
#print axioms negative
end AxiomNativeExistsFixture
