import C12NeoFiniteTrimAcceptedPrerequisites
open Lean Meta Elab Tactic Command
syntax "#practice" "{" command* "}" : command
elab_rules : command
  | `(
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
