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
namespace AxiomLeanCurriculumV1

#practice {
  theorem practice_p000_a0 (a b : Nat) (h : a ≤ b) : a+2 ≤ b+2 := by rfl
  #print axioms practice_p000_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p000_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p000_a0"

#practice {
  theorem practice_p000_a1 (a b : Nat) (h : a ≤ b) : a+2 ≤ b+2 := by simp
  #print axioms practice_p000_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p000_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p000_a1"

#practice {
  theorem practice_p000_a2 (a b : Nat) (h : a ≤ b) : a+2 ≤ b+2 := by intros; omega
  #print axioms practice_p000_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p000_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p000_a2"

#practice {
  theorem practice_p000_a3 (a b : Nat) (h : a ≤ b) : a+2 ≤ b+2 := by decide
  #print axioms practice_p000_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p000_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p000_a3"

#practice {
  theorem practice_p000_a4 (a b : Nat) (h : a ≤ b) : a+2 ≤ b+2 := by simp_all; omega
  #print axioms practice_p000_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p000_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p000_a4"

#practice {
  theorem practice_p000_a5 (a b : Nat) (h : a ≤ b) : a+2 ≤ b+2 := by exact?
  #print axioms practice_p000_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p000_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p000_a5"

#practice {
  theorem practice_p000_a6 (a b : Nat) (h : a ≤ b) : a+2 ≤ b+2 := by grind
  #print axioms practice_p000_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p000_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p000_a6"

#practice {
  theorem practice_p001_a0 (a b : Nat) (h : a < b) : a+1 ≤ b := by rfl
  #print axioms practice_p001_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p001_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p001_a0"

#practice {
  theorem practice_p001_a1 (a b : Nat) (h : a < b) : a+1 ≤ b := by simp
  #print axioms practice_p001_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p001_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p001_a1"

#practice {
  theorem practice_p001_a2 (a b : Nat) (h : a < b) : a+1 ≤ b := by intros; omega
  #print axioms practice_p001_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p001_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p001_a2"

#practice {
  theorem practice_p001_a3 (a b : Nat) (h : a < b) : a+1 ≤ b := by decide
  #print axioms practice_p001_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p001_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p001_a3"

#practice {
  theorem practice_p001_a4 (a b : Nat) (h : a < b) : a+1 ≤ b := by simp_all; omega
  #print axioms practice_p001_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p001_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p001_a4"

#practice {
  theorem practice_p001_a5 (a b : Nat) (h : a < b) : a+1 ≤ b := by exact?
  #print axioms practice_p001_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p001_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p001_a5"

#practice {
  theorem practice_p001_a6 (a b : Nat) (h : a < b) : a+1 ≤ b := by grind
  #print axioms practice_p001_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p001_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p001_a6"

#practice {
  theorem practice_p002_a0 (a b : Nat) (h : a ≥ b+4) : b < a := by rfl
  #print axioms practice_p002_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p002_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p002_a0"

#practice {
  theorem practice_p002_a1 (a b : Nat) (h : a ≥ b+4) : b < a := by simp
  #print axioms practice_p002_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p002_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p002_a1"

#practice {
  theorem practice_p002_a2 (a b : Nat) (h : a ≥ b+4) : b < a := by intros; omega
  #print axioms practice_p002_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p002_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p002_a2"

#practice {
  theorem practice_p002_a3 (a b : Nat) (h : a ≥ b+4) : b < a := by decide
  #print axioms practice_p002_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p002_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p002_a3"

#practice {
  theorem practice_p002_a4 (a b : Nat) (h : a ≥ b+4) : b < a := by simp_all; omega
  #print axioms practice_p002_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p002_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p002_a4"

#practice {
  theorem practice_p002_a5 (a b : Nat) (h : a ≥ b+4) : b < a := by exact?
  #print axioms practice_p002_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p002_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p002_a5"

#practice {
  theorem practice_p002_a6 (a b : Nat) (h : a ≥ b+4) : b < a := by grind
  #print axioms practice_p002_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p002_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p002_a6"

#practice {
  theorem practice_p003_a0 (p q : Prop) (hp : p) (hq : q) : p ∧ q := by rfl
  #print axioms practice_p003_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p003_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p003_a0"

#practice {
  theorem practice_p003_a1 (p q : Prop) (hp : p) (hq : q) : p ∧ q := by simp
  #print axioms practice_p003_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p003_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p003_a1"

#practice {
  theorem practice_p003_a2 (p q : Prop) (hp : p) (hq : q) : p ∧ q := by intros; omega
  #print axioms practice_p003_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p003_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p003_a2"

#practice {
  theorem practice_p003_a3 (p q : Prop) (hp : p) (hq : q) : p ∧ q := by decide
  #print axioms practice_p003_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p003_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p003_a3"

#practice {
  theorem practice_p003_a4 (p q : Prop) (hp : p) (hq : q) : p ∧ q := by simp_all; omega
  #print axioms practice_p003_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p003_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p003_a4"

#practice {
  theorem practice_p003_a5 (p q : Prop) (hp : p) (hq : q) : p ∧ q := by exact?
  #print axioms practice_p003_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p003_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p003_a5"

#practice {
  theorem practice_p003_a6 (p q : Prop) (hp : p) (hq : q) : p ∧ q := by grind
  #print axioms practice_p003_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p003_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p003_a6"

#practice {
  theorem practice_p004_a0 (p q r : Prop) (hp:p) (hq:q) (hr:r) : (p∧q)∧r := by rfl
  #print axioms practice_p004_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p004_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p004_a0"

#practice {
  theorem practice_p004_a1 (p q r : Prop) (hp:p) (hq:q) (hr:r) : (p∧q)∧r := by simp
  #print axioms practice_p004_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p004_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p004_a1"

#practice {
  theorem practice_p004_a2 (p q r : Prop) (hp:p) (hq:q) (hr:r) : (p∧q)∧r := by intros; omega
  #print axioms practice_p004_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p004_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p004_a2"

#practice {
  theorem practice_p004_a3 (p q r : Prop) (hp:p) (hq:q) (hr:r) : (p∧q)∧r := by decide
  #print axioms practice_p004_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p004_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p004_a3"

#practice {
  theorem practice_p004_a4 (p q r : Prop) (hp:p) (hq:q) (hr:r) : (p∧q)∧r := by simp_all; omega
  #print axioms practice_p004_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p004_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p004_a4"

#practice {
  theorem practice_p004_a5 (p q r : Prop) (hp:p) (hq:q) (hr:r) : (p∧q)∧r := by exact?
  #print axioms practice_p004_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p004_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p004_a5"

#practice {
  theorem practice_p004_a6 (p q r : Prop) (hp:p) (hq:q) (hr:r) : (p∧q)∧r := by grind
  #print axioms practice_p004_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p004_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p004_a6"

#practice {
  theorem practice_p005_a0 (p q : Prop) : p → q → p ∧ q := by rfl
  #print axioms practice_p005_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p005_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p005_a0"

#practice {
  theorem practice_p005_a1 (p q : Prop) : p → q → p ∧ q := by simp
  #print axioms practice_p005_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p005_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p005_a1"

#practice {
  theorem practice_p005_a2 (p q : Prop) : p → q → p ∧ q := by intros; omega
  #print axioms practice_p005_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p005_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p005_a2"

#practice {
  theorem practice_p005_a3 (p q : Prop) : p → q → p ∧ q := by decide
  #print axioms practice_p005_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p005_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p005_a3"

#practice {
  theorem practice_p005_a4 (p q : Prop) : p → q → p ∧ q := by simp_all; omega
  #print axioms practice_p005_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p005_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p005_a4"

#practice {
  theorem practice_p005_a5 (p q : Prop) : p → q → p ∧ q := by exact?
  #print axioms practice_p005_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p005_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p005_a5"

#practice {
  theorem practice_p005_a6 (p q : Prop) : p → q → p ∧ q := by grind
  #print axioms practice_p005_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p005_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p005_a6"

#practice {
  theorem practice_p006_a0 : Bool.not false = true := by rfl
  #print axioms practice_p006_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p006_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p006_a0"

#practice {
  theorem practice_p006_a1 : Bool.not false = true := by simp
  #print axioms practice_p006_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p006_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p006_a1"

#practice {
  theorem practice_p006_a2 : Bool.not false = true := by intros; omega
  #print axioms practice_p006_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p006_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p006_a2"

