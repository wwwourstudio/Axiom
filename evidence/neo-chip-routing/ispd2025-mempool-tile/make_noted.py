# Author: Uncle Ted.
# This transformation adds logging and independent per-candidate validation without changing the decision policy.
from pathlib import Path
s=Path('neo_exact_repair.cpp').read_text()
def sub(a,b):
 global s
 assert s.count(a)==1,a
 s=s.replace(a,b)
sub('#include <set>','#include <set>\n#include <sstream>\n#include <iomanip>')
sub('require(argc==7,"usage CAP NET ROUTE_IN ROUTE_OUT BUDGET POLICY");','require(argc==8,"usage CAP NET ROUTE_IN ROUTE_OUT BUDGET POLICY NOTES_CSV");\n ofstream notes(argv[7]);require(bool(notes),"notes open");\n notes<<"branch,net_id,tile,snapshot,candidate,span,pin_count,old_edges,new_edges,old_vias,new_vias,changed_edge_count,pre_demand_mean,pre_demand_max,pre_capacity_mean,pre_capacity_min,pre_overflow_count,zero_capacity_count,delta_demand_l1,delta_demand_sum,mean_positive_demand_delta,mean_negative_demand_delta,axis,track,h_layer,v_layer,exact_delta_overflow,verified_connected,accepted\\n";')
sub('set<vector<int>> seen;','set<vector<int>> seen;\n  vector<pair<int,string>> rows;int chosen=-1;')
sub('double cst=exact.delta(f,1);','''double cst=exact.delta(f,1);
    Net temporary; temporary.pins=n.pins; temporary.route=cand; validate(temporary,parent);
    size_t i=0,j=0; int nchanged=0, overflow=0, zeros=0, l1=0, sum=0, maxd=0, np=0,nn=0,p=0,m=0;
    double demand=0, csum=0, cmin=numeric_limits<double>::max();
    while(i<oldf.size()||j<f.size()){
     int a=min(i<oldf.size()?oldf[i].first:A*L,j<f.size()?f[j].first:A*L);
     int oldd=0,newd=0;
     if(i<oldf.size()&&oldf[i].first==a)oldd=oldf[i++].second;
     if(j<f.size()&&f[j].first==a)newd=f[j++].second;
     int d=newd-oldd; if(!d)continue;
     int full=exact.demand[a]+oldd; double cap2=2*cap[a];
     ++nchanged; demand+=full; maxd=max(maxd,full); csum+=cap2; cmin=min(cmin,cap2);
     overflow+=full>cap2; zeros+=cap2<=.002; l1+=abs(d); sum+=d;
     if(d>0){++np;p+=d;}else{++nn;m+=d;}
    }
    auto vias=[](const vector<int>&r){return count_if(r.begin(),r.end(),[](int e){return e&1;});};
    ostringstream row;row<<setprecision(12)<<policy<<','<<idx<<','<<n.tile<<','<<visited<<','<<tries<<','<<n.span<<','<<n.pins.size()<<','<<old.size()<<','<<cand.size()<<','<<vias(old)<<','<<vias(cand)<<','<<nchanged<<','<<demand/max(1,nchanged)<<','<<maxd<<','<<csum/max(1,nchanged)<<','<<(nchanged?cmin:0)<<','<<overflow<<','<<zeros<<','<<l1<<','<<sum<<','<<double(p)/max(1,np)<<','<<double(m)/max(1,nn)<<','<<axis<<','<<tr<<','<<h<<','<<v<<','<<cst-oldCost<<",1,";
    rows.emplace_back(tries,row.str());''')
sub('if(cst<best-1e-9){best=cst;winner=move(cand);winf=move(f);}','if(cst<best-1e-9){best=cst;winner=move(cand);winf=move(f);chosen=tries;}')
sub('if(best<oldCost-1e-9)++accepted;','if(best<oldCost-1e-9)++accepted;\n  for(auto& row:rows)notes<<row.second<<(row.first==chosen)<<\'\\n\';')
sub('dest.flush();require(bool(dest),"route write");','dest.flush();notes.flush();require(bool(dest)&&bool(notes),"route or notes write");')
Path('neo_exact_repair_noted.cpp').write_text(s)
