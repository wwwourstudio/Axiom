# Author: Uncle Ted. Frozen learned object instances and deterministic scene-note join.
import numpy as np, io,sys,json,hashlib,base64,time,zlib
from PIL import Image,ImageDraw
raw=base64.b64decode(sys.stdin.read())
sha=hashlib.sha256(raw).hexdigest()
assert sha=="7286756a2933dd898079a1cdb7807c6fe852181af314ff307af466fc68f7ee86"
m=np.load(io.BytesIO(raw),allow_pickle=False)
W=[m[f"w{i}"] for i in range(6)];pal=m["palette"];cent=m["centers"];rad=m["radii"]
N=32
gx=(np.arange(N,dtype=np.float32)+.5)/N*2-1
xx,yy=np.meshgrid(gx,gx);grid=np.stack([xx,yy],axis=-1)
rng=np.random.default_rng(27122027)
# Pre-frozen 24 new scene graphs: eight each with 2/3/4 objects. No teacher generated during prediction.
scenes=[]
for i in range(24):
 n=2+i//8
 # Position repeated in half the scenes to exercise explicit occlusion.
 pos=[int(rng.integers(5)) for _ in range(n)]
 if i%2==0:pos[1]=pos[0]
 order=rng.permutation(n)
 if np.array_equal(order,np.arange(n)):order=order[::-1]
 objs=[]
 for j in range(n):
  s=int(rng.integers(4)); c=int((-s)%5) if j==0 else int(rng.integers(5));z=int(rng.integers(2))
  objs.append({"id":f"scene-{i:02d}-object-{j}","shape":s,"color":c,"position":pos[j],"size":z,"depth":j})
 scene={"scene_id":f"scene-{i:02d}","frame":[N,N],"coordinates":"normalized-square-v1 pixel centers [-1,1]","light_gain":float([.85,1.,1.1][i%3]),"background":int(rng.integers(3)),"objects":[objs[j] for j in order]}
 scenes.append(scene)
assert len({s["scene_id"] for s in scenes})==24
def mask(s,q,z):
 xy=np.clip((grid-cent[q])/rad[z],-3,3);x=xy[...,0];y=xy[...,1]
 one=np.broadcast_to(np.eye(4,dtype=np.float32)[s],(N,N,4))
 f=np.concatenate([one,x[...,None],y[...,None],(x*x)[...,None],(y*y)[...,None],(x*y)[...,None]],-1).reshape(-1,9)
 h=np.maximum(f@W[0]+W[1],0);h=np.maximum(h@W[2]+W[3],0)
 return (1/(1+np.exp(-np.clip(h@W[4]+W[5],-30,30)))).reshape(N,N).astype("<f4")
def note_digest(a):return hashlib.sha256(a.tobytes()).hexdigest()
# Logical worker boundary: receives shared immutable scene header and only its own object descriptor.
def object_worker(header,obj):
 a=mask(obj["shape"],obj["position"],obj["size"])
 payload=base64.b64encode(zlib.compress(a.tobytes(),9)).decode()
 return {"worker_id":obj["id"],"scene_id":header["scene_id"],"frame":header["frame"],"coordinates":header["coordinates"],"light_gain":header["light_gain"],"checkpoint_sha256":sha,"object":dict(obj),"alpha_dtype":"<f4","alpha_sha256":note_digest(a),"alpha_zlib_b64":payload,"rgb":pal[obj["color"]].tolist()}
def checked_notes(scene,notes):
 expected={o["id"]:o for o in scene["objects"]}
 if len(notes)!=len(expected):raise ValueError("missing/extra notes")
 got={}
 for n in notes:
  ident=n["worker_id"]
  if ident in got or ident not in expected:raise ValueError("duplicate/unexpected ID")
  if n["object"]!=expected[ident]:raise ValueError("object descriptor conflict")
  if any(n[k]!=scene[k] for k in ["scene_id","frame","coordinates","light_gain"]):raise ValueError("shared scene header mismatch")
  if n["checkpoint_sha256"]!=sha or n["alpha_dtype"]!="<f4":raise ValueError("model or format mismatch")
  # Decompress with bounded output size: expected exactly N*N float32 values.
  dec=zlib.decompressobj();a_raw=dec.decompress(base64.b64decode(n["alpha_zlib_b64"],validate=True),N*N*4+1)
  if len(a_raw)!=N*N*4 or not dec.eof or dec.unconsumed_tail or dec.unused_data:raise ValueError("invalid alpha length")
  a=np.frombuffer(a_raw,dtype="<f4").reshape(N,N)
  if note_digest(a)!=n["alpha_sha256"] or not np.isfinite(a).all() or np.min(a)<0 or np.max(a)>1:raise ValueError("alpha integrity/range")
  rgb=np.array(n["rgb"],np.float32)
  if rgb.shape!=(3,) or not np.array_equal(rgb,pal[n["object"]["color"]]):raise ValueError("RGB mismatch")
  got[ident]=(a[...,None],rgb,n["object"]["depth"])
 if len({a[2] for a in got.values()})!=len(got):raise ValueError("ambiguous depth")
 return got
