# Axiom website: design

Author: Uncle Ted (direction). Approved in chat on 2026-12-25, to live in `site/` in this repository.

## Intent
Make Axiom credible to people outside the project by showing the engine's recorded work, including where it falls short.

## Goals
- Seven static pages: home, demo, agents, packages, benchmarks, training, workspace.
- Every figure shown traces to a file in this repository, and a test checks that it does.
- Each result carries one verdict: passed, fell short, teacher-guided or not promoted.
- Modules are separate TypeScript components on shared design tokens.
- A bounded design tournament can propose better module settings and roll back.

## Non-goals
No live engine, accounts, payment, deployment or training. No price or capacity figures.

## Approaches considered
1. **Static generator in TypeScript, no framework (chosen).** Pages work without JavaScript, evidence is read at build time, and modules stay plain functions the tournament can vary.
2. React or Next.js. Familiar, but adds a runtime and hosting assumptions this content does not need.
3. Hand-written HTML. Simplest, but figures would be copied by hand and drift from the evidence.

## Look
Graphite surfaces, silver text, one luminous blue. One variable typeface, Mona Sans, whose width axis carries the idea: wide for the engine, narrow for the workers. The signature is the hero: a shader-drawn chip routes 32 traces to 32 bars, one per recorded branch of routing round 8. Everything else stays quiet.

## Honesty rules
- Stages in the demo are labelled "Recorded" or "Illustration".
- JEPA did not plan the recorded runs. The demo says who or what did.
- Teacher-guided results never read as independent passes.
- The workspace is labelled as sample data.
- Price and purchase stay disabled.

## Tournament
Ten candidates per module, frozen checks, one assembled challenger against the champion. A script coordinates it, not a trained model. Started by hand; the 30-minute repeat is an option that is off by default. It never commits, pushes or deploys.
