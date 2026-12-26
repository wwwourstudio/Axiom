# Experimental controlled static JSX label editing

Separate scratch-only experiment after the independently reviewed HTML v2
research prerequisite. Published HTML dependency pinned at Axiom main commit
`bb763ef4ad09ec2a3488fefb90ae3aad9b028c67`, SHA256
`c4e9087351bf07426f944dd634aa91d186b2ed706c12dd2f884b4f682be86528`.
The copied dependency in this review archive is byte-identical; no change to
HTML v2 or actual Axiom/Gardenia source. No learner/model code or weight changes.

## Directed task and scope

The status wording is inspired by a read-only audit, not actual Gardenia JSX.
Explicit caller-provided synthetic goal: replace **Synced collections** with
**Configured collections** in `fixture-react-status`, target `status`.
The deterministic runtime receives exact original fixture string, full-source
SHA256, allowlisted target, replace_text operation, exact old/new label.
The runtime produces actual modified TSX text in memory, preview diff and
full-source candidate SHA256; matching explicit synthetic approval is required
to return accepted candidate. Existing wrapper, attributes, other elements
and text stay byte-identical. This is not authenticated real-world approval,
a filesystem editor, or a learned JEPA authoring capability.

Narrow supported grammar: exact fixed function wrapper, one passive main
root, small lower-case static tags (main/section/div/p/h1/h2/span/ul/li/strong/em),
canonical id/data-axiom-edit-id literal attributes only. No imports, arbitrary
statements, dynamic JSX expression braces, encoded braces, spreads, event
handlers, dynamic props, styles, links, buttons, self-closing elements or
templates. Only one nonempty single-line plain static label may be replaced; literal and entity-decoded old/new/complete resulting target text are checked against Unicode splitlines semantics, including U+2028/U+2029 and trailing line separators;
other operations refused. Existing HTML v2 delimiter checks also apply.
This grammar is deliberately not a parser/sanitizer for arbitrary real JSX
or a frontend component framework. Do not run returned TSX or deploy it.
Approval digest binds the full JSX source and exact inner proposal, scope,
goal and candidate. Inner-only approval is insufficient. No path supplied
by caller, no shell/network/provider/credential action.

## Run

```
python3 -B -m unittest -v test_static_jsx_edit.py
python3 -B qualify_static_jsx.py
```

The qualification runner invokes the actual deterministic CLI as a subprocess
with stdin JSON to propose/accept and a fresh inverse-edit approval. Expected
candidate is independently compared as a test oracle, not passed to editor.
The source/candidate/proposal hashes and explicit synthetic receipts appear
in `qualification.json`. No actual source writes or execution.

Independent parser evidence: `static_tsx_parser_evidence.json` records
TypeScript 6.0.3 syntax-only AST inspection of the initial, emitted and restored
fixture. Zero diagnostics, one fixed function statement, four JSX elements,
no dynamic expressions/spreads/calls/imports/new; heading unchanged and only
the status label changes. The installed standard TypeScript parser library
was used as an independent checker only, not as editor code or an app runtime;
no JSX was executed, typecheck/build or React rendering is not claimed.
No parser library bundled or required by the Python editor or tests.

## Evidence

Nine test groups pass (including actual CLI, exact frozen dependency,
positive static edit, 19 reject controls for unsupported JSX,
wrong label/target/scope, stale/mismatched/inner-only approval,
escaped literal text and braces, Unicode/encoded line separators on either old or new label plus empty old label, inverse edit with fresh approval).
Actual directed qualification: wrong expected label, absent and unauthorized
target, stale source and wrong approval all refused. Fresh inverse replacement
restored exact original fixture bytes; prior approval replay rejected. Original
source was never changed; this is a verified in-memory inverse demonstration,
not production rollback storage. The user-facing copy was explicitly supplied,
not inferred or learned from audit. No account, production site, repository,
model weights or release action. Real static components require a separately
reviewed contract; dynamic JSX, arbitrary source/code edits, or actual website
publishing are outside this experiment.


Optional independent syntax check (only when TypeScript is already installed
and resolvable in the environment): `node verify_static_tsx.cjs < qualification.json`.
No dependency is installed by this experiment. The checker reads only the synthetic
receipt from stdin and parses strings, not executes JSX. Following a cloud reconnect,
all nine Python test groups, the directed qualification and the parser check were
rerun on the recovered exact source; before/after/proposal hashes and parser evidence
matched the initial successful run. This archive contains only synthetic source/test data.