#practice {
  theorem practice_p006_a3 : Bool.not false = true := by decide
  #print axioms practice_p006_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p006_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p006_a3"

#practice {
  theorem practice_p006_a4 : Bool.not false = true := by simp_all; omega
  #print axioms practice_p006_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p006_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p006_a4"

#practice {
  theorem practice_p006_a5 : Bool.not false = true := by exact?
  #print axioms practice_p006_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p006_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p006_a5"

#practice {
  theorem practice_p006_a6 : Bool.not false = true := by grind
  #print axioms practice_p006_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p006_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p006_a6"

#practice {
  theorem practice_p007_a0 : (true && false) = false := by rfl
  #print axioms practice_p007_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p007_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p007_a0"

#practice {
  theorem practice_p007_a1 : (true && false) = false := by simp
  #print axioms practice_p007_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p007_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p007_a1"

#practice {
  theorem practice_p007_a2 : (true && false) = false := by intros; omega
  #print axioms practice_p007_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p007_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p007_a2"

#practice {
  theorem practice_p007_a3 : (true && false) = false := by decide
  #print axioms practice_p007_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p007_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p007_a3"

#practice {
  theorem practice_p007_a4 : (true && false) = false := by simp_all; omega
  #print axioms practice_p007_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p007_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p007_a4"

#practice {
  theorem practice_p007_a5 : (true && false) = false := by exact?
  #print axioms practice_p007_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p007_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p007_a5"

#practice {
  theorem practice_p007_a6 : (true && false) = false := by grind
  #print axioms practice_p007_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p007_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p007_a6"

#practice {
  theorem practice_p008_a0 : (false || true) = true := by rfl
  #print axioms practice_p008_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p008_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p008_a0"

#practice {
  theorem practice_p008_a1 : (false || true) = true := by simp
  #print axioms practice_p008_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p008_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p008_a1"

#practice {
  theorem practice_p008_a2 : (false || true) = true := by intros; omega
  #print axioms practice_p008_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p008_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p008_a2"

#practice {
  theorem practice_p008_a3 : (false || true) = true := by decide
  #print axioms practice_p008_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p008_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p008_a3"

#practice {
  theorem practice_p008_a4 : (false || true) = true := by simp_all; omega
  #print axioms practice_p008_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p008_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p008_a4"

#practice {
  theorem practice_p008_a5 : (false || true) = true := by exact?
  #print axioms practice_p008_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p008_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p008_a5"

#practice {
  theorem practice_p008_a6 : (false || true) = true := by grind
  #print axioms practice_p008_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p008_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p008_a6"

#practice {
  theorem practice_p009_a0 (xs : List Nat) : [] ++ xs = xs := by rfl
  #print axioms practice_p009_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p009_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p009_a0"

#practice {
  theorem practice_p009_a1 (xs : List Nat) : [] ++ xs = xs := by simp
  #print axioms practice_p009_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p009_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p009_a1"

#practice {
  theorem practice_p009_a2 (xs : List Nat) : [] ++ xs = xs := by intros; omega
  #print axioms practice_p009_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p009_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p009_a2"

#practice {
  theorem practice_p009_a3 (xs : List Nat) : [] ++ xs = xs := by decide
  #print axioms practice_p009_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p009_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p009_a3"

#practice {
  theorem practice_p009_a4 (xs : List Nat) : [] ++ xs = xs := by simp_all; omega
  #print axioms practice_p009_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p009_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p009_a4"

#practice {
  theorem practice_p009_a5 (xs : List Nat) : [] ++ xs = xs := by exact?
  #print axioms practice_p009_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p009_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p009_a5"

#practice {
  theorem practice_p009_a6 (xs : List Nat) : [] ++ xs = xs := by grind
  #print axioms practice_p009_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p009_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p009_a6"

#practice {
  theorem practice_p010_a0 (xs : List Nat) : xs ++ [] = xs := by rfl
  #print axioms practice_p010_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p010_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p010_a0"

#practice {
  theorem practice_p010_a1 (xs : List Nat) : xs ++ [] = xs := by simp
  #print axioms practice_p010_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p010_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p010_a1"

#practice {
  theorem practice_p010_a2 (xs : List Nat) : xs ++ [] = xs := by intros; omega
  #print axioms practice_p010_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p010_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p010_a2"

#practice {
  theorem practice_p010_a3 (xs : List Nat) : xs ++ [] = xs := by decide
  #print axioms practice_p010_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p010_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p010_a3"

#practice {
  theorem practice_p010_a4 (xs : List Nat) : xs ++ [] = xs := by simp_all; omega
  #print axioms practice_p010_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p010_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p010_a4"

#practice {
  theorem practice_p010_a5 (xs : List Nat) : xs ++ [] = xs := by exact?
  #print axioms practice_p010_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p010_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p010_a5"

#practice {
  theorem practice_p010_a6 (xs : List Nat) : xs ++ [] = xs := by grind
  #print axioms practice_p010_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p010_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p010_a6"

#practice {
  theorem practice_p011_a0 (x : Nat) (xs : List Nat) : (x :: xs).length = xs.length + 1 := by rfl
  #print axioms practice_p011_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p011_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p011_a0"

#practice {
  theorem practice_p011_a1 (x : Nat) (xs : List Nat) : (x :: xs).length = xs.length + 1 := by simp
  #print axioms practice_p011_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p011_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p011_a1"

#practice {
  theorem practice_p011_a2 (x : Nat) (xs : List Nat) : (x :: xs).length = xs.length + 1 := by intros; omega
  #print axioms practice_p011_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p011_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p011_a2"

#practice {
  theorem practice_p011_a3 (x : Nat) (xs : List Nat) : (x :: xs).length = xs.length + 1 := by decide
  #print axioms practice_p011_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p011_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p011_a3"

#practice {
  theorem practice_p011_a4 (x : Nat) (xs : List Nat) : (x :: xs).length = xs.length + 1 := by simp_all; omega
  #print axioms practice_p011_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p011_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p011_a4"

#practice {
  theorem practice_p011_a5 (x : Nat) (xs : List Nat) : (x :: xs).length = xs.length + 1 := by exact?
  #print axioms practice_p011_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p011_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p011_a5"

#practice {
  theorem practice_p011_a6 (x : Nat) (xs : List Nat) : (x :: xs).length = xs.length + 1 := by grind
  #print axioms practice_p011_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p011_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p011_a6"

#practice {
  theorem practice_p012_a0 (f : Nat → Nat) : Option.map f none = none := by rfl
  #print axioms practice_p012_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p012_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p012_a0"

#practice {
  theorem practice_p012_a1 (f : Nat → Nat) : Option.map f none = none := by simp
  #print axioms practice_p012_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p012_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p012_a1"

#practice {
  theorem practice_p012_a2 (f : Nat → Nat) : Option.map f none = none := by intros; omega
  #print axioms practice_p012_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p012_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p012_a2"

#practice {
  theorem practice_p012_a3 (f : Nat → Nat) : Option.map f none = none := by decide
  #print axioms practice_p012_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p012_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p012_a3"

#practice {
  theorem practice_p012_a4 (f : Nat → Nat) : Option.map f none = none := by simp_all; omega
  #print axioms practice_p012_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p012_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p012_a4"

#practice {
  theorem practice_p012_a5 (f : Nat → Nat) : Option.map f none = none := by exact?
  #print axioms practice_p012_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p012_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p012_a5"

#practice {
  theorem practice_p012_a6 (f : Nat → Nat) : Option.map f none = none := by grind
  #print axioms practice_p012_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p012_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p012_a6"

#practice {
  theorem practice_p013_a0 (x : Nat) : Option.getD (some x) 0 = x := by rfl
  #print axioms practice_p013_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p013_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p013_a0"

#practice {
  theorem practice_p013_a1 (x : Nat) : Option.getD (some x) 0 = x := by simp
  #print axioms practice_p013_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p013_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p013_a1"

#practice {
  theorem practice_p013_a2 (x : Nat) : Option.getD (some x) 0 = x := by intros; omega
  #print axioms practice_p013_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p013_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p013_a2"

#practice {
  theorem practice_p013_a3 (x : Nat) : Option.getD (some x) 0 = x := by decide
  #print axioms practice_p013_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p013_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p013_a3"

#practice {
  theorem practice_p013_a4 (x : Nat) : Option.getD (some x) 0 = x := by simp_all; omega
  #print axioms practice_p013_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p013_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p013_a4"

