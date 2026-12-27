# Owner handoff to Dojo research workflow (verbatim notes)

The owner requested exact text to guide the next dependency graph. This archives the requested notes for the research workflow; it is not evidence of a qualified learned model reading or semantically generating a graph.

## Note 1

Still open
1. **The ledger isn't connected to the new model.** `c01` and `c02` are still bare `Prop` fields, and the interfaces can still be satisfied with trivial values.
2. **The Wilson measure is finite only.** There is no transfer operator, infinite-volume limit or continuum limit.
3. **The ten inactive modules are still commented out.**

Next steps
1. Replace `c01` and `c02` with the real statements, limited to finite SU(2), and prove them from these theorems.
2. Prove reflection positivity (C03) for the finite lattice. It's a known result but a much harder proof, and it's what the transfer operator (C04) is built on.
3. Only then work on a gap at fixed lattice size. The bound that stays uniform as the lattice is refined (C12) is the unsolved part.

## Note 2

### Next: C03, reflection positivity

Invariance is needed for C03 but doesn't prove it. **Do the site reflection (`j ↦ -j`) first**, because it needs no character expansion:

1. Split the links into three groups: the two fixed time slices (`0` and `N/2`), the half between them, and its mirror image.
2. Show the action splits as `S = S₀ + S₊ + S₊∘Θ`. Every temporal plaquette lies entirely in one half, and the spatial plaquettes on the fixed slices go in `S₀`.
3. Hold the fixed slices constant. The two halves are then independent, so for a bounded measurable `F` of the fixed slices and one half, `∫ conj(F∘Θ)·F dμ` becomes an integral of `|·|²` with positive weight, which is ≥ 0.

Link reflection is harder: some plaquettes cross the reflection plane, so it needs an expansion that uses β ≥ 0. Leave it until later.

C03 then supports the transfer operator (C04). The unsolved part is still C12, a gap that stays uniform as the lattice is refined.

Want me to go straight at C03 for site reflection? Step 2 is the bulk of the work.

## Independent typed interpretation and route

C01/C02 warning refers to historical arbitrary-Prop API; latest canonical fixed actual finite `AxiomWilsonStationaryCandidate.FiniteSU2VerifiedContinuumPrefix` has real fields `c01 : finiteSU2C01`, `c02 : finiteSU2C02`, and native constructor. Legacy remains explicitly historical conditional only, C03+ unbound. Finite-only and C04/C12 gap obligations remain genuinely open; inactive modules preserved. Site-first route accepted with fixed-boundary caveat: fixed coordinates are spatial raw edges at 0,m only; temporal edges at start j<m belong positive half including h₀, those j≥m negative including h_m. Mixed plaquettes belong to one half plus possible fixed spatial endpoint, not both strict interiors.

Graph update records actual native accepted site steps 1/2 and source-supported split. Next actual ready dependency RP02d Haar inversion/permutation and normalized measure preservation; then three-factor original product Haar decomposition, split density in those coordinates, actual integral conditional square. Independence is conclusion of that factorization, not a premise. The existing learned teacher has no certified semantic graph-generation action; the manually typed graph is based on actual native proof evidence. Do not imply a new trained physical learner or full C03/C12 acceptance.
