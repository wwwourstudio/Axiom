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
/-- Generic native extensionality, actual pointwise residual and two exact
    retained proof rules; no authored witness or extra premise. -/
elab "verified_intro_chain " r:ident " using " a:ident "," b:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let rs ← goal.applyConst r.getId
      unless rs.length == 1 do throwError "expected one quantified residual"
      let (_, g) ← rs.head!.intros
      let more ← g.applyConst a.getId
      for m in more do
        unless ← m.isAssigned do
          let tail ← m.applyConst b.getId
          for q in tail do unless ← q.isAssigned do q.assumption
      let proof ← instantiateMVars (mkMVar goal)
      if proof.hasMVar then throwError "verified extensionality unresolved proof"
      return []
    catch ex =>
      saved.restore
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
#practice {
set_option maxHeartbeats 100000 in
theorem componentEnergy_factorization (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : componentEnergy k t m = (componentEnergy k t m ∘ retainedExtension k t m.E) ∘ m.E.restrict := by
  grind [funext, componentEnergy_congr_retained, retainedExtension_agrees]
#print axioms componentEnergy_factorization
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_factorization then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem componentEnergy_factorization (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : componentEnergy k t m = (componentEnergy k t m ∘ retainedExtension k t m.E) ∘ m.E.restrict := by
  verified_intro_chain funext using AxiomFiniteNeutralSourceTyping.componentEnergy_congr_retained, AxiomFiniteNeutralSourceTyping.retainedExtension_agrees
#print axioms componentEnergy_factorization
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print componentEnergy_factorization

#practice {
set_option maxHeartbeats 100000 in
theorem restrictedComponentEnergy_measurable (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Measurable (componentEnergy k t m ∘ retainedExtension k t m.E) := by
  grind [Measurable.comp, componentEnergy_measurable, retainedExtension_measurable]
#print axioms restrictedComponentEnergy_measurable
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.restrictedComponentEnergy_measurable then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem restrictedComponentEnergy_measurable (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : Measurable (componentEnergy k t m ∘ retainedExtension k t m.E) := by
  verified_two_premises Measurable.comp using AxiomFiniteNeutralSourceTyping.componentEnergy_measurable, AxiomFiniteNeutralSourceTyping.retainedExtension_measurable
#print axioms restrictedComponentEnergy_measurable
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print restrictedComponentEnergy_measurable

#practice {
set_option maxHeartbeats 100000 in
theorem componentEnergy_comap_le_rawSigma (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : MeasurableSpace.comap (componentEnergy k t m) (inferInstance : MeasurableSpace ℝ) ≤ rawSigma k t m.E := by
  grind [MeasurableSpace.comap_le_comap_of_eq_comp, componentEnergy_factorization, restrictedComponentEnergy_measurable]
#print axioms componentEnergy_comap_le_rawSigma
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.componentEnergy_comap_le_rawSigma then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem componentEnergy_comap_le_rawSigma (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : MeasurableSpace.comap (componentEnergy k t m) (inferInstance : MeasurableSpace ℝ) ≤ rawSigma k t m.E := by
  verified_saturate MeasurableSpace.comap_le_comap_of_eq_comp using AxiomFiniteNeutralSourceTyping.restrictedComponentEnergy_measurable, AxiomFiniteNeutralSourceTyping.componentEnergy_factorization
#print axioms componentEnergy_comap_le_rawSigma
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print componentEnergy_comap_le_rawSigma

#practice {
set_option maxHeartbeats 100000 in
theorem energyFiberSigma_le_rawSigma (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : energyFiberSigma k t m ≤ rawSigma k t m.E := by
  grind [sup_le, rawSigma_mask_erased_le, componentEnergy_comap_le_rawSigma, energyFiberSigma]
#print axioms energyFiberSigma_le_rawSigma
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.energyFiberSigma_le_rawSigma then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem energyFiberSigma_le_rawSigma (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) : energyFiberSigma k t m ≤ rawSigma k t m.E := by
  verified_two_premises sup_le using AxiomFiniteNeutralSourceTyping.rawSigma_mask_erased_le, AxiomFiniteNeutralSourceTyping.componentEnergy_comap_le_rawSigma
#print axioms energyFiberSigma_le_rawSigma
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print energyFiberSigma_le_rawSigma
end
end AxiomFiniteNeutralSourceTyping
