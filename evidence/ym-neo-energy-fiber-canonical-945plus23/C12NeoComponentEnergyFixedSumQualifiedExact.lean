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
end
end AxiomFiniteNeutralSourceTyping

namespace AxiomFixedSumCaseFixture
open scoped Classical
set_option maxHeartbeats 100000 in
theorem positive : Continuous (fun a : ℝ => ∑ i : Fin 2, if i = 0 then a else 0) := by
  verified_fixed_sum_cases continuous_finsetSum count 1 using continuous_id, continuous_const
#print axioms positive
set_option maxHeartbeats 100000 in
theorem negative : False := by
  verified_fixed_sum_cases continuous_finsetSum count 1 using continuous_id, continuous_const
#print axioms negative
end AxiomFixedSumCaseFixture
