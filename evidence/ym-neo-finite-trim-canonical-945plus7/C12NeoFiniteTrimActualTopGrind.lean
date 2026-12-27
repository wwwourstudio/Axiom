import C12NeoMinimalRawSigmaStandaloneBeta
import Mathlib.MeasureTheory.Measure.Trim
open Lean Elab Command
syntax "#practice" "{" command* "}" : command
elab_rules : command
  | `(#practice { $cs:command* }) => Lean.withoutModifyingEnv do
      for c in cs do
        elabCommand c
namespace AxiomFiniteNeutralSourceTyping
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open AxiomWilsonStationaryCandidate
noncomputable section
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩
set_option maxHeartbeats 100000
set_option profiler true

#practice {
theorem finiteMu_probability (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) : IsProbabilityMeasure (mu k t β) := by
  grind [finiteWilsonMeasure_probability, mu]
#print axioms finiteMu_probability
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.finiteMu_probability then throwError "LEAF ISOLATION FAIL finiteMu_probability"

#practice {
theorem rawSigmaTrim_sigmaFinite (k : Fin 3 → Nat) (t : Nat) (β : ℝ) (hβ : 0 ≤ β) (E : Finset (FiniteRawLink k t)) : @SigmaFinite (Config k t) (rawSigma k t E) (@Measure.trim (Config k t) (rawSigma k t E) (inferInstance : MeasurableSpace (Config k t)) (mu k t β) (rawSigma_le k t E)) := by
  grind [finiteWilsonMeasure_probability, rawSigma_le, isFiniteMeasure_trim, IsFiniteMeasure.toSigmaFinite, IsZeroOrProbabilityMeasure.toIsFiniteMeasure]
#print axioms rawSigmaTrim_sigmaFinite
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.rawSigmaTrim_sigmaFinite then throwError "LEAF ISOLATION FAIL rawSigmaTrim_sigmaFinite"

end
end AxiomFiniteNeutralSourceTyping
