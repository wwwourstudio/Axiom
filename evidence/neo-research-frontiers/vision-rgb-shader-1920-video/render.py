"""Uncle Ted. Scripted JEPA scene timing -> one GLSL invocation per RGB pixel."""
import os,sys,pathlib,time,json,subprocess
import numpy as np
import moderngl
from PIL import Image
root=pathlib.Path(__file__).parent
W,H,FPS,FRAMES=1920,1920,30,300
# The scene director provides geometric keyframes only. Workers never see RGB targets.
# joint order as shader: hips shoulders head rear knee rear ankle lead knee lead ankle glove elbow glove hand throw elbow throw hand brim rear toe lead toe
poses=np.array([
[[-1.6,.15],[-1.65,1.08],[-1.62,1.75],[-1.75,-.68],[-1.85,-1.62],[-1.2,-.64],[-1.04,-1.62],[-1.2,.90],[-.82,1.22],[-1.96,.84],[-1.15,1.20],[-1.20,1.89],[-1.55,-1.66],[-.73,-1.66]],
[[-1.66,.22],[-1.70,1.12],[-1.70,1.78],[-1.84,-.66],[-1.86,-1.62],[-.61,.35],[-.78,-.37],[-1.23,1.05],[-.78,1.24],[-2.05,1.10],[-1.10,1.25],[-1.28,1.91],[-1.55,-1.66],[-.51,-.42]],
[[-1.12,.05],[-1.0,.96],[-.90,1.61],[-1.78,-.52],[-2.06,-1.62],[.05,-.38],[.65,-1.60],[-.32,1.02],[.23,1.25],[-1.75,1.50],[-2.05,2.18],[-.48,1.74],[-1.76,-1.66],[.97,-1.64]],
[[-.68,-.10],[-.30,.78],[-.08,1.41],[-1.41,-.50],[-1.98,-1.48],[.43,-.55],[.77,-1.60],[.14,.40],[.34,.10],[.42,1.24],[1.20,1.52],[.33,1.53],[-1.71,-1.56],[1.08,-1.64]],
[[-.36,-.17],[.30,.38],[.65,.99],[-1.03,-.65],[-1.63,-.62],[.50,-.58],[.77,-1.60],[-.16,.01],[-.43,.01],[.88,.03],[.27,-.56],[1.06,1.1],[-1.89,-.60],[1.08,-1.64]],
[[-.55,.03],[-.15,.90],[.02,1.53],[-1.09,-.61],[-1.31,-1.61],[.52,-.70],[.77,-1.60],[-.30,.43],[-.48,.17],[.20,.38],[.58,.14],[.44,1.65],[-1.02,-1.65],[1.08,-1.64]]
],dtype='f4')
times=np.array([0,.9,1.8,2.10,2.65,3.75])
def scene(t):
 i=min(np.searchsorted(times,t,side='right')-1,len(times)-2);i=max(i,0)
 z=np.clip((t-times[i])/(times[i+1]-times[i]),0,1);z=z*z*(3-2*z)
 joints=poses[i]*(1-z)+poses[i+1]*z
 if t<=2.10: b=joints[10];on=1 if t>1.4 else 0
 else: dt=t-2.10;b=np.array([1.20+dt*12,1.52-dt*.55-dt**2*.9],dtype='f4');on=int(b[0]<8.5)
 return joints,b,on
plan={'author':'Uncle Ted.','planner':'scripted JEPA-style scene director, not learned text-to-motion','time_seconds':times.tolist(),'keyframes':poses.tolist(),'resolution':[W,H],'fps':FPS,'frames':FRAMES}
(root/'scene-plan.json').write_text(json.dumps(plan,indent=2))
ctx=moderngl.create_standalone_context(require=430,backend='egl')
shader=ctx.compute_shader((root/'pixel.comp').read_text())
tex=ctx.texture((W,H),4,dtype='f1');tex.bind_to_image(0,read=False,write=True);shader['size'].value=(W,H)
cmd=['ffmpeg','-hide_banner','-loglevel','error','-y','-f','rawvideo','-pixel_format','rgb24','-video_size',f'{W}x{H}','-framerate',str(FPS),'-i','-','-an','-c:v','libx264','-preset','veryfast','-crf','22','-pix_fmt','yuv420p',str(root/'neo-pitch-1920-10s.mp4')]
proc=subprocess.Popen(cmd,stdin=subprocess.PIPE)
start=time.perf_counter();render_seconds=0;previous=None;changes=[]
for frame in range(FRAMES):
 t=frame/FPS*.4;joints,ball,on=scene(t); shader['stamp'].value=(frame%251)+1
 shader['joint'].write(joints.astype('f4').tobytes());shader['ball'].value=tuple(ball.tolist());shader['ball_on'].value=float(on)
 tick=time.perf_counter()
 shader.run((W+15)//16,(H+15)//16,1);ctx.memory_barrier();raw=np.frombuffer(tex.read(),dtype=np.uint8).reshape(H,W,4)
 assert (raw[:,:,3]==(frame%251)+1).all()
 rgb=np.ascontiguousarray(raw[:,:,:3]);render_seconds+=time.perf_counter()-tick
 if frame in [0,67,156,197,299]:Image.fromarray(rgb).save(root/f'frame-{frame:03d}.png')
 if previous is not None:changes.append(float(np.abs(rgb.astype('i2')-previous.astype('i2')).mean()))
 previous=rgb.copy();proc.stdin.write(rgb.tobytes())
 if frame%30==0:print('frame',frame,flush=True)
proc.stdin.close();assert proc.wait()==0
report={'logical_rgb_assignments':W*H*FRAMES,'pixels_per_frame':W*H,'workgroups_per_frame':[(W+15)//16,(H+15)//16],'resolution':[W,H],'fps':FPS,'frames':FRAMES,'mean_frame_change':float(np.mean(changes)),'renderer':ctx.info['GL_RENDERER'],'dispatch_readback_seconds':render_seconds,'complete_wall_seconds':time.perf_counter()-start,'audio':'none','scope':'actual GLSL compute shader, software Mesa CPU, independent RGB pixel invocations, scripted scene plan; 2.5x slow motion; native square viewport; frame-stamped write coverage audit'}
(root/'readout.json').write_text(json.dumps(report,indent=2));print(json.dumps(report,indent=2))
