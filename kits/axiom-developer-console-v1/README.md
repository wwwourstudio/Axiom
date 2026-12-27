# Axiom developer console integration candidate (not deployed)

The existing Adobe preview at axiom-ai.builder.adobe.app is the destination;
not a new standalone Site. Its deployed UI states that its source is unavailable.
This portable view is intended for the existing Workspace/tools navigation after
the owner provides editable site source. It has no network, credentials, sign-in
or key issuance. In the production host, prefer server-mediated, owner-scoped
metadata snapshots with authentication and explicit unavailable/loading/error
states. Treat consoleView() as presentation validation, never as access control.

## Connection gate and data model

Before connecting any real project, verify Axiom's own Firebase project ID,
billing/account ownership, exact approved web app config and Auth enabled
providers in Firebase Console. Never reuse another portfolio site's Firebase
project or service account. Browser config is not a role grant; service-account
credentials and key material stay server-side. Use least privilege service
account and no default broad administrator credentials. Deploy rules only after
Firebase Emulator Suite tests, then staging smoke and explicit production scope.

Server verifies Firebase ID tokens (including revocation/session freshness as
appropriate), exact UID, verified email, and a server-assigned owner claim.
Derive the owner path from verified UID, never a browser supplied owner ID.
Matrix administration is separate backend-only authorization, with a
server-configured allowlisted Nathan UID confirmed during real enrollment,
verified email, server assigned Matrix claim and device-backed reauthentication
for privileged actions. No client app, site API key, or email string alone grants
Matrix rights. Recovery needs owner-reviewed strong re-enrollment, revocation of
lost devices, backup authenticated recovery and audit. No raw biometric
capture, storage, or transmission: use native OS passkey/biometric confirmation.

Store only sanitized site, pairing-state, key metadata, aggregate receipt and
license status under owners/{verifiedUid}; exact document schemas mirrored by
consoleView(). All direct browser writes are denied in candidate rules. Secret
digests, actual token registry, private device records, audit and approval
state are backend-only. Tenant-scoped server routes must repeat all authorization,
validate site membership, rate limit, and perform atomic idempotent mutations.
Matrix receives approved verified evidence or aggregate health; no cross-tenant
raw data, credential, transcript or private document read.

## APIs that remain blocked

1. Register site: authenticated owner verification, stable registered site ID;
   canonical versioned axiom.site.v1 manifest and server-owned allowed origins.
2. Issue/revoke key: require verified owner and recent device authorization.
   Use standard cryptographic random credentials and server-held key digests,
   one-time secure reveal after durable commit. Never put secrets in client
   build, URL, logs, Firestore metadata, localStorage, browser clipboard
   automatically, or third-party provider. Keys scoped to a specific site,
   allowed operation, expiry and revocation; no universal or admin ability.
   Rotation/revocation and idempotency must be tested before exposure.
3. Pair desktop: use existing verified native Axiom client only. Owner delegates
   a site-bound, expiring enrollment invitation; native OS confirms device
   authorization. Outbound authenticated secure transport only, no inbound
   listener, no public tunnel, no arbitrary shell/file actions. Each owner
   explicitly authorizes capabilities. Device revocation/expiration and replay
   protections are independent of any site key; no biometric data leaves OS.
4. Usage receipts: accepted/blocked/unavailable outcomes require exact typed
   axiom.site.v1 receipt qualification, not fabricated model executions or
   charges. License display reads verified contract record; no purchase or
   renewal initiated by this module.
5. Axiom runtime: canonical shared Dojo contract is on main kits/axiom-site-v1;
   the present typed validator is not a production inference service. Keep
   unsupported capability unavailable, no external model fallback.

Firebase references (official):
- https://firebase.google.com/docs/auth/admin/verify-id-tokens
- https://firebase.google.com/docs/auth/admin/custom-claims
- https://firebase.google.com/docs/firestore/security/rules-conditions
- https://firebase.google.com/docs/rules/unit-tests
- https://firebase.google.com/docs/emulator-suite/connect_firestore

Offline view rules/tests only; proposed Firestore rules are not emulator
qualified or applied. No Firebase project identified/connected, no real
authentication, no real API key or desktop pairing, no deployed backend or
site publication. Any integration requires exact existing site source and
verified owner project. No new duplicate site.

## Local reference preview and verification

