# Axiom Site Contract v1 — portable, offline reference

**Version:** `axiom.site.v1`. The Matrix is the universal coordinator and sole publisher in the target architecture. Site Dojo handles an authenticated site's request; Neo receives only a scoped internal obligation, never site credentials or direct site access. This package is a deterministic boundary/reference validator, not a trained model, a site deployment, a listening service, a credential issuer or a production authorization system.

## Integration while building a site

1. Declare per page/component the available capability IDs, allowed request kinds (`status`, `help`, `proposal`), bounded typed inputs, required independently verified evidence types and declared availability. Pin a SHA-256 digest of the exact release/manifest context as `sourceRevision`; a Git commit identifier is separate metadata and is not substituted for a SHA-256 digest.
2. Site adapter presents this manifest to the owner-approved, private canonical Axiom service on demand. No model weights, inference code or external AI provider need be bundled into a site. There is deliberately no default endpoint, background scouting, general write operation, command execution, publication or fallback provider here. Keep manual workflows available.
3. The site sends the exact page/component/capability, request ID, version, site ID, source revision, request kind, bounded typed inputs and receipt references. The independently authenticated server constructs the trusted context from its authoritative owner/site authorization, current credential metadata, expiry/revocation, independently verified evidence and qualified capability registry. **Never deserialize host context from client request body or accept caller/model-supplied authentication flags in production.** Capability availability declared by the site alone does not qualify a model or authorize anything.
4. `classify(manifest, request, trustedHostContext)` checks this boundary. `statusResponse` returns a limited status and deterministic nonexecution receipt; `validateReceipt` checks that receipt against the same trusted snapshot. These are **not cryptographically authenticated receipts**; authoritative receipt storage, replay protection, authenticated transport and signature or server-side lookup are required before a production integration. The status output must not be interpreted as independent proof or model-generated advice.
5. Only `available` or `proposal` indicate eligibility to request a separately qualified private resolver. Even a proposal is not execution; the reference implementation produces no proposal body and no help text. Other statuses are explicit: `blocked`, `unsupported`, `stale`, `missing_evidence`, `unavailable`. No qualifying runtime means unavailable; don't fabricate results. Authorization precedes capability discovery. Keep source/revision and evidence principal/site scope aligned, then require separate independently verified action-specific results in any future extension.
6. Site Dojo retains scoped, compact verified metadata and failure notes locally; only permissioned transferable checked lessons and aggregate health may flow upward. No raw private content, audio, media, customer conversations, credentials or model-authored authority claims enter this contract.

## Wire fields

Manifest: `version, siteId, sourceRevision, components[]`; each component `page, component, capabilities[]`; each capability `id, kinds[], inputs[], evidenceKinds[], availability`. Inputs are named `boolean`, bounded nonnegative integer `count` (maximum 1,000,000), allowlisted `enum` or SHA-256 `reference`, not arbitrary text/code/URLs.

Request: `version, requestId, siteId, sourceRevision, page, component, capability, kind, inputs, evidence[]`; each evidence reference `kind, receiptId` (SHA-256).

Trusted context (private server-side only): `siteId, principalId, authenticated, authorized, now, credential, currentCredentialVersion, verifiedEvidence[], qualifiedCapabilities[]`. Time values must be in the same authoritative clock units; this example uses synthetic integer ticks. Each verified evidence item binds `kind, receiptId, siteId, principalId, sourceRevision`. Each qualified target binds `page, component, capability, sourceRevision`. The exact allowlisted metadata fields are validated in the reference implementation.

Response: `version, status, reason, receipt`. A receipt binds `version, requestId, siteId, principalId, sourceRevision, capability, status, disposition, checkerId, evidenceIds, resultHash` with `disposition: "not_executed"`, `checkerId: "site-contract-v1"`, empty result evidence IDs and null result hash. This records boundary eligibility only, not completion and not signed proof. Invalid/unauthorized requests return no receipt. A separate versioned result receipt type and independent per-capability checker are required before generated help or action results can be called verified.

### Credential console groundwork (metadata only)

A future Axiom admin website may allow authenticated owners to assign scoped credentials to people. The descriptor is `keyId, siteId, principalId, credentialVersion, expiresAt, revoked, scopes[]`; each explicit scope binds page/component/capability/request kind. A trusted authorization service must check ownership and authorization, issue actual secrets independently of the learned model, store/handle them securely, display a newly issued secret once after authentication, enforce expiry/revocation/version and record assignment receipts. This package never generates, persists, accepts or displays a key secret. A descriptor is not authentication. There are no live credentials or API calls in the example.

## RMI reference

`rmi-example.json` is a synthetic adapter manifest illustrating existing RMI music workflow areas (coach, chords, lyrics and mix from the corresponding routes in `wwwourstudio/rmi-main` inspected at `7dca035ff2187d4a57e3c0501811b084c969ce13`). IDs, source digest, evidence and key metadata are example-only; the example does not assert those page/component IDs exist in RMI's rendered UI. All capabilities default to unavailable/manual, not actual qualified music generation or general chat. No RMI files, provider calls or live clients were changed.

## Qualification

```sh
node kits/axiom-site-v1/test.mjs
```

Actual offline Node v24.24.0 run: 36/36 checks passed. Tests include unavailable runtime, synthetic eligibility, owner/site scope, expiry/revocation/version, wrong target, stale revision, missing and foreign evidence, unauthorized scopes, undeclared inputs, secret metadata, forged receipt and absent execution. No model, network or external provider calls. This is a bounded contract example, not production security assurance; real authenticated transport, authoritative registry and proof receipts, credential-service implementation, rate limits, revocation consistency, storage, privacy review, service integration and independent end-to-end tests remain open.
