import C12NeoNestedRawSigmaAccepted
import Mathlib.Tactic.SplitIfs
open Lean Meta Elab Tactic Command
/-- Generic structural equality of fixed-guard finite sums. A checked
    sum-congruence rule exposes each level; only native reflexivity or a
    retained theorem applied to actual case residuals can close. -/
elab "verified_fixed_sum_equality " n:ident " count " depth:num " using " a:ident : tactic =>
  do
    let original ← Tactic.saveState
    try
      let start ← getMainGoal
      let mut g := start
      for j in [:depth.getNat] do
        let rs ← g.applyConst n.getId
        let mut pending : List MVarId := []
        for r in rs do
          unless ← r.isAssigned do
            let prior ← Meta.saveState
            try r.refl
            catch _ =>
              prior.restore
              pending := pending ++ [r]
        unless pending.length == 1 do throwError "sum step {j}: expected one remaining indexed equality, got {pending.length}"
        let (_, next) ← pending.head!.intros
        g := next
      setGoals [g]
      evalTactic (← `(tactic| try split_ifs))
      evalTactic (← `(tactic| all_goals (try dsimp only; try split_ifs)))
      let goals ← getGoals
      for branch in goals do
        let diagnostic ← Meta.ppGoal branch
        let prior ← Meta.saveState
        try
          branch.refl
          logInfo "NATIVE_REFLEXIVE_BRANCH"
        catch _ =>
          prior.restore
          try
            let rs ← branch.applyConst a.getId
            for r in rs do unless ← r.isAssigned do r.assumption
            let assigned ← instantiateMVars (mkMVar branch)
            if assigned.hasMVar then throwError "retained equality has residual metas"
            logInfo m!"RETAINED_LEAF {a.getId}\n{diagnostic}"
          catch ex =>
            let err ← ex.toMessageData.toString
            throwError "native branch unresolved:\n{diagnostic}\n{err}"
      let result ← instantiateMVars (mkMVar start)
      if result.hasMVar then throwError "sum equality unresolved root metavariables"
      setGoals []
    catch ex =>
      original.restore
      throw ex
/-- Generic quantified parent from an exactly retained pointwise statement. -/
elab "verified_intro_retained " p:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let (_, g) ← goal.intros
      let rs ← g.applyConst p.getId
      for r in rs do unless ← r.isAssigned do r.assumption
      let result ← instantiateMVars (mkMVar goal)
      if result.hasMVar then throwError "verified quantified retrieval: unresolved metavars"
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

/-- Deterministic completion using the actual finite product-equivalence, with
    identity outside the retained coordinates. This is a factorization section
    only, not a random field or conditional-independence assertion. -/
def retainedExtension (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t))
    (w : {l // l ∈ E} → SU2) : Config k t :=
  (Equiv.piEquivPiSubtypeProd (fun l : FiniteRawLink k t => l ∈ E)
    (fun _ : FiniteRawLink k t => SU2)).symm (w, fun _ => 1)
#check retainedExtension
#print axioms retainedExtension

set_option maxHeartbeats 100000 in
set_option profiler true in
theorem retainedPlaquetteTrace_congr (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (u v : Config k t) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (huv : ∀ l ∈ m.E, u l = v l) (hkeep : (∀ l ∈ finitePlaquette k t x d e hde, l.1 ∈ m.E) ∧ (∃ l ∈ finitePlaquette k t x d e hde, l.1 ∈ m.Q)) : preferredTrace k t x d e hde u = preferredTrace k t x d e hde v := by
  grind [preferredTrace, finitePlaquetteDefect_congr_raw]
#print axioms retainedPlaquetteTrace_congr
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print retainedPlaquetteTrace_congr

#practice {
set_option maxHeartbeats 100000 in
theorem retainedExtension_agrees_coordinate (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t)) (u : Config k t) (l : FiniteRawLink k t) (hl : l ∈ E) : u l = retainedExtension k t E (E.restrict u) l := by
  grind [retainedExtension, Equiv.piEquivPiSubtypeProd_symm_apply, Finset.restrict]
#print axioms retainedExtension_agrees_coordinate
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.retainedExtension_agrees_coordinate then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
theorem retainedExtension_agrees_coordinate (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t)) (u : Config k t) (l : FiniteRawLink k t) (hl : l ∈ E) : u l = retainedExtension k t E (E.restrict u) l := by
  simp [retainedExtension, Equiv.piEquivPiSubtypeProd_symm_apply, Finset.restrict, hl]
#print axioms retainedExtension_agrees_coordinate

set_option maxHeartbeats 100000 in
set_option profiler true in
theorem retainedExtension_agrees (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t)) (u : Config k t) : ∀ l ∈ E, u l = retainedExtension k t E (E.restrict u) l := by
  verified_intro_retained AxiomFiniteNeutralSourceTyping.retainedExtension_agrees_coordinate
#print axioms retainedExtension_agrees
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print retainedExtension_agrees

set_option maxHeartbeats 100000 in
set_option profiler true in
theorem retainedExtension_measurable (k : Fin 3 → Nat) (t : Nat) (E : Finset (FiniteRawLink k t)) : Measurable (retainedExtension k t E) := by
  verified_saturate Measurable.comp using measurable_piEquivPiSubtypeProd_symm, measurable_prodMk_right
#print axioms retainedExtension_measurable
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print retainedExtension_measurable

set_option maxHeartbeats 100000 in
set_option profiler true in
theorem componentEnergy_congr_retained (k : Fin 3 → Nat) (t : Nat) (m : Masks k t) (u v : Config k t) (huv : ∀ l ∈ m.E, u l = v l) : componentEnergy k t m u = componentEnergy k t m v := by
  verified_fixed_sum_equality Finset.sum_congr count 3 using AxiomFiniteNeutralSourceTyping.retainedPlaquetteTrace_congr
#print axioms componentEnergy_congr_retained
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print componentEnergy_congr_retained
end
end AxiomFiniteNeutralSourceTyping

namespace AxiomNativeFixedSumEqualityFixture
open scoped Classical
theorem positive : (∑ i : Fin 2, if i = 0 then (2 : Nat) else 0) = ∑ i : Fin 2, if i = 0 then 1 + 1 else 0 := by
  verified_fixed_sum_equality Finset.sum_congr count 1 using Eq.refl
#print axioms positive
#practice {
theorem negative : False := by
  verified_fixed_sum_equality Finset.sum_congr count 1 using Eq.refl
#print axioms negative
}
end AxiomNativeFixedSumEqualityFixture
