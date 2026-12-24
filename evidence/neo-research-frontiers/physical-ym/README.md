# Actual Yang–Mills research frontier (Dec 24, 2026)

Author: Uncle Ted.

## Source and scope

Clay's official requirement: https://www.claymath.org/millennium/yang-mills-the-maths-gap/

New conditional preprint: Shabir, Gunara and Faizal, *Spectral Convergence and Continuum Gap Persistence in Yang-Mills Theory*, https://arxiv.org/abs/2612.30552 (December 18, 2026). Formal release https://github.com/aslone186/yang-mills-mass-gap-lean/releases/tag/v1.0.0 . Downloaded archive SHA-256 verified against release metadata: 9823b58b2e788c9ce8f56d095c032837ce427bb02f69a735c6ca8348b0b6850e. The source is a preprint, not independently certified by this run. Read-only inspection; no external scripts executed. It uses Lean 4.36.0, while Neo's local toolchain is 4.37.0-rc2. No compatibility or replay claimed.

## Two-front meeting

Forward: obtain the real Wilson stationary transfer and regulated gauge-invariant Hilbert space on a calibrated, exact all-scale trajectory. Backward: a uniform physical-time exponential decay rate on a dense centered core, then convergence/reconstruction identifying the physical Hamiltonian. Both fronts must refer to the same model and cutoff sequence.

Priority notebooks:
- J.18: bound probability flow across every nontrivial set of matching cells, including rare large-field regions; control within-cell fluctuations and comparison to the actual transfer.
- J.23 / J.27: alternative localized-energy route, with a positive low-sector margin, a high-sector lower bound and controlled mixing.
- H.33: independently exclude low-energy states lost under blocking. A retained-sector gap is not sufficient.
- H.13 / H.19 / I.26: obtain compatible exact Wilson renormalization maps and uniform remainder bounds; no arbitrary model substitution.
- B.26–B.28 / K.43 / L.37 / M.29: prove local-field limits, reconstruction and identification with the same physical time evolution.

The archive identifies 33 open/conditional physical hypotheses. The local frozen Neo proof-action classifier prepared four candidate rankings per hypothesis (132 total); no hypothesis verified, no live proof searches on these statements. A trained action-ranking model is not an open-ended mathematical proof generator. A genuine next step needs a compatible formal representation of the Wilson family and executable statements for the missing hypotheses; a new solver must be evaluated on those, not assumed capable.

No Clay mass-gap or continuum-existence solution is claimed. Keep all earlier finite-model evidence separate.