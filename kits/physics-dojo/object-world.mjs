// Uncle Ted. Bounded object-world recipes. No executable input or inferred physical properties.
import * as THREE from 'three';
import { GLTFLoader } from 'three/addons/loaders/GLTFLoader.js';
export const assets = Object.freeze([
  {
    "id": "box",
    "source": "https://kenney.nl/assets/car-kit",
    "mirror": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/models/box/box.glb",
    "creator": "Kenney",
    "license": "CC0-1.0",
    "licenseEvidence": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/store-manifest.json",
    "sha256": "241a8c18dafd6c9a7664fded647ba51d030a742cea1882f8c6e48c4a1a7b6c93",
    "gitBlob": "42f8c1c306843f1f5da957448943e484962e3137",
    "path": "assets/kenney/box.glb"
  },
  {
    "id": "cone",
    "source": "https://kenney.nl/assets/car-kit",
    "mirror": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/models/cone/cone.glb",
    "creator": "Kenney",
    "license": "CC0-1.0",
    "licenseEvidence": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/store-manifest.json",
    "sha256": "7a1d50cb9f5841067ad011c2bfe3679e54c1b57cb50276553826c3afb91ab4b8",
    "gitBlob": "2542a00f758f724cd2fd0b6355ba650d1af69fd1",
    "path": "assets/kenney/cone.glb"
  },
  {
    "id": "hatchback-sports",
    "source": "https://kenney.nl/assets/car-kit",
    "mirror": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/models/hatchback_sports/hatchback_sports.glb",
    "creator": "Kenney",
    "license": "CC0-1.0",
    "licenseEvidence": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/store-manifest.json",
    "sha256": "5682312f47c0297a537c5a57ce5860c125fe8b7916e1aecbf3a1e464db65e455",
    "gitBlob": "6c8c66725959a528654fa477e44a4ffa42784933",
    "path": "assets/kenney/hatchback-sports.glb"
  },
  {
    "id": "sedan",
    "source": "https://kenney.nl/assets/car-kit",
    "mirror": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/models/sedan/sedan.glb",
    "creator": "Kenney",
    "license": "CC0-1.0",
    "licenseEvidence": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/store-manifest.json",
    "sha256": "00049bc36f86a7ddf2ee392bd439dd6fcf2c0f326a9c75eda96ccc2661270d4a",
    "gitBlob": "acf4d083d5f4cd2f016e5b7d86e5dd624e9f4b36",
    "path": "assets/kenney/sedan.glb"
  },
  {
    "id": "suv",
    "source": "https://kenney.nl/assets/car-kit",
    "mirror": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/models/suv/suv.glb",
    "creator": "Kenney",
    "license": "CC0-1.0",
    "licenseEvidence": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/store-manifest.json",
    "sha256": "b991b85867a1e1df9cae6e84a8332b2b3c62d73dae1c39a7ae3f0ee9c2741e16",
    "gitBlob": "2aa1300fd09ce41a5029e47af3d33e293e6366b3",
    "path": "assets/kenney/suv.glb"
  },
  {
    "id": "taxi",
    "source": "https://kenney.nl/assets/car-kit",
    "mirror": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/models/taxi/taxi.glb",
    "creator": "Kenney",
    "license": "CC0-1.0",
    "licenseEvidence": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/store-manifest.json",
    "sha256": "f44f25a403fdc1a072c4a0891cb10d68625f5ab5943eb1095827cb61eb2e2de1",
    "gitBlob": "b9d646f6069ce93c46a2fc238974414ddd13c6b1",
    "path": "assets/kenney/taxi.glb"
  },
  {
    "id": "tractor",
    "source": "https://kenney.nl/assets/car-kit",
    "mirror": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/models/tractor/tractor.glb",
    "creator": "Kenney",
    "license": "CC0-1.0",
    "licenseEvidence": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/store-manifest.json",
    "sha256": "03512f461030f32d6625c4af6a0ce40775c2a033532f71360bc1fd6eb872aa69",
    "gitBlob": "4a14c6e2b52a6279ccfe61f5ed28df797a789eab",
    "path": "assets/kenney/tractor.glb"
  },
  {
    "id": "van",
    "source": "https://kenney.nl/assets/car-kit",
    "mirror": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/models/van/van.glb",
    "creator": "Kenney",
    "license": "CC0-1.0",
    "licenseEvidence": "https://github.com/Papyszoo/CC0-Public-Domain-Models/blob/6eff5b79357bff6bf9b578f7a50b29d8cb42ed74/packs/kenney-car-kit/store-manifest.json",
    "sha256": "fd9bdb64a0063f5be0b9b1e8326690755e915f7d54ea0438079c350522931b75",
    "gitBlob": "76fa5b2a1b054b1e0542a1ac4cc5ee5f093da0b6",
    "path": "assets/kenney/van.glb"
  }
].map(Object.freeze));
const ids=new Set(assets.map(a=>a.id));
const rnd=seed=>{let n=seed>>>0;return()=>((n=(Math.imul(n,1664525)+1013904223)>>>0)/4294967296)};
export function recipe(seed, count=4, view=0){
 if(!Number.isInteger(seed)||seed<0||seed>0xffffffff||!Number.isInteger(count)||count<1||count>8||!Number.isFinite(view)) throw Error('invalid recipe');
 const r=rnd(seed), pool=assets.slice(), instances=[];
 for(let i=0;i<count;i++){const a=pool.splice(Math.floor(r()*pool.length),1)[0]; instances.push({id:a.id,x:(i%4-1.5)*2.4,z:(Math.floor(i/4)-.5)*2.5,yaw:r()*2*Math.PI,scale:.7+.4*r()});}
 return {seed,instances,view,lighting:{direction:r()*Math.PI*2,intensity:.8+1.3*r(),ambient:.3+.4*r(),background:[0xc6dbed,0xddddcf,0xb2c4ab][Math.floor(r()*3)]}};
}
function check(r){if(!r||!Array.isArray(r.instances)||r.instances.length<1||r.instances.length>8||!Number.isFinite(r.view)||!r.lighting||![r.lighting.direction,r.lighting.intensity,r.lighting.ambient,r.lighting.background].every(Number.isFinite)||r.lighting.intensity<0||r.lighting.intensity>4||r.lighting.ambient<0||r.lighting.ambient>2)throw Error('invalid world');
 const seen=new Set(); for(const a of r.instances){if(!ids.has(a.id)||seen.has(a.id)||![a.x,a.z,a.yaw,a.scale].every(Number.isFinite)||Math.abs(a.x)>6||Math.abs(a.z)>6||a.scale<.25||a.scale>2)throw Error('invalid instance');seen.add(a.id)}
}
export async function loadAssets(base=new URL('./',import.meta.url)){
 const loader=new GLTFLoader(), library=new Map();
 for(const a of assets){const url=new URL(a.path,base);const response=await fetch(url);if(!response.ok)throw Error('asset fetch '+a.id);const data=await response.arrayBuffer();const hash=Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',data)),x=>x.toString(16).padStart(2,'0')).join('');if(hash!==a.sha256)throw Error('asset digest '+a.id);const obj=await loader.parseAsync(data,new URL('.',url).href);const box=new THREE.Box3().setFromObject(obj.scene);if(box.isEmpty()||!Number.isFinite(box.getSize(new THREE.Vector3()).length()))throw Error('empty model');library.set(a.id,obj.scene);}
 return library;
}
export function buildWorld(library,r){
 check(r);const scene=new THREE.Scene();scene.background=new THREE.Color(r.lighting.background);
 const floor=new THREE.Mesh(new THREE.PlaneGeometry(18,18),new THREE.MeshStandardMaterial({color:0x7e8886,roughness:.9}));floor.rotation.x=-Math.PI/2;scene.add(floor);
 scene.add(new THREE.HemisphereLight(0xffffff,0x9a9987,r.lighting.ambient));
 const light=new THREE.DirectionalLight(0xffffff,r.lighting.intensity);light.position.set(6*Math.cos(r.lighting.direction),8,6*Math.sin(r.lighting.direction));scene.add(light);
 for(const a of r.instances){const source=library.get(a.id);if(!source)throw Error('asset not loaded');const model=source.clone(true);model.rotation.y=a.yaw;let b=new THREE.Box3().setFromObject(model),size=b.getSize(new THREE.Vector3());model.scale.multiplyScalar(a.scale*1.5/Math.max(size.x,size.y,size.z));b=new THREE.Box3().setFromObject(model);const center=b.getCenter(new THREE.Vector3());model.position.set(a.x-center.x,-b.min.y,a.z-center.z);scene.add(model);}
 const camera=new THREE.PerspectiveCamera(42,1,.1,80); const theta=r.view;camera.position.set(Math.cos(theta)*10,5.6,Math.sin(theta)*10);camera.lookAt(0,.8,0);
 return {scene,camera,dispose(){floor.geometry.dispose();floor.material.dispose();}};
}
// Keep labels out of the learner input. Future captioning model consumes actual pixels.
export const captionPrompt='Describe visible shapes, colors, parts, position, and relationships. Separate visible evidence from uncertain guesses. Do not infer mass or material from appearance alone.';
