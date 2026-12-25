# Frozen JEPA package with embedded Neo

Author: Uncle Ted.

Tested locally on Apple M1 iMac, Python 3.12 and NumPy 2.5.5. This is an actual package composition, not a re-labeling of a heuristic as JEPA: the original learned 262-parameter curriculum teacher (context encoder, EMA target encoder, latent predictor, decoder) and existing separately trained typed Neo heads are loaded unmodified; exact input Git blob identities checked before inference.

Two fresh packages had equal initial curriculum predictions and different worker/notes/learner objects. Nat/Int/Bool teacher scores: .7437857473/.7328156603/.7050237384. A performed 15 actual SGD updates using the previously kernel-checked curriculum labels. The measured three first-choice probe flags changed from 0/0/0 to 1/1/0. B retained the initial learner state and prediction and zero notes. Copy C inherited A's state and notes, then changed independently (A=6, B=0, C=7 notes). Exact teacher checkpoint and immutable learned tensors remained identical; no teacher retraining. Typed math/Rust/vision dispatch used saved actual Neo weights; math and Rust returned proposals, malformed vision and unknown types were rejected, valid synthetic grayscale input returned an 8×8 shape (not a visual accuracy test). The saved teacher's original curriculum learner is deliberately kept distinct from Neo's specialist heads: jointly trained teacher-to-Neo learning and general reasoning have not been demonstrated. The teacher remains research-only (prior coverage/selection issue), not production-ready.

## Reproduce (from Axiom checkout)
```sh
pin=08ef45e11f914ca382a41cb1e9c137e0a3282c3c
dir="$(mktemp -d)"
git show "$pin:models/math-school-v1/teacher-checkpoint.json" > "$dir/teacher-checkpoint.json"
for f in neo_runtime.py heads.json neo-visual-adapter.npz.b64; do
  git show "$pin:evidence/neo-research-frontiers/neo-multimodal-runtime/$f" > "$dir/$f"
done
git show "$pin:corpus/math-school-hard-v1.jsonl" > "$dir/math-school-hard-v1.jsonl"
cp evidence/neo-research-frontiers/jepa-neo-package/jepa_package.py "$dir/"
python -c 'import base64,pathlib,sys; p=pathlib.Path(sys.argv[1]); (p/"neo-visual-adapter.npz").write_bytes(base64.b64decode((p/"neo-visual-adapter.npz.b64").read_text()))' "$dir"
OPENBLAS_NUM_THREADS=1 python -B "$dir/jepa_package.py" "$dir"
```

`Package(directory, name)` creates an isolated instance. `package.fork(name)` creates a new teacher/Neo package with inherited and independently mutable worker/learner state; the frozen teacher checkpoint and models are loaded from the same pinned artifact set. A deployment can copy that complete artifact directory. Neither this wrapper nor the copied state enables unbounded autonomous actions or paid execution.

## Independent Lean replay
The exact Neo math fixture and selected tactic were submitted to native pinned Lean 4.37.0-rc2 via `lake env lean --stdin` with the installed `Mathlib.Tactic.Linarith` import (the umbrella Mathlib.Tactic olean is not installed). Exit 0, zero warnings/errors:
```lean
import Mathlib.Tactic.Linarith
theorem neo_package_smoke (a b cap : Nat) (h : a + b ≤ cap) : a ≤ cap ∧ b ≤ cap := by grind
#print axioms neo_package_smoke
```
Output: 'neo_package_smoke' depends on axioms: [propext, Classical.choice, Quot.sound]. Rust remains an unverified proposal in this particular smoke test.
