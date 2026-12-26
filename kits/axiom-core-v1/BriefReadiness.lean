namespace AxiomBrief
/-- True means the application has independently accepted this required input.
    The model does not authenticate or validate the user's actual answer. -/
def missing : List Bool → Nat
  | [] => 0
  | b :: rest => (if b then 0 else 1) + missing rest

def ready : List Bool → Bool
  | [] => true
  | b :: rest => b && ready rest

theorem ready_iff_no_missing (xs : List Bool) :
    ready xs = true ↔ missing xs = 0 := by
  induction xs with
  | nil => simp [ready, missing]
  | cons b xs ih => cases b <;> simp [ready, missing, ih]

theorem incomplete_not_ready (xs : List Bool) (h : 0 < missing xs) :
    ready xs = false := by
  cases hr : ready xs with
  | false => rfl
  | true =>
    have hz := (ready_iff_no_missing xs).mp hr
    simp [hz] at h

theorem four_of_six_requests_two :
    missing [true,true,false,true,false,true] = 2 ∧
    ready [true,true,false,true,false,true] = false := by decide

end AxiomBrief
#print axioms AxiomBrief.ready_iff_no_missing
#print axioms AxiomBrief.incomplete_not_ready
#print axioms AxiomBrief.four_of_six_requests_two
