# Axiom Lean tactic kit (experimental)
Author: Uncle Ted.

First private, local candidate package. No general AI or production certification. Runs with Python standard library, no network, no cloud model, no tool execution. Inputs: bounded existing Lean statement; outputs: six ranked candidate tactics only, proofVerified=false, no proof or accuracy guarantee. Trained on prior isolated Lean core checker outcome bank, initialized from scratch. Development artifact originally tied frequency baseline; no performance superiority. Import pinned model only, [model card](../../handoffs/0007-saved-model-checkpoints.md). No customer data transferred.

From repository root:
```sh
python kits/lean-tactics/agent_kit.py --model models/experimental-0001/agent-checkpoint.json --sha256 1dc48e5468cab84c8eb50246006d28864c49017498577893fa12d793a08af25a --statement '∀ n m : Nat, n + m = m + n'
```
Verified checkpoint digest above (not a signature or authorization). Inference is bounded to this version's 64→16→6 tensors and known six tactics, validates finite shape/range and SHA256 and does not run tactics or accept private keys. Separate trusted verifier must check exact statement, dependencies and axioms. No unreviewed arbitrary code execution.

Reproduce tests in an isolated directory: copy agent_kit.py, test_kit.py, exact model as agent-checkpoint.json, and bank.json extracted from handoffs/0005-lean-verified-rollouts.md; Python NumPy 2.3.5 needed for test only. Three local tests passed, including matching NumPy reference for all 42 existing statements, model hash/size rejection, bounded input. Not fresh theorem generalization. Source checkpoint dac125b0e2de9e7a541fa808ac9d4388b3aab531.

Training: use [resumable loop](../../models/continuous-loop/cycle.py) and [handoff 0011](../../handoffs/0011-resumable-training-loop.md) for the experimental base only. New descendants must declare base digest and corpus/license, isolate private data, require explicit user training consent, produce independent evaluation receipt and own checkpoint; no automatic propagation to shared base. Training and runtime currently support the small base only; integration into WorkBenchQ is future explicit reviewed import, not a completed feature. No live sales or on-chain minting. The first deliverable is a usable private research kit; release requires fresh proof tests, audited permissions, reproducible builds, versioned manifest and a rollback mechanism.
