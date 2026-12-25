"""Uncle Ted. Shader-based 3D pitching prototype. No generative model or footage copied."""
import os,sys,math,json,time,pathlib,subprocess
import numpy as np,moderngl
from PIL import Image
root=pathlib.Path(__file__).parent
W=int(os.getenv('W','960'));H=W;FPS=30;FRAMES=int(os.getenv('FRAMES','300'))
ctx=moderngl.create_standalone_context(require=430,backend='egl')
prog=ctx.program(vertex_shader=(root/'geometry.vert').read_text(),fragment_shader=(root/'geometry.frag').read_text())
kernel=ctx.compute_shader((root/'pixel.comp').read_text())
def norm(v):return v/max(float(np.linalg.norm(v)),1e-8)
def sphere():
 v=[]; inds=[];u=48;k=24
 for j in range(k+1):
  a=math.pi*j/k
  for i in range(u+1):
   b=2*math.pi*i/u
   p=[math.sin(a)*math.cos(b),math.cos(a),math.sin(a)*math.sin(b)];v.append(p+p)
 for j in range(k):
  for i in range(u):
   n=j*(u+1)+i; inds += [n,n+u+1,n+1,n+1,n+u+1,n+u+2]
 return np.array(v,'f4'),np.array(inds,'i4')
def head_mesh():
 verts=[];tri=[]; group=''
 for l in (root/'base.obj').read_text().splitlines():
  if l.startswith('v '):verts.append([float(x) for x in l.split()[1:4]])
  elif l.startswith('g '):group=l.strip()[2:]
  elif l.startswith('f ') and group=='body':
   ids=[int(s.split('/')[0])-1 for s in l.split()[1:]]
   if all(verts[i][1]>5.81 for i in ids):
    for j in range(1,len(ids)-1):tri.append([ids[0],ids[j],ids[j+1]])
 v=np.array(verts,'f4');ti=np.asarray(tri,'i4');n=np.zeros_like(v)
 nn=np.cross(v[ti[:,1]]-v[ti[:,0]],v[ti[:,2]]-v[ti[:,0]])
 for i in range(3):np.add.at(n,ti[:,i],nn)
 n/=np.maximum(np.linalg.norm(n,axis=1,keepdims=True),1e-7)
 ids=np.unique(ti);remap=np.zeros(len(v),'i4');remap[ids]=np.arange(len(ids))
 v=(v[ids]-[0,6.975,.161])*.105
 return np.column_stack([v,n[ids]]).astype('f4'),remap[ti].ravel()
def vao(mesh):
 v,idx=mesh; return ctx.vertex_array(prog,[(ctx.buffer(v.tobytes()),'3f 3f','v_pos','v_norm')],index_buffer=ctx.buffer(idx.tobytes()))
sphere_vao=vao(sphere());head_vao=vao(head_mesh())
plane=np.array([[-8,0,-7,0,1,0],[8,0,-7,0,1,0],[8,0,6,0,1,0],[-8,0,6,0,1,0]],'f4')
plane_vao=vao((plane,np.array([0,1,2,0,2,3],'i4')))
pos=ctx.texture((W,H),4,dtype='f2');normal=ctx.texture((W,H),4,dtype='f2');color=ctx.texture((W,H),4,dtype='f1');depth=ctx.depth_renderbuffer((W,H))
fbo=ctx.framebuffer([pos,normal,color],depth);tex=ctx.texture((W,H),4,dtype='f1')
for k,x in enumerate([pos,normal,color]): x.use(k)
kernel['pos_tex'].value=0;kernel['norm_tex'].value=1;kernel['color_tex'].value=2;kernel['size'].value=(W,H);tex.bind_to_image(0,read=False,write=True)
def mat_write(n,m):prog[n].write(np.asarray(m.T,'f4').tobytes())
def draw(M,c,m,mesh=sphere_vao):
 mat_write('model',M);prog['base'].value=tuple(c);prog['material'].value=float(m);mesh.render()
def ry(a):
 c,s=np.cos(a),np.sin(a); return np.array([[c,0,s],[0,1,0],[-s,0,c]])
def ell(c,s,col,m,R=None,mesh=sphere_vao):
 M=np.eye(4);M[:3,:3]=(np.eye(3) if R is None else R)@np.diag(s);M[:3,3]=c;draw(M,col,m,mesh)
