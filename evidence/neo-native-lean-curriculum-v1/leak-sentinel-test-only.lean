import Mathlib.Data.Nat.Basic
import Mathlib.Data.List.Basic
import Mathlib.Data.Int.Basic
import Mathlib.Data.Set.Basic
import Mathlib.Tactic.Ring
import Lean.Util.CollectAxioms

open Lean Elab Command
syntax "#practice" "{" command* "}" : command
elab_rules : command
  | `(#practice { $cs:command* }) => Lean.withoutModifyingEnv do
      for c in cs do
        elabCommand c

set_option maxHeartbeats 120000
set_option maxRecDepth 1024

-- Deliberate test-only opaque proposition with no ambient proof, and a fake
-- local axiom solely to test that prior declarations cannot leak to later search.
-- Neither this proposition nor the sentinel axiom is a training case or theorem.
axiom axiomCurriculumLeakSentinel : Prop
#practice {
  axiom axiomCurriculumPriorProofSentinel : axiomCurriculumLeakSentinel
  #print axioms axiomCurriculumPriorProofSentinel
}
run_cmd do
  if (← getEnv).contains `axiomCurriculumPriorProofSentinel then
    throwError "LEAK SENTINEL FAILED: proof persists"
  logInfo "LEAK SENTINEL PASS: proof absent"
#practice {
  theorem axiomCurriculumShouldReject : axiomCurriculumLeakSentinel := by exact?
  #print axioms axiomCurriculumShouldReject
}
#practice {
  theorem axiomCurriculumShouldAlsoReject : axiomCurriculumLeakSentinel := by grind
  #print axioms axiomCurriculumShouldAlsoReject
}
