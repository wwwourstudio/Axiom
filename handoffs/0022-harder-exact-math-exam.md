# Axiom harder exact-statement exam
Author: Uncle Ted. Dec 24 2026 UTC.

**Actual native proof checking, no simulated outcomes.** Pinned Lean 4.37.0-rc2 commit 97c12b4b3a30da846df0acb6ea9bedffa21428ea, cloud Linux; official release archive measured SHA256 21f6c1950765a2fcfd34d9925904fe0032f85ca0601df147037b38b3fe0a1ce6, minimized import-free Init runtime verified version. Actual 120 fresh compiler processes for 24 fixed new elementary core statements with five allowlisted tactics, concurrency two; 1GB Lean memory ceiling, 200k heartbeats, 10s attempted deadline, resource errors separated from negative proof results. Initial 256MB memory cap failed even on elementary arithmetic and is explicitly not a learning label; reran whole final bank with 1024MB. Checked exact statement/source digest, exit status and declaration-level axiom allowlist (propext, Classical.choice, Quot.sound). No actual source outside Lean core; newly constructed finite exercises are actual verified math, not prior Mathlib corpus or simulated student performance.

|Split|Task families|Tasks|Attempts|Accepted|Solved|Always-simp solved|
|---|---|---:|---:|---:|---:|---:|
|Train|Nat, Int, Bool|12|60|22|12|6|
|Dev|List|4|20|9|4|2|
|Test|Option, Array, Fin|8|40|18|8|2|

49/120 accepted, 24/24 solvable by at least one available tactic, 0 timeout/resource unavailable; median attempt 188ms, summed attempt elapsed time 23.159s (concurrency two, not wall clock). Test always-simp 2/8, strongest fixed tactic simp_all; omega 6/8; actual learned teacher must beat it on untouched new families. Other test fixed tactics: rfl 2/8, omega 4/8, decide 4/8. All proof labels actual. No new actual JEPA training from this run. Family holdout fixed, avoid using test to tune models; compare to strongest baseline independently on future unseen tasks. Exact theorem-universe semantics of known elementary statements only, no novel research claims. Next actual student training transitions using this bank, teacher observes pre/post progress on train-only probes, held-out dev/test separated, compare learning per compute. Keep 24 concurrent research slots, no deployment. Code 323e68ee8b20f3cef2a3085756420ae3c546b652, data 252fbd17f5ae173a7215995396a3f0f63da95672. Reproduce `AXIOM_LEAN_BIN=/path/to/pinned/lean node kits/math-school/harder-exam.mjs`.
