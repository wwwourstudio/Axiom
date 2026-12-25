# Axiom core v1 — compact, pinned research inference

Author: Uncle Ted.

The compact copy is the normal choice for typed inference, not for training or proof verification. It preserves the exact 262 saved teacher scalars, 3,232 math/Rust head scalars, and 7,856 vision weights; teacher target EMA state is included, as in the original. The teacher and separate typed heads are not one jointly trained general model. It requires an existing Python+NumPy runtime. Math and Rust outputs are proposals; Lean is the final checker. Vision reconstructs 8×8 grayscale estimates only. No automatic writes, network actions, self-training, or paid compute.

On the tested Mac, starting from the already preserved package under `~/NeoRuntime/jepa-neo-package-test`:

```sh
cd ~/NeoRuntime
PYTHONDONTWRITEBYTECODE=1 venv/bin/python -B /path/to/Axiom/kits/axiom-core-v1/build_core.py jepa-neo-package-test axiom-core-v1
printf '%s' '{"kind":"math_proposal","goal":"∀ a b cap : Nat, a + b ≤ cap → a ≤ cap ∧ b ≤ cap"}' | venv/bin/python -B axiom-core-v1/axiom_core.py
```

The builder never overwrites an existing destination or alters source. It verifies all source artifact hashes, confirms the binary visual archive equals decoded base64, then copies exactly one binary and three other pinned model/code files, the slim selector, and manifest. If source is not yet installed, recreate it from [the original frozen package instructions](../../evidence/neo-research-frontiers/jepa-neo-package/README.md), preserving the original and lesson corpus. No model blobs are duplicated in this commit. Existing compiler and Mathlib are referenced, not copied.

The original corpus and curriculum wrapper remain usable in the original package. The compact teacher accepts a caller-provided six-value measured state with `{"kind":"teacher_plan","state":[0.5,0.5,0.5,0,0,0]}`; these are input values, not an assessment of actual student performance. A curriculum step is explicitly unsupported in the compact mode. Use the full package for learning. Never imply removal of training corpus is compatible with the full calibration behavior.

Actual Mac M1 Python 3.12.16 + NumPy 2.5.5. Original 232,569 bytes across eight files; compact 119,057 bytes across six files, 113,512 fewer bytes (48.8%). Verified four teacher states/12 action predictions and six typed dispatch results exactly match; two negative controls; two vision arrays exactly equal; native Lean pinned 4.37.0-rc2 + Mathlib commit 0c200c9b54fe785fbaeea52be8f47c60245788bc independently accepted the math sample with only standard `[propext, Classical.choice, Quot.sound]` and no warnings/errors. Rust output was exact original proposal parity, not independently compiled here. Source hashes for all eight original files unchanged. No current evidence, source, source corpus, active chip benchmark, or installed verification libraries were deleted. Storage reduction refers only to the compact copy; machine disk use does not fall when an additional copy is created.

Verification:
```sh
cd ~/NeoRuntime
PYTHONDONTWRITEBYTECODE=1 venv/bin/python -B /path/to/Axiom/kits/axiom-core-v1/test_core.py jepa-neo-package-test axiom-core-v1 "$PWD/lean/lean-4.37.0-rc2-darwin_aarch64/bin/lake" "$PWD/mathlib4"
```

Rollback: use the original package directory and its existing wrapper. No cache or active research work was migrated. Remove no files without separately verified need and backup. Optional archived experiments and benchmark data do not enter the compact model package by default.