def compose(scene,notes,mode):
 got=checked_notes(scene,notes)
 order=sorted(got.values(),key=lambda v:v[2]) if mode!="arrival" else [got[n["worker_id"]] for n in notes]
 if mode=="top_only":order=order[-1:]
 image=np.broadcast_to(np.clip(pal[5+scene["background"]]*scene["light_gain"],0,1),(N,N,3)).copy()
 for a,c,z in order:
  if mode=="hard":a=(a>=.5).astype(np.float32)
  rgb=np.clip(c*scene["light_gain"],0,1)
  image=a*rgb+(1-a)*image
 return image
# Actual notes separately recorded for every object; no routing model assumed.
t=time.perf_counter();allnotes=[];preds=[]
for scene in scenes:
 header={k:scene[k] for k in ("scene_id","frame","coordinates","light_gain")}
 notes=[object_worker(header,o) for o in scene["objects"]]
 allnotes.append(notes)
 preds.append({k:compose(scene,notes,k) for k in ["depth_alpha","arrival","hard","top_only"]})
 # Correct assembly invariant under arrival order.
 assert np.array_equal(preds[-1]["depth_alpha"],compose(scene,notes[::-1],"depth_alpha"))
inference=time.perf_counter()-t
# Deliberate incompatible-note tests using saved worker outputs, no external calls.
import copy
scene=scenes[0];notes=allnotes[0]
bad=[]
def check_bad(name,change):
 n=copy.deepcopy(notes);s=copy.deepcopy(scene);change(s,n)
 try:compose(s,n,"depth_alpha")
 except (ValueError,KeyError,IndexError,TypeError,zlib.error) as e:bad.append({"case":name,"rejected":True,"reason":str(e)})
 else:bad.append({"case":name,"rejected":False})
check_bad("missing",lambda s,n:n.pop())
check_bad("duplicate",lambda s,n:n.__setitem__(1,copy.deepcopy(n[0])))
check_bad("wrong scene",lambda s,n:n[0].__setitem__("scene_id","elsewhere"))
check_bad("wrong frame",lambda s,n:n[0].__setitem__("frame",[64,64]))
check_bad("wrong light",lambda s,n:n[0].__setitem__("light_gain",2.0))
check_bad("wrong depth",lambda s,n:n[0]["object"].__setitem__("depth",777))
check_bad("duplicate depth",lambda s,n:(s["objects"][0].__setitem__("depth",s["objects"][1]["depth"]),n[0]["object"].__setitem__("depth",n[1]["object"]["depth"])))
check_bad("bad model",lambda s,n:n[0].__setitem__("checkpoint_sha256","bogus"))
check_bad("alpha tamper",lambda s,n:n[0].__setitem__("alpha_sha256","bogus"))
check_bad("wrong RGB",lambda s,n:n[0].__setitem__("rgb",[0.,0.,0.]))
# Frozen synthetic oracle, evaluated only after all scene outputs exist.
fg0=np.array([[.92,.15,.19],[.10,.45,.95],[.18,.82,.34],[.96,.71,.14],[.67,.29,.91]],np.float32)
bg0=np.array([[.05,.07,.12],[.94,.91,.83],[.31,.37,.44]],np.float32)
cent0=np.array([[0,0],[-.43,0],[.43,0],[0,-.43],[0,.43]],np.float32);rad0=np.array([.23,.36],np.float32)
def truth_alpha(o):
 s,q,z=o["shape"],o["position"],o["size"];a=np.zeros((N,N),np.float32)
 for ox in [-.75,-.25,.25,.75]:
  for oy in [-.75,-.25,.25,.75]:
   x=(xx+ox/N-cent0[q,0])/rad0[z];y=(yy+oy/N-cent0[q,1])/rad0[z]
   if s==0:v=x*x+y*y<=1
   elif s==1:v=np.maximum(abs(x),abs(y))<=1
   elif s==2:v=abs(x)+abs(y)<=1
   else:v=(y>=-1)&(y<=1)&(abs(x)<=(y+1)/2)
   a+=v/16
 return a[...,None]
