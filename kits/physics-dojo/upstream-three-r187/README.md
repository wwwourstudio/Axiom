# Three.js upstream reference examples

Sources copied from the official Three.js r187 release under the included MIT license. These are **reference source only**, not standalone deployed lessons; upstream imports/assets and any other assets' own licenses must be checked before use. The examples are not evidence of physically validated simulations. Physics: Rapier rigid bodies/joints; cloth Verlet, compute water heightfield, particle fluid MLS-MPM; birds and rain are visual/behavioral models; volume fire is a visual solver. Rendering: instance mesh, multiple views, camera array, HDR environment, cube map adjustments and raycasting. Next adapt fixed-step independent physics worlds, and use the multi-view rendering examples without handing hidden labels to learners.

- [examples/physics_rapier_instancing.html](https://github.com/mrdoob/three.js/blob/r187/examples/physics_rapier_instancing.html) — blob 23ccc5a53bd49514e3b271910fa6aa38fa89df60
- [examples/physics_rapier_joints.html](https://github.com/mrdoob/three.js/blob/r187/examples/physics_rapier_joints.html) — blob 9d5261c727c97c3e388d0289d0a960aa5fc1f62e
- [examples/jsm/physics/RapierPhysics.js](https://github.com/mrdoob/three.js/blob/r187/examples/jsm/physics/RapierPhysics.js) — blob a39c41a1dff14f564e24c98cb3e00c49081660d4
- [examples/webgpu_compute_particles_fluid.html](https://github.com/mrdoob/three.js/blob/r187/examples/webgpu_compute_particles_fluid.html) — blob e151114b21ed6f33a80143d5436ca8335167e3f3
- [examples/webgpu_compute_water.html](https://github.com/mrdoob/three.js/blob/r187/examples/webgpu_compute_water.html) — blob 7f4a5e9251d68a08c4d29a23ce34b23062f5af1f
- [examples/webgpu_compute_cloth.html](https://github.com/mrdoob/three.js/blob/r187/examples/webgpu_compute_cloth.html) — blob a51b4b45dcbd409777f2098e85173786087f0434
- [examples/webgpu_volume_fire.html](https://github.com/mrdoob/three.js/blob/r187/examples/webgpu_volume_fire.html) — blob 1dfa98e2ea4102a09e1c47831f344b4d062c3a6c
- [examples/webgpu_compute_birds.html](https://github.com/mrdoob/three.js/blob/r187/examples/webgpu_compute_birds.html) — blob 1fa05995341896bc60e259b7fe397fcf97060635
- [examples/webgpu_compute_particles_rain.html](https://github.com/mrdoob/three.js/blob/r187/examples/webgpu_compute_particles_rain.html) — blob 7ce0080960a9c6ff063ea09be3f338defd10930c
- [examples/webgpu_instance_mesh.html](https://github.com/mrdoob/three.js/blob/r187/examples/webgpu_instance_mesh.html) — blob 3e8256b2593b1f5e8bd05d7daa55cbb1f5bb762a
- [examples/webgl_multiple_views.html](https://github.com/mrdoob/three.js/blob/r187/examples/webgl_multiple_views.html) — blob 9b4be7e827a665af13a80225a7580c279ba2b52d
- [examples/webgl_materials_envmaps_hdr.html](https://github.com/mrdoob/three.js/blob/r187/examples/webgl_materials_envmaps_hdr.html) — blob 005c4a0188c07cffdc62dfe9e375cacb4f202f7c
- [examples/webgpu_cubemap_adjustments.html](https://github.com/mrdoob/three.js/blob/r187/examples/webgpu_cubemap_adjustments.html) — blob 24520be9e3dc535f1a0a22b1d26d42f51740080a
- [examples/webgl_instancing_raycast.html](https://github.com/mrdoob/three.js/blob/r187/examples/webgl_instancing_raycast.html) — blob 736fe9cb98c686cf843d236be84031f2204a087d
- [examples/webgl_camera_array.html](https://github.com/mrdoob/three.js/blob/r187/examples/webgl_camera_array.html) — blob cc2b1ea86396b0fb2ec1ffa3bde8dc886a600e23
