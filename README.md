# AXIOM
## Intelligence you can verify. Worlds you can enter.

Axiom is a local-first research and development platform for building coordinated intelligence from independently verified skills. Its long-term goal is one canonical engine that can reason, learn, create, and help people operate their own software without relying on a different external AI provider for every application.

**The Matrix · Dojo · Neo** are the architecture, not three competing products. The project name, technical JEPA identifiers, package paths, historical research titles, and existing checkpoint hashes are retained for compatibility.

> **Research status:** Axiom is an actively developing research system, not a qualified general-purpose AI, a finished photorealistic world model, a production voice assistant, or a proof of the Yang–Mills mass gap. The experiments below identify exactly what has been verified and what remains open. Read the [qualification ledger](QUALIFICATION_STATUS.md) and [verified-frontier training doctrine](docs/verified-frontier-training.md).

---

## One engine, three levels

| Layer | Responsibility |
| --- | --- |
| **The Matrix** | Universal JEPA and overall coordinator. Observes verified progress, balances resources, prioritizes shared dependencies, and controls qualified repository publication. Receives only appropriate transferable evidence and aggregate signals, not private site data. |
| **Dojo** | The local JEPA for one authorized owner/site. Learns from verified evidence, anticipates dependencies, selects and decomposes work, coordinates Neo instances, maintains its scoped notebook/library, and is the owner's communication interface. Dojo is the renamed JEPA, not an additional separate model. |
| **Neo** | The canonical worker inside a Dojo. Neo instances itself temporarily for individual, independent tasks, gathers sources, builds or tests bounded proposals, and returns evidence and failure notes. Workers do not communicate directly with site users or retain copies of the entire library. |

One authorized logical Dojo per site, shared versioned knowledge only where permitted, and a thin site connector rather than a separate model integration for every customer. The Matrix advises and coordinates; a site Dojo retains its scoped decision authority. Only the Matrix's reviewed publication path may update canonical repositories.

### Owner control

The ambition is a single Axiom entry point across an owner's desktop, websites and devices: a private companion, scoped site keys, local processing where supported, and verified action receipts. A direct owner request authorizes the stated ordinary action once. Unrequested actions require explicit consent; sensitive and consequential operations have separate permission gates. No blanket access, hidden external AI fallback, unrestricted shell execution or collection of raw biometrics. Device-backed passkeys can protect administration; the platform must not store fingerprints.

The [site contract](kits/axiom-site-v1/) and [developer console reference](kits/axiom-developer-console-v1/) are available as offline, bounded reference implementations. Live Firebase authentication, real API keys, subscription enforcement, desktop-to-site pairing, checkout and unrestricted model services are **not** established by those kits.

## Learn at the verified frontier

Dojo does not simply try harder on the same failing task. It learns what is missing and makes the problem smaller.

1. Audit the goal, sources, assumptions and versions. Represent its prerequisites as a directed acyclic dependency graph.
2. Read the verified library first. Reuse an exact compatible receipt; do not rerun solved work or treat similar statements as identical.
3. Send Neo instances ahead of the active frontier to prepare the next source, test, artifact or prerequisite. Assign each worker a distinct atomic obligation; blocked nodes wait instead of burning compute.
4. **Ten-second / resource rule:** when meaningful progress stalls, record the actual diagnostic, stop redundant work, split the first unresolved dependency, and assign the independent ready children. Dojo decides priorities using evidence, useful downstream unlocks and measured resource costs.
5. Independently verify the smallest active obligation. For math, compile only that leaf and its pinned verified prerequisites in native Lean; a whole-project compile is reserved for the final integration/publication gate. For software, graphics, language, or physics, use explicit domain-specific checks and empirical measurements where appropriate.
6. Neo hands back the exact task, sources, versions, verified result or failure diagnostic, assumptions and useful lessons. Dojo retains relevant evidence, requests missing evidence, omits duplicates and unlocks the next parent. Preserve rejected attempts and rollback points.
7. Train on independently checked practice cases, then retry the original and untouched fresh cases. The existing operating doctrine starts with 100 distinct examples and expands to 200 only when justified by the observed blocker. Never train on a held-out answer to manufacture a pass. A deterministic exact gate remains authoritative where applicable.
8. Publish a tested, scoped change through Matrix using a normal non-force main-branch update with exact readback. Preserve concurrent owner changes. Do not silently change protocols, deploy, charge customers, or promote model weights just because an isolated fixture passed.

