# Pinned synthetic receipt audit (private candidate)

Source readback: `f9d58b4d1638436451129eb51166d79fdbc5b7ed`.
The independent checker validates the two immutable archived manifests (21 referenced
files), the archived HTML sample receipt, the static JSX forward receipt and its
inverse, including exact original restoration, request/goal/scope/hash linkage,
synthetic approval linkage, unchanged source outside the recorded text span,
and the preview diff. Standard-library Python only, no editor imports or execution.
The audit-copy multi-receipt and parser evidence are hash-checked as archived files,
not independently replayed by this checker. This is not generic input validation,
live consent, Lean proof, model authorship certification, JSX AST execution,
training, new model qualification, code deployment, or a real site edit.

Run from the repository root:
```
python3 experiments/archive_receipt_audit/verify.py
python3 -m unittest discover -s experiments/archive_receipt_audit -v
```
Review-only, additive; no changes to historical archived source or model weights.
