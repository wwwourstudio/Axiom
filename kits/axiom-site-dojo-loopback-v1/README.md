# Axiom site Dojo loopback fixture v1 — real local HTTP transport

Author: Uncle Ted.

Owner-authorized isolated transport proof-of-concept. It connects the previously tested **actual local registry** and exact **evidence-frontier controller** over real, bounded loopback HTTP requests on one computer. This is NOT a live site integration, public API, general Axiom/Neo inference service, production authentication/security qualification, model training, or replacement AI. All graph/evidence inputs are fixed synthetic host-owned fixtures; no customer or portfolio data.

## Exact prerequisites reused, not rewritten

- `kits/axiom-site-dojo-runtime-v1/registry.mjs` blob 6a545fc97c48ec0ff45cd92cb0d497504c3d2d5d — existing seven-site local SQLite registry (51/51 prior reference tests and actual pinned fixed Neo/Lean proof example, separate qualification).
- `kits/axiom-site-v1/contract.mjs` blob 6e659b54f05b3a14321274c1fd4c9c292a6c550a — existing deterministic typed nonexecution boundary.
- `integrations/website-orchestration-v1/evidence-frontier.mjs` blob 67051edd3748fbe1fc14f15ca339de0d79cfa78c and `plan.mjs` blob 8a8cc594812141a3898c90b6dbae5e2450cc3cf5 — existing evidence adapter and deterministic planner (prior 21/21 offline check). Exact blobs pinned before dynamic imports. No dependency source changes.

The trusted local host explicitly opens an existing approved registry session. A separate ephemeral server bound to **127.0.0.1 only**, random assigned port, captures that one synthetic site's opaque in-process session and exact approved fixture manifest. The synthetic adapter cannot transmit a session, choose a site, create Dojos, supply host authorization flags, upload data/graphs/receipts, issue keys, or call a worker. None of this is actual authenticated identity: **any local process knowing a fixture listener port can submit its narrow synthetic requests**. Separate fixed binding protects scope against a wrong-site payload, not malicious local users or possession of a network identity. No public listener, tunnel, remote service, account credentials or external provider.

## Actual local endpoints

- `POST /v1/status`: only exact existing `axiom.site.v1` **status** request, no proposal/help/free text. Existing registry classifies and journals nonexecuted status. Host checks expected receipt fields against exact bound scope, strips raw contract/worker/principal state, and returns deterministic Dojo summary with `execution:none`, `proofVerified:false`, `productionAuthorized:false`, boundary receipt digest and summary hash. No worker starts.
- `POST /v1/readiness`: fixed closed request `{version,siteId,sourceRevision,requestId,fixture}`, where version is exported `VERSION` and fixture exported `READINESS_FIXTURE`. This is a read of the host's fixed synthetic evidence only. In the host, a deterministic producer computes `2+3+5` and an actual independent BigInt/expected-value check accepts result 10. The exact registry-bound graph/claim/source receipt and checked note are admitted via existing evidence-frontier. A dependent real-site-approval requirement is deliberately missing. The existing Dojo controller's summary is projected to checked fact/value/source digests, held count, explicit missing premise and unavailable runtime status. No raw worker note, worker trace, graph, binding, or unchecked content is returned; no learned Neo result claimed. The synthetic receipt catalog is reconstructed locally from the same pinned deterministic fixture at each startup; **not durable generalized evidence ingress**.
- Readiness uses a reserved `ready:` registry status-request namespace and never a work/AI proposal. External request IDs are bounded and cannot contain `:`. Thus status and readiness may share an external ID with disjoint bookkeeping; exact same route/ID replays, changed same scoped status payload collisions blocked. Registry stores status digest/receipt history in private SQLite. Readiness summary is deterministically recomputed from identical host fixture after restart, not a general persistent note/receipt service. Scope-bound summary hash preserves content across replay; not a signature, independent proof or remote authentication.

The listener rejects nonmatching Host, Origin, Authorization/Cookie/forwarding/site headers, unknown routes, wrong method, malformed or oversized JSON, reserved ID, cross-site body, and unrecognized inputs. These are fixture guard checks, not general browser protection or production security assurance. No CORS. No direct Neo/worker endpoint. The included Node adapter only accepts literal http://127.0.0.1:<port>, fixed routes and bounded JSON, and checks returned summary digest/scope/no-production-execution flags. It is not a real browser integration or public SDK.

## Reproduce

Node >=24 with built-in SQLite; from the exact Axiom checkout, no packages, network downloads or installed model required for these status/readiness checks:

```sh
node kits/axiom-site-dojo-loopback-v1/test.mjs
```

The test creates its own private temp database and seven ephemeral local IPv4 listeners, closes all sockets and removes only its own temp state at completion. It deliberately supplies an unavailable core path: no actual worker dispatched. Prior real pinned Core/Lean qualification remains in the separate offline registry kit. Test uses actual Node HTTP requests, not a direct function-only simulation.

## Actual qualification

[qualification.json](qualification.json) reproduces the measured test output from Node v24.24.0 on the authorized cloud computer (Mac offline for this transport check). **31/31 named tests passed**; seven distinct registered synthetic Dojos for Axiom, WorkBenchQ, Ricky/RMI, Zepto, Gather, Gardenia and Cina; **84 wrong-site HTTP requests denied** (42 ordered cross-site pairs × status/readiness). Actual status and readiness replies on all seven, distinct boundary receipts, same-ID route namespace, dirty revision collision, reserved input denial, missing real-site-approval clarification, exact summary digest and registry history after closing/reopening listeners with fresh local sessions, no direct worker endpoint and zero instance records. All six portfolio examples and the Axiom fixture report unavailable runtime in this transport test. No real authentication, model execution or live site installed. The single preliminary test failure was a mistyped expected hexadecimal SHA-256 of literal synthetic result `10`; separately checked by local `printf 10 | sha256sum`, corrected expected value only, second approved real loopback run exited 0. Actual final success wall-time reported 0.625901764s, not general service performance.

## Next gates (not done)

Owner-approved true site source/route manifests, real server authentication and site ownership, independently verified capability/credential registry, secure authenticated transport and signed/durable admission receipts, nonce/replay/rate/resource budgets and real worker isolation, approved site-specific inputs and outputs, actual scoped model qualification and private evidence storage, browser/desktop integration, independent production security/privacy review and explicit rollout authority. Only Matrix's reviewed publication may deploy. Existing site contract, registry, planner/frontier, root Lean/graph and prior trained weights unchanged. No live site, customer data, paid action, external provider, general chat, image generation or actual AI replacement.
