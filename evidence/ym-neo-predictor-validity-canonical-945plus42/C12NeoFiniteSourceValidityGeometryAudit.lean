import C12NeoSourcePredictorMomentsAcceptedNativeAST
open Lean Meta Elab Tactic
/-- Native conjunction introduction and exact verified leaf retrieval only.
    Existing local hypotheses or an exact retained theorem may close a leaf.
    All transactions must close with zero unresolved metas; no new premise. -/
partial def closeRetainedConjunction (g : MVarId) (names : List Name) (fuel : Nat) : MetaM Unit := do
  if fuel == 0 then throwError "retained conjunction: bounded native recursion exhausted"
  if ← g.isAssigned then return
  let target ← g.withContext do whnf (← g.getType)
  if target.getAppFn.isConstOf ``And then
    let rs ← g.applyConst ``And.intro
    unless rs.length == 2 do throwError "native And.intro did not expose two residuals"
    for r in rs do closeRetainedConjunction r names (fuel - 1)
    return
  let before ← Meta.saveState
  try
    g.assumption
    logInfo "RETAINED_LOCAL"
    return
  catch _ => before.restore
  for n in names do
    let prior ← Meta.saveState
    try
      let rs ← g.applyConst n
      for r in rs do unless ← r.isAssigned do r.assumption
      let result ← instantiateMVars (mkMVar g)
      if result.hasMVar then throwError "retained theorem left unresolved metavariables"
      logInfo m!"RETAINED_LEAF {n}"
      return
    catch _ => prior.restore
  let diagnostic ← Meta.ppGoal g
  throwError "no exact retained premise closes native conjunction leaf:\n{diagnostic}"
elab "verified_conjunction " ns:ident,* : tactic =>
  liftMetaTactic fun goal => do
    let saved ← Meta.saveState
    try
      closeRetainedConjunction goal (ns.getElems.toList.map TSyntax.getId) 64
      let proof ← instantiateMVars (mkMVar goal)
      if proof.hasMVar then throwError "retained conjunction unresolved result"
      return []
    catch ex =>
      saved.restore
      throw ex
namespace AxiomFiniteNeutralSourceTyping
open MeasureTheory TopologicalSpace MassGapArchive.ConstructedDomain
open AxiomWilsonStationaryCandidate
open scoped ENNReal
noncomputable section
open scoped Classical
local instance : MeasurableSpace SU2 := borel SU2
local instance : BorelSpace SU2 := ⟨rfl⟩
local instance : CompactSpace SU2 := su2_compactSpace
local instance : IsTopologicalGroup SU2 := su2_topological_group
local instance : SecondCountableTopology Mat2 :=
  inferInstanceAs (SecondCountableTopology (Fin 2 → Fin 2 → ℂ))
local instance : SecondCountableTopology SU2 :=
  Topology.IsInducing.subtypeVal.secondCountableTopology

/-- Actual retained-link adjacency, through a canonical plaquette entirely retained in E. -/
def retainedAdjacent (k : Fin 3 → Nat) (t : Nat) (m : Masks k t)
    (a b : FiniteRawLink k t) : Prop :=
  a ≠ b ∧ a ∈ m.E ∧ b ∈ m.E ∧
    ∃ (y : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e),
      finiteDirectionRank d < finiteDirectionRank e ∧
      (∀ l ∈ finitePlaquette k t y d e hde, l.1 ∈ m.E) ∧
      (∃ s, (a,s) ∈ finitePlaquette k t y d e hde) ∧
      (∃ s, (b,s) ∈ finitePlaquette k t y d e hde)

/-- Concrete finite geometry obligations: free source, entire incident plaquette stencil
    disjoint selected component, and induced selected-component connectedness.
    This is not the all-original-time v78 matched shell geometry. -/
def finiteComponentGeometry (k : Fin 3 → Nat) (t : Nat)
    (x : FiniteOrigin k t) (d : FiniteDirection) (m : Masks k t) : Prop :=
  (x,d) ∉ m.E ∧
  (∀ (y : FiniteOrigin k t) (a b : FiniteDirection) (hab : a ≠ b),
    finiteDirectionRank a < finiteDirectionRank b →
    (∃ s, ((x,d),s) ∈ finitePlaquette k t y a b hab) →
    ∀ l ∈ finitePlaquette k t y a b hab, l.1 ∉ m.Q) ∧
  (∀ a ∈ m.Q, ∀ b ∈ m.Q,
    Relation.ReflTransGen (fun a b => a ∈ m.Q ∧ b ∈ m.Q ∧ retainedAdjacent k t m a b) a b)

