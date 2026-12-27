# Axiom living street state — bounded synthetic fixture

Deterministic original moving car and pedestrian **state recipes**, not rendered images, real world tracking, driver control, a real traffic engineering model or live city. One 60 m straight periodic street segment in each synthetic world; segment wraps only at the declared offscreen boundary (not a physical teleport inside a scene). Two opposite-direction travel lanes and two separate walking paths; 8 cars, 6 sidewalk walkers plus 1 crossing walker. Integer millimeters and fixed 100 ms ticks make replay reproducible.

Design geometry context (not an engineering/safety certification): [NACTO Lane Width](https://nacto.org/publication/urban-street-design-guide/street-design-elements/lane-width/) identifies 10 ft urban lanes (3.048 m); [NYC DOT Pedestrian Mobility Plan](https://www.nyc.gov/html/dot/html/pedestrians/pedestrian-mobility.shtml) lists a 5 ft clear path (1.524 m) for its Community Connector category, not all streets. Car dimensions, spacing, route layout, speed (6–11m/s), sidewalk speed (0.9–1.8m/s) and crossing speed (1.4m/s) are deliberately labeled simulation assumptions. No real vehicle or pedestrian behavior dataset; no claims traffic safety or calibrated traffic capacity.

A crossing request reserves the conservative crossing zone only after all cars clear, blocks new entries, and holds the reservation while the crossing walker transits. Cars in the same lane and walkers in the same track keep minimum spacing. Independent checks examine cyclic unwrapped relative gaps continuously over each linear tick, plus swept crossing-zone intersections rather than only sampled positions. Opposite lanes and sidewalks have explicit lateral clearance. Exact seed, version, tick and state hash permit pause/resume and revisit; a changed or corrupt snapshot is refused. These invariants are specific to this fixed route model.

## Reproduce

```sh
node simulation.mjs
```

24 independent synthetic worlds × 1,200 ticks (120 simulated seconds each) tested at the fixed tick and bounded agent cap. Actual CPU run 403,200 vehicle/sidewalk updates, 1,036,800 continuous same-track swept pair checks, 108,288 crossing and 111,399 red swept checks, 288 crossings reserved/completed, zero assertion failures. 24 exact checkpoint restores and 48 equal view recipe revisits, seven invalid controls rejected. The measured independent checker and replay are separately timed, not a GPU or renderer benchmark. No claimed general safety proof.

`sample-recipes.json` contains actual generated state-only recipes for selected ticks, with each individual entity's synthetic ID, kind, coordinate, orientation and signal phase. A renderer can associate original authorized sprite/geometry or independently qualified image layers. Reconcile dynamic world version/seed/tick/state digest with the persistent world authority, and key dynamic view/layer separately from static lighting/geometry. Moving shadows and reflections need their own rendering qualification; a static bake cannot imply dynamic light transport. No mesh, texture, human photo, production deployment, or new learned model included.
