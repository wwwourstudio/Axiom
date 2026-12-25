# Compact Axiom core runtime checkpoint — 2026-12-24 Central

Author: Uncle Ted.

Built and exercised the local `axiom-core-v1` sibling of the original pinned JEPA/Neo package. Original 232,569 bytes; compact 119,057 bytes (48.8% smaller), including all 110,964 bytes of exact model checkpoints and a new explicit inference selector/manifest. 11,350 saved model scalars, 59,376 raw tensor bytes in the actual dtype mix; no new training, pruning or quality claims. Omit duplicate base64 visual encoding, copied curriculum corpus, research readout and training wrapper from compact mode only. Binary checkpoint matches decoded base64 and pinned SHA-256. Original eight source files unchanged; Git-backed pinned source and full local package retained. Installed Lean/Mathlib and optional benchmark/experiment state retained.

Mac test: four teacher states/12 action predictions exact, six typed dispatch results exact, two negative controls; two synthetic grayscale vision fixtures exact; native Lean proof accepted using existing pinned compiler and Mathlib with standard axioms only and no warning/error; Rust proposal exact but not compiled here. CLI returns math proposal with verified=false before independent checker. Use [kit](../kits/axiom-core-v1/README.md) for reproducibility and limitations.

The system's approximately 10.15 GiB Mac directory mostly comprises Lean, Mathlib and frozen chip benchmarks, not neural weights. This package is a practical low-storage inference copy, not a promise that the original disk allocation decreased. Do not delete compiler, Mathlib, private lessons, active chip artifacts or old checkpoints. Optional future cleanup only after a verified backup and replay test; no automatic deletion, paid resources, external transfer or deployment. 
