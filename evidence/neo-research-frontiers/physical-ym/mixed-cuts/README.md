# J.18: two-region all-cut conductance criterion on the exact Wilson-reference predicate

**Author: Uncle Ted.**

This is a new native Lean deduction on the reference's actual projected stationary chain, not a new physics proof. It does **not** prove the Yang–Mills mass gap, the physical Wilson estimates, or reconstruct the quantum field theory. The exact target is the one previously saved in [NeoWilsonReferenceFrontier.lean](../reference-replay/NeoWilsonReferenceFrontier.lean): there exists one c>0 such that every cutoff/volume slice has the original `Cells.ProjectedConductance K c` predicate. The proof concludes this *conditionally* under explicitly uniform good/bad region hypotheses. No arbitrary model or toy exercise replaces that target.

## Mathematical decomposition

Let G be the controlled cells and B its complement; m(A)=g+b for each admissible cut A of stationary mass at most 1/2, where g=m(A∩G) and b=m(A∩B). Q denotes actual cell-mass-weighted projected flow from the source measure/kernel. Assume, uniformly across the same calibrated Wilson family:

1. Reversibility of the actual edge law and a finite measurable cell partition with positive cell masses. These are supplied as source-compatible inputs, not inferred for an arbitrary Wilson model.
2. Controlled-region mass m(G)≥1−δ with 0≤δ<1/2.
3. Every projected bad cell i sends probability at least ε>0 to all of G, no threshold excluding rare cells.
4. Every S⊆G has Q(S,G∖S)≥h·min(m(S),m(G)−m(S)), h>0.

The three uniform physical estimates (2–4) are open. They use the original mass and original projected matrix—not an auxiliary chain replacing them. For a mixed cut, stationary incoming capacity implies outgoing flow ≥ εb−g, and the controlled restriction implies outgoing flow ≥ αg, where α=h(1−2δ)>0. Therefore all admissible cuts escape with

```
c_basic = min(1, α) · ε/(2+ε).
```

A stronger argument uses X=A∩G, Y=A∩B, u=Q(Y,X), d=Q(Y,G∖A), and v=Q(X,G∖A). Reversibility and disjoint origins give u+v≤g, escape gives u+d≥εb, and both disjoint flows leave the cut. Thus Q(A,Aᶜ)≥v+d≥εb−g+2v≥εb−g+2αg, and Q(A,Aᶜ)≥αg. If 1+ε−2α≤0, the first gives ε(g+b). Otherwise combine with αg≤Q(A,Aᶜ), multiplying by α, to obtain αε(g+b)≤(1+ε−α)Q(A,Aᶜ). With the harmless explicit α≤1 restriction (the controlled constant may be weakened before applying the criterion), this gives

```
c_sharp = min(ε, α ε/(1+ε−α)).
```

The final `uniform_exact_projected_conductance` and `uniform_sharp_exact_projected_conductance` produce a common positive c and the actual source predicate, with all corresponding input conditions stated in Lean. The proof separates arbitrary mixed cuts into three testable physical estimates; it does **not** establish the estimates. In particular, even a two-state reversible family with stationary masses 3/4, 1/4 and bad→good probability t>0, good→bad probability t/3 has positive conductance t at every fixed t but no uniform positive bound as t→0. A rare-mass bound alone cannot control escape.

## Dependency ledger

20 named native declarations, each separately axiom-audited:

- Partition and monotonicity: `mass_nonnegative`, `mass_mono`, `mass_split`, `flow_mono_left`, `flow_mono_right`, `flow_right_split`.
- Reversible matrix bookkeeping: `incoming_le_mass`, `flow_symmetric`, `incoming_disjoint_capacity`, `controlled_cut_visible`.
- Mixed-cut inequalities: `escape_minus_incoming`, `capacity_cut_bound`.
- Scalar proofs: `mixed_cut_scalar`, `sharp_capacity_scalar`, `sharp_rate_positive`.
- Assembly: `two_region_all_cuts` → `exact_projected_conductance` → `uniform_exact_projected_conductance`; stronger `sharp_exact_projected_conductance` → `uniform_sharp_exact_projected_conductance`.

