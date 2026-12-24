# Master dojo and instance class — Uncle Ted.

**Actual Mac M1 ANGLE Metal**. A single master scene with ten distinct camera visibility masks. Each view renders only its lesson group; ten renders per atlas frame share one renderer/readback. 90 uniquely seeded world episodes over nine rounds, 324 combined atlas frames, 3,240 individual nonblank views, 3,222 visible orange feature observations. A compact replay dataset (not video/pixel archive) preserves frame hashes, measured centroids/area, camera pose, timestamps, scene IDs and whole-world train/test separation. Dataset SHA-256: 4e6f703368d8170c438690877d78067f943eded894fe9706c6c106d2abaec373.

Cloth uses a reduced CPU Verlet spring-grid adaptation inspired by official Three.js r187 example. Nine other scenes use existing simplified analytical trajectories, including the fluid tracer lesson (not a full fluid solver). No claim that the full upstream demos ran. Model atlas renders actual eight CC0 GLB models separately: 20/100/1000 worlds, 28/33/33 draw calls, 81/415/4075 hardware mesh instances; distinct 200 held-out layouts of familiar asset identities all correctly classified by a small experimental 1544-weight CPU logistic classifier (100,000 SGD updates), not an unseen-object captioner and not production Neo. Original atlas results 1000 worlds, 1536 by 1536, 52ms render+readback. The master-scene shared residual predictor trained 70,910 updates from 2,026 observed transitions, test on 1,014 independent observations; worse than persistence, do not promote. No new production Neo or JEPA weights.

Next class: add on-demand, hash-checked asset streaming and bounded cache, one teacher experiment slot and nine current lessons; train teacher on measured learning gains, compare with random/fixed allocation under equal budget and hold out new worlds. Actual master scene data and metrics:

```json
{
  "worlds": 90,
  "atlasFrames": 324,
  "cameraFrames": 3240,
  "visible": 3240,
  "observations": 3222,
  "uniqueWorlds": 90,
  "distinctFrameHashes": 3240,
  "masterScene": true,
  "visibilityMasks": [
    2,
    4,
    8,
    16,
    32,
    64,
    128,
    256,
    512,
    1024
  ],
  "atlas": [
    400,
    128
  ],
  "readbackMs": 1103.1000000238419,
  "scores": {
    "trainingTransitions": 2026,
    "heldTransitions": 1014,
    "updates": 70910,
    "weights": [
      0.004905330966040569,
      -0.02865627485403042,
      0.006687645291208546,
      -0.010118359371463558,
      0.0018946162259780392,
      -0.0007487626557982282,
      0.0029261640108159013,
      0.006280584552392295,
      -0.07613041940035893,
      0.007970172110887621,
      -0.014789604730252807,
      0.0007769130061605075
    ],
    "baselinePersistence": 0.00979134999695588,
    "baselineVelocity": 0.011148783820251723,
    "candidate": 0.010767778782737644,
    "perKind": [
      {
        "kind": "cloth",
        "n": 102,
        "velocity": 0.0019232866053567924,
        "candidate": 0.002020477710574178
      },
      {
        "kind": "ballDrop",
        "n": 102,
        "velocity": 0.012650764364307222,
        "candidate": 0.012002023147867464
      },
      {
        "kind": "pendulum",
        "n": 102,
        "velocity": 0.002860766798960643,
        "candidate": 0.0028868753595789618
      },
      {
        "kind": "spring",
        "n": 102,
        "velocity": 0.00278464661297035,
        "candidate": 0.0027379090986690666
      },
      {
        "kind": "collision",
        "n": 102,
        "velocity": 0.0035593947247531317,
        "candidate": 0.0035156428258976105
      },
      {
        "kind": "particles",
        "n": 102,
        "velocity": 0.017746506512163106,
        "candidate": 0.017513688181030218
      },
      {
        "kind": "wind",
        "n": 102,
        "velocity": 0.020245236998322896,
        "candidate": 0.0193551900304007
      },
      {
        "kind": "balloon",
        "n": 96,
        "velocity": 0.0027881472028337363,
        "candidate": 0.0030889804568801004
      },
      {
        "kind": "fluid",
        "n": 102,
        "velocity": 0.017313422754323737,
        "candidate": 0.016544300701597726
      },
      {
        "kind": "counterweight",
        "n": 102,
        "velocity": 0.003378565168794277,
        "candidate": 0.0035017728664965557
      }
    ]
  },
  "note": "pixel centroid and area only; no hidden dynamics supplied"
}
```
