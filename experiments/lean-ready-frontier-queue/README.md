# Bounded native Lean ready-frontier queue

Research-only local coordinator, not a deployed distributed network service. This package accepts four reviewed immutable Lean fixtures, not arbitrary source or shell commands. It retains the Axiom native verifier as the truth gate, with a fixed Mac arm64 Lean 4.37.0-rc2 commit `97c12b4b3a30da846df0acb6ea9bedffa21428ea`, original verifier SHA-256 `35d4595cfca503afdc590f479014fa56c5bfe6cfbdce38d08072dcd79a50a92f` (repository path `evidence/neo-research-frontiers/physical-ym/runtime/neo_lean_verifier_pool.py`). Install/use the already authorized native toolchain and original verifier in the existing local NeoRuntime layout; no network connection is opened by this package.

## Verified fix
Persistent SQLite WAL/FULL transactions, immutable fixture graph, content-addressed verified proof objects, approved local worker token hashes, 2-attempt lease recovery and stale/duplicate receipt checks. The indexed ready frontier updates only affected reverse-dependency children **inside** the receipt transaction. One-time migration bootstraps the index; every selected candidate is independently checked against exact eligibility. A CROSS JOIN forces ready-first plan because the initial optimizer reordered a plain JOIN into a full job scan.

The real patched SQL benchmark (warm disk-backed metadata, one ready at end of 10,000 queued nodes) changed 8.96 ms to 3.92 µs median for that query. This is not a general compute speedup or native proof throughput. The original full query remains an independent test oracle. Shared-root fanout, mixed accepted/rejected prerequisites, expiry, restart, and the exact oracle matched at 100/1,000/10,000 synthetic nodes. Actual native Lean regression passed 3 valid proofs and refused the deliberately failed one, with unchanged proof-object hashes; zero accepted work repeated on restart.

## Reproduce
Use normal (not optimized) Python 3 on Mac with the pinned local Lean and verifier. In a fresh private copy:
- `python3 test_frontier.py` (metadata only; works without native Lean)
- `python3 test_queue.py` (actual native fixture; fresh state only)
- `python3 queue_service.py serve --max-jobs 4` (after the native test: should process zero)
- `python3 queue_service.py export` (private receipt output)

The original native verifier is copied only to a temporary workspace and modified only to request an olean output for the known fixture, preserving its audit gate. Do not commit generated state, tokens, or raw external data.

## Boundaries and next bottlenecks
One globally active native job and one local process lock remain. The three concurrent distinct reservation checks in `test_frontier.py` are **metadata-only**; they do not authorize native concurrency or a network worker. Worker labels are local and tokens are protected by owner filesystem permissions, not a remotely authenticated identity. No public endpoint, startup service, production deployment, external model, or paid compute. Cross-architecture identical olean hashes were checked only for the three tiny core Lean fixtures. General Lean input needs separately approved isolation and robust verified receipt admission; cloud toolchain/state loss was observed after executor reset. A persistent host, privately authorized transport, bounded real native multi-lease test, and toolchain/cache recovery remain separate requirements. No new Yang–Mills mathematical conclusion or learned JEPA routing is claimed.
