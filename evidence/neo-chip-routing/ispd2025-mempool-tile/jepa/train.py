#!/usr/bin/env python3
"""Uncle Ted. / Axiom chip curriculum: bounded predictive joint embedding head.
Context: candidate route metadata and changes to occupancy, before evaluator cost is known.
Target: frozen embedding of evaluator feedback (signed-log exact congestion delta,
optionally resulting max/total occupancy). Not a proof checker or a general JEPA model.
"""
import argparse,csv,hashlib,json,math,pathlib
import numpy as np

FEATURES=("span","pin_count","old_edges","new_edges","old_vias","new_vias",
 "changed_edge_count","pre_demand_mean","pre_demand_max","pre_capacity_mean","pre_capacity_min",
 "pre_overflow_count","zero_capacity_count","delta_demand_l1","delta_demand_sum",
 "mean_positive_demand_delta","mean_negative_demand_delta","axis","track","h_layer","v_layer","route_family")
TARGETS=("exact_delta_overflow","post_max","post_total_congestion")
def slog(x): return np.sign(x)*np.log1p(np.abs(x))
def stable(text): return int.from_bytes(hashlib.sha256(str(text).encode()).digest()[:8],"big")
def csv_rows(path):
 with open(path,newline="") as f: return list(csv.DictReader(f))
def make_fixture(n=6000):
 # Purely synthetic invariant fixture; NOT chip measurement.
 r=np.random.default_rng(8)
 rows=[]
 for i in range(n):
  t=i%50; u=float(r.uniform(0,12)); c=float(r.uniform(2,8)); d=float(r.uniform(-2,2)); nedge=int(r.integers(1,10))
  delta=nedge*(math.exp(.5*(u+d-c))-math.exp(.5*(u-c)))
  rows.append(dict(net_id=i//2,tile=t,snapshot=0,span=int(r.integers(1,30)),pin_count=2,
   old_edges=12,new_edges=12+int(r.integers(-2,3)),old_vias=3,new_vias=3,
   changed_edge_count=nedge,pre_demand_mean=u,pre_demand_max=u,pre_capacity_mean=c,
   pre_capacity_min=c,pre_overflow_count=nedge if u>c else 0,zero_capacity_count=0,
   delta_demand_l1=abs(d)*nedge,delta_demand_sum=d*nedge,
   mean_positive_demand_delta=max(0,d),mean_negative_demand_delta=min(0,d),
   route_family="fixture",exact_delta_overflow=delta))
 return rows

