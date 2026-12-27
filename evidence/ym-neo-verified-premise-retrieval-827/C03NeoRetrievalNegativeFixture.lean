import C03NeoMirrorIndexContext

open Lean Meta Elab Tactic

/-- Generic native retrieval of a graph-authorized, already-verified premise.
    The caller supplies the exact fully qualified retained declaration name.
    There is no handwritten term construction, search list, or residual solver. -/
elab "verified_premise " n:ident : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      let remaining ← goal.applyConst n.getId
      unless remaining.isEmpty do
        throwError "verified_premise: candidate leaves {remaining.length} unresolved goals"
      return []
    catch ex =>
      saved.restore
      throw ex

theorem retrieval_fixture_missing_premise (a b : Nat) : a=b := by
  verified_premise Nat.succ.inj
#print axioms retrieval_fixture_missing_premise
