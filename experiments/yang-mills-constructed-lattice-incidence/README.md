# Constructed lattice unique shared plaquette incidence

This isolated native Lean research module closes P13b.04–P13b.06 of the constructed raw-link geometry dependency graph. It is **not** a Yang–Mills mass-gap proof or a physical Wilson-regulator identification.

The constructed domain has three dyadic periodic spatial coordinates, each period \(2^{k_i+2}\ge4\), and original unbounded integer time. A raw positive link is its origin and positive direction. Canonical elementary squares use distinct direction tags sorted by direction rank. The module proves that any two distinct raw positive links appearing in two canonical squares force the same anchor and ordered direction tags. In particular this covers both distinct-direction adjacent links and same-direction opposite-parallel links.

## Exact native evidence
- Exact predecessor: 32 audited declarations in constructed-domain/no-return base, 5 P13b.01 opposite-anchor extraction declarations, 4 P13b.02 direction-injectivity declarations. Merged 41-declaration source independently rechecked.
- Five new atomic declarations: same orientation unique (O1), reversed orientation impossible (O2), four-case anchor-pair join, canonical same-direction uniqueness, final distinct-raw-link uniqueness.
- Native Lean 4.37.0-rc2, commit `97c12b4b3a30da846df0acb6ea9bedffa21428ea`, Apple arm64. Exact final file exit 0, no errors/warnings and 46 printed declaration axiom audits. Only standard `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx` or unproved custom axiom.
- Standalone source SHA256 `10da6ccac5c29b9fcdb28f06a68becd4bc130c0e4aa7f634ab81220860499b90`.
- `receipt.json` records exact source ancestry and dependency graph. `native.log` contains the complete native axiom audit. Source proofs were assistant-authored and independently checked by Lean, not claimed as autonomous model outputs.

Run only this isolated module with the pinned Lean compiler:

```sh
lean ConstructedLatticeIncidence.lean
```

The canonical root `YangMills.lean` is not modified. This result proves constructed combinatorial incidence, not equality to the actual Wilson source's physical regulator or its SU(2)/Haar coordinate construction. Source-specific identity, Haar measure/equivalence, transfer estimates and the mass gap remain open. Do not promote the root or infer a physical conclusion from this module without the independent source correspondence and final native root integration.
