# Experimental typed website orchestration v1

A standalone, offline **deterministic** proposal contract. The existing math curriculum JEPA and Neo's fixed specialist heads have not learned website planning and remain unchanged. No unrestricted coding, browser, shell, network, account actions, autonomous instances, execution bridge, telemetry, private-data storage, or model updates. The caller prepares a small synthetic task graph and separately verified/approved evidence references. This interface does not validate real proofs, facts, consent, site security or authorizations; only a separate qualified runtime may execute a task. Do not route real customer inputs through it.

## Entry point

Node 22+ (standard library only):
```sh
node --test integrations/website-orchestration-v1/plan.test.mjs
node integrations/website-orchestration-v1/plan.mjs <<'JSON'
{"kind":"website_plan","scope":"offline-synthetic","invited":true,"remainingMs":10000,"remainingInstances":2,"nodes":[{"id":"inquiry","kind":"form","goal":"event-brief","deps":[],"required":["date","venue"],"accepted":["date"],"facts":[],"state":"pending","estimatedMs":2000,"kernel":null}],"notes":[],"kernels":[]}
JSON
```

Expected proposal: clarify missing `venue`, no execution. Fields are closed; graph limited to 64 nodes, 128 notes, and 64 KiB of JSON. IDs are short opaque lower-case tokens, not strings of personal data. `kind` on a node is one of navigation, layout, form, catalog, render, configuration, documentation, export. `state` is pending, candidate, checked, or blocked. `checked` means the trusted caller reports an independent check and supplies a scoped evidence reference, not that this planner independently verifies it. The caller's separate evaluator owns all check and evidence references. `required` and `accepted` are explicit assumption IDs; `accepted` must be a subset of required. Every accepted fact must be documented by the caller outside this module. `facts` is the node's allowed fact ID list; no raw payloads. `kernel` is null or a proposed known kernel ID; matching requires exact goal and a caller-provided check/evidence reference. Reuse remains an advisory validation candidate.

Notes require nodeId, status (attempted/candidate/checked/blocked), facts, missing, strategies, check (null or ID), evidence (null or ID), and effortMs. Checked notes require both references. Reject duplicate task identities or canonical task kind/goal, cycles, unknown dependencies, duplicate notes, and note data outside the declared task. Return notes only from selected node and its prerequisite closure; no unrelated branch context. This is schema minimization, not a cryptographic privacy proof: caller must not encode private data in IDs.

JEPA-style next-decision roles are represented as explicit deterministic actions, not actual JEPA learning: invitation gate -> clarify unresolved assumption -> propose verify/unblock -> reuse matching reported kernel -> check remaining resources -> decompose on 10,000ms accumulated effort or excessive estimated cost -> propose one bounded worker assignment. The clock/effort and budget are supplied by the caller; no live measurement or spending authority. 10 seconds is a replan checkpoint, not proof of impossibility or a command to double workers. No action is executed. A candidate never changes the input, customer records, model files, or policies.

Frontier chooses available dependency nodes with most direct unresolved dependents, then least estimated effort, then stable ID. This is a hand-authored heuristic. Tests are synthetic contract checks, not held-out real-world coding capability, a trained ranking model, native proof or site acceptance. The existing compact runtime rejects website tasks and no compatible learned teacher/worker action space exists. Therefore no candidate learner checkpoint is generated or promoted; next experiment would require a versioned typed task policy and separately sealed, independently constructed real outcomes. Compare a deterministic baseline before qualifying a learned policy.

The existing six-file compact package, specialist math/Rust/vision behavior and curriculum trainer are not replaced or imported; no dependencies are added. This explicit separate opt-in entry point does not create extra default background work.

## Local dependency frontier

Every distinct ready node is considered in priority order. `frontier.ready` lists current available node IDs, `frontier.blocked` lists suspended nodes and exact missing prerequisite IDs, and `frontier.proposals` contains independent advisory dispositions. Aggregate assign reservations cannot exceed the caller's remaining worker-ms and instance count; these are estimates and local accounting, not physical metering. A caller must independently re-evaluate budgets and permissions before any actual work. No arbitrary batching count is introduced beyond the explicit 64-node/64-instance schema caps. A node with unmet prerequisites is suspended, never marked solved or assigned as though ready; prerequisite-independent preparation must be represented as its own distinct ready node. Re-evaluate the graph after a reported checked prerequisite, immediately allowing its affected dependents without a global barrier. This contains no async scheduler or external worker dispatch.

The coordinator receives an aggregate frontier; each proposal's own `notes` is its scoped handoff. A later dispatcher must send only that single proposal to a worker, never the aggregate. Dependency-ready is not permission-ready or executable: a frontier entry may require clarification, verification, or escalation.
