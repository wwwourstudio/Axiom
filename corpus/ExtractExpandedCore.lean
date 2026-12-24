import Lean
import Lean.Util.CollectAxioms
open Lean Elab Command Meta

elab "#extractNewCore" : command => do
  let env ← getEnv
  let handle ← liftIO <| IO.FS.Handle.mk "core-expanded-sample.jsonl" IO.FS.Mode.write
  let mut visited : Std.HashMap String Nat := {}
  let mut attempted := 0
  let mut accepted := 0
  let allowed := [`propext, `Classical.choice, `Quot.sound]
  let prefixes := ["String.", "Char.", "BitVec.", "UInt8.", "UInt16.", "UInt32.", "UInt64.", "USize.", "Function.", "Except.", "Subtype.", "Ordering.", "Rat.", "ByteArray.", "Decidable.", "Vector.", "Std.Range."]
  let entries := env.constants.toList.toArray.qsort (fun a b => a.1.toString < b.1.toString)
  for (n, c) in entries do
    if let .thmInfo info := c then
      if prefixes.any (fun pfx => n.toString.startsWith pfx) && !n.toString.contains '✝' then
        let key := (n.toString.splitOn ".").head!
        if visited.getD key 0 >= 36 then continue
        visited := visited.insert key (visited.getD key 0 + 1)
        attempted := attempted + 1
        let axioms ← Lean.collectAxioms n
        if axioms.all (fun x => allowed.contains x) then
          accepted := accepted + 1
          let type ← liftTermElabM do return toString (← Meta.ppExpr info.type)
          let deps := info.value.getUsedConstants.toList.map Name.toString
          let row := Json.mkObj [("name", toJson n.toString), ("family",toJson key),("type", toJson type), ("axioms", toJson (axioms.toList.map Name.toString)), ("dependencies", toJson deps)]
          liftIO <| handle.putStrLn row.compress
  liftIO <| handle.flush
  liftIO <| IO.println s!"candidate={attempted} accepted={accepted}"

#extractNewCore