#practice {
  theorem practice_p013_a5 (x : Nat) : Option.getD (some x) 0 = x := by exact?
  #print axioms practice_p013_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p013_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p013_a5"

#practice {
  theorem practice_p013_a6 (x : Nat) : Option.getD (some x) 0 = x := by grind
  #print axioms practice_p013_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p013_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p013_a6"

#practice {
  theorem practice_p014_a0 (f : Nat → Nat) (x : Nat) : Option.map f (some x) = some (f x) := by rfl
  #print axioms practice_p014_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p014_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p014_a0"

#practice {
  theorem practice_p014_a1 (f : Nat → Nat) (x : Nat) : Option.map f (some x) = some (f x) := by simp
  #print axioms practice_p014_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p014_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p014_a1"

#practice {
  theorem practice_p014_a2 (f : Nat → Nat) (x : Nat) : Option.map f (some x) = some (f x) := by intros; omega
  #print axioms practice_p014_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p014_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p014_a2"

#practice {
  theorem practice_p014_a3 (f : Nat → Nat) (x : Nat) : Option.map f (some x) = some (f x) := by decide
  #print axioms practice_p014_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p014_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p014_a3"

#practice {
  theorem practice_p014_a4 (f : Nat → Nat) (x : Nat) : Option.map f (some x) = some (f x) := by simp_all; omega
  #print axioms practice_p014_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p014_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p014_a4"

#practice {
  theorem practice_p014_a5 (f : Nat → Nat) (x : Nat) : Option.map f (some x) = some (f x) := by exact?
  #print axioms practice_p014_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p014_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p014_a5"

#practice {
  theorem practice_p014_a6 (f : Nat → Nat) (x : Nat) : Option.map f (some x) = some (f x) := by grind
  #print axioms practice_p014_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p014_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p014_a6"

#practice {
  theorem practice_p015_a0 (a b c : Nat) (h : a = b) : a+c = b+c := by rfl
  #print axioms practice_p015_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p015_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p015_a0"

#practice {
  theorem practice_p015_a1 (a b c : Nat) (h : a = b) : a+c = b+c := by simp
  #print axioms practice_p015_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p015_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p015_a1"

#practice {
  theorem practice_p015_a2 (a b c : Nat) (h : a = b) : a+c = b+c := by intros; omega
  #print axioms practice_p015_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p015_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p015_a2"

#practice {
  theorem practice_p015_a3 (a b c : Nat) (h : a = b) : a+c = b+c := by decide
  #print axioms practice_p015_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p015_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p015_a3"

#practice {
  theorem practice_p015_a4 (a b c : Nat) (h : a = b) : a+c = b+c := by simp_all; omega
  #print axioms practice_p015_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p015_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p015_a4"

#practice {
  theorem practice_p015_a5 (a b c : Nat) (h : a = b) : a+c = b+c := by exact?
  #print axioms practice_p015_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p015_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p015_a5"

#practice {
  theorem practice_p015_a6 (a b c : Nat) (h : a = b) : a+c = b+c := by grind
  #print axioms practice_p015_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p015_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p015_a6"

#practice {
  theorem practice_p016_a0 (a b c : Nat) (h₁ : a=b) (h₂ : b=c) : a=c := by rfl
  #print axioms practice_p016_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p016_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p016_a0"

#practice {
  theorem practice_p016_a1 (a b c : Nat) (h₁ : a=b) (h₂ : b=c) : a=c := by simp
  #print axioms practice_p016_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p016_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p016_a1"

#practice {
  theorem practice_p016_a2 (a b c : Nat) (h₁ : a=b) (h₂ : b=c) : a=c := by intros; omega
  #print axioms practice_p016_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p016_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p016_a2"

#practice {
  theorem practice_p016_a3 (a b c : Nat) (h₁ : a=b) (h₂ : b=c) : a=c := by decide
  #print axioms practice_p016_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p016_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p016_a3"

#practice {
  theorem practice_p016_a4 (a b c : Nat) (h₁ : a=b) (h₂ : b=c) : a=c := by simp_all; omega
  #print axioms practice_p016_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p016_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p016_a4"

#practice {
  theorem practice_p016_a5 (a b c : Nat) (h₁ : a=b) (h₂ : b=c) : a=c := by exact?
  #print axioms practice_p016_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p016_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p016_a5"

#practice {
  theorem practice_p016_a6 (a b c : Nat) (h₁ : a=b) (h₂ : b=c) : a=c := by grind
  #print axioms practice_p016_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p016_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p016_a6"

#practice {
  theorem practice_p017_a0 (f : Nat → Nat) (x y : Nat) (h : x=y) : f x = f y := by rfl
  #print axioms practice_p017_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p017_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p017_a0"

#practice {
  theorem practice_p017_a1 (f : Nat → Nat) (x y : Nat) (h : x=y) : f x = f y := by simp
  #print axioms practice_p017_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p017_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p017_a1"

#practice {
  theorem practice_p017_a2 (f : Nat → Nat) (x y : Nat) (h : x=y) : f x = f y := by intros; omega
  #print axioms practice_p017_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p017_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p017_a2"

#practice {
  theorem practice_p017_a3 (f : Nat → Nat) (x y : Nat) (h : x=y) : f x = f y := by decide
  #print axioms practice_p017_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p017_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p017_a3"

#practice {
  theorem practice_p017_a4 (f : Nat → Nat) (x y : Nat) (h : x=y) : f x = f y := by simp_all; omega
  #print axioms practice_p017_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p017_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p017_a4"

#practice {
  theorem practice_p017_a5 (f : Nat → Nat) (x y : Nat) (h : x=y) : f x = f y := by exact?
  #print axioms practice_p017_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p017_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p017_a5"

#practice {
  theorem practice_p017_a6 (f : Nat → Nat) (x y : Nat) (h : x=y) : f x = f y := by grind
  #print axioms practice_p017_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p017_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p017_a6"

#practice {
  theorem practice_p018_a0 (a b : Int) (h : a+5 ≤ b) : a < b := by rfl
  #print axioms practice_p018_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p018_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p018_a0"

#practice {
  theorem practice_p018_a1 (a b : Int) (h : a+5 ≤ b) : a < b := by simp
  #print axioms practice_p018_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p018_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p018_a1"

#practice {
  theorem practice_p018_a2 (a b : Int) (h : a+5 ≤ b) : a < b := by intros; omega
  #print axioms practice_p018_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p018_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p018_a2"

#practice {
  theorem practice_p018_a3 (a b : Int) (h : a+5 ≤ b) : a < b := by decide
  #print axioms practice_p018_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p018_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p018_a3"

#practice {
  theorem practice_p018_a4 (a b : Int) (h : a+5 ≤ b) : a < b := by simp_all; omega
  #print axioms practice_p018_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p018_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p018_a4"

#practice {
  theorem practice_p018_a5 (a b : Int) (h : a+5 ≤ b) : a < b := by exact?
  #print axioms practice_p018_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p018_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p018_a5"

#practice {
  theorem practice_p018_a6 (a b : Int) (h : a+5 ≤ b) : a < b := by grind
  #print axioms practice_p018_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p018_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p018_a6"

#practice {
  theorem practice_p019_a0 (a b : Int) (h : a≤b) : -b≤-a := by rfl
  #print axioms practice_p019_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p019_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p019_a0"

#practice {
  theorem practice_p019_a1 (a b : Int) (h : a≤b) : -b≤-a := by simp
  #print axioms practice_p019_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p019_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p019_a1"

#practice {
  theorem practice_p019_a2 (a b : Int) (h : a≤b) : -b≤-a := by intros; omega
  #print axioms practice_p019_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p019_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p019_a2"

#practice {
  theorem practice_p019_a3 (a b : Int) (h : a≤b) : -b≤-a := by decide
  #print axioms practice_p019_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p019_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p019_a3"

#practice {
  theorem practice_p019_a4 (a b : Int) (h : a≤b) : -b≤-a := by simp_all; omega
  #print axioms practice_p019_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p019_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p019_a4"

#practice {
  theorem practice_p019_a5 (a b : Int) (h : a≤b) : -b≤-a := by exact?
  #print axioms practice_p019_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p019_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p019_a5"

#practice {
  theorem practice_p019_a6 (a b : Int) (h : a≤b) : -b≤-a := by grind
  #print axioms practice_p019_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p019_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p019_a6"