def limb(a,b,r1,r2,col,m,overlap=.07):
 a,b=np.array(a),np.array(b);delta=b-a;up=norm(delta);side=norm(np.cross(up,[0,0,1]) if abs(up[2])<.9 else np.cross(up,[1,0,0]));front=np.cross(side,up)
 R=np.column_stack([side,up,front]);ell((a+b)/2,[r1,np.linalg.norm(delta)/2+overlap,r2],col,m,R)
# Continuous cloth mesh around a joint chain, with no disconnected balls.
def tube(points,radii,col,m,wide_axis=None):
 pts=np.asarray(points,'f4');radii=np.asarray(radii,'f4')
 from scipy.interpolate import PchipInterpolator
 ss=np.linspace(0,1,len(pts));u=np.linspace(0,1,17)
 pp=PchipInterpolator(ss,pts,axis=0)(u);rr=PchipInterpolator(ss,radii,axis=0)(u)
 d=np.gradient(pp,axis=0);verts=[];idx=[];N=20
 for qi,(c,v,rad) in enumerate(zip(pp,d,rr)):
  a=norm(v);b=np.asarray(wide_axis) if wide_axis is not None else np.array([0,0,1.])
  b=b-a*np.dot(a,b)
  if np.linalg.norm(b)<.1:b=np.cross(a,[0,1.,0] if abs(a[1])<.9 else [1.,0,0])
  b=norm(b);z=norm(np.cross(a,b))
  for j in range(N):
   th=2*np.pi*j/N;n=norm(b*np.cos(th)/max(rad[0],.005)+z*np.sin(th)/max(rad[1],.005));pv=c+b*rad[0]*np.cos(th)+z*rad[1]*np.sin(th);verts.append([*pv,*n])
 for i in range(len(pp)-1):
  for j in range(N):
   a=i*N+j;b=i*N+(j+1)%N;c=(i+1)*N+j;di=(i+1)*N+(j+1)%N;idx.extend([a,c,b,b,c,di])
 # close tube ends inside the garment
 for k,center,axis in [(0,pp[0],-norm(d[0])),(len(pp)-1,pp[-1],norm(d[-1]))]:
  ci=len(verts);verts.append([*center,*axis])
  for j in range(N):idx.extend([ci,k*N+j,k*N+(j+1)%N])
 v=np.array(verts,'f4');ii=np.array(idx,'i4');vb=ctx.buffer(v.tobytes());ib=ctx.buffer(ii.tobytes());va=ctx.vertex_array(prog,[(vb,'3f 3f','v_pos','v_norm')],index_buffer=ib);draw(np.eye(4),col,m,va);va.release();vb.release();ib.release()
def lookat(eye,target):
 f=norm(target-eye);s=norm(np.cross(f,[0,1,0]));u=np.cross(s,f);V=np.eye(4);V[:3,:3]=np.array([s,u,-f]);V[:3,3]=-V[:3,:3]@eye;return V
def perspective(fov):
 z=1/math.tan(math.radians(fov)/2);P=np.zeros((4,4));P[0,0]=P[1,1]=z;P[2,2]=-1.00669;P[2,3]=-.100335;P[3,2]=-1;return P