**Energy discipline:** optimize independently verified useful work per measured resource. Wall time, latency, monetary cost, power, joules and model prediction loss are different quantities. No invented conversions, no duplicate work and no uncontrolled autonomous infrastructure.

See the [verified-frontier doctrine](docs/verified-frontier-training.md) and [handoff template](handoffs/TEMPLATE.md).

---

## Axiom World: the world is the interface

Axiom World is a research direction for a new kind of website: an explorable, persistent environment rather than a long scrolling page. The first product target is **one original Axiom Headquarters and immersive storefront**, not a replica of New York or an infinite city. Our earlier City experiments are reusable engineering research, not a finished environment.

The visitor sees an original brand-specific exterior and enters through a guided, skippable first-person approach. A 360-degree Dojo showroom and concierge introduce real exhibits, learning tools, developer resources and portfolio businesses. A single orb supports camera/navigation controls and future local voice input; captions and contextual action prompts appear only when useful. The owner should ultimately be able to request changes from the paired Axiom Orb rather than operate a separate website chatbot. Ordinary accessible controls remain available.

The same engine could support other original, owner-scoped showrooms, such as a rental gallery built from approved product photographs and real catalog records or a recording studio with a shared project and explicitly authorized audio. Eventual headset support, collaborative sessions, personalized avatars from consented references, and world creation are separate qualification targets, not deployed capabilities. Seasonal lighting, weather-like visual variants and original sound effects are optional atmosphere with bounded cache keys, not claims of live forecasts or photoreal generation.

The local Dojo is intended to operate like a development studio. Specialist Neo roles include source researchers, artists, architects, builders, world-state engineers, graphics engineers, learning specialists, physics/kinematics validators, performance QA and security specialists. These are software worker specializations, not claims of human professional credentials.

### The world-model research path

- **Reference library:** study first-person movement, game-engine techniques, street-level scale, materials and lighting with exact source and rights records. The [city design library](experiments/axiom-city-design-reference/design-reference-library.json) contains ten credited New York reference photographs as links, official street-dimension references, original design requirements, and validation criteria. Protected film/game assets are not copied or treated as training data.
- **Persistent memory:** give one world a fixed identity, versioned state, and repeatable location observations. Preserve streets, objects and prior views when the player turns around or returns. The **local Dojo alone** coordinates its Neo instances ahead of each active world/view frontier; it does not need a Matrix round trip for camera movement, frame prediction or look-ahead. Matrix coordinates shared verified knowledge and release authority, not the local rendering loop.
- **Action-conditioned prediction:** Dojo learns to predict a future latent state from observations and actions. Exact world-state/physics constraints and held-out tests independently verify its proposals. Prediction is not permission or proof.
- **Image-first experience:** research the generation of visual frames from that state and memory rather than requiring a full mesh scene for every view. Use authorized original or appropriately licensed realistic training material; keep acquisition, rights, labels, and held-out viewpoints explicit.
- **Local GPU:** use verified shader paths where supported, with CPU or lighter rendering fallbacks. Aim for low latency, view-dependent detail, culling, bounded caches, and measured frame timing. Rust/WASM, Three.js, WebGPU/WGSL, ray-based lighting and rendering techniques require separately verified implementations; hardware or browser support must be measured rather than assumed.
- **Quality gate:** realistic visual quality, motion, collision, return-view consistency, accessibility, and performance are separate acceptance criteria. A playable low-poly experiment is not an AAA game. A photograph can ground an observation, but a single 360 panorama provides rotational views, not unrestricted positional navigation.

