# Axiom world-transition research, two bounded synthetic atoms

This is a private offline research check. It is not a deployed service, a
photoreal world model, self-directed Neo training, or qualified product output.
No underlying film/game imagery, copyrighted music, real street imagery,
customer data, external AI, provider calls, or model downloads were used.

## Sources and separation

The exact canonical Axiom latent teacher was independently fetched from
`wwwourstudio/Axiom/src/teacher.mjs`, pinned Git blob
39e35f637896057ed6af8025d55e915fec3dd50f at commit
dba8d53dbb3ecf5047e5c4ed6bd4c652241fb99d, and compared byte-for-byte to the
local 4,213-byte version. SHA-256 d49a0e0421409cc17a394aba5809d5b13eeae666a76aaecccc3e958d2656e03a.
Its actual 4-state/3-action, 8-hidden-unit fixed encoder/learned dynamics
trainer was run unchanged on explicitly synthetic-test records. All selected
models report `eligibleForRelease:false`. We created the synthetic curriculum
and independent deterministic checker, not autonomous JEPA authorship.

## Atom 1 — deterministic chunk transition and admission

`chunks.mjs` is a fictional 8×8 discrete occupancy recipe, keyed on version,
seed and coordinate. The shared canonical edge bit makes adjacent road
boundary cells agree. The exact baseline is authoritative; speculative
model output is just an advisory relative-next-neighbor label.
Inputs encode observed relative [left, forward, right, back] road openness,
with one-hot requested direction [left, forward, right]. Target is one-hot
next-neighbor class or blocked. The model's output estimates are not
probabilities; a fixed confidence/ambiguity threshold abstains and
independent authority checks reject mismatch. No real geometry or renderer.

Actual 100 epoch run, disjoint world seed cohorts (64 train,16 dev,32 holdout,
32 second fresh; finite recipe families intentionally shared):
2,304 / 576 / 1,152 / 1,152 rows. Fresh raw exact 394/1,152 before training
to 1,152/1,152 after; 0/1,152 initial admissible to 1,152/1,152 after, no wrong
accepted. Fresh predictor latent MSE 0.1254796101 to 0.00000732035.
Deterministic rule equally exact, and faster in this measured local trial
(mean 0.386µs vs learned 1.872µs, not rendering/GPU/frame latency). No reason
to promote the learned predictor over the rule. Model SHA
25fe4a2ce3c9bd85d5175a223e111bf7c2c27a6a8d8de3f36d765f0f0b984993.

2,592 recipe revisits and 15,552 symmetric boundary checks matched;
7,776 transitions (4,810 open, 2,966 blocked); 6,000 synthetic cache accesses
denied unauthorized requests without changing cache state. 6,000 admitted
route requests, 4,620 hits, 1,380 misses, 1,364 evictions, 16-tile cap, final
approximate serialized recipe bytes 3,496 (not resident process memory).
Measured cold recipe-generation p50/p95 ~0.501/1.082µs; cache read
p50/p95 ~0.541/5.098µs. Cache can be slower for tiny recipes; qualify for
actual expensive chunks before interpreting these measurements.

## Atom 2 — original 32×32 RGB observation → action → next latent → next image

`frame-study.mjs` creates an original bounded 2D image-grid dataset. No 3D
models or images from anyone else. The input is the 32×32 RGB raster, with
a unique cyan marker on dark floor, red-brown obstacles, and an action.
A fixed handcrafted cell encoder extracts normalized observed position and
selected adjacent-cell availability. The actual Axiom neural predictor learns
the action-conditioned motion residual (dx,dy,move,blocked) in latent space.
A fixed deterministic image decoder paints the predicted marker position
back into a raster. A separate exact simulator independently verifies the
entire next image. Invalid/malformed or ambiguous state aborts; no execution.
This is **not a learned raw-pixel encoder/decoder** and not general video.
Only the latent transition is trained.

Actual 100 epoch run, 164 disjoint world seeds:
2,400 / 600 / 960 / 960 train/dev/holdout/fresh rows.
Fresh predictor MSE 0.0849040500 untrained → 0.000000290338 trained.
No initial admissible frames → all 960/960 exact RGB next images, with
unique-marker continuity 960/960, zero wrong accepted and zero abstentions.
Observed persistence comparator only 277/960 exact and normalized per-channel
RGB MSE 0.0089400716 (background dominates ordinary pixel scores).
Trained predicted-frame MSE = 0. Exact deterministic simulator equally perfect.
Fresh recursive rollout feeds each previous predicted frame into the next
proposal: 32/32 complete 24-step sequences, 768/768 exact steps, no drift.
Two malformed image/action controls reject. Model SHA
5963ddbe99ecfd01967328892cf2683f7087c380a2f03dea7be72f823b34c1ce.
`frame-example.json` stores a genuine original prior/teacher/predicted raster.