Exact finite arithmetic replay in `exact_grid.py` independently checks α,ε=1/100,…,1 and g/(g+b)=0,…,99/100 by clearing integer denominators. Result: **1,000,000 checked, 0 negative slack, 5,978 exact ties**. It is a finite arithmetic check only; not a Wilson simulation, physical evidence, or one million Lean theorems. The native proof is independent of this grid.

## Native audit and lineage

On the user's M1 iMac, Lean **4.37.0-rc2** (97c12b4b3a30da846df0acb6ea9bedffa21428ea), final process exit 0; 20/20 printed dependencies are only propext, Classical.choice, Quot.sound; no errors, warnings, sorryAx or custom axioms. Earlier rejected drafts remained local; final file audited exactly. Source SHA256 2763eec21a1d261b522aba89e716d1a14b88be21c94fc85a4bb7dbfade5c0b7d. Audit SHA256 455e93750fb36a92444e41d042ee5562fd5c24eb1b92a2499fca4ee14d8d25d6.

Imports refer to reconstructed local native objects for Shabir–Gunara–Faizal's conditional source [release v1.0.0](https://github.com/aslone186/yang-mills-mass-gap-lean/releases/tag/v1.0.0), archive SHA256 9823b58b2e788c9ce8f56d095c032837ce427bb02f69a735c6ca8348b0b6850e. The source archive's J.19 `compression_step` and J.35 `conductance_terminal` explicitly consume `hcut : C.ProjectedConductance K c`. J.18 is not asserted proved in that work. The native replay of those dependency definitions is documented in [reference-replay](../reference-replay/). Verified local original source hashes (byte-identical to corresponding archived files):
- CoarseProjection.lean: 2a93d0bed1152ab396a8e5aa8044a77e30d99534d5b6f7cf63ea984a9a8bf762
- DoobKernel.lean: 5fd01b9456cd23e1b99ee2d9657eb3ba602608c2aae7f632bdfc6b30861743f3
- FiniteGluing.lean: c944663f273631520af239dfd927336f3d0706e05d406da27171753d982da2a8

No external archive source or binary artifact copied into Axiom. To reproduce with the native reference objects and matching Mathlib available, set LEAN_PATH to the reference object directory and the pinned Mathlib and dependencies' compiled library directories, then run `lean NeoWilsonMixedCuts.lean`; run `python3 exact_grid.py` for the integer grid. The existing clean twelve-goal Neo exam was reviewed and preserved byte-for-byte (source SHA256 609e0c7cd6d6a157a929d487378462ad5ce49239bcb7f6e419e06503d94adc0d). The earlier exam proved supporting algebra, not the physical target. This is explicit human/assistant Lean proof construction using the verified reference definitions, not fresh learned-model inference or autonomous model training.

## Independent next proof obligations

1. Construct the real controlled partition G on the same calibrated four-dimensional Wilson matching family. Prove m(G)≥1−δ uniformly, including volume and cutoff; define a genuinely controlled patch geometry and exclude a vacuous good set.
2. Derive bad-cell return ε from the actual physical transfer/Doob edge law—not from generic positivity. Prove the cutoff/volume-independent bound even on arbitrarily rare positive-mass cells. This is a separate uniform estimate.
3. Prove controlled restriction h using valid local Poincaré/paths and stationary comparison on G, with actual original flow and normalization; handle leakage to bad states. The proposed overlap/canonical-path comparison can inform this step only if its uniform constants are derived from the Wilson family.
4. Feed these verified witnesses into one of the native uniform theorems. Then separately establish J.19's within-cell and bridge estimates and duration window; H.33/J.27 eliminated-sector and cross-coupling coercivity; exact renormalization and genuine continuum construction/reconstruction. No gap is inferred for an omitted sector.