def dataset(rows):
 if len(rows)<100: raise ValueError("need at least 100 rows")
 if any(str(row.get("verified_connected","1"))!="1" for row in rows): raise ValueError("unconnected candidate in input")
 if any(not row.get("net_id",None) and row.get("net_id")!=0 for row in rows): raise ValueError("missing net IDs")
 if any(row.get("tile",None) in ("",None) for row in rows): raise ValueError("missing tiles")
 avail=[f for f in FEATURES if all(row.get(f,None) not in ("",None) for row in rows)]
 targets=[f for f in TARGETS if all(row.get(f,None) not in ("",None) for row in rows)]
 if "exact_delta_overflow" not in targets or len(avail)<6: raise ValueError("missing exact target or informative features")
 vocab=sorted({str(row["route_family"]) for row in rows}) if "route_family" in avail else []
 numeric=[f for f in avail if f!="route_family"]
 x=np.array([[float(row[c]) for c in numeric]+[float(str(row["route_family"])==v) for v in vocab] for row in rows])
 y=np.array([[float(row[c]) for c in targets] for row in rows])
 if not np.all(np.isfinite(x)) or not np.all(np.isfinite(y)): raise ValueError("nonfinite notes")
 # Use entire tiles as groups, additionally reject net-ID train/test overlap.
 tile=np.array([str(row["tile"]) for row in rows])
 net=np.array([str(row["net_id"]) for row in rows])
 groups=sorted(set(tile),key=stable)
 if len(groups)<5: raise ValueError("need at least five tile groups")
 testtiles=set(groups[:max(1,len(groups)//5)])
 validtiles=set(groups[max(1,len(groups)//5):max(1,len(groups)//5)*2])
 test=np.isin(tile,list(testtiles)); val=np.isin(tile,list(validtiles)); train=~(test|val)
 testnet=set(net[test]); valnet=set(net[val])-testnet
 val=val & np.isin(net,list(valnet)); train=train & ~np.isin(net,list(testnet|valnet))
 assert not(set(net[train])&set(net[test])) and not(set(net[train])&set(net[val]))
 if min(train.sum(),val.sum(),test.sum())<20: raise ValueError("insufficient grouped holdout")
 return x,y,train,val,test,numeric+["route_family="+v for v in vocab],targets,sorted(testtiles),sorted(validtiles)

def train(rows,out,fixture=False):
 x,y,tr,va,te,features,targets,testtiles,valtiles=dataset(rows)
 rng=np.random.default_rng(71)
 # Fixed target encoder provides noncollapsed, interpretable feedback embedding.
 xmu=x[tr].mean(0); xs=x[tr].std(0).clip(1e-8)
 ylog=slog(y); ymu=ylog[tr].mean(0); ys=ylog[tr].std(0).clip(1e-8)
 X=np.clip((x-xmu)/xs,-15,15); Y=(ylog-ymu)/ys
 A=np.column_stack([X,np.ones(len(X))])
 R=np.eye(A.shape[1])*.1;R[-1,-1]=0
 ridge=np.linalg.solve(A[tr].T@A[tr]+R,A[tr].T@Y[tr])
 hidden=32
 params=[rng.normal(0,1/np.sqrt(X.shape[1]),(X.shape[1],hidden)),np.zeros(hidden),
   rng.normal(0,1/np.sqrt(hidden),(hidden,Y.shape[1])),np.zeros(Y.shape[1])]
 m=[np.zeros_like(p) for p in params];v=[np.zeros_like(p) for p in params]; step=0
 def pred(X,p):
  return np.tanh(X@p[0]+p[1])@p[2]+p[3]
 best=float("inf");bestp=None;best_epoch=0
 trainids=np.flatnonzero(tr)
 for ep in range(80):
  for ids in np.array_split(rng.permutation(trainids), max(1,math.ceil(len(trainids)/256))):
   I=X[ids]; H=np.tanh(I@params[0]+params[1]); E=(H@params[2]+params[3]-Y[ids])*2/len(ids)
   dh=(E@params[2].T)*(1-H*H)
   gs=[I.T@dh,dh.sum(0),H.T@E,E.sum(0)]
   step+=1
   for i,g in enumerate(gs):
    m[i]=.9*m[i]+.1*g;v[i]=.999*v[i]+.001*g*g
    params[i]-=.002*(m[i]/(1-.9**step))/(np.sqrt(v[i]/(1-.999**step))+1e-8)
  loss=float(np.mean((pred(X[va],params)-Y[va])**2))
  if loss<best:
   best,bestp,best_epoch=loss,[p.copy() for p in params],ep+1
  elif ep+1-best_epoch>=12:break
 def metrics(Z):
  P=Z*ys+ymu
  true=ylog[te,0];p=P[:,0]
  groups={}
  ti=np.flatnonzero(te)
  for jj,i in enumerate(ti):
   row=rows[int(i)]; key=(row.get("branch",""),row["net_id"],row.get("snapshot",""))
   groups.setdefault(key,[]).append(jj)
  regret=[];hit=[]
  for inds in groups.values():
   if len(inds)<2:continue
   best=inds[int(np.argmin(true[inds]))]; chosen=inds[int(np.argmin(p[inds]))]
   regret.append(float(y[ti[chosen],0]-y[ti[best],0]));hit.append(float(np.isclose(true[best],true[chosen])))
  return dict(candidate_groups=len(regret),top1_match=float(np.mean(hit)) if hit else None,mean_exact_regret=float(np.mean(regret)) if regret else None,embedding_mse=float(np.mean((Z-Y[te])**2)),
   symlog_delta_mae=float(np.mean(abs(p-true))),
   sign_accuracy=float(np.mean(np.sign(p)==np.sign(true))))
 scores={"mean":metrics(np.zeros_like(Y[te])),"ridge":metrics(A[te]@ridge),"jepa_style":metrics(pred(X[te],bestp))}
 summary=dict(experiment_status="synthetic_fixture_only" if fixture else "scored_candidate_notes",
  architecture="fixed feedback embedding, learned 32-unit context encoder/predictor",rows=len(rows),features=features,targets=targets,
  train_rows=int(tr.sum()),validation_rows=int(va.sum()),test_rows=int(te.sum()),
  held_out_tiles=testtiles,validation_tiles=valtiles,best_epoch=best_epoch,learned_parameters=sum(p.size for p in bestp),
  metrics=scores,limitations="Proxy predicts evaluator feedback; exact scoring remains mandatory. Full timing/power not inferred.")
 out.mkdir(parents=True,exist_ok=True)
 np.savez(out/"head.npz",W=bestp[0],b=bestp[1],O=bestp[2],c=bestp[3],xmu=xmu,xs=xs,ymu=ymu,ys=ys,ridge=ridge)
 (out/"summary.json").write_text(json.dumps(summary,indent=2)+"\n")
 print(json.dumps(summary,indent=2))
 return summary
if __name__=="__main__":
 p=argparse.ArgumentParser(); p.add_argument("--notes");p.add_argument("--fixture",action="store_true");p.add_argument("--output",required=True)
 a=p.parse_args()
 if bool(a.notes)==a.fixture: p.error("specify exactly one of --notes or --fixture")
 train(make_fixture() if a.fixture else csv_rows(a.notes),pathlib.Path(a.output),a.fixture)