## Reference library — not used as training data

Google DeepMind Genie 2 describes an action-conditioned autoregressive latent
diffusion model with video encoder, large transformer dynamics and a decoder:
https://deepmind.google/blog/genie-2-a-large-scale-foundation-world-model/
Genie 3's published August 2025 research describes 720p, 24fps interactive
generation and short-session consistency; action range, agent interaction,
geographic fidelity and long sessions remained limited:
https://deepmind.google/blog/genie-3-a-new-frontier-for-world-models/
Genie 4 has improved multimodal interactive generation and scene steering,
a proprietary family-based research preview (not a source of model weights
or local inference access): https://deepmind.google/blog/genie-4-a-new-generation-of-world-simulation/
and https://deepmind.google/models/genie/
Its model card explicitly notes short-session coherence can deteriorate,
including drift in object permanence and spatial/physical fidelity:
https://deepmind.google/models/model-cards/genie-4/
Project Genie Street View grounding is a separate experimental Google service
that anchors an initial view to licensed imagery, not a verified persistent map:
https://blog.google/innovation-and-ai/models-and-research/google-deepmind/project-genie-expands/
Meta V-JEPA2 uses large-scale observational video pretraining followed by
action-conditioned latent dynamics training for planning; it is not the
small fixed-encoder teacher used here:
https://ai.meta.com/research/publications/v-jepa-2-self-supervised-video-models-enable-understanding-prediction-and-planning/
SIMA2 evaluates an external learned actor inside generated/held-out worlds;
the actor is distinct from the world model and complex long tasks remain open:
https://deepmind.google/blog/sima-2-an-agent-that-plays-reasons-and-learns-with-you-in-virtual-3d-worlds/

Art/engineering homework only: Epic's Matrix Awakens teams described
procedural modular road/building details, World Partition/Nanite/Lumen and
upsampling, fundamentally different from a small browser prototype:
https://www.unrealengine.com/blog/introducing-the-matrix-awakens-an-unreal-engine-5-experience?lang=en-US
https://www.unrealengine.com/spotlights/behind-the-scenes-on-the-matrix-awakens-an-unreal-engine-5-experience?lang=en-US
https://www.unrealengine.com/tech-blog/unreal-engine-5-goes-all-in-on-dynamic-global-illumination-with-lumen
EA's first-person movement reference emphasizes credible player-eye
perspective/motion; no copied imagery or character:
https://www.ea.com/amp/news/the-world-from-faiths-perspective
CDPR reference emphasizes coherent illumination, material reflections and
shadowing, using high-end hardware path tracing, not browser raster:
https://www.cyberpunk.net/en/news/49747/lighting-up-the-dark-future-with-nvidia-and-cyberpunk-2077

## Next measurable gates (targets, NOT achieved)

- Actual local frame learner: learned visual latent encoder and pixel decoder
  trained on rights-cleared original generated sequences, not exact handcrafted
  marker decoding. Start at 32px/64px, test heldout scene families rather than
  only seed identity, action fidelity, dynamic-region MSE, object continuity,
  recursive rollout, ambiguity/abstention, no unauthorized data leakage.
- Persistent deterministic world teacher: exact camera-neighbor admission,
  boundary and collision consistency across seeds/versions; cache byte cap,
  new-chunk p95 latency (target <= 50ms for bounded local recipe, measure),
  revisit hash equality 100%; unadmitted/cross-owner read 0. Distinguish
  serialized bytes from RAM and newly created geometry/render time from recipe.
- Interactive rendering: first qualify original single scene/frame at
  user-approved transport and device, realistic scale/reference-led materials,
  frame timing separately GPU/browser; target <=16.7ms for 60fps hardware,
  fallback measured separately and lower quality truthful. No visual rendering
  or 720p/24fps claim for these tiny research atoms.
- Learned proposals can assist prioritization/appearance but cannot confer
  identity or execution rights. Exact persistent coordinate/collision/data
  authority remains independent. If model slower than deterministic rule,
  retain the rule until a measured novel benefit exists.

Reproduce from this directory in the canonical repository using Node v24.24.0: `node study.mjs && node frame-study.mjs`. Both import the canonical `../../src/teacher.mjs` and reject a changed source hash; no copied core trainer is included in the publication.
Both write metrics and synthetic learned parameters locally. Runtime measurements
vary with host; numerical seed/spec and learned outcomes are reproducible.
No deployment, no model serving, no GitHub writes performed in this study.
