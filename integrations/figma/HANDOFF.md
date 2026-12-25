# Axiom design bridge: initial integration experiment

**Author / project direction: Uncle Ted**

## Abstract
Demonstrate an offline, bounded interface-design document transfer into a user-owned Figma file without allowing model-generated executable code or hidden writes. The deterministic emitter is not a learned model and this experiment does not train or qualify Neo or Axiom.

## Method
One original static plan, strict schema, maximum 12,000 JSON characters and eight cards, plugin-side validation, approximate DOM preview, one-use apply token bound to current page, native Figma frame/text/rectangle creation after font loading. No network, no credentials, no readback of existing nodes, no arbitrary code. Creation failures remove generated nodes only. Manifest requires real Figma development plugin ID from the desktop app.

## Result
Node v24.24.0: five test groups passed, zero failed/skipped; local mocked Figma runtime only. The emitter produced a 720px concept with three cards. Main content verified byte-for-byte after publishing. No desktop canvas tested, no proof of production Figma geometry, no model capability benchmark. No external design copied or asset fetched; API docs consulted (see README).

## Next experiment
After user explicitly opens a Figma development file and imports the plugin, inspect editable canvas structure and visual behavior with approved Apply. Then evaluate a candidate learned design planner against the scripted baseline on frozen briefs, recording schema validity, task coverage, contrast, responsiveness and human usability; do not promote a model based on mock execution alone.
