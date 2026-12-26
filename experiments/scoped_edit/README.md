# Axiom research: bounded synthetic UI content edits

Scratch-only original Python stdlib reference. This is **not** a general editing agent,
not a live website modification, and not authorized to access files or accounts.
The existing Axiom repository at read-only inspected main
`555d0f258878d41c71d56675bb0694e13e707170` had a Lean premise ranker
(`src/ranker.mjs`) and a JEPA-style predictor accepting bounded numerical Lean/synthetic
receipts (`src/teacher.mjs`). Neither is qualified to edit UI. This experiment does
not use, retrain, modify or claim capabilities from those weights.

## Exact bounded edit contract

All inputs supplied as JSON data via stdin, no filesystem paths or remote work:

- `source`: exact inert synthetic passive HTML fragment (max 32 KiB UTF-8);
  strict bounded grammar, approved passive tags, only id/class/data-axiom-edit-id attrs.
  No scripts/styles/links/forms/buttons/handlers/URLs/metadata/declarations or templates.
  Literal template delimiters (double curly braces, dollar-open-brace, and angle-percent pairs)
  are rejected in raw source, once HTML-entity-decoded source, and concatenated decoded text
  nodes, including adjacent passive elements. Complete new target text and the entire
  candidate are rechecked so prefix/suffix cannot compose delimiters at edit boundaries.
  This conservative ASCII-delimiter restriction is not a general template sanitizer.
  A target must be a unique allowlisted `data-axiom-edit-id` on a plain-text
  h1–h4, p, span or li; nested markup in an editable target is rejected.
- `scope`: fixture artifact ID, exact expected source SHA256, independently
  caller-constrained allowed target IDs and named operations.
- `goal`: explicit typed operation (replace_text, prefix_text, suffix_text), target
  ID, exact expected old decoded literal text, new literal text. New markup-looking
  text is escaped as inert data, not evaluated; unsafe control/template markers rejected.
- `propose`: verifies scope/source/target/old text, computes candidate text by one
  recognized transformation, verifies original prefix/suffix and unchanged markup
  events, other target texts and exact candidate/source hashes. Produces a proposal
  snapshot digest, readable diff, and in-memory candidate only.
- `accept`: repeats all checks from exact current source, exact scope, exact goal, and
  requires caller-supplied true confirmation and matching proposal digest before returning
  accepted candidate bytes. An altered source or changed goal/scope invalidates approval.
  Never writes or executes the candidate. A matching hash is **not** identity,
  proof of authorization, or signature: a real application must authenticate the owner,
  validate scope server-side, record the approval, use a versioned transaction,
  preview/verify and support rollback/recovery separately.

Example JSON fixtures in this archive are synthetic. Run
```
python3 -B -m unittest -v test_scoped_content_edit.py
python3 -B scoped_content_edit.py < example_request.json
python3 -B scoped_content_edit.py < example_accept.json
python3 -B synthetic_edit_router.py
```
CLI accepts only propose or accept with exact keys; exit 2 for refused.
JSON duplicate keys and nonfinite values rejected. No input filename argument, no shell,
no network, no file write, no security settings or protected action changes. The
caller must not use this synthetic grammar as a sanitizer of arbitrary live HTML.

## Evidence

Eleven unittest groups pass: exact actual in-memory replacement and unchanged adjacent
content, markup-looking text escaping, literal prepend and append preserving existing
entity representation, deterministic proposal, matching approval and stale/tampered
approval refusal, scope/operation/expected-text/unknown-field/control/path rejection,
eleven malformed or out-of-scope markup controls, multiline Unicode, actual CLI
proposal/accept and rejection (including duplicate JSON keys), source/adjacent template
markers, entity-escaped variants, boundary-composed markers, and candidate cross-node
markers. Exact output is a
real changed HTML fixture string, not a simulated success or a remotely deployed edit.

Separate advisory learner: original multinomial lexical counts, 30 training phrases,
12 known plus six unclear development phrases, 24 known plus eight unclear held-out
phrases (disjoint exact authored phrases, overlapping lexical/template families, not real user content). Selection of the
abstention margin is development-only. A strong explicit language-rule baseline
is compared, and typed operation remains the actual deterministic authority.

| Advisory policy | Heldout known correct | Known abstentions | Unclear abstentions |
|--|--:|--:|--:|
| Explicit lexical rules | 24/24 | 0 | 7/8 |
| Learned lexical candidate | 8/24 | 16 | 8/8 |

The learner **did not beat the baseline**. It is not promoted, does not call the
editor, has no approval authority and is not a trained general language model.
The deterministic typed operation is unambiguous by design. The lexical baseline's
one unclear false suggestion also shows why neither advisory router can authorize an edit.

## Before actual product edits

Need a separately reviewed integration: owner/project-scoped identity and
allowlisted component/field IDs, verified exact current revision, accessible
preview and author-confirmed diff, optimistic transaction/rollback, immutable audit
receipt, tests of cross-account and concurrent edits. Existing component markup, design
and routes remain intact; proposed source code, security policy, account, billing, external
messages, deployments and provider actions remain outside this bounded capability.
No Gardenia, WorkBenchQ, Axiom repository, models, credentials or live site changed.


## Audit-inspired synthetic copy qualification

`python3 -B audit_copy_qualification.py` demonstrates the exact editor on a
separate original inert HTML fragment whose text is inspired by read-only
status-copy audit findings, not extracted actual Gardenia markup. Two independent
caller-specified target scopes, old/new strings, current source SHA256s, proposal
diffs, and matching synthetic approval receipts change `Synced collections` to
`Configured collections`, then `Draft saved` to `Draft saved on this device`.
The adjacent note remains byte-identical and both stale approval replays reject.
The receipts are explicitly synthetic; no authenticated site action, real Gardenia
source write, JEPA training, or full website editor is claimed.
