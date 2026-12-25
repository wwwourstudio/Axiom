# Author: Uncle Ted.
# Usage: python audit_topk.py candidates-100k.csv head.npz
import sys,pathlib,numpy as np,json
p=pathlib.Path(sys.argv[1]); checkpoint=pathlib.Path(sys.argv[2])
import train
rows=train.csv_rows(p);x,y,tr,va,te,features,*_=train.dataset(rows)
M=np.load(checkpoint);X=np.clip((x-M["xmu"])/M["xs"],-15,15);A=np.column_stack((X,np.ones(len(X))));idx=np.flatnonzero(te);pred=(np.tanh(X[te]@M["W"]+M["b"])@M["O"]+M["c"])[:,0];ridge=(A[te]@M["ridge"])[:,0];gs={}
F={k:x[te,i] for i,k in enumerate(features)}
heur=(F["new_edges"]-F["old_edges"])+.65*(F["new_vias"]-F["old_vias"])+np.maximum(0,F["pre_demand_mean"]/2-F["pre_capacity_mean"])*F["delta_demand_sum"]
for j,i in enumerate(idx):
 r=rows[i];gs.setdefault((r["branch"],r["net_id"],r["snapshot"]),[]).append(j)
re={}; matches={}
for k in [1,5,10,20,50]:
 for n in ["mlp","ridge","aggregate_heuristic"]:re[n,k]=[];matches[n,k]=[]
for ids in gs.values():
 if len(ids)<2:continue
 true=y[idx[ids],0];best=true.min()
 for n,pp in [("mlp",pred),("ridge",ridge),("aggregate_heuristic",heur)]:
  order=np.argsort(pp[ids],kind="stable")
  for k in [1,5,10,20,50]:
   a=float(true[order[:k]].min()-best);re[n,k].append(a);matches[n,k].append(float(a<1e-9))
print(json.dumps({"unique_nets_by_split":[len({rows[i]["net_id"] for i in np.flatnonzero(s)}) for s in [tr,va,te]],"groups":len(re["mlp",1]),"heuristic":"aggregate proxy only, not exact existing router baseline","metrics":[dict(method=n,k=k,mean_regret=float(np.mean(v)),median_regret=float(np.median(v)),best_retained=int(sum(matches[n,k]))) for (n,k),v in re.items()]},indent=2))
