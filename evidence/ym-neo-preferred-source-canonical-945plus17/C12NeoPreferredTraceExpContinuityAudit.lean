import C12NeoPreferredTraceNextAccepted
open Lean Elab Command
syntax "#practice" "{" command* "}" : command
elab_rules : command
  | `(#practice { $cs:command* }) => Lean.withoutModifyingEnv do
      for c in cs do
        elabCommand c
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

set_option maxHeartbeats 100000
set_option profiler true
#practice {
theorem preferredTraceExp_continuous_top (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (h : ℝ) : Continuous (fun u : Config k t => Real.exp (h * preferredTrace k t x d e hde u)) := by
  grind [Real.continuous_exp, Continuous.comp', preferredTraceScaled_continuous]
#print axioms preferredTraceExp_continuous_top
}
theorem preferredTraceExp_continuous (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (h : ℝ) : Continuous (fun u : Config k t => Real.exp (h * preferredTrace k t x d e hde u)) := by
  verified_two_premises Continuous.comp' using Real.continuous_exp, AxiomFiniteNeutralSourceTyping.preferredTraceScaled_continuous
#print axioms preferredTraceExp_continuous
set_option pp.beta true in
set_option pp.coercions.types true in
set_option pp.funBinderTypes true in
#print preferredTraceExp_continuous
#practice {
theorem preferredTraceExp_continuous_reversed (k : Fin 3 → Nat) (t : Nat) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (h : ℝ) : Continuous (fun u : Config k t => Real.exp (h * preferredTrace k t x d e hde u)) := by
  verified_two_premises Continuous.comp' using AxiomFiniteNeutralSourceTyping.preferredTraceScaled_continuous, Real.continuous_exp
#print axioms preferredTraceExp_continuous_reversed
}
end
end AxiomFiniteNeutralSourceTyping