# Pose notes: high left knee, long stride, stable plant, arm laid back then accelerates, forward follow through.
# Coordinates in meters, not tracked from licensed footage. Left knee/ankle, right knee/ankle, left elbow/wrist, right elbow/wrist, hip/chest/head/yaw.
# This is the scene-director's explicit keyframe program.
times=np.array([0.,.21,.39,.51,.575,.69,.84,1.0])
# helper arrays each pose: hip, chest, head, right knee/ankle, left knee/ankle, left elbow/wrist, right elbow/wrist
P=np.array([
[[-.65,.94,0],[-.64,1.40,0],[-.60,1.65,0],[-.70,.52,-.13],[-.76,.08,-.16],[-.50,.52,.14],[-.44,.08,.16],[-.38,1.26,.16],[-.12,1.39,.12],[-.73,1.20,-.23],[-.22,1.40,.09]],
[[-.72,1.00,0],[-.74,1.47,0],[-.69,1.72,0],[-.74,.53,-.10],[-.77,.08,-.16],[-.18,1.31,.20],[-.18,.89,.21],[-.43,1.31,.18],[-.13,1.47,.12],[-.81,1.23,-.20],[-.19,1.46,.07]],
[[-.45,.93,0],[-.52,1.38,0],[-.47,1.62,0],[-.82,.52,-.13],[-.77,.08,-.16],[.05,.78,.16],[.31,.24,.16],[-.10,1.33,.18],[.23,1.40,.16],[-.92,1.29,-.20],[-1.09,1.12,-.17]],
[[-.16,.88,0],[-.09,1.36,0],[.01,1.60,0],[-.66,.40,-.19],[-.77,.08,-.16],[.45,.45,.15],[.70,.08,.13],[.32,1.34,.20],[.47,1.29,.15],[-.46,1.39,-.22],[-.63,1.71,-.20]],
[[.05,.88,0],[.31,1.27,0],[.46,1.49,0],[-.53,.35,-.15],[-.75,.16,-.17],[.54,.45,.15],[.70,.08,.13],[.21,1.11,.23],[.14,1.01,.21],[.55,1.54,-.16],[.87,1.54,-.05]],
[[.20,.85,0],[.64,1.01,0],[.85,1.14,0],[-.39,.52,-.20],[-.72,.74,-.21],[.60,.44,.15],[.70,.08,.13],[.44,.90,.24],[.19,.81,.20],[.71,.81,-.11],[.49,.50,.15]],
[[.33,.88,0],[.57,1.23,0],[.72,1.44,0],[-.08,.53,-.12],[-.33,.21,-.17],[.62,.45,.15],[.70,.08,.13],[.35,1.05,.23],[.34,.99,.22],[.65,1.02,-.17],[.64,.79,.08]],
[[.30,.91,0],[.36,1.38,0],[.42,1.63,0],[.10,.50,-.14],[-.05,.08,-.15],[.55,.47,.15],[.70,.08,.13],[.27,1.16,.19],[.38,1.10,.22],[.44,1.18,-.20],[.50,1.00,-.17]]
],dtype='f4')
yaw=[1.1,1.15,.18,-.1,1.38,2.20,1.65,1.5]
def pose(t):
 t=np.clip(t,0,1);i=min(max(0,np.searchsorted(times,t,side='right')-1),len(times)-2);u=(t-times[i])/(times[i+1]-times[i]);u=u*u*(3-2*u);return P[i]*(1-u)+P[i+1]*u,yaw[i]*(1-u)+yaw[i+1]*u
