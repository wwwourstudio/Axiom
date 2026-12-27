# Finite Wilson transfer operator compactness — verified canonical checkpoint

The actual theorem `AxiomWilsonStationaryCandidate.transferOperator_compact` asserts `IsCompactOperator (transferOperator k β hβ)` on the existing finite Wilson spatial-slice (L²), for fixed regulator and β≥0. It is not a physical mass-gap theorem.

Canonical SHA-256: 0bee8d1b367c79c1fa5727c10df7f37a8b94b4bb13ae51bbca9b5621b8c5f005
Git blob: ff8c92b47c5accca9523fe0998741595fc055dcb
Native Lean 4.37.0-rc2 (arm64-apple-darwin24.6.0); Mathlib 0c200c9b54fe785fbaeea52be8f47c60245788bc. Exit 0, no Lean errors or warnings, no admitted proofs. 976 terminal archive audit identities plus 76 separate finite-source checks; 11 intended new named declarations (10 theorem proofs and 1 definition). Allowed axioms: propext, Classical.choice, Quot.sound.

The portable proof uses the actual jointly continuous complex kernel's (L²) rows, their continuous inner-product representatives, a fixed finite-regulator uniform bound and equicontinuity; public Mathlib Arzelà–Ascoli gives compact closure, then the bounded continuous map to (L²) preserves compactness. The equality with the actual transfer operator follows from the exact canonical a.e. integration formula, not from an independent operator or assumed compactness. No unlicensed references are imported. The isolated proof checked with an exact public Mathlib scratch alias; the final full canonical gate imports stock Mathlib, not the alias.

Pause point: actual operator compactness closed. PSD, link-plane reflection positivity, normalized vacuum, original-time stationary law, source-relative attenuation, regulator-uniform gap and continuum reconstruction are unresolved. Dojo stops this track here until requested to resume.
