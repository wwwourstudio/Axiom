import C12NeoNestedEnergyFiberAcceptedPrereqs
open Lean Meta Elab Tactic Command
/-- Bounded native sum-congruence on an exact retained definition. Do not
    ask native reflexivity to unfold actual nontrivial trace equality.
    Structural quantified residuals are introduced, and true fixed guards
    split by native split_ifs. Only exact retained leaf proofs or syntactically
    reflexive leaves are accepted. -/
elab "verified_fixed_sum_equality_exact " n:ident " count " depth:num " using " a:ident " unfolding " d:ident : tactic =>
  do
    let original ← Tactic.saveState
    try
      let start ← getMainGoal
      if d.getId != `no_unfold then evalTactic (← `(tactic| unfold $d))
      let mut g ← getMainGoal
      for j in [:depth.getNat] do
        let rs ← withTransparency .reducible (g.applyConst n.getId)
        let mut pending : List MVarId := []
        for r in rs do
          unless ← r.isAssigned do
            let ty ← instantiateMVars (← r.getType)
            if ty.consumeMData.isForall then
              pending := pending ++ [r]
            else
              withTransparency .reducible r.refl
        unless pending.length == 1 do
          let diagnostics ← pending.mapM fun r => do return toString (← Meta.ppGoal r)
          throwError "sum step {j}: expected one quantified residual, got {pending.length}\n{String.intercalate "\n" diagnostics}"
        let (_, next) ← pending.head!.intros
        g := next
      setGoals [g]
      evalTactic (← `(tactic| try split_ifs))
      evalTactic (← `(tactic| all_goals (try dsimp only; try split_ifs)))
      let goals ← getGoals
      for branch in goals do
        let diagnostic ← Meta.ppGoal branch
        let ty ← instantiateMVars (← branch.getType)
        let args := ty.getAppArgs
        if ty.getAppFn.isConstOf ``Eq && args.size == 3 && args[1]! == args[2]! then
          branch.refl
          logInfo "NATIVE_SYNTACTIC_REFLEXIVE_BRANCH"
        else
          let prior ← Meta.saveState
          try
            let rs ← branch.applyConst a.getId
            for r in rs do unless ← r.isAssigned do r.assumption
            let assigned ← instantiateMVars (mkMVar branch)
            if assigned.hasMVar then throwError "retained equality has residual metas"
            logInfo m!"RETAINED_LEAF {a.getId}\n{diagnostic}"
          catch ex =>
            let err ← ex.toMessageData.toString
            prior.restore
            throwError "native branch unresolved:\n{diagnostic}\n{err}"
      let result ← instantiateMVars (mkMVar start)
      if result.hasMVar then throwError "sum equality unresolved root metavariables"
      setGoals []
    catch ex =>
      original.restore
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
theorem componentEnergy_congr_retained (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (u v : Config k t) (huv : ∀ l ∈ m.E, u l = v l) : componentEnergy k t m u = componentEnergy k t m v := by
  verified_fixed_sum_equality_exact Finset.sum_congr count 3 using AxiomFiniteNeutralSourceTyping.retainedPlaquetteTrace_congr unfolding componentEnergy
#print axioms componentEnergy_congr_retained
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print componentEnergy_congr_retained
end
end AxiomFiniteNeutralSourceTyping

namespace AxiomNativeFixedSumEqualityExactFixture
open scoped Classical
theorem positive : (∑ i : Fin 2, if i = 0 then (2 : Nat) else 0) = ∑ i : Fin 2, if i = 0 then 1 + 1 else 0 := by
  verified_fixed_sum_equality_exact Finset.sum_congr count 1 using Eq.refl unfolding no_unfold
#print axioms positive
#practice {
theorem negative : False := by
  verified_fixed_sum_equality_exact Finset.sum_congr count 1 using Eq.refl unfolding no_unfold
#print axioms negative
}
end AxiomNativeFixedSumEqualityExactFixture