#practice {
  theorem practice_p020_a0 (a b : Int) (h₁:a≤b) (h₂:b≤a) : a=b := by rfl
  #print axioms practice_p020_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p020_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p020_a0"

#practice {
  theorem practice_p020_a1 (a b : Int) (h₁:a≤b) (h₂:b≤a) : a=b := by simp
  #print axioms practice_p020_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p020_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p020_a1"

#practice {
  theorem practice_p020_a2 (a b : Int) (h₁:a≤b) (h₂:b≤a) : a=b := by intros; omega
  #print axioms practice_p020_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p020_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p020_a2"

#practice {
  theorem practice_p020_a3 (a b : Int) (h₁:a≤b) (h₂:b≤a) : a=b := by decide
  #print axioms practice_p020_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p020_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p020_a3"

#practice {
  theorem practice_p020_a4 (a b : Int) (h₁:a≤b) (h₂:b≤a) : a=b := by simp_all; omega
  #print axioms practice_p020_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p020_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p020_a4"

#practice {
  theorem practice_p020_a5 (a b : Int) (h₁:a≤b) (h₂:b≤a) : a=b := by exact?
  #print axioms practice_p020_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p020_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p020_a5"

#practice {
  theorem practice_p020_a6 (a b : Int) (h₁:a≤b) (h₂:b≤a) : a=b := by grind
  #print axioms practice_p020_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p020_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p020_a6"

#practice {
  theorem practice_p021_a0 : (7:Nat) < 12 := by rfl
  #print axioms practice_p021_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p021_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p021_a0"

#practice {
  theorem practice_p021_a1 : (7:Nat) < 12 := by simp
  #print axioms practice_p021_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p021_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p021_a1"

#practice {
  theorem practice_p021_a2 : (7:Nat) < 12 := by intros; omega
  #print axioms practice_p021_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p021_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p021_a2"

#practice {
  theorem practice_p021_a3 : (7:Nat) < 12 := by decide
  #print axioms practice_p021_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p021_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p021_a3"

#practice {
  theorem practice_p021_a4 : (7:Nat) < 12 := by simp_all; omega
  #print axioms practice_p021_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p021_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p021_a4"

#practice {
  theorem practice_p021_a5 : (7:Nat) < 12 := by exact?
  #print axioms practice_p021_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p021_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p021_a5"

#practice {
  theorem practice_p021_a6 : (7:Nat) < 12 := by grind
  #print axioms practice_p021_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p021_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p021_a6"

#practice {
  theorem practice_p022_a0 : (3:Int) + 8 = 11 := by rfl
  #print axioms practice_p022_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p022_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p022_a0"

#practice {
  theorem practice_p022_a1 : (3:Int) + 8 = 11 := by simp
  #print axioms practice_p022_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p022_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p022_a1"

#practice {
  theorem practice_p022_a2 : (3:Int) + 8 = 11 := by intros; omega
  #print axioms practice_p022_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p022_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p022_a2"

#practice {
  theorem practice_p022_a3 : (3:Int) + 8 = 11 := by decide
  #print axioms practice_p022_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p022_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p022_a3"

#practice {
  theorem practice_p022_a4 : (3:Int) + 8 = 11 := by simp_all; omega
  #print axioms practice_p022_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p022_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p022_a4"

#practice {
  theorem practice_p022_a5 : (3:Int) + 8 = 11 := by exact?
  #print axioms practice_p022_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p022_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p022_a5"

#practice {
  theorem practice_p022_a6 : (3:Int) + 8 = 11 := by grind
  #print axioms practice_p022_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p022_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p022_a6"

#practice {
  theorem practice_p023_a0 : (7:Nat) % 3 = 1 := by rfl
  #print axioms practice_p023_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p023_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p023_a0"

#practice {
  theorem practice_p023_a1 : (7:Nat) % 3 = 1 := by simp
  #print axioms practice_p023_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p023_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p023_a1"

#practice {
  theorem practice_p023_a2 : (7:Nat) % 3 = 1 := by intros; omega
  #print axioms practice_p023_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p023_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p023_a2"

#practice {
  theorem practice_p023_a3 : (7:Nat) % 3 = 1 := by decide
  #print axioms practice_p023_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p023_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p023_a3"

#practice {
  theorem practice_p023_a4 : (7:Nat) % 3 = 1 := by simp_all; omega
  #print axioms practice_p023_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p023_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p023_a4"

#practice {
  theorem practice_p023_a5 : (7:Nat) % 3 = 1 := by exact?
  #print axioms practice_p023_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p023_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p023_a5"

#practice {
  theorem practice_p023_a6 : (7:Nat) % 3 = 1 := by grind
  #print axioms practice_p023_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p023_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p023_a6"

#practice {
  theorem practice_p024_a0 (p q : Prop) (h:p∧q) : p := by rfl
  #print axioms practice_p024_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p024_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p024_a0"

#practice {
  theorem practice_p024_a1 (p q : Prop) (h:p∧q) : p := by simp
  #print axioms practice_p024_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p024_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p024_a1"

#practice {
  theorem practice_p024_a2 (p q : Prop) (h:p∧q) : p := by intros; omega
  #print axioms practice_p024_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p024_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p024_a2"

#practice {
  theorem practice_p024_a3 (p q : Prop) (h:p∧q) : p := by decide
  #print axioms practice_p024_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p024_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p024_a3"

#practice {
  theorem practice_p024_a4 (p q : Prop) (h:p∧q) : p := by simp_all; omega
  #print axioms practice_p024_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p024_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p024_a4"

#practice {
  theorem practice_p024_a5 (p q : Prop) (h:p∧q) : p := by exact?
  #print axioms practice_p024_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p024_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p024_a5"

#practice {
  theorem practice_p024_a6 (p q : Prop) (h:p∧q) : p := by grind
  #print axioms practice_p024_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p024_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p024_a6"

#practice {
  theorem practice_p025_a0 (p q : Prop) (h:p∧q) : q := by rfl
  #print axioms practice_p025_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p025_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p025_a0"

#practice {
  theorem practice_p025_a1 (p q : Prop) (h:p∧q) : q := by simp
  #print axioms practice_p025_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p025_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p025_a1"

#practice {
  theorem practice_p025_a2 (p q : Prop) (h:p∧q) : q := by intros; omega
  #print axioms practice_p025_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p025_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p025_a2"

#practice {
  theorem practice_p025_a3 (p q : Prop) (h:p∧q) : q := by decide
  #print axioms practice_p025_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p025_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p025_a3"

#practice {
  theorem practice_p025_a4 (p q : Prop) (h:p∧q) : q := by simp_all; omega
  #print axioms practice_p025_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p025_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p025_a4"

#practice {
  theorem practice_p025_a5 (p q : Prop) (h:p∧q) : q := by exact?
  #print axioms practice_p025_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p025_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p025_a5"

#practice {
  theorem practice_p025_a6 (p q : Prop) (h:p∧q) : q := by grind
  #print axioms practice_p025_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p025_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p025_a6"

#practice {
  theorem practice_p026_a0 (p q r : Prop) (h:p∧q∧r) : r := by rfl
  #print axioms practice_p026_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p026_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p026_a0"

#practice {
  theorem practice_p026_a1 (p q r : Prop) (h:p∧q∧r) : r := by simp
  #print axioms practice_p026_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p026_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p026_a1"

#practice {
  theorem practice_p026_a2 (p q r : Prop) (h:p∧q∧r) : r := by intros; omega
  #print axioms practice_p026_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p026_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p026_a2"

#practice {
  theorem practice_p026_a3 (p q r : Prop) (h:p∧q∧r) : r := by decide
  #print axioms practice_p026_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p026_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p026_a3"

#practice {
  theorem practice_p026_a4 (p q r : Prop) (h:p∧q∧r) : r := by simp_all; omega
  #print axioms practice_p026_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p026_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p026_a4"

#practice {
  theorem practice_p026_a5 (p q r : Prop) (h:p∧q∧r) : r := by exact?
  #print axioms practice_p026_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p026_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p026_a5"

#practice {
  theorem practice_p026_a6 (p q r : Prop) (h:p∧q∧r) : r := by grind
  #print axioms practice_p026_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p026_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p026_a6"

#practice {
  theorem practice_p027_a0 (a b : Nat) (h : b≤a) : a-b+b=a := by rfl
  #print axioms practice_p027_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p027_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p027_a0"

