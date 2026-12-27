# Axiom site Dojo runtime v1 — offline local foundation

Author: Uncle Ted.

Owner-authorized first foundation for the documented **one Matrix → one approved logical Dojo per site → temporary Neo instances** architecture. This isolated, executable local reference combines the exact site-contract v1 boundary and the actual pinned compact worker for one narrowly authorized synthetic research fixture. It does not integrate any real site, replace its AI, publish changes, train models, issue credentials, operate a server, or prove production security.

## What actually exists in this kit

- One explicit, unique approved `siteId` → owner principal + logical Dojo ID in an owner-local private SQLite database. Exact manifest approval is idempotent; a different owner or changed manifest cannot silently rebind it. Separate per-site counters and request/instance histories are mutable local state. They are not learned model state or a durable general-purpose site knowledge library.
- A trusted local operator opens an opaque in-process session token; the object's identity, not serialized flags, gates requests. Tokens disappear on restart and cannot be fabricated from JSON. There is **no production authentication**: the trusted host itself supplies local approval and owner identity; synthetic credential flags and clock are constructed internally solely to exercise the existing contract. No password, token secret, real key, licensing or access to actual customer data.
- Exact original `kits/axiom-site-v1/contract.mjs` Git blob `6e659b54f05b3a14321274c1fd4c9c292a6c550a` is checked before loading. Only its typed JSON requests are admitted; the contract's deterministic boundary receipt remains explicitly `not_executed`. A qualified manifest declaration alone cannot cause worker execution.
- The example manifests name the known Axiom, WorkBenchQ, Ricky Made It (RMI), Zeptoverse (Zepto), Gather, Gardenia and Cina areas, using **synthetic offline IDs and source-context hashes**, not deployed routes, real release hashes or real site registration. WorkBenchQ, Ricky/RMI, Zepto, Gather, Gardenia and Cina remain manual/unavailable. Ricky and RMI are one logical example, not two Dojos. Axiom research's one offline fixed Nat theorem proposition is eligible only with the exact approved manifest, exact reference digest, and all five actual compact core artifact hashes checked. No arbitrary free-text prompt, uploaded source, customer content, URLs, shell arguments, arbitrary tool requests or external provider fallback.
- Each distinct accepted exact fixture proposal starts a fresh bounded Python subprocess of the same locally installed pinned Core/Neo code and weights. No weights installed per site, no model changes; each temporary process reads the shared files (not claimed to share one resident GPU engine). Only the fixed server-owned synthetic input is passed; the actual worker output is typed and independently checked against a narrow tactic allowlist. Time and stdout bounded; environment does not inherit arbitrary credentials. Before and after pin checks; no claim of adversarial filesystem race protection. No worker stores private site or permission state. The process is finished when dispatch returns.
- Distinct task record binds site Dojo, owner, exact request ID/digest, exact fixture, shared artifact pins, outcome and result digest. It never calls a theorem proved. The independent deterministic local receipt checker recomputes content and exact stored scope, and explicitly says `proofVerified:false`, `productionAuthorized:false`. It is not a signature or secure attestation; local DB is trusted. Separate native proof checker in the test validates the actual fixed learner tactic, never upgrades the runtime proposal receipt.
- Scope-specific exact request replay returns the stored historical receipt/result with `replayed:true` and no new worker; different payload under same site request ID blocked. Stale/unsupported/manual/denied contexts never start new instances. Transaction stores response, instance record and counter atomically. SQLite serializes this offline process's writes; a crash before commit leaves no completed receipt (a fixed non-side-effect proposal may be retried). There is no daemon, async work queue, OS worker hardening, multi-machine lease, real concurrency benchmark or production replay/auth guarantee.

## Reproduce locally

Requires existing Node with `node:sqlite` (tested Node 22.14.0; experimental warning), existing pinned compact Core directory and Python+NumPy, and existing pinned native Lean 4.37.0-rc2 + Mathlib checkout. No downloads or installs by the harness. From actual Axiom source checkout:

```sh
AXIOM_CORE_DIR="$HOME/NeoRuntime/axiom-core-v1" \
AXIOM_PYTHON="$HOME/NeoRuntime/venv/bin/python" \
AXIOM_LEAN="$HOME/NeoRuntime/lean/lean-4.37.0-rc2-darwin_aarch64/bin/lean" \
AXIOM_MATHLIB="$HOME/NeoRuntime/mathlib4" \
node kits/axiom-site-dojo-runtime-v1/test.mjs
```