def oracle(scene):
 image=np.broadcast_to(np.clip(bg0[scene["background"]]*scene["light_gain"],0,1),(N,N,3)).copy()
 alphas=[]
 for o in sorted(scene["objects"],key=lambda p:p["depth"]):
  a=truth_alpha(o);alphas.append(a[...,0])
  c=np.clip(fg0[o["color"]]*scene["light_gain"],0,1)
  image=a*c+(1-a)*image
 overlap=int(np.sum(np.sum(np.array(alphas)>.5,axis=0)>1))
 return image,overlap
results=[];refs=[]
for scene,pred in zip(scenes,preds):
 reference,overlap=oracle(scene);refs.append(reference)
 results.append({"scene_id":scene["scene_id"],"objects":len(scene["objects"]),"oracle_overlapping_pixels":overlap,"error":{k:float(np.mean(np.abs(v-reference))) for k,v in pred.items()},"output_sha256":{k:hashlib.sha256(np.rint(np.clip(v,0,1)*255).astype(np.uint8).tobytes()).hexdigest() for k,v in pred.items()}})
agg={k:float(np.mean([r["error"][k] for r in results])) for k in preds[0]}
# Fixed selection: first two scenes in each object count, never selected by quality.
sel=[0,1,8,9,16,17];sz=96
img=Image.new("RGB",(4*sz+20,len(sel)*(sz+14)+24),"#20252d");draw=ImageDraw.Draw(img)
for j,lab in enumerate(["oracle","wrong order","hard mask","learned notes"]):draw.text((4+j*(sz+4),4),lab,fill="white")
for row,k in enumerate(sel):
 for j,v in enumerate([refs[k],preds[k]["arrival"],preds[k]["hard"],preds[k]["depth_alpha"]]):
  im=Image.fromarray(np.rint(np.clip(v,0,1)*255).astype(np.uint8),"RGB").resize((sz,sz),Image.Resampling.NEAREST)
  img.paste(im,(4+j*(sz+4),24+row*(sz+14)))
 draw.text((4,24+row*(sz+14)+sz),f"{scenes[k]['scene_id']}, {len(scenes[k]['objects'])} objects",fill="white")
buf=io.BytesIO();img.save(buf,format="PNG")
notes_payload=json.dumps({"scenes":scenes,"worker_notes":allnotes},separators=(",",":"),sort_keys=True).encode()
report={"scope":"Fixed-token 2-4 learned flat synthetic objects; separate logical instance records, shared immutable weight and scene header, deterministic compositor; no new training, learned routing, full prompt comprehension, 3D or physically learned lighting.","frozen_checkpoint_sha256":sha,"seed":27122027,"scenes":24,"worker_notes":sum(map(len,allnotes)),"unique_worker_ids":len({n["worker_id"] for a in allnotes for n in a}),"overlap_scenes":sum(r["oracle_overlapping_pixels"]>0 for r in results),"overlap_total_pixels":sum(r["oracle_overlapping_pixels"] for r in results),"all_arrival_permutation_invariant":True,"device":"cloud CPU NumPy "+np.__version__,"inference_seconds":inference,"mae":agg,"per_scene":results,"invalid_note_tests":bad,"notes_sha256":hashlib.sha256(notes_payload).hexdigest(),"contact_sheet_sha256":hashlib.sha256(buf.getvalue()).hexdigest(),"qualifies":bool(all(b["rejected"] for b in bad) and agg["depth_alpha"]<agg["arrival"] and agg["depth_alpha"]<agg["hard"])}
print(json.dumps({"report":report,"notes_json_zlib_b64":base64.b64encode(zlib.compress(notes_payload,9)).decode(),"contact_sheet_b64":base64.b64encode(buf.getvalue()).decode()}))