The static HTML is an **integration reference** matching the existing site's
evidence-first monochrome style. It is not a replacement deploy. It includes
the current product/evaluation boundary, exact source-kit link, planned licensing,
desktop pairing, and developer console. No new route in the Adobe site has been
added. An Adobe source export or authorized edit session remains necessary.

Run pure validation: `node --test console.test.mjs`.

Run the browser fixture with local Playwright and Chromium already installed:
`node browser.test.cjs` (optional `AXIOM_PLAYWRIGHT` package path and
`AXIOM_CHROMIUM` executable path). It routes only four static files from
the synthetic local test origin and blocks any external request. It checks
320/390/1280px layouts, section navigation, visible unconfigured state, disabled
mutation/download/payment controls, exact versioned source link, no horizontal
overflow or page errors. Screenshots are local evidence and not committed.

Qualification of the candidate Firestore rules requires the actual emulator and
rules unit tests. Include unauthenticated, unverified email, missing owner claim,
owner A vs owner B, collection query, cross-owner read, all client writes,
secret registry, and Matrix-only paths. Use a synthetic demo project with no
live services. These checks have NOT yet been run.

### Central endpoint and developer example

The target is **one private canonical Axiom API**, not one provider per site.
No real endpoint URL exists in this reference. A future trusted host will
configure an independently verified HTTPS base URL; site adapters may submit
only the versioned, scoped request and separately authenticated credential.
The server derives the current owner/site context and calls the canonical
validator. Example server-side skeleton (illustrative only, no network):

```js
import { classify, statusResponse } from "../axiom-site-v1/contract.mjs";
// trustedHostContext is constructed after authenticated owner/site authorization.
// Never accept trustedHostContext from a request body.
const eligibility = classify(manifest, request, trustedHostContext);
// See the pinned contract README and actual tests for exact statusResponse
// usage. Eligibility is not execution, advice, or authorization to mutate.
```

Dojo monthly local licenses, one central credential registry, developer SDKs
and snippets, actual verified package downloads, receipts, and paired desktop
clients are complementary future service layers. The only current SDK-like
piece is the pinned offline typed validator source already linked here; no
production SDK release, package download, service endpoint, rate, paid plan or
authentication implementation is assumed.

## Offline access-policy stress qualification (not enforcement)

`access-policy.simulation.mjs` is a **separate test-only truth-table model**.
It must never be imported by a production server or browser as an authorization
function. It does not parse or verify Firebase ID tokens, WebAuthn assertions,
cookies, passwords, device attestations, API keys, current registry state,
license state, or local cache leases. All fixture flags are synthetic.
`node --test access-policy.simulation.test.mjs` checked 14 action classes ×
6 synthetic identity classes × 2^17 binary gate combinations independently:
11,010,048 decisions; 17,152 eligible, 10,992,896 denied, zero mismatches.
All results explicitly remain non-executing. This is consistency of the
documented gate logic, not actual production security validation.

- Ordinary owner-scoped metadata and license review may use accessible
  authenticated sign-in (verified owner), without a biometric mandate.
- Sensitive proposals (register, issue/revoke key, pair/revoke device,
  license change) require an independent recent OS-backed device confirmation.
  A permission decision is not a purchase, key issue, or actual execution.
  Protective revocation and renewal review remain possible after license expiry.
- Matrix admin additionally requires exact server-enrolled owner UID, verified
  account, Matrix claim, current session, strong recent device confirmation,
  and fresh authority registry. It grants no automatic cross-tenant access.
- Site credentials cannot become owner sessions or Matrix administrator;
  current registry, active unexpired key/version, explicit capability scope,
  exact site/owner, and current license are required for their typed routes.
- Offline grace never permits remote calls, key or device changes, payment,
  recovery or administration. At most an already-authorized, verified owner
  may read verified local cached metadata within a bounded valid lease; no
  remote revocation freshness is claimed while disconnected. Real lease
  issuance, local storage protections and clock/rollback behavior remain open.
- Recovery review is a non-executing request and cannot restore an old
  session or grant authority. Actual recovery must be independent, logged and
  verified; revoke lost device sessions and re-enroll following owner approval.

Required remediation before real use: exact Axiom Firebase project and emulator
tests; server verification/revocation and trusted registry; native OS passkey
challenge/authenticator validation and accessible ordinary sign-in; separate
device-backed recovery; durable one-time issuance/revocation; offline lease
integrity, expiry and clock/replay checks; per-tenant data isolation and actual
browser/desktop end-to-end tests. No production access or claims are justified
by this policy simulation.