#practice {
  theorem practice_p027_a1 (a b : Nat) (h : b≤a) : a-b+b=a := by simp
  #print axioms practice_p027_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p027_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p027_a1"

#practice {
  theorem practice_p027_a2 (a b : Nat) (h : b≤a) : a-b+b=a := by intros; omega
  #print axioms practice_p027_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p027_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p027_a2"

#practice {
  theorem practice_p027_a3 (a b : Nat) (h : b≤a) : a-b+b=a := by decide
  #print axioms practice_p027_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p027_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p027_a3"

#practice {
  theorem practice_p027_a4 (a b : Nat) (h : b≤a) : a-b+b=a := by simp_all; omega
  #print axioms practice_p027_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p027_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p027_a4"

#practice {
  theorem practice_p027_a5 (a b : Nat) (h : b≤a) : a-b+b=a := by exact?
  #print axioms practice_p027_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p027_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p027_a5"

#practice {
  theorem practice_p027_a6 (a b : Nat) (h : b≤a) : a-b+b=a := by grind
  #print axioms practice_p027_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p027_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p027_a6"

#practice {
  theorem practice_p028_a0 (a b : Nat) (h : a≤b) : a-b=0 := by rfl
  #print axioms practice_p028_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p028_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p028_a0"

#practice {
  theorem practice_p028_a1 (a b : Nat) (h : a≤b) : a-b=0 := by simp
  #print axioms practice_p028_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p028_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p028_a1"

#practice {
  theorem practice_p028_a2 (a b : Nat) (h : a≤b) : a-b=0 := by intros; omega
  #print axioms practice_p028_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p028_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p028_a2"

#practice {
  theorem practice_p028_a3 (a b : Nat) (h : a≤b) : a-b=0 := by decide
  #print axioms practice_p028_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p028_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p028_a3"

#practice {
  theorem practice_p028_a4 (a b : Nat) (h : a≤b) : a-b=0 := by simp_all; omega
  #print axioms practice_p028_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p028_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p028_a4"

#practice {
  theorem practice_p028_a5 (a b : Nat) (h : a≤b) : a-b=0 := by exact?
  #print axioms practice_p028_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p028_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p028_a5"

#practice {
  theorem practice_p028_a6 (a b : Nat) (h : a≤b) : a-b=0 := by grind
  #print axioms practice_p028_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p028_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p028_a6"

#practice {
  theorem practice_p029_a0 (a b : Nat) (h : a+3=b) : b-a=3 := by rfl
  #print axioms practice_p029_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p029_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p029_a0"

#practice {
  theorem practice_p029_a1 (a b : Nat) (h : a+3=b) : b-a=3 := by simp
  #print axioms practice_p029_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p029_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p029_a1"

#practice {
  theorem practice_p029_a2 (a b : Nat) (h : a+3=b) : b-a=3 := by intros; omega
  #print axioms practice_p029_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p029_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p029_a2"

#practice {
  theorem practice_p029_a3 (a b : Nat) (h : a+3=b) : b-a=3 := by decide
  #print axioms practice_p029_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p029_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p029_a3"

#practice {
  theorem practice_p029_a4 (a b : Nat) (h : a+3=b) : b-a=3 := by simp_all; omega
  #print axioms practice_p029_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p029_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p029_a4"

#practice {
  theorem practice_p029_a5 (a b : Nat) (h : a+3=b) : b-a=3 := by exact?
  #print axioms practice_p029_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p029_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p029_a5"

#practice {
  theorem practice_p029_a6 (a b : Nat) (h : a+3=b) : b-a=3 := by grind
  #print axioms practice_p029_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p029_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p029_a6"

#practice {
  theorem practice_p030_a0 (x y:Nat) : (x,y).1=x := by rfl
  #print axioms practice_p030_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p030_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p030_a0"

#practice {
  theorem practice_p030_a1 (x y:Nat) : (x,y).1=x := by simp
  #print axioms practice_p030_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p030_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p030_a1"

#practice {
  theorem practice_p030_a2 (x y:Nat) : (x,y).1=x := by intros; omega
  #print axioms practice_p030_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p030_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p030_a2"

#practice {
  theorem practice_p030_a3 (x y:Nat) : (x,y).1=x := by decide
  #print axioms practice_p030_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p030_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p030_a3"

#practice {
  theorem practice_p030_a4 (x y:Nat) : (x,y).1=x := by simp_all; omega
  #print axioms practice_p030_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p030_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p030_a4"

#practice {
  theorem practice_p030_a5 (x y:Nat) : (x,y).1=x := by exact?
  #print axioms practice_p030_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p030_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p030_a5"

#practice {
  theorem practice_p030_a6 (x y:Nat) : (x,y).1=x := by grind
  #print axioms practice_p030_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p030_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p030_a6"

#practice {
  theorem practice_p031_a0 (x y:Nat) : (x,y).2=y := by rfl
  #print axioms practice_p031_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p031_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p031_a0"

#practice {
  theorem practice_p031_a1 (x y:Nat) : (x,y).2=y := by simp
  #print axioms practice_p031_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p031_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p031_a1"

#practice {
  theorem practice_p031_a2 (x y:Nat) : (x,y).2=y := by intros; omega
  #print axioms practice_p031_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p031_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p031_a2"

#practice {
  theorem practice_p031_a3 (x y:Nat) : (x,y).2=y := by decide
  #print axioms practice_p031_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p031_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p031_a3"

#practice {
  theorem practice_p031_a4 (x y:Nat) : (x,y).2=y := by simp_all; omega
  #print axioms practice_p031_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p031_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p031_a4"

#practice {
  theorem practice_p031_a5 (x y:Nat) : (x,y).2=y := by exact?
  #print axioms practice_p031_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p031_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p031_a5"

#practice {
  theorem practice_p031_a6 (x y:Nat) : (x,y).2=y := by grind
  #print axioms practice_p031_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p031_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p031_a6"

#practice {
  theorem practice_p032_a0 (x:Nat) (b:Bool) : (x,b).2=b := by rfl
  #print axioms practice_p032_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p032_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p032_a0"

#practice {
  theorem practice_p032_a1 (x:Nat) (b:Bool) : (x,b).2=b := by simp
  #print axioms practice_p032_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p032_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p032_a1"

#practice {
  theorem practice_p032_a2 (x:Nat) (b:Bool) : (x,b).2=b := by intros; omega
  #print axioms practice_p032_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p032_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p032_a2"

#practice {
  theorem practice_p032_a3 (x:Nat) (b:Bool) : (x,b).2=b := by decide
  #print axioms practice_p032_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p032_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p032_a3"

#practice {
  theorem practice_p032_a4 (x:Nat) (b:Bool) : (x,b).2=b := by simp_all; omega
  #print axioms practice_p032_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p032_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p032_a4"

#practice {
  theorem practice_p032_a5 (x:Nat) (b:Bool) : (x,b).2=b := by exact?
  #print axioms practice_p032_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p032_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p032_a5"

#practice {
  theorem practice_p032_a6 (x:Nat) (b:Bool) : (x,b).2=b := by grind
  #print axioms practice_p032_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p032_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p032_a6"

#practice {
  theorem practice_p033_a0 (p q : Prop) (hp:p) : p∨q := by rfl
  #print axioms practice_p033_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p033_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p033_a0"

#practice {
  theorem practice_p033_a1 (p q : Prop) (hp:p) : p∨q := by simp
  #print axioms practice_p033_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p033_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p033_a1"

#practice {
  theorem practice_p033_a2 (p q : Prop) (hp:p) : p∨q := by intros; omega
  #print axioms practice_p033_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p033_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p033_a2"

#practice {
  theorem practice_p033_a3 (p q : Prop) (hp:p) : p∨q := by decide
  #print axioms practice_p033_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p033_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p033_a3"

#practice {
  theorem practice_p033_a4 (p q : Prop) (hp:p) : p∨q := by simp_all; omega
  #print axioms practice_p033_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p033_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p033_a4"

#practice {
  theorem practice_p033_a5 (p q : Prop) (hp:p) : p∨q := by exact?
  #print axioms practice_p033_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p033_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p033_a5"

#practice {
  theorem practice_p033_a6 (p q : Prop) (hp:p) : p∨q := by grind
  #print axioms practice_p033_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p033_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p033_a6"