/-- Explicit validation gates; none is introduced as an assumption or claimed proved here. -/
def finiteSourceValidity (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (x : FiniteOrigin k t)
    (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) : Prop :=
  0 ≤ β ∧ IsProbabilityMeasure (mu k t β) ∧
  finiteComponentGeometry k t x d m ∧
  finiteSigmaValid k t β (rawSigma k t (sourceComplement k t x d)) ∧
  finiteSigmaValid k t β (rawSigma k t m.E) ∧
  finiteSigmaValid k t β (rawSigma k t m.B) ∧
  finiteSigmaValid k t β (energyFiberSigma k t m) ∧
  Measurable (preferredTrace k t x d e hde) ∧
  Measurable (componentEnergy k t m) ∧
  rawSigma k t (sourceComplement k t x d) ≤ (inferInstance : MeasurableSpace (Config k t)) ∧
  rawSigma k t m.E ≤ (inferInstance : MeasurableSpace (Config k t)) ∧
  rawSigma k t m.B ≤ (inferInstance : MeasurableSpace (Config k t)) ∧
  energyFiberSigma k t m ≤ (inferInstance : MeasurableSpace (Config k t)) ∧
  Integrable (fun u => Real.exp (h * preferredTrace k t x d e hde u)) (mu k t β) ∧
  Integrable (fun u => Real.exp (-h * preferredTrace k t x d e hde u)) (mu k t β) ∧
  Integrable (neutralMark k t β h x d e hde) (mu k t β) ∧
  Integrable (neutralSource k t β h x d e hde) (mu k t β) ∧
  Integrable (oldSource k t β h x d e hde m) (mu k t β) ∧
  Integrable (fun u => (newSource k t β h x d e hde m u)^2) (mu k t β) ∧
  Integrable (fun u => (oldSource k t β h x d e hde m u - energyFiberProjection k t β h x d e hde m u)^2) (mu k t β)

#practice {
set_option maxHeartbeats 100000 in
theorem finiteSourceValidity_of_geometry (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) (hgeom : finiteComponentGeometry k t x d m) : finiteSourceValidity k t β h x d e hde m := by
  grind [finiteSourceValidity, finiteMu_probability, finiteSigmaValid_sourceComplement, finiteSigmaValid_rawSigma, finiteSigmaValid_energyFiberSigma, preferredTrace_measurable, componentEnergy_measurable, rawSigma_le, energyFiberSigma_le, preferredTraceExp_integrable, neutralMark_integrable, neutralSource_integrable, oldSource_integrable, newSource_squared_integrable, energyFiberDiff_squared_integrable]
#print axioms finiteSourceValidity_of_geometry
}
run_cmd do if (← getEnv).contains `AxiomFiniteNeutralSourceTyping.finiteSourceValidity_of_geometry then throwError "LEAF ISOLATION FAIL"
set_option maxHeartbeats 200000 in
set_option profiler true in
theorem finiteSourceValidity_of_geometry (k : Fin 3 → Nat) (t : Nat) (β h : ℝ) (hβ : 0 ≤ β) (x : FiniteOrigin k t) (d e : FiniteDirection) (hde : d ≠ e) (m : Masks k t) (hgeom : finiteComponentGeometry k t x d m) : finiteSourceValidity k t β h x d e hde m := by
  verified_conjunction AxiomFiniteNeutralSourceTyping.finiteMu_probability, AxiomFiniteNeutralSourceTyping.finiteSigmaValid_sourceComplement, AxiomFiniteNeutralSourceTyping.finiteSigmaValid_rawSigma, AxiomFiniteNeutralSourceTyping.finiteSigmaValid_energyFiberSigma, AxiomFiniteNeutralSourceTyping.preferredTrace_measurable, AxiomFiniteNeutralSourceTyping.componentEnergy_measurable, AxiomFiniteNeutralSourceTyping.rawSigma_le, AxiomFiniteNeutralSourceTyping.energyFiberSigma_le, AxiomFiniteNeutralSourceTyping.preferredTraceExp_integrable, AxiomFiniteNeutralSourceTyping.neutralMark_integrable, AxiomFiniteNeutralSourceTyping.neutralSource_integrable, AxiomFiniteNeutralSourceTyping.oldSource_integrable, AxiomFiniteNeutralSourceTyping.newSource_squared_integrable, AxiomFiniteNeutralSourceTyping.energyFiberDiff_squared_integrable
#print axioms finiteSourceValidity_of_geometry
set_option pp.beta true in
set_option pp.funBinderTypes true in
#print finiteSourceValidity_of_geometry
end
end AxiomFiniteNeutralSourceTyping

namespace AxiomNativeConjunctionFixture
theorem positive (p q r : Prop) (hp : p) (hq : q) (hr : r) : p ∧ q ∧ r := by
  verified_conjunction True.intro
#print axioms positive
#practice {
theorem negative (p q : Prop) (hp : p) : p ∧ q := by
  verified_conjunction True.intro
#print axioms negative
}
end AxiomNativeConjunctionFixture
