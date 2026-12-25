Author: Uncle Ted.

A silent 4-second shader pitch animation. The scripted JEPA-style scene director returns 14 joint keyframes and ball coordinates; actual GLSL compute shader invokes one worker per pixel, reads shared scene uniforms, and writes exactly one RGB value (with alpha fixed to 255). Uses Mesa llvmpipe CPU; not real GPU timing, not a learned JEPA motion planner, and not photographic footage. 96 frames at 960x540, 49,766,400 pixel assignments, 2.406 s render + encode. Run with Python NumPy, Pillow, moderngl/glcontext, FFmpeg and OpenGL 4.3/EGL.