#practice {
  theorem practice_p034_a0 (p q : Prop) (hq:q) : p∨q := by rfl
  #print axioms practice_p034_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p034_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p034_a0"

#practice {
  theorem practice_p034_a1 (p q : Prop) (hq:q) : p∨q := by simp
  #print axioms practice_p034_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p034_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p034_a1"

#practice {
  theorem practice_p034_a2 (p q : Prop) (hq:q) : p∨q := by intros; omega
  #print axioms practice_p034_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p034_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p034_a2"

#practice {
  theorem practice_p034_a3 (p q : Prop) (hq:q) : p∨q := by decide
  #print axioms practice_p034_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p034_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p034_a3"

#practice {
  theorem practice_p034_a4 (p q : Prop) (hq:q) : p∨q := by simp_all; omega
  #print axioms practice_p034_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p034_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p034_a4"

#practice {
  theorem practice_p034_a5 (p q : Prop) (hq:q) : p∨q := by exact?
  #print axioms practice_p034_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p034_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p034_a5"

#practice {
  theorem practice_p034_a6 (p q : Prop) (hq:q) : p∨q := by grind
  #print axioms practice_p034_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p034_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p034_a6"

#practice {
  theorem practice_p035_a0 (p q : Prop) : p → p∨q := by rfl
  #print axioms practice_p035_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p035_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p035_a0"

#practice {
  theorem practice_p035_a1 (p q : Prop) : p → p∨q := by simp
  #print axioms practice_p035_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p035_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p035_a1"

#practice {
  theorem practice_p035_a2 (p q : Prop) : p → p∨q := by intros; omega
  #print axioms practice_p035_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p035_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p035_a2"

#practice {
  theorem practice_p035_a3 (p q : Prop) : p → p∨q := by decide
  #print axioms practice_p035_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p035_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p035_a3"

#practice {
  theorem practice_p035_a4 (p q : Prop) : p → p∨q := by simp_all; omega
  #print axioms practice_p035_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p035_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p035_a4"

#practice {
  theorem practice_p035_a5 (p q : Prop) : p → p∨q := by exact?
  #print axioms practice_p035_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p035_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p035_a5"

#practice {
  theorem practice_p035_a6 (p q : Prop) : p → p∨q := by grind
  #print axioms practice_p035_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p035_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p035_a6"

#practice {
  theorem practice_p036_a0 (a b : Nat) (h : Nat.succ a=Nat.succ b) : a=b := by rfl
  #print axioms practice_p036_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p036_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p036_a0"

#practice {
  theorem practice_p036_a1 (a b : Nat) (h : Nat.succ a=Nat.succ b) : a=b := by simp
  #print axioms practice_p036_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p036_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p036_a1"

#practice {
  theorem practice_p036_a2 (a b : Nat) (h : Nat.succ a=Nat.succ b) : a=b := by intros; omega
  #print axioms practice_p036_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p036_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p036_a2"

#practice {
  theorem practice_p036_a3 (a b : Nat) (h : Nat.succ a=Nat.succ b) : a=b := by decide
  #print axioms practice_p036_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p036_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p036_a3"

#practice {
  theorem practice_p036_a4 (a b : Nat) (h : Nat.succ a=Nat.succ b) : a=b := by simp_all; omega
  #print axioms practice_p036_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p036_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p036_a4"

#practice {
  theorem practice_p036_a5 (a b : Nat) (h : Nat.succ a=Nat.succ b) : a=b := by exact?
  #print axioms practice_p036_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p036_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p036_a5"

#practice {
  theorem practice_p036_a6 (a b : Nat) (h : Nat.succ a=Nat.succ b) : a=b := by grind
  #print axioms practice_p036_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p036_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p036_a6"

#practice {
  theorem practice_p037_a0 (a b : Nat) : Nat.succ a ≤ Nat.succ b → a≤b := by rfl
  #print axioms practice_p037_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p037_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p037_a0"

#practice {
  theorem practice_p037_a1 (a b : Nat) : Nat.succ a ≤ Nat.succ b → a≤b := by simp
  #print axioms practice_p037_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p037_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p037_a1"

#practice {
  theorem practice_p037_a2 (a b : Nat) : Nat.succ a ≤ Nat.succ b → a≤b := by intros; omega
  #print axioms practice_p037_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p037_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p037_a2"

#practice {
  theorem practice_p037_a3 (a b : Nat) : Nat.succ a ≤ Nat.succ b → a≤b := by decide
  #print axioms practice_p037_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p037_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p037_a3"

#practice {
  theorem practice_p037_a4 (a b : Nat) : Nat.succ a ≤ Nat.succ b → a≤b := by simp_all; omega
  #print axioms practice_p037_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p037_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p037_a4"

#practice {
  theorem practice_p037_a5 (a b : Nat) : Nat.succ a ≤ Nat.succ b → a≤b := by exact?
  #print axioms practice_p037_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p037_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p037_a5"

#practice {
  theorem practice_p037_a6 (a b : Nat) : Nat.succ a ≤ Nat.succ b → a≤b := by grind
  #print axioms practice_p037_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p037_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p037_a6"

#practice {
  theorem practice_p038_a0 (a : Nat) : Nat.succ a ≠ 0 := by rfl
  #print axioms practice_p038_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p038_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p038_a0"

#practice {
  theorem practice_p038_a1 (a : Nat) : Nat.succ a ≠ 0 := by simp
  #print axioms practice_p038_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p038_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p038_a1"

#practice {
  theorem practice_p038_a2 (a : Nat) : Nat.succ a ≠ 0 := by intros; omega
  #print axioms practice_p038_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p038_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p038_a2"

#practice {
  theorem practice_p038_a3 (a : Nat) : Nat.succ a ≠ 0 := by decide
  #print axioms practice_p038_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p038_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p038_a3"

#practice {
  theorem practice_p038_a4 (a : Nat) : Nat.succ a ≠ 0 := by simp_all; omega
  #print axioms practice_p038_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p038_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p038_a4"

#practice {
  theorem practice_p038_a5 (a : Nat) : Nat.succ a ≠ 0 := by exact?
  #print axioms practice_p038_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p038_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p038_a5"

#practice {
  theorem practice_p038_a6 (a : Nat) : Nat.succ a ≠ 0 := by grind
  #print axioms practice_p038_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p038_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p038_a6"

#practice {
  theorem practice_p039_a0 (x:Nat) (s t:Set Nat) (h:x∈s∩t) : x∈s := by rfl
  #print axioms practice_p039_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p039_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p039_a0"

#practice {
  theorem practice_p039_a1 (x:Nat) (s t:Set Nat) (h:x∈s∩t) : x∈s := by simp
  #print axioms practice_p039_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p039_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p039_a1"

#practice {
  theorem practice_p039_a2 (x:Nat) (s t:Set Nat) (h:x∈s∩t) : x∈s := by intros; omega
  #print axioms practice_p039_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p039_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p039_a2"

#practice {
  theorem practice_p039_a3 (x:Nat) (s t:Set Nat) (h:x∈s∩t) : x∈s := by decide
  #print axioms practice_p039_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p039_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p039_a3"

#practice {
  theorem practice_p039_a4 (x:Nat) (s t:Set Nat) (h:x∈s∩t) : x∈s := by simp_all; omega
  #print axioms practice_p039_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p039_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p039_a4"

#practice {
  theorem practice_p039_a5 (x:Nat) (s t:Set Nat) (h:x∈s∩t) : x∈s := by exact?
  #print axioms practice_p039_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p039_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p039_a5"

#practice {
  theorem practice_p039_a6 (x:Nat) (s t:Set Nat) (h:x∈s∩t) : x∈s := by grind
  #print axioms practice_p039_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p039_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p039_a6"

#practice {
  theorem practice_p040_a0 (x:Nat) (s t:Set Nat) (h:x∈s) : x∈s∪t := by rfl
  #print axioms practice_p040_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p040_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p040_a0"

#practice {
  theorem practice_p040_a1 (x:Nat) (s t:Set Nat) (h:x∈s) : x∈s∪t := by simp
  #print axioms practice_p040_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p040_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p040_a1"

#practice {
  theorem practice_p040_a2 (x:Nat) (s t:Set Nat) (h:x∈s) : x∈s∪t := by intros; omega
  #print axioms practice_p040_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p040_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p040_a2"

