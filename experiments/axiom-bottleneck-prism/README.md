Axiom Bottleneck Prism — fictional local puzzle state

Original non-graphic simulated puzzle for breaking a large fictional work obstacle into independent light targets. No actual workers, AI, network, real actions, weapons, user data, renderer or production integration. Virtual Neo indicators are game entities only.

Public interface:
- new BottleneckPrism({maxWorkers:2,cooldownTicks:3}): capacity 1–3, cooldown 1–60 logical ticks.
- snapshot(): copied UI state, target/status/rects, virtual worker associations, recent events, no real dispatch.
- pick({targetId,x,y}): selects existing target at normalized logical rectangle. Not 3D ray hit detection, token is correlation ID not security credential.
- pulse({actionId,token}): one consumed selection, hit or miss; miss starts cooldown, hit opens three independent leaf puzzles. Duplicate/stale selection rejects, early cooldown rejects, leaf pulse cannot solve it.
- advance(ticks): explicit simulation clock.
- assign(targetId): lease one pending child to one virtual Neo; bounded concurrency.
- complete({workerId,result}): independent fixed arithmetic checker; returns worker even on failure, only verified leaves count.
- cancel(workerId): release worker and revert leaf to pending.
- reset(): increments epoch, invalidates old focus and worker tokens.

Integration: render game state independently. Replace placeholder rectangles only with verified scene hit-test adapter. Animate parent clearance only after all children verified and leases returned. Never map state or displayed text to actual external tools or real agent execution. This is a simulation checker, not an authorization system. No deployment.

Test: node --test bottleneck-prism.test.mjs. 22 tests plus 100 seeded sequences x 150 local events. No visual or engine benchmark claimed.
