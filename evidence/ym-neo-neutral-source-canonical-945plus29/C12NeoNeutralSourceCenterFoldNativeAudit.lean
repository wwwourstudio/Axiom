import C12NeoNeutralSourceAcceptedNativeAST
open Lean Meta Elab Command
run_cmd do
  let name := `AxiomFiniteNeutralSourceTyping.neutralSource_memLp_top
  let .thmInfo info ← getConstInfo name | throwError "not theorem"
  liftTermElabM do
    lambdaTelescope info.value fun vars body => do
      let args := body.getAppArgs
      let fn := body.getAppFn
      unless fn.isLambda && args.size == 1 do throwError "unexpected native proof AST"
      let target ← inferType (mkAppN (mkConst name) vars)
      let cls ← inferType args[0]!
      let foldedType ← withLocalDecl `retainedInstance BinderInfo.instImplicit cls fun inst => do
        mkForallFVars #[inst] target
      unless ← isDefEq foldedType (← inferType fn) do throwError "class lambda type not definitionally equal to declared target"
      let some src := target.getAppArgs.find? (fun x => x.getAppFn.isConstOf `AxiomFiniteNeutralSourceTyping.neutralSource) | throwError "declared source not found"
      let .defnInfo srcDef ← getConstInfo `AxiomFiniteNeutralSourceTyping.neutralSource | throwError "source not definition"
      let expanded := srcDef.value.beta src.getAppArgs
      let actualIntegral ← lambdaTelescope expanded fun us v => do
        let value := v.getAppArgs.back!
        for u in us do
          if value.containsFVar u.fvarId! then throwError "center integral depends on source argument"
        pure value
      let opts := (← getOptions).setBool `pp.beta false |>.setBool `pp.funBinderTypes true |>.setBool `pp.coercions.types true |>.setBool `pp.proofs true
      let tyFmt ← withOptions (fun _ => opts) (ppExpr foldedType)
      let intFmt ← withOptions (fun _ => opts) (ppExpr actualIntegral)
      lambdaTelescope fn fun _ proofBody => do
        unless proofBody.getAppFn.isConstOf `MeasureTheory.MemLp.sub do throwError "native subtraction rule changed"
        let constProof := proofBody.getAppArgs.back!
        let constHead := constProof.getAppFn
        unless constHead.isConstOf `MeasureTheory.memLp_const do throwError "native constant rule changed"
        let index ← forallTelescope (← inferType constHead) fun bs _ => do
          let mut idx : Option Nat := none
          for j in [:bs.size] do
            let decl ← bs[j]!.fvarId!.getDecl
            if decl.userName == `c then idx := some j
          match idx with
          | some i => pure i
          | none => throwError "constant binder not found"
        let nativeConstant := constProof.getAppArgs[index]!
        unless ← isDefEq nativeConstant actualIntegral do throwError "native constant not definitionally equal to actual source center"
        logInfo m!"NATIVE_FOLD_DEF_EQ PASS\\nFOLDED_TYPE_BEGIN\\n{tyFmt}\\nFOLDED_TYPE_END\\nFOLDED_INTEGRAL_BEGIN\\n{intFmt}\\nFOLDED_INTEGRAL_END"
