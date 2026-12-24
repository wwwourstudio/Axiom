# Object-world class — Uncle Ted.

Actual Mac M1 ANGLE Metal render test: 8 validated GLB models, 12 seeded worlds, 4 camera poses each, 48/48 nonblank and distinct checksums. Unknown asset rejected. Files were downloaded from a pinned CC0 Kenney redistribution, exact SHA-256 checked before GLTFLoader parsing. CC0 evidence and original attribution retained; no Sketchfab model was used. Model geometry does not establish mass, material or physical behavior. The scene builder uses shared geometry and textures, seeded placement and lighting, and separate camera angles. It is a bounded procedural baseline, not a learned world-selection policy or a trained captioner. Captions must consume rendered pixels (not names or scene metadata) and inference uncertainty must be explicit. No Neo or JEPA weights updated in this class. Next: image-only captioning benchmark, nature and household object families, independent whole-world train/test sets; train JEPA world choice from measured lesson improvement.

Test page: serve this directory with Three.js r187 installed under node_modules and open object-world-test.html. All asset hashes checked at load time. Browser test result:
```json
{"out":"{\"loaded\":8,\"frames\":48,\"nonblank\":48,\"distinct\":48,\"unknownAssetRejected\":true,\"captionPrompt\":true}","rendering":"ANGLE (Apple, ANGLE Metal Renderer: Apple M1, Unspecified Version)"}
```
