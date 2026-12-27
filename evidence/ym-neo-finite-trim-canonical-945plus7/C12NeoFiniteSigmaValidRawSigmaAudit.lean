import C12NeoFiniteTrimAcceptedPrerequisites
open Lean Meta Elab Tactic Command
syntax "#practice" "{" command* "}" : command
elab_rules : command
  | `(#practice { $cs:command* }) => Lean.withoutModifyingEnv do
      for c in cs do
        elabCommand c
/-- Generic native existential witness retrieval from an already verified retained theorem.
    Native constructor application, exact proof of its sole residual from a second retained theorem. -/
elab "verified_exists " w:ident " via " p:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      goal.withContext do
        let wc ← mkConstWithFreshMVarLevels w.getId
        let witness ← specializeRetainedInContext wc (← inferType wc)
        let pc ← mkConstWithFreshMVarLevels p.getId
        let proof ← specializeRetainedInContext pc (← inferType pc)
        let candidate ← mkAppM ``Exists.intro #[witness]
        let remaining ← goal.apply candidate
        unless remaining.length == 1 do throwError "verified_exists: expected one residual"
        for g in remaining do
          unless ← g.checkedAssign proof do throwError "verified_exists: retained proof rejected"
        let assigned ← instantiateMVars (mkMVar goal)
        if assigned.hasMVar then throwError "verified_exists: unresolved metavariables"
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
#practice {
theorem finiteSigmaValid_rawSigma (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) (E : Finset (FiniteRawLink k t)) : finiteSigmaValid k t β (rawSigma k t E) := by
  grind [finiteSigmaValid, rawSigma_le, rawSigmaTrim_sigmaFinite]
#print axioms finiteSigmaValid_rawSigma
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.finiteSigmaValid_rawSigma then throwError "LEAF ISOLATION FAIL"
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
