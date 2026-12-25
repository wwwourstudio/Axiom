# WebSight bounded visual-prediction pilot
Author: Uncle Ted.

A legitimate synthetic source was selected instead of scraping protected real-web visuals: HuggingFaceM4 WebSight v0.1, pinned commit 5508574f915c18fc74983d9f6f11b7ffed4f93b6, CC BY 4.0 plus original-license and training-disclosure requirements. No external live page or image rendering, no full dataset download, no paid execution. See the [pilot packet](../evidence/neo-research-frontiers/design-study/websight-v0.1-pilot/README.md).

Actual training: 300 paired rows retrieved using exact HTTP 206 byte ranges, 46 source-markup exclusions, 166 training / 88 held-out. 1,164-coefficient linear masked RGB prediction model. Held-out learned MSE 0.004993, fixed context border baseline 0.011355 (~56% lower), training target mean baseline 0.049083. Fixed split and training procedure. Exact repeat regenerated model and result JSON bit-identically. This is a limited learned visual head, not general visual understanding, Neo reasoning ability, or an Awwwards training claim.

Preserve dataset credit, license notice, model source disclosure and separate held-out evaluation. Next: test on separately pinned new row groups; no unlicensed source corpus or experimental default rollout.
