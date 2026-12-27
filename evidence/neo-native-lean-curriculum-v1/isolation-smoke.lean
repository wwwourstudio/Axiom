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

#practice {
  theorem axiomCurriculumIsolationWitness (p : Prop) (hp : p) : p := by exact hp
  #print axioms axiomCurriculumIsolationWitness
}

run_cmd do
  if (← getEnv).contains `axiomCurriculumIsolationWitness then
    throwError "ISOLATION FAIL: prior declaration retained"
  logInfo "ISOLATION PASS: no prior theorem constant"

#practice {
  theorem axiomCurriculumIsolationWitness (n : Nat) : n = n := by rfl
  #print axioms axiomCurriculumIsolationWitness
}

run_cmd do
  if (← getEnv).contains `axiomCurriculumIsolationWitness then
    throwError "ISOLATION FAIL: repeated declaration retained"
  logInfo "ISOLATION PASS: repeated theorem name absent"

#practice {
  theorem axiomCurriculumTacticSimp (xs : List Nat) : xs ++ [] = xs := by simp
  #print axioms axiomCurriculumTacticSimp
}
#practice {
  theorem axiomCurriculumTacticOmega (a b : Nat) (h : a < b) : a + 1 ≤ b := by intros; omega
  #print axioms axiomCurriculumTacticOmega
}
#practice {
  theorem axiomCurriculumTacticGrind (a b : Nat) (h : a = b) : b = a := by grind
  #print axioms axiomCurriculumTacticGrind
}
#practice {
  theorem axiomCurriculumTacticExact (f : Nat → Nat) : (fun x => f x) = f := by exact?
  #print axioms axiomCurriculumTacticExact
}
#practice {
  theorem axiomCurriculumTacticDecide : (4:Nat) < 8 := by decide
  #print axioms axiomCurriculumTacticDecide
}
#practice {
  theorem axiomCurriculumTacticSimpAll (a b : Nat) (h : a < b) : a + 1 ≤ b := by simp_all; omega
  #print axioms axiomCurriculumTacticSimpAll
}