#practice {
  theorem practice_p040_a3 (x:Nat) (s t:Set Nat) (h:x∈s) : x∈s∪t := by decide
  #print axioms practice_p040_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p040_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p040_a3"

#practice {
  theorem practice_p040_a4 (x:Nat) (s t:Set Nat) (h:x∈s) : x∈s∪t := by simp_all; omega
  #print axioms practice_p040_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p040_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p040_a4"

#practice {
  theorem practice_p040_a5 (x:Nat) (s t:Set Nat) (h:x∈s) : x∈s∪t := by exact?
  #print axioms practice_p040_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p040_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p040_a5"

#practice {
  theorem practice_p040_a6 (x:Nat) (s t:Set Nat) (h:x∈s) : x∈s∪t := by grind
  #print axioms practice_p040_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p040_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p040_a6"

#practice {
  theorem practice_p041_a0 (x:Nat) : x∈({x}:Set Nat) := by rfl
  #print axioms practice_p041_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p041_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p041_a0"

#practice {
  theorem practice_p041_a1 (x:Nat) : x∈({x}:Set Nat) := by simp
  #print axioms practice_p041_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p041_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p041_a1"

#practice {
  theorem practice_p041_a2 (x:Nat) : x∈({x}:Set Nat) := by intros; omega
  #print axioms practice_p041_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p041_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p041_a2"

#practice {
  theorem practice_p041_a3 (x:Nat) : x∈({x}:Set Nat) := by decide
  #print axioms practice_p041_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p041_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p041_a3"

#practice {
  theorem practice_p041_a4 (x:Nat) : x∈({x}:Set Nat) := by simp_all; omega
  #print axioms practice_p041_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p041_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p041_a4"

#practice {
  theorem practice_p041_a5 (x:Nat) : x∈({x}:Set Nat) := by exact?
  #print axioms practice_p041_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p041_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p041_a5"

#practice {
  theorem practice_p041_a6 (x:Nat) : x∈({x}:Set Nat) := by grind
  #print axioms practice_p041_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p041_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p041_a6"

#practice {
  theorem practice_p042_a0 (f g : Nat → Nat) (h : ∀ x, f x=g x) : f=g := by rfl
  #print axioms practice_p042_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p042_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p042_a0"

#practice {
  theorem practice_p042_a1 (f g : Nat → Nat) (h : ∀ x, f x=g x) : f=g := by simp
  #print axioms practice_p042_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p042_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p042_a1"

#practice {
  theorem practice_p042_a2 (f g : Nat → Nat) (h : ∀ x, f x=g x) : f=g := by intros; omega
  #print axioms practice_p042_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p042_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p042_a2"

#practice {
  theorem practice_p042_a3 (f g : Nat → Nat) (h : ∀ x, f x=g x) : f=g := by decide
  #print axioms practice_p042_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p042_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p042_a3"

#practice {
  theorem practice_p042_a4 (f g : Nat → Nat) (h : ∀ x, f x=g x) : f=g := by simp_all; omega
  #print axioms practice_p042_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p042_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p042_a4"

#practice {
  theorem practice_p042_a5 (f g : Nat → Nat) (h : ∀ x, f x=g x) : f=g := by exact?
  #print axioms practice_p042_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p042_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p042_a5"

#practice {
  theorem practice_p042_a6 (f g : Nat → Nat) (h : ∀ x, f x=g x) : f=g := by grind
  #print axioms practice_p042_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p042_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p042_a6"

#practice {
  theorem practice_p043_a0 (f : Nat → Nat) : (fun x => f x)=f := by rfl
  #print axioms practice_p043_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p043_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p043_a0"

#practice {
  theorem practice_p043_a1 (f : Nat → Nat) : (fun x => f x)=f := by simp
  #print axioms practice_p043_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p043_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p043_a1"

#practice {
  theorem practice_p043_a2 (f : Nat → Nat) : (fun x => f x)=f := by intros; omega
  #print axioms practice_p043_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p043_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p043_a2"

#practice {
  theorem practice_p043_a3 (f : Nat → Nat) : (fun x => f x)=f := by decide
  #print axioms practice_p043_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p043_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p043_a3"

#practice {
  theorem practice_p043_a4 (f : Nat → Nat) : (fun x => f x)=f := by simp_all; omega
  #print axioms practice_p043_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p043_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p043_a4"

#practice {
  theorem practice_p043_a5 (f : Nat → Nat) : (fun x => f x)=f := by exact?
  #print axioms practice_p043_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p043_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p043_a5"

#practice {
  theorem practice_p043_a6 (f : Nat → Nat) : (fun x => f x)=f := by grind
  #print axioms practice_p043_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p043_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p043_a6"

#practice {
  theorem practice_p044_a0 (f : Nat → Nat) : (fun x => f (id x))=f := by rfl
  #print axioms practice_p044_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p044_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p044_a0"

#practice {
  theorem practice_p044_a1 (f : Nat → Nat) : (fun x => f (id x))=f := by simp
  #print axioms practice_p044_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p044_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p044_a1"

#practice {
  theorem practice_p044_a2 (f : Nat → Nat) : (fun x => f (id x))=f := by intros; omega
  #print axioms practice_p044_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p044_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p044_a2"

#practice {
  theorem practice_p044_a3 (f : Nat → Nat) : (fun x => f (id x))=f := by decide
  #print axioms practice_p044_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p044_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p044_a3"

#practice {
  theorem practice_p044_a4 (f : Nat → Nat) : (fun x => f (id x))=f := by simp_all; omega
  #print axioms practice_p044_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p044_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p044_a4"

#practice {
  theorem practice_p044_a5 (f : Nat → Nat) : (fun x => f (id x))=f := by exact?
  #print axioms practice_p044_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p044_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p044_a5"

#practice {
  theorem practice_p044_a6 (f : Nat → Nat) : (fun x => f (id x))=f := by grind
  #print axioms practice_p044_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p044_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p044_a6"

#practice {
  theorem practice_p045_a0 (a b c : Int) : a*(b+c)=a*b+a*c := by rfl
  #print axioms practice_p045_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p045_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p045_a0"

#practice {
  theorem practice_p045_a1 (a b c : Int) : a*(b+c)=a*b+a*c := by simp
  #print axioms practice_p045_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p045_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p045_a1"

#practice {
  theorem practice_p045_a2 (a b c : Int) : a*(b+c)=a*b+a*c := by intros; omega
  #print axioms practice_p045_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p045_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p045_a2"

#practice {
  theorem practice_p045_a3 (a b c : Int) : a*(b+c)=a*b+a*c := by decide
  #print axioms practice_p045_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p045_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p045_a3"

#practice {
  theorem practice_p045_a4 (a b c : Int) : a*(b+c)=a*b+a*c := by simp_all; omega
  #print axioms practice_p045_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p045_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p045_a4"

#practice {
  theorem practice_p045_a5 (a b c : Int) : a*(b+c)=a*b+a*c := by exact?
  #print axioms practice_p045_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p045_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p045_a5"

#practice {
  theorem practice_p045_a6 (a b c : Int) : a*(b+c)=a*b+a*c := by grind
  #print axioms practice_p045_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p045_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p045_a6"

#practice {
  theorem practice_p046_a0 (a b : Int) : (a+b)^2=a^2+2*a*b+b^2 := by rfl
  #print axioms practice_p046_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p046_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p046_a0"

#practice {
  theorem practice_p046_a1 (a b : Int) : (a+b)^2=a^2+2*a*b+b^2 := by simp
  #print axioms practice_p046_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p046_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p046_a1"

#practice {
  theorem practice_p046_a2 (a b : Int) : (a+b)^2=a^2+2*a*b+b^2 := by intros; omega
  #print axioms practice_p046_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p046_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p046_a2"

#practice {
  theorem practice_p046_a3 (a b : Int) : (a+b)^2=a^2+2*a*b+b^2 := by decide
  #print axioms practice_p046_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p046_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p046_a3"

#practice {
  theorem practice_p046_a4 (a b : Int) : (a+b)^2=a^2+2*a*b+b^2 := by simp_all; omega
  #print axioms practice_p046_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p046_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p046_a4"

#practice {
  theorem practice_p046_a5 (a b : Int) : (a+b)^2=a^2+2*a*b+b^2 := by exact?
  #print axioms practice_p046_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p046_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p046_a5"

#practice {
  theorem practice_p046_a6 (a b : Int) : (a+b)^2=a^2+2*a*b+b^2 := by grind
  #print axioms practice_p046_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p046_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p046_a6"