The test creates and removes only its own private temporary SQLite directory, verifies existing core pins before/after, and runs the actual native theorem via `lean --stdin` with existing LEAN_PATH; no package fetch. It does not mutate the real site or the prior learner. Runtime imports no web client and has no network call. Egress sandbox enforcement was not independently tested. Every manifest/request must be JSON string, local caller cannot pass credential/host context flags to dispatch.

Example of the local trusted host interface (not remotely callable; use independently authenticated host before any future service integration):

```js
import { OfflineRegistry, sampleManifests, FIXTURE_HASH } from "./registry.mjs";
const registry = new OfflineRegistry({statePath: "/absolute/private-directory/state.sqlite",
  coreDir: "/absolute/already-pinned-core", pythonPath: "/absolute/existing-python"});
const site = sampleManifests().axiom;
// A local operator's explicit approval; no actual account enrollment.
registry.approveSite("local-operator-fixture", JSON.stringify(site));
const session = registry.openLocalSession(site.siteId, "local-operator-fixture");
const request = JSON.stringify({version:site.version,requestId:"fixture-1",siteId:site.siteId,
  sourceRevision:site.sourceRevision,page:"research",component:"native-math-smoke",
  capability:"fixed-nat-proposal",kind:"proposal",inputs:{fixture:FIXTURE_HASH},evidence:[]});
const result = registry.dispatch(session, request);
if (result.receipt) registry.validateReceipt(session, request, JSON.stringify(result.receipt));
registry.close();
```

Private directory must already exist and have no group/world permissions. No opaque token travels across processes; reopen local session after restart. Use a new, explicitly chosen state file, not an existing production database. Historical replay can return previous exact proposal even if local runtime subsequently unavailable, explicitly marked replay; it is not a fresh capability test.

## Actual qualification

See [qualification.json](qualification.json), exact stdout of the real isolated local test. **51/51 named checks passed** on Nathan's Mac M1, Node 22.14.0, exact pinned existing compact files using the actual local Python. Seven distinct approved logical Dojos in a temporary private state DB. The six explicitly named sites plus Axiom were separately approved in the offline registry; all 42 ordered wrong-site pairs were denied and all seven opposite-owner sessions refused. All six manual same-ID records stayed separate from the actual Axiom proposal. The earlier exact 42-case four-site checkpoint remains available at commit `81f4dabab10b10251ce318bae2b60e073d9e886e`. Two actual ephemeral Axiom fixture workers returned `grind` as proposals; all six other site examples returned unavailable with no worker. Cross-owner/site and same-owner other-site spoof denied; invalid host flags, unsupported/extra text, missing/mismatched fixture, stale revision, request ID collision, malformed/oversized JSON, wrong receipt, symlink and runtime pin mismatch rejected; exact historical state and receipt persisted across close/reopen. Original five pinned core artifact bytes verified unchanged; no tested production site.

Independent exact native Lean 4.37.0-rc2 commit `97c12b4b3a30da846df0acb6ea9bedffa21428ea`, Mathlib `0c200c9b54fe785fbaeea52be8f47c60245788bc`, accepted the exact fixed Nat theorem with the actual returned tactic; only standard `[propext, Classical.choice, Quot.sound]`, no error/warning/sorryAx. Proof digest in qualification, separate from receipt (which remains unverified proposal). This is one known narrow fixture, not proof generation over arbitrary statements, not a fresh generalized Neo score, no GPU benchmark in this kit.

## Remaining gates before actually replacing any site's AI

Real source access and owner-approved per-site exact capability manifests; independent Firebase/other authentication and owner authorization with site IDs, origin, key scoping/rotation/revocation and licenses; authenticated private transport and request/receipt authority; durable per-site isolation and worker resource budgets; independent result verification and permission gate for each real task; real private user interaction and intentionally authorized data/retention; Matrix-only reviewed publication; genuine site-specific end-to-end tests and explicit rollout approval. Existing contract, core, model weights and root Lean/dependency graph unchanged. UI/source edits and live deployment explicitly not performed.
