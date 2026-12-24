// Uncle Ted. Shared geometry/material atlas; independent seeded worlds and capture slots.
import * as THREE from 'three';
import {recipe,assets} from './object-world.mjs';
export function makeAtlas(library,count,seedOffset=1){
 if(!Number.isInteger(count)||count<1||count>1024)throw Error('invalid count');
 const cols=Math.ceil(Math.sqrt(count)),rows=Math.ceil(count/cols),tile=3;
 const scene=new THREE.Scene();scene.background=new THREE.Color(0xb7c5ca);scene.add(new THREE.HemisphereLight(0xffffff,0xaab8ad,2));const d=new THREE.DirectionalLight(0xffffff,2);d.position.set(3,8,5);scene.add(d);
 const groups=new Map(), records=[];
 for(let i=0;i<count;i++){let h=(seedOffset+i)>>>0;h=Math.imul(h^(h>>>16),0x7feb352d)>>>0;h=Math.imul(h^(h>>>15),0x846ca68b)>>>0;h=(h^(h>>>16))>>>0;let r=recipe(h,1),a=r.instances[0]; const label=assets.findIndex(x=>x.id===a.id),src=library.get(a.id); if(!src)throw Error('missing asset');
 const x=(i%cols-(cols-1)/2)*tile,z=(Math.floor(i/cols)-(rows-1)/2)*tile;
 const clone=src.clone(true);clone.rotation.y=a.yaw;let b=new THREE.Box3().setFromObject(clone),size=b.getSize(new THREE.Vector3());clone.scale.multiplyScalar(a.scale*1.8/Math.max(size.x,size.y,size.z));b=new THREE.Box3().setFromObject(clone);const c=b.getCenter(new THREE.Vector3());clone.position.set(x-c.x,-b.min.y,z-c.z);clone.updateMatrixWorld(true);
 let mi=0;clone.traverse(o=>{if(!o.isMesh)return;const key=a.id+':'+(mi++);if(!groups.has(key))groups.set(key,{g:o.geometry,m:o.material,matrices:[]});groups.get(key).matrices.push(o.matrixWorld.clone())});records.push({worldId:seedOffset+i,label,row:Math.floor(i/cols),col:i%cols});
 }
 let instanceCount=0;
 for(const {g,m,matrices} of groups.values()){const mesh=new THREE.InstancedMesh(g,m,matrices.length);for(let i=0;i<matrices.length;i++)mesh.setMatrixAt(i,matrices[i]);mesh.instanceMatrix.needsUpdate=true;mesh.computeBoundingSphere();scene.add(mesh);instanceCount+=matrices.length}
 const camera=new THREE.OrthographicCamera(-cols*tile/2,cols*tile/2,rows*tile/2,-rows*tile/2,.1,50);camera.position.set(0,20,0);camera.up.set(0,0,-1);camera.lookAt(0,0,0);
 return {scene,camera,records,cols,rows,groups:groups.size,instanceCount,dispose(){scene.traverse(o=>{if(o.isInstancedMesh)o.dispose()})}};
}
export function captureAtlas(renderer,atlas,pixelsPerTile=48){
 if(pixelsPerTile!==48)throw Error('expected 48px tile'); const width=atlas.cols*pixelsPerTile,height=atlas.rows*pixelsPerTile;renderer.setSize(width,height,false);const start=performance.now();renderer.render(atlas.scene,atlas.camera);const calls=renderer.info.render.calls;const gl=renderer.getContext(),pixels=new Uint8Array(width*height*4);gl.readPixels(0,0,width,height,gl.RGBA,gl.UNSIGNED_BYTE,pixels);let images=[];for(const r of atlas.records){const f=[],colors=new Set();for(let by=0;by<8;by++)for(let bx=0;bx<8;bx++){let s=[0,0,0],n=0;for(let y=by*6;y<(by+1)*6;y++)for(let x=bx*6;x<(bx+1)*6;x++){const off=((height-1-(r.row*pixelsPerTile+y))*width+r.col*pixelsPerTile+x)*4;for(let c=0;c<3;c++)s[c]+=pixels[off+c]/255;n++;colors.add((pixels[off]<<16)|(pixels[off+1]<<8)|pixels[off+2])}for(const v of s)f.push(v/n)}images.push({worldId:r.worldId,label:r.label,features:f,visible:colors.size>4});}
 return {images,renderMs:performance.now()-start,calls,width,height};
}
export function trainSharedAdapter(train,test,epochs=100){
 if(!train.length||!test.length)throw Error('empty split');const seen=new Set(train.map(x=>x.worldId));if(test.some(x=>seen.has(x.worldId)))throw Error('leaked world');
 const dims=train[0].features.length+1,classes=assets.length,w=new Float64Array(dims*classes);const transform=x=>[...x.features.map(v=>v-.5),1];const predict=(x)=>{const a=transform(x),logits=Array.from({length:classes},(_,k)=>a.reduce((s,v,i)=>s+v*w[k*dims+i],0));let best=0;for(let k=1;k<classes;k++)if(logits[k]>logits[best])best=k;return {a,logits,best}};
 const totals=Array(classes).fill(0);for(const x of train)totals[x.label]++;let majority=totals.indexOf(Math.max(...totals));
 const accuracy=()=>test.filter(x=>predict(x).best===x.label).length/test.length;
 const initial=accuracy();for(let ep=0;ep<epochs;ep++){for(const x of train){const {a,logits}=predict(x),max=Math.max(...logits),p=logits.map(v=>Math.exp(v-max)),sum=p.reduce((a,b)=>a+b,0);for(let k=0;k<classes;k++){const err=p[k]/sum-Number(k===x.label);for(let j=0;j<dims;j++)w[k*dims+j]-=.025*err*a[j]}}}
 const perClass=Array.from({length:classes},(_,i)=>{const rows=test.filter(x=>x.label===i);return {id:assets[i].id,n:rows.length,correct:rows.filter(x=>predict(x).best===i).length}});
 return {train:train.length,test:test.length,weights:w.length,updates:epochs*train.length,initialAccuracy:initial,majorityBaseline:test.filter(x=>x.label===majority).length/test.length,accuracy:accuracy(),perClass};
}