#practice {
  theorem practice_p047_a0 (a b : Nat) : a*b=b*a := by rfl
  #print axioms practice_p047_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p047_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p047_a0"

#practice {
  theorem practice_p047_a1 (a b : Nat) : a*b=b*a := by simp
  #print axioms practice_p047_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p047_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p047_a1"

#practice {
  theorem practice_p047_a2 (a b : Nat) : a*b=b*a := by intros; omega
  #print axioms practice_p047_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p047_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p047_a2"

#practice {
  theorem practice_p047_a3 (a b : Nat) : a*b=b*a := by decide
  #print axioms practice_p047_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p047_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p047_a3"

#practice {
  theorem practice_p047_a4 (a b : Nat) : a*b=b*a := by simp_all; omega
  #print axioms practice_p047_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p047_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p047_a4"

#practice {
  theorem practice_p047_a5 (a b : Nat) : a*b=b*a := by exact?
  #print axioms practice_p047_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p047_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p047_a5"

#practice {
  theorem practice_p047_a6 (a b : Nat) : a*b=b*a := by grind
  #print axioms practice_p047_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p047_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p047_a6"

#practice {
  theorem practice_p048_a0 (p : Prop) : p := by rfl
  #print axioms practice_p048_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p048_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p048_a0"

#practice {
  theorem practice_p048_a1 (p : Prop) : p := by simp
  #print axioms practice_p048_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p048_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p048_a1"

#practice {
  theorem practice_p048_a2 (p : Prop) : p := by intros; omega
  #print axioms practice_p048_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p048_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p048_a2"

#practice {
  theorem practice_p048_a3 (p : Prop) : p := by decide
  #print axioms practice_p048_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p048_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p048_a3"

#practice {
  theorem practice_p048_a4 (p : Prop) : p := by simp_all; omega
  #print axioms practice_p048_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p048_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p048_a4"

#practice {
  theorem practice_p048_a5 (p : Prop) : p := by exact?
  #print axioms practice_p048_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p048_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p048_a5"

#practice {
  theorem practice_p048_a6 (p : Prop) : p := by grind
  #print axioms practice_p048_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p048_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p048_a6"

#practice {
  theorem practice_p049_a0 (a b : Nat) : a=b := by rfl
  #print axioms practice_p049_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p049_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p049_a0"

#practice {
  theorem practice_p049_a1 (a b : Nat) : a=b := by simp
  #print axioms practice_p049_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p049_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p049_a1"

#practice {
  theorem practice_p049_a2 (a b : Nat) : a=b := by intros; omega
  #print axioms practice_p049_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p049_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p049_a2"

#practice {
  theorem practice_p049_a3 (a b : Nat) : a=b := by decide
  #print axioms practice_p049_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p049_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p049_a3"

#practice {
  theorem practice_p049_a4 (a b : Nat) : a=b := by simp_all; omega
  #print axioms practice_p049_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p049_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p049_a4"

#practice {
  theorem practice_p049_a5 (a b : Nat) : a=b := by exact?
  #print axioms practice_p049_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p049_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p049_a5"

#practice {
  theorem practice_p049_a6 (a b : Nat) : a=b := by grind
  #print axioms practice_p049_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p049_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p049_a6"

#practice {
  theorem practice_p050_a0 (f g : Nat → Nat) : f=g := by rfl
  #print axioms practice_p050_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p050_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p050_a0"

#practice {
  theorem practice_p050_a1 (f g : Nat → Nat) : f=g := by simp
  #print axioms practice_p050_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p050_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p050_a1"

#practice {
  theorem practice_p050_a2 (f g : Nat → Nat) : f=g := by intros; omega
  #print axioms practice_p050_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p050_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p050_a2"

#practice {
  theorem practice_p050_a3 (f g : Nat → Nat) : f=g := by decide
  #print axioms practice_p050_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p050_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p050_a3"

#practice {
  theorem practice_p050_a4 (f g : Nat → Nat) : f=g := by simp_all; omega
  #print axioms practice_p050_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p050_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p050_a4"

#practice {
  theorem practice_p050_a5 (f g : Nat → Nat) : f=g := by exact?
  #print axioms practice_p050_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p050_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p050_a5"

#practice {
  theorem practice_p050_a6 (f g : Nat → Nat) : f=g := by grind
  #print axioms practice_p050_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p050_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p050_a6"

#practice {
  theorem practice_p051_a0 (a : Nat) : a+1=a := by rfl
  #print axioms practice_p051_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p051_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p051_a0"

#practice {
  theorem practice_p051_a1 (a : Nat) : a+1=a := by simp
  #print axioms practice_p051_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p051_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p051_a1"

#practice {
  theorem practice_p051_a2 (a : Nat) : a+1=a := by intros; omega
  #print axioms practice_p051_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p051_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p051_a2"

#practice {
  theorem practice_p051_a3 (a : Nat) : a+1=a := by decide
  #print axioms practice_p051_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p051_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p051_a3"

#practice {
  theorem practice_p051_a4 (a : Nat) : a+1=a := by simp_all; omega
  #print axioms practice_p051_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p051_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p051_a4"

#practice {
  theorem practice_p051_a5 (a : Nat) : a+1=a := by exact?
  #print axioms practice_p051_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p051_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p051_a5"

#practice {
  theorem practice_p051_a6 (a : Nat) : a+1=a := by grind
  #print axioms practice_p051_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p051_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p051_a6"

#practice {
  theorem practice_p052_a0 (a b : Nat) (h : a<b) : b<a := by rfl
  #print axioms practice_p052_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p052_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p052_a0"

#practice {
  theorem practice_p052_a1 (a b : Nat) (h : a<b) : b<a := by simp
  #print axioms practice_p052_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p052_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p052_a1"

#practice {
  theorem practice_p052_a2 (a b : Nat) (h : a<b) : b<a := by intros; omega
  #print axioms practice_p052_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p052_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p052_a2"

#practice {
  theorem practice_p052_a3 (a b : Nat) (h : a<b) : b<a := by decide
  #print axioms practice_p052_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p052_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p052_a3"

#practice {
  theorem practice_p052_a4 (a b : Nat) (h : a<b) : b<a := by simp_all; omega
  #print axioms practice_p052_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p052_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p052_a4"

#practice {
  theorem practice_p052_a5 (a b : Nat) (h : a<b) : b<a := by exact?
  #print axioms practice_p052_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p052_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p052_a5"

#practice {
  theorem practice_p052_a6 (a b : Nat) (h : a<b) : b<a := by grind
  #print axioms practice_p052_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p052_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p052_a6"

#practice {
  theorem practice_p053_a0 (p q : Prop) (hp:p) : q := by rfl
  #print axioms practice_p053_a0
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p053_a0 then throwError "CURRICULUM ISOLATION FAIL practice_p053_a0"

#practice {
  theorem practice_p053_a1 (p q : Prop) (hp:p) : q := by simp
  #print axioms practice_p053_a1
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p053_a1 then throwError "CURRICULUM ISOLATION FAIL practice_p053_a1"

#practice {
  theorem practice_p053_a2 (p q : Prop) (hp:p) : q := by intros; omega
  #print axioms practice_p053_a2
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p053_a2 then throwError "CURRICULUM ISOLATION FAIL practice_p053_a2"

#practice {
  theorem practice_p053_a3 (p q : Prop) (hp:p) : q := by decide
  #print axioms practice_p053_a3
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p053_a3 then throwError "CURRICULUM ISOLATION FAIL practice_p053_a3"

#practice {
  theorem practice_p053_a4 (p q : Prop) (hp:p) : q := by simp_all; omega
  #print axioms practice_p053_a4
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p053_a4 then throwError "CURRICULUM ISOLATION FAIL practice_p053_a4"

#practice {
  theorem practice_p053_a5 (p q : Prop) (hp:p) : q := by exact?
  #print axioms practice_p053_a5
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p053_a5 then throwError "CURRICULUM ISOLATION FAIL practice_p053_a5"

#practice {
  theorem practice_p053_a6 (p q : Prop) (hp:p) : q := by grind
  #print axioms practice_p053_a6
}
run_cmd do if (← getEnv).contains `AxiomLeanCurriculumV1.practice_p053_a6 then throwError "CURRICULUM ISOLATION FAIL practice_p053_a6"

end AxiomLeanCurriculumV1
