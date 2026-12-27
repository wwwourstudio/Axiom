# Audit and migration candidate: eliminate untyped canonical C01/C02 acceptance

Project attribution: Uncle Ted. No root edit, canonical graph edit, or native compilation performed in this worker; native integration belongs to chip_capacity after RP02a. Exact audited root commit efe4d1dd, blob 113102769a011d09b558b665b66060f3d394c24b, 8091 lines. Actual finite C02 qualification 09ae829a2b75a572a26f6c91759693be54340786 and actual finite C01 3867fc7ecb14c2584561660f9447ab0d56402033. This proposal is worker-authored, not Dojo inference.

## Finding

The archived `MassGapFull.ContinuumStatements` at lines 463–567 has 52 fields all of type Prop; `MassGapFull.ContinuumAcceptance (p : ContinuumStatements) : Prop` at lines 569–621 asks for one proof per supplied field. The construction `p` with every field definitionally True accepts using 52 True.intro proofs; no Wilson measure, lattice geometry, transfer operator or continuum is needed. Thus unrestricted acceptance is formally an abstract conditional interface, never a physical certification. The current `finiteSU2BindFirstTwo` at lines 8010–14 replaces just C01/C02 in a supplied p; its two projection theorems are genuine finite C01/C02, but **every later field can still be True**, and callers can bypass the binder entirely. No theorem claiming full Clay acceptance was found in this root, but the ambiguous names encourage misinterpretation.

Exact root consumer scan over the full file: structures at lines 463 and 569; c01/c02 projection fields at 570–571; legacy binder comments 8006–8009, binder definition and two theorem statements/uses 8010–8019, axiom-print commands 8021–8022. No other root occurrence of ContinuumStatements, ContinuumAcceptance, finiteSU2BindFirstTwo, finiteWilsonNormalization or latticeGaugeInvariance. GitHub repository code search returned no indexed hits for ContinuumStatements; this negative result is **not** a repository-wide inventory. Native owner should run local rg over tracked active source/workflow files, not archives/build caches, before renaming. No other project or site changes authorized by this audit.

## Minimal exact source migration candidate (native owner to integrate)

1. Rename only the archival generic structure and proof wrapper, preserving all 52 existing fields and their proof interface:

```lean
-- Existing structure body unchanged
structure LegacyConditionalContinuumStatements where
  -- all existing c01_... through c52_... unchanged

-- Existing structure body unchanged
structure LegacyConditionalContinuumAcceptance
    (p : LegacyConditionalContinuumStatements) : Prop where
  -- all existing c01 through c52 unchanged
```

Rename old finite binder and its theorem/axiom references to `legacyConditionalBindFiniteSU2FirstTwo`, `legacyConditionalBindFiniteSU2FirstTwo_c01`, `legacyConditionalBindFiniteSU2FirstTwo_c02`; type remains `MassGapFull.LegacyConditionalContinuumStatements`. Preserve its exact current body: it remains an archival conditional interface. Remove ambiguous old `ContinuumAcceptance` name rather than create a fresh alias to an arbitrary-Prop acceptance path. If an active consumer is found, migrate that consumer explicitly; historical immutable commits/archived copied source need not be rewritten. Do not delete old archived math to address naming.

2. After existing `finiteSU2C02_verified` and within same `AxiomWilsonStationaryCandidate` namespace/noncomputable section where finiteSU2C01 and finiteSU2C02 are already defined, add fixed typed prefix:

```lean
/-- The canonical verified prefix for the actual finite-period SU(2)
Wilson model only. No user-supplied proposition can replace either field.
C03 onward remain separate unbound obligations. -/
structure FiniteSU2VerifiedContinuumPrefix : Prop where
  c01 : finiteSU2C01
  c02 : finiteSU2C02

theorem finiteSU2VerifiedContinuumPrefix_verified :
    FiniteSU2VerifiedContinuumPrefix :=
  ⟨finiteSU2C01_verified, finiteSU2C02_verified⟩

#print axioms FiniteSU2VerifiedContinuumPrefix
#print axioms finiteSU2VerifiedContinuumPrefix_verified

/-- Native canonical prefix ends at C02. These labels identify later
unbound interfaces only; this list supplies no proof of any of them. -/
def finiteSU2CanonicalUnboundIDs : List Nat :=
  (List.range 50).map (fun i => i + 3)
```

No `(p : ...)` argument; its proof fields are exact fixed statements instead of arbitrary Prop fields. A proof of True is not accepted as either field. `finiteSU2C01` quantifies all actual finite dyadic spatial periods, temporal period and β≥0, demanding positive finite Z and actual probability measure. `finiteSU2C02` quantifies actual gauge transformation and actual finite Wilson measure preservation. Existing C02 facts `finiteProductHaar_gauge_preserving`, `finitePlaquetteDefect_gauge`, `finiteWilsonAction_gauge`, `finiteWilsonWeight_gauge` also native checked; optionally bundle in a separate fixed typed certificate if C02 needs each explicit theorem, but no additional mathematical obligation is needed. The minimal certificate above intentionally uses the two already verified theorem types.

3. Canonical graph should point FIN-C01/FIN-C02 to these exact canonical proof projections and retain source finite declarations; mark old generic structure explicitly archival conditional/non-certifying. C03–C52 are unresolved or not yet concretely bound; none are asserted by the prefix or its metadata. Analytic candidate C03, C05, fixed transfer arguments are separately scoped, not native proofs. No new complete acceptance wrapper until its fields are actual independently verified model statements, and no use of True to simulate a future proof.

## Integration acceptance tests

- Before edit, inventory references with tracked source/project query; migrate any active consumer, keep archive immutable. No duplicate root editor.
- Build whole exact YangMills.lean with pinned native Lean/Mathlib, audit new prefix theorem and all archive declarations, require exit0/no warnings/no sorryAx/no custom axioms, compare expected existing root theorem count and preserve old mathematical declarations except explicit archival API rename. Negative test by typechecking an intentionally attempted `⟨True.intro, True.intro⟩ : FiniteSU2VerifiedContinuumPrefix` in a separate test file and require type mismatch; ordinary verified theorem must compile. Do not intentionally include failing test in canonical root.
- Verify stored exact full file, graph metadata and digests on main before reporting.
- C03 analytic reflection candidate does not count as C03 native acceptance; RP02a in flight is only one geometry/invariance leaf. Continue graph bottom-up after native prefix integration.

No claim this migration has been executed, that legacy API is a physical proof, or that full finite SU2 C03, C04, uniform C12 or continuum endpoint have been solved.
