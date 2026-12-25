# 0083 — Native M1 Metal landscape generation

Author: Uncle Ted.

Date: December 24, 2026 Central. User requested a realistic landscape on the GPU. This is a pretrained diffusion reference run, not Neo/JEPA learning or per-pixel autonomous agents.

- Device: Apple M1, Metal backend MTL0, 8 GB unified memory. Actual logs identify Metal device Apple M1.
- Runtime: official stable-diffusion.cpp release master-1307-0a45f1e, Darwin arm64 archive SHA256 `01c76ce533a1b1071a6e9c790de6a48f0cbdf254b19f039948e4b94caa6b3b11`.
- Model: [gpustack Stable Diffusion 1.5 Q4_0](https://huggingface.co/gpustack/stable-diffusion-v1-5-GGUF/blob/main/stable-diffusion-v1-5-Q4_0.gguf), 1,747,190,784 bytes, SHA256 `c2f6e92f9d08d69cc673a1003528ac8199274b3c0eaec88d5fbefe5af67bd42b`.
- Native output: 768×512 PNG, 1,085,807 bytes, SHA256 `2d8f88d6ffc085382361afffb7c5519ba806d62a792f463f42b5b86008c504e8`. Inspected visually, delivered via ChatGPT Library. No model or image binary uploaded to GitHub.
- GPU sampling 58.29 s, VAE decode 11.99 s, total DGL execution 71.69 s, process wall 81.11 s excluding downloads, peak memory footprint 1,876,658,384 bytes.

Reproduce with downloaded release and model:

```bash
./sd-cli -m sd15-q4.gguf --backend MTL0 \
  -p 'RAW professional landscape photograph, tranquil emerald alpine lake reflecting rugged snow capped mountains, pine forest on the shore, subtle clear morning sunlight and thin mist over the water, foreground wildflowers and natural rocks, realistic soft colors, crisp photographic details, wide horizontal composition, 35mm DSLR photograph, natural depth and realistic reflections' \
  -n 'painting, drawing, cartoon, illustration, CGI, 3d render, artificial, oversaturated, blurry, deformed, text, watermark' \
  -W 768 -H 512 --steps 22 --sampling-method dpm++2m --cfg-scale 7 \
  -s 327740 --vae-tiling --flash-attn on -o landscape.png
```

Temporary local runtime/model/PNG retained for the session. Next experiment if requested: compare identical prompt, size, seed and sampler with CPU vs GPU, or compare sharing one resident GPU process between multiple prompt instances. No measured speedup over CPU yet because the prior cloud flower run used different settings.
