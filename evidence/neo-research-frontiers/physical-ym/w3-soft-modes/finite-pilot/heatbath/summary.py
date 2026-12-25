# Uncle Ted. Pilot summaries; block intervals descriptive only.
import glob, json, math, statistics, re
def summary(xs):
    return {'mean':statistics.mean(xs),'batch_sd':statistics.stdev(xs) if len(xs)>1 else None,'halfwidth_t9_descriptive':2.262*statistics.stdev(xs)/math.sqrt(len(xs)) if len(xs)>1 else None,'n_batches':len(xs)}
out=[]
for L in (2,4):
  for beta in ('2.3',):
    chains=[]
    for hot in (0,1):
      p=f'run-L{L}-B{beta}-H{hot}.csv'
      rows=[]
      for line in open(p):
        r=line.strip().split(',')
        terms={}
        for c in r[5:]:
          k,n,q,l,v=c.split(':'); terms[k]=(int(n),float(q),float(l),float(v))
        rows.append((float(r[1]),float(r[2]),terms))
      chains.append(rows)
    allrows=sum(chains,[])
    entry={'L':L,'beta':float(beta),'time_extent':4,'spatial_extent':8,'samples_per_chain':len(chains[0]),'plaquette_mean_by_chain':[statistics.mean(r[0] for r in c) for c in chains],'internal_vmf_rejection_sampler_acceptance_by_chain':[c[-1][1] for c in chains],'covariance_strata':{}}
    for k in allrows[0][2]:
      vals=[r[2][k] for r in allrows]
      q,l,v=[statistics.mean(x[j] for x in vals) for j in (1,2,3)]
      batches=[]
      for c in chains:
        for z in range(0,len(c),30):
          b=c[z:z+30]; x=[r[2][k] for r in b]
          a,bl,br=[statistics.mean(y[j] for y in x) for j in (1,2,3)]
          batches.append(a-l*br-v*bl+l*v)
      entry['covariance_strata'][k]={'pairs_per_configuration':vals[0][0],'covariance':q-l*v,**summary(batches)}
    out.append(entry)
print(json.dumps(out,indent=2))