white=[.82,.81,.76]; navy=[.032,.085,.18]; skin=[.73,.47,.33]; glove=[.39,.22,.095];shoe=[.032,.048,.061]
def scene(t):
 j,a=pose(t);hip,chest,head,rk,rf,lk,lf,le,lw,re,rw=j
 eye=np.array([3.05,1.62,4.75]);target=np.array([.0,.96,0]);mat_write('vp',perspective(31)@lookat(eye,target));kernel['eye'].value=tuple(eye);kernel['player_hip'].value=tuple(hip);kernel['foot1'].value=tuple(rf);kernel['foot2'].value=tuple(lf)
 draw(np.eye(4),[0,0,0],1,plane_vao)
 R=ry(a);lateral=R@np.array([1.,0,0]);rs=chest-lateral*.19;ls=chest+lateral*.19
 # cloth pelvis and chest, torso aligned physically.
 ell(hip,[.185,.135,.145],white,2,R);tube([hip+[0,-.075,0],hip+[0,.075,0],hip*.55+chest*.45,chest+[0,-.03,0],chest+[0,.075,0]],[[.161,.125],[.175,.132],[.168,.135],[.225,.145],[.16,.12]],white,2,lateral)
 for knee,foot in [(rk,rf),(lk,lf)]:
  h0=hip+(lateral*(.095 if knee is lk else -.095))
  tube([h0+[0,.06,0],h0*.65+knee*.35,knee,knee*.5+foot*.5,foot+[0,.105,0]],[[.117,.117],[.109,.108],[.085,.091],[.079,.077],[.064,.066]],white,2)
  limb(foot+[0,.13,0],foot,.070,.07,navy,2,.02)
  ell(foot+np.array([.068,-.03,0]),[.145,.064,.079],shoe,4,ry(.12))
 # belt, collar, buttons and seam
 ell(hip+[0,.12,0],[.211,.036,.165],navy,2,R)
 front=R@np.array([0,0,.146]);limb(hip+front,chest+front,.013,.013,[.56,.58,.58],2,.005)
 for v in [.16,.29,.42]:ell(hip*(1-v)+chest*v+front,[.011,.011,.011],navy,4)
 for shoulder,elbow,wrist in [(ls,le,lw),(rs,re,rw)]:
  sleeve_end=shoulder*.52+elbow*.48
  ell(shoulder,[.113,.109,.111],white,2)
  tube([shoulder-.025*norm(elbow-shoulder),shoulder*.75+elbow*.25,sleeve_end],[[.114,.115],[.105,.106],[.090,.09]],white,2)
  limb(sleeve_end,elbow,.079,.076,navy,2,.036)
  ell(elbow,[.066,.073,.070],skin,3);limb(elbow,wrist,.062,.053,skin,3,.025)
  ell(wrist,[.070,.043,.055],skin,3)
 # actual CC0 anatomical head mesh and cap; no nude body mesh is rendered.
 limb(chest,head+[0,-.08,0],.066,.068,skin,3,.025)
 ell(head,[1,1,1],skin,3,ry(1.4 if t<.48 else 1.6),head_vao)
 capR=ry(1.45 if t<.48 else 1.63);ell(head+[0,.111,0],[.128,.094,.137],navy,2,capR)
 ell(head+capR@np.array([0,.068,.135]),[.115,.018,.115],navy,2,capR)
 # glove with leather lobes, ball and flying path.
 ell(lw,[.104,.112,.073],glove,4,ry(a*.7))
 for f in range(4):ell(lw+np.array([.027*f-.04,.066,.015]),[.027,.063,.043],glove,4,ry(a*.7))
 if t<.575:
  if t>.25:ell(rw+[.02,.012,.01],[.037,.037,.037],[.91,.88,.77],4)
 else:
  v=(t-.575)*23.;b=np.array([.89+v,1.55-.4*v-.016*v*v,-.05]); 
  if b[0]<4.5:ell(b,[.037,.037,.037],[.91,.88,.77],4)
 return j
def frame(i,preview=False):
 t=(i/(FRAMES-1)) if not preview else float(i)
 fbo.use();fbo.clear(0,0,0,0,depth=1);ctx.enable(moderngl.DEPTH_TEST);scene(t);ctx.disable(moderngl.DEPTH_TEST);ctx.memory_barrier()
 stamp=(int(i)%251)+1;kernel['stamp'].value=stamp;kernel.run((W+15)//16,(H+15)//16,1);ctx.memory_barrier()
 ar=np.frombuffer(tex.read(),np.uint8).reshape(H,W,4);assert np.all(ar[:,:,3]==stamp)
 return np.ascontiguousarray(ar[::-1,:,:3])
if os.getenv('PREVIEW'):
 for i,t in enumerate([0,.21,.51,.575,.69]):Image.fromarray(frame(t,True)).save(root/f'preview-{i}.png')
 sys.exit()
cmd=['ffmpeg','-hide_banner','-loglevel','error','-y','-f','rawvideo','-pixel_format','rgb24','-video_size',f'{W}x{H}','-framerate',str(FPS),'-i','-','-an','-c:v','libx264','-preset','veryfast','-crf','20','-pix_fmt','yuv420p',str(root/'neo-3d-pitch.mp4')]
proc=subprocess.Popen(cmd,stdin=subprocess.PIPE);start=time.perf_counter();secs=0
for i in range(FRAMES):
 q=time.perf_counter();rgb=frame(i);secs+=time.perf_counter()-q;proc.stdin.write(rgb.tobytes())
 if i%30==0:print(i,flush=True)
proc.stdin.close();assert proc.wait()==0
report={'author':'Uncle Ted.','resolution':[W,H],'frames':FRAMES,'fps':FPS,'pixel_assignments':W*H*FRAMES,'shader_readback_seconds':secs,'end_to_end_seconds':time.perf_counter()-start,'renderer':ctx.info['GL_RENDERER'],'source':'MakeHuman CC0 head; custom geometry, pose keyframes informed by low-resolution observed timeline frames; no learned motion or authentic video','audio':'none'}
(root/'readout.json').write_text(json.dumps(report,indent=2));print(json.dumps(report,indent=2))
