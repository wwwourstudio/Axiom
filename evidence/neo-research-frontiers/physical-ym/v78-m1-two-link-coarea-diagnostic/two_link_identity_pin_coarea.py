import time,json,platform
import numpy as np
import mlx.core as mx
mx.set_default_device(mx.gpu)
print(json.dumps({"platform":platform.platform(),"device":str(mx.default_device()),"metal_available":mx.metal.is_available(),"device_info":mx.metal.device_info()},default=str),flush=True)
n=1024
u_np=(-1+(np.arange(n,dtype=np.float64)+.5)*2/n).astype(np.float32)[None,:]
s_np=(-9+(np.arange(n,dtype=np.float64)+.5)*18/n).astype(np.float32)[:,None]
u_m=mx.array(u_np); s_m=mx.array(s_np)
def evaluate(xp,u,s,beta):
  L=xp.sqrt(17+8*u)
  H=L*L-(s-4*u)**2
  tau=xp.clip((s-4*u)/L,-1,1)
  ch=(4+u)/L
  arg=beta*xp.sqrt(xp.maximum(0,1-tau*tau))*xp.sqrt(xp.maximum(0,1-ch*ch))
  z2=xp.where(arg<1e-4,1+arg*arg/6,xp.sinh(arg)/xp.maximum(arg,1e-6))
  weight=xp.sqrt(xp.maximum(0,1-u*u))*xp.sqrt(xp.maximum(0,H))/(L*L)*xp.exp(beta*(s+u+tau*ch-11))*z2
  row=xp.sum(weight,axis=1)
  mass=xp.sum(row)
  mean=xp.sum(row*s[:,0])/mass
  var=xp.sum(row*(s[:,0]-mean)**2)/mass
  clip=xp.sum(xp.where((u*u<=.95)&(H>=.05),weight,0))/mass
  return row/mass, mass*(36/n/n), mean, var, clip
def direct(beta):
  u=u_np.astype(np.float64); t=u.T
  r=np.sqrt(26+10*u)
  w=np.sqrt(1-u*u)*np.sqrt(1-t*t)*np.exp(beta*(5*u+r*t-11))
  norm=np.sum(w)*(4/n/n)
  mean=np.sum(w*(4*u+t*(21+9*u)/r))/np.sum(w)
  return norm,mean
mx.eval(*evaluate(mx,u_m,s_m,2))
evaluate(np,u_np,s_np,2)
report=[]
for beta in (2,4,8,16):
  cs=[]; gs=[]
  for _ in range(3):
    st=time.perf_counter(); cp=evaluate(np,u_np,s_np,beta); cs.append(time.perf_counter()-st)
    st=time.perf_counter(); gp=evaluate(mx,u_m,s_m,beta); mx.eval(*gp); gs.append(time.perf_counter()-st)
  gpu=[np.array(x) for x in gp]
  di=direct(beta)
  cpu_scalar=[float(x) for x in cp[1:]]; gpu_scalar=[float(x) for x in gpu[1:]]
  row={"beta":beta,"grid":n,"cpu_seconds_median":float(np.median(cs)),"metal_seconds_median":float(np.median(gs)),"energy_distribution_L1_CPU_GPU":float(np.sum(np.abs(cp[0]-gpu[0]))),"cpu_shifted_norm_mean_S_var_S_clip_mass":cpu_scalar,"gpu_shifted_norm_mean_S_var_S_clip_mass":gpu_scalar,"independent_direct_norm_mean_S":di,"relative_coarea_norm_error_vs_direct":abs(cpu_scalar[0]/di[0]-1),"abs_mean_error_vs_direct":abs(cpu_scalar[1]-di[1])}
  report.append(row); print(json.dumps(row),flush=True)
print(json.dumps({"scope":"actual two-link Wilson conditional action at deterministic identity pins, not original unpinned canonical source, shifted normalization excludes common Haar latitude constants. Matched midpoint quadrature numerical diagnostic only; no model or Lean proof changed.","results":report}),flush=True)
