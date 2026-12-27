import C12NeoPreferredExpIntegrabilityAccepted
open Lean Meta Elab Tactic Command
run_cmd do
  let .thmInfo info ← getConstInfo `AxiomFiniteNeutralSourceTyping.preferredTraceExp_integrable | throwError "not theorem"
  liftTermElabM do
    lambdaTelescope info.value fun _ body => do
      let args := body.getAppArgs
      let fn := body.getAppFn
      unless fn.isLambda && args.size == 1 do throwError "native proof AST not single lambda application"
      let opts := (← getOptions).setBool `pp.beta false |>.setBool `pp.funBinderTypes true |>.setBool `pp.coercions.types true |>.setBool `pp.proofs true
      let fnFmt ← withOptions (fun _ => opts) (ppExpr fn)
      let argFmt ← withOptions (fun _ => opts) (ppExpr args[0]!)
      let fnType ← inferType fn
      let typeFmt ← withOptions (fun _ => opts) (ppExpr fnType)
      logInfo m!"NATIVE_FN_TYPE_BEGIN\n{typeFmt}\nNATIVE_FN_TYPE_END"
      logInfo m!"NATIVE_FN_BEGIN\n{fnFmt}\nNATIVE_FN_END"
      logInfo m!"NATIVE_ARG_BEGIN\n{argFmt}\nNATIVE_ARG_END"
