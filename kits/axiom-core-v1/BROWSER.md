# Compact Axiom browser inference bridge v1

This port evaluates the exact pinned existing teacher and trained math/Rust heads in browser-compatible ES modules (Web Crypto required). It makes no network requests, executes no tool or generated code, stores no notes, and performs no training. Each caller can instantiate an isolated logical evaluator from the same pinned artifact bytes. This is **not** a general language or media model, a containment sandbox, a deployed website integration, or evidence of cross-app learning.

`createAxiomCore({teacherBytes,headsBytes})` verifies SHA-256 before parsing artifact bytes from the named upstream Git commit. The application must obtain the two pinned artifacts at a trusted build/installation step (do not fetch private GitHub content from customer browsers). Calls return only typed advisory proposals; no result is a Lean proof or permission to run code. Never execute proposed Rust or proof text automatically.

Supported: `teacher_plan` (six actual measured student-state values), `math_proposal`, `rust_proposal`. Explicitly unsupported: generic chat, vision, speech, media generation, automatic training. Existing application AI must stay enabled until a separately qualified replacement is available.

## Qualification

From the Axiom checkout, with the separately installed compact reference package and Python+NumPy:

```sh
AXIOM_REFERENCE_DIR="$HOME/NeoRuntime/axiom-core-v1" \
AXIOM_REFERENCE_PYTHON="$HOME/NeoRuntime/venv/bin/python" \
node kits/axiom-core-v1/browser-core.test.mjs
```

Local M1 Node 22.14 / Python+NumPy 2.5.5, identical browser evaluator code (loaded from memory before commit): 103 teacher states, 10 math proposals, 8 Rust proposals matched the original runtime; max prediction difference 4.44e-16; 5 negative controls passed including corrupted weights. These are port parity tests, not generalization, browser-device tests, native proof qualification, or runtime security tests. Keep the original Python package and independent native Lean checker. No provider calls, live integrations, or deployment.

## Integration order

WorkBenchQ as first typed advisory host; keep its Lean and compute authorization unchanged. Gardenia's existing metadata JEPA remains domain-specific. Subsequent Gathered, RMI and CinaTV adapters should expose typed operations and separate acceptance exams, not replace working providers without evidence. Stable immutable Axiom versions; customer data private; only explicitly shared, independently verified lessons feed root-level learning. No auto-update from moving main.
