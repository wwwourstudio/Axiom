import C12NeoEnergyFiberStandaloneRoundtripClean
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
open Lean Meta Elab Tactic Command
syntax "#practice" "{" command* "}" : command
elab_rules : command
  | `(#practice { $cs:command* }) => Lean.withoutModifyingEnv do
      for c in cs do
        elabCommand c
/-- Native exact retained constructor/lemma application to a goal with two proof
    residuals, then exact retained premises in order. Only existing local assumptions
    may close any further residual, and the whole transaction must close. -/
elab "verified_two_premises " c:ident " using " a:ident "," b:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let remaining ← goal.applyConst c.getId
      unless remaining.length == 2 do throwError "verified_two_premises: expected two native residuals, got {remaining.length}"
      for (g, n) in remaining.zip [a.getId, b.getId] do
        unless ← g.isAssigned do
          let more ← g.applyConst n
          for m in more do
            unless ← m.isAssigned do m.assumption
      let assigned ← instantiateMVars (mkMVar goal)
      if assigned.hasMVar then throwError "verified_two_premises: unresolved metavariables"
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

/-- Raw finite coordinate conditional expectation, no independence assumption. -/
def project (k : Fin 3 → Nat) (t : Nat) (β : ℝ)
    (E : Finset (FiniteRawLink k t)) (F : Config k t → ℝ) : Config k t → ℝ :=
  MeasureTheory.condExp (rawSigma k t E) (mu k t β) F

/-- Genuine finite-regulator neutral mark E_i exp(h A) E_i exp(-h A). -/
def neutralMark (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : ℝ :=
  project k t β (sourceComplement k t x d) (fun v => Real.exp (h * preferredTrace k t x d e hde v)) u *
  project k t β (sourceComplement k t x d) (fun v => Real.exp (-h * preferredTrace k t x d e hde v)) u

def neutralSource (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (u : Config k t) : ℝ :=
  neutralMark k t β h x d e hde u -
    ∫ v, neutralMark k t β h x d e hde v ∂mu k t β

#practice {
set_option maxHeartbeats 100000 in
theorem preferredTraceExp_memLp_top (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : MemLp (fun u : Config k t => Real.exp (h * preferredTrace k t x d e hde u)) ∞ (mu k t β) := by
  grind [Continuous.memLp_top_of_hasCompactSupport, preferredTraceExp_continuous, HasCompactSupport.of_compactSpace]
#print axioms preferredTraceExp_memLp_top
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.preferredTraceExp_memLp_top then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 100000 in
set_option profiler true in
theorem preferredTraceExp_memLp_top (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) : MemLp (fun u : Config k t => Real.exp (h * preferredTrace k t x d e hde u)) ∞ (mu k t β) := by
  verified_two_premises Continuous.memLp_top_of_hasCompactSupport using AxiomFiniteNeutralSourceTyping.preferredTraceExp_continuous, HasCompactSupport.of_compactSpace
#print axioms preferredTraceExp_memLp_top
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print preferredTraceExp_memLp_top
end
end AxiomFiniteNeutralSourceTyping
