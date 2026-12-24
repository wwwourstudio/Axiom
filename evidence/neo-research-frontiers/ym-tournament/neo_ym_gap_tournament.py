"""Four batched numerical candidate groups; not independently reasoning AI instances.
Single SU(2)-character tridiagonal model H'=diag(k(k+2))-adjacency, A=B=1.
Candidate certificate: weighted Young inequalities on the codimension-one
subspace x_0=0 and a two-component Rayleigh trial for vacuum energy.
This is a finite-regulator pilot, not continuum Yang–Mills.
"""
import mlx.core as mx
import numpy as np
import json, pathlib, time
from fractions import Fraction
ROOT=pathlib.Path.home()/'NeoRuntime'
mx.set_default_device(mx.gpu)
start=time.monotonic()
# Exactly 500*500 candidates per group; randomized order not needed.
# r1,r2 > 0, use rational grid, t is a vacuum trial ratio.
n=500
r=mx.arange(1,n+1,dtype=mx.float32)/100
t=mx.arange(1,n+1,dtype=mx.float32)/500
R,T=mx.meshgrid(r,t,indexing='ij')
out=[]
# All four groups use the same mathematical lower-bound criterion but explore
# different weight and vacuum trial parameterizations.
for team in range(4):
    if team==0: r1,r2,trial=R,mx.ones_like(R),T
    elif team==1: r1,r2,trial=R,R,T
    elif team==2: r1,r2,trial=R,0.5*mx.ones_like(R),T
    else: r1,r2,trial=R,2*mx.ones_like(R),T
    low=mx.minimum(mx.minimum(3-r1,8-1/r1-r2),mx.minimum(15-1/r2-1,22.0))
    upper=(3*trial*trial-2*trial)/(1+trial*trial)
    gap=low-upper
    idx=mx.argmax(gap.reshape(-1)); mx.eval(idx)
    i,j=divmod(int(idx.item()),n)
    rr=Fraction(i+1,100); tt=Fraction(j+1,500)
    rr2=[Fraction(1),rr,Fraction(1,2),Fraction(2)][team]
    ll=min(3-rr,8-1/rr-rr2,14-1/rr2,Fraction(22))
    uu=(3*tt*tt-2*tt)/(1+tt*tt)
    row={"team":team+1,"candidates":n*n,"r1":str(rr),"r2":str(rr2),"trial":str(tt),"lower":str(ll),"upper":str(uu),"gapRational":str(ll-uu),"gap":float(ll-uu)}
    out.append(row); print(json.dumps(row),flush=True)
winner=max(out,key=lambda a:a["gap"])
checks=[]
for d in [2,3,4,8,16,32,64]:
    k=np.arange(d,dtype=np.float64)
    H=np.diag(k*(k+2))-np.diag(np.ones(d-1),1)-np.diag(np.ones(d-1),-1)
    vals=np.linalg.eigvalsh(H)
    check=float(vals[1]-vals[0])
    assert check+1e-10>=winner["gap"], (d,check,winner)
    checks.append({"dimension":d,"numericalGap":check})
report={"experiment":"finite SU2-character tridiagonal toy model; no gauge-field continuum claim","groups":out,"candidatesEvaluated":4*n*n,"winner":winner,"numericalCrossChecks":checks,"seconds":time.monotonic()-start,"warning":"GPU floating-point search; selected parameters recomputed as exact rationals. Not one million independent AI proofs. Analytic spectral certificate still needs formalization."}
(ROOT/'neo-ym-tournament-ledger.json').write_text(json.dumps(report,indent=2))
print(json.dumps(report),flush=True)