Frontier research references include [Genie 4 and its model card](https://deepmind.google/models/model-cards/genie-4/), [Genie 2 action-conditioned dynamics](https://deepmind.google/blog/genie-2-a-large-scale-foundation-world-model/), [V-JEPA 2 action-conditioned planning](https://ai.meta.com/research/publications/v-jepa-2-self-supervised-video-models-enable-understanding-prediction-and-planning/), [Epic's Matrix Awakens world-building research](https://www.unrealengine.com/blog/introducing-the-matrix-awakens-an-unreal-engine-5-experience?lang=en-US), and [City Sample procedural construction](https://dev.epicgames.com/documentation/unreal-engine/city-sample-pcg-for-unreal-engine?lang=en-US). These are educational benchmarks, not Axiom model results, permission to copy proprietary assets, or a dependency on those external AI services.

## Independently qualified research

The following receipts establish **bounded** capabilities. A perfect synthetic test does not establish general intelligence, and a working mathematical primitive does not establish a wider physical or visual result.

| Research area | Verified evidence and boundary |
| --- | --- |
| **Formal proof-action selection** | Independent divisibility retake 25/25 native Lean proofs; binder-aware specialist 103 native audits including fresh selected proofs. Controlled alpha-name tests compare against lexical baselines. [Qualification ledger](QUALIFICATION_STATUS.md), [binder-aware experiment](experiments/neo-binder-aware-action6-17/README.md). No general proof-solving claim. |
| **Dojo structured worker notes** | Pinned numerical teacher selected 100/100 fresh, 72/72 contrast and 120/120 aggregation cases. Typed retain/request/omit actions, including exact competitive deterministic baseline. [Reproducible experiment](experiments/jepa-structured-worker-notes/README.md). Not general prose generation or unrestricted graph construction. The [world Dojo evidence notebook](experiments/axiom-world-dojo-notes/) preserves 18 tested typed decisions and the unresolved requests. |
| **Dependency/receipt coordination** | Graph-relation and scheduler fixtures, actual bounded native Mac/cloud receipt-gated rehearsals, duplicate avoidance and restart/cancellation controls in isolated experiments. [Frontier doctrine](docs/verified-frontier-training.md), [Lean-ready frontier queue](experiments/lean-ready-frontier-queue/). Not a guaranteed continuously available production mesh. |
| **Canonical compact inference** | Pin-preserving typed math/Rust proposals and 8×8 vision estimates, separate research heads, not a universal conversational model. [Core kit](kits/axiom-core-v1/README.md), [frozen source package](evidence/neo-research-frontiers/jepa-neo-package/README.md). |
| **World transition learner** | Actual pinned Axiom teacher: 1,152/1,152 exact fresh synthetic next-neighbor proposals after training. Exact deterministic comparator was equally correct and faster. [World transition evidence](experiments/world-transition-v1/). |
| **World interaction building blocks** | Verified source-only experiments for [light rays](experiments/axiom-metal-ray-lighting/), [living street movement](experiments/axiom-living-street-synthetic/), [view recipe cache](kits/world-view-recipe-cache-v1/), [fictional bottleneck puzzles](experiments/axiom-bottleneck-prism/), and [original procedural ambience](experiments/axiom-city-ambience/). These establish bounded rendering/physics/software/audio primitives, not a complete showroom, actual photo-real characters, live multiplayer or listened/qualified production audio. |
| **Persistent single-world teacher** | Fixed 224 m square original structured region (49 possible chunks): 120 camera poses, 40 exact revisits and 24 cold-restored observations matched. Finite boundary controls passed. This is a deterministic world/physics teacher, not an image renderer or actual NYC. [Single-world teacher kit](kits/structured-street-world-teacher-v1/). |
| **Action-conditioned visual observations** | Actual pinned learner: 960/960 exact original 32×32 synthetic next RGB observations and 768/768 sequential steps using a **fixed encoder and raster decoder**. No learned raw-pixel decoder, realistic image generator, or Genie-level model established. [Frame evidence](experiments/world-transition-v1/). |
| **First photographic appearance experiment** | A private, reproducible experiment fitted 1,275 Fourier RGB coefficients to a rights-reviewed single CC0 room panorama ([Lebombo, Greg Zaal](https://polyhaven.com/a/lebombo)). Held-out PSNR 22.88 dB, fresh-region 27.33 dB; the stronger linear interpolation baseline was better at 23.30 and 28.55 dB. Direct known-image sampling was also faster. Experimental representation only, not the canonical Dojo teacher or general visual generation; no promotion. [Photographic experiment and failed-baseline receipt](experiments/fixed-photo-coordinate-v1/). |
| **Native local GPU** | Apple M1 Metal 73,728 analytic ray intersections with zero CPU-reference mismatches; a separate fixed decoder reproduced 24/24 fresh synthetic frames, zero mismatches across 24,576 pixels. [Ray primitive](experiments/axiom-local-gpu-ray-intersections/), [raster decoder](experiments/axiom-metal-raster-decoder/). Not browser WGSL, whole-city ray tracing, or measured photoreal gameplay. |
| **Thin site API** | 36/36 offline contract fixtures. Developer console offline policy tests cover 11,010,048 synthetic access decisions with zero unexpected outcomes. [Site contract](kits/axiom-site-v1/), [console reference](kits/axiom-developer-console-v1/). Not production authentication or billing. |
| **Desktop captions and bounded input** | Separate native prototype's 40/40 tests cover local-only request configuration, supported-command routing, and one-use permissions using mock dispatch. [Caption preview source](kits/axiom-caption-preview-v1/). Live speech recognition, actual action execution and desktop pairing require real permission and separate qualification; no trained natural voice or general conversation claim. |
| **Native verification and compact memory** | Pinned Lean and selective cache rehearsals; synthetic lossless image-tile checks and actual M1 GPU reconstruction, 507,083 pixels with zero mismatches across five fixtures. No universal verifier availability, arbitrary image generation, or capture of private site data. [Frontier research record](docs/verified-frontier-training.md). |

### Yang–Mills remains an open mathematical problem

[YangMills.lean](YangMills.lean) is the consolidated conditional research source. The latest native stock-Mathlib audit recorded **490 theorem constants checked**, zero errors and zero warnings, preserving the prior named axiom maps. The earlier 480- and separately restored reference-enabled 699-theorem qualifications remain historical, distinct scopes.

[YangMillsDependencies.json](YangMillsDependencies.json) retains the 110-node physical dependency graph. The 24 primary and seven alternative physical obligations, and open continuum interfaces, overlap; there is no defensible completion percentage.

The missing result is physical, not merely syntactic: exact source binding and compatibility of V, W and Q (H00.04), any actual G14 paid-decrement identification, construction of the original-time stationary Wilson law, a uniform positive spectral lower bound, and limit passage. Conditional estimates and a positive correlation scale do not by themselves prove a physical spectral mass gap.

The [source-binding and loader experiment](experiments/yang-mills-source-binding-loader/) preserves exact source crosswalks, verified candidate core types, the pinned Dojo model and bounded import receipts. Two minimal loader dependencies passed; larger Mathlib object closures previously stalled. These technical receipts are not physical identification or a new mass-gap proof. The central Lean file and graph must not silently mark open obligations as solved.

---

## Reproduce, audit, contribute

Use the exact revision and independently verified inputs. Once the pinned local Mathlib checkout exists, the original source-derived premise-ranker experiment can be run without additional network access:

```sh
node src/run.mjs /path/to/mathlib4 EXACT_COMMIT_SHA
node --test
node experiments/jepa-structured-worker-notes/run.mjs
```

The premise labels are exploratory source matches, not kernel-certified proofs. See [core v1](kits/axiom-core-v1/README.md) for execution pins and the [specialist qualification](experiments/neo-binder-aware-action6-17/README.md) for exact native verification. Each newer experiment directory contains its own reproducibility instructions, source/model pins, fixture splits and receipt boundaries.

Additional research references: [cost-aware proof search](https://arxiv.org/abs/2610.11862), [cost-quality tradeoffs in agentic Lean provers](https://arxiv.org/abs/2606.04883v4), and [incremental Lean snapshotting](https://arxiv.org/abs/2605.25556). Reported external speedups are not measured Axiom results.

### Publication and safety

Only independently verified and authorized source, sanitized notes, and transferable evidence join the canonical knowledge library. Private site records, user conversations, credentials, raw audio, biometric data, and unapproved corpora remain outside it. Owner permissions, retention, budgets, validation, and release authority must be enforced independently of learned predictions.

Normal guarded non-force updates to main; preserve the previous revision, retain failure evidence, and never automatically promote shared weights. No unreviewed site deployment, payment, crypto issuance, live device actions or unrestricted self-modification. The project remains committed to local-first, evidence-first development.

**Project direction: Uncle Ted.**
