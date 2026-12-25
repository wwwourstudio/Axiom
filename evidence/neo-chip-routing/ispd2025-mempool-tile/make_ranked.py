# Author: Uncle Ted.
# Builds score-gated A/B variant from the exact repair source.
from pathlib import Path
s=Path('neo_exact_repair.cpp').read_text()
def sub(a,b):
 global s
 assert s.count(a)==1,a
 s=s.replace(a,b)
sub('#include <set>','#include <set>\n#include <cstdint>')
head=r'''
struct Head{
 array<double,21> mu,sd; array<array<double,32>,21> w; array<double,32>b,o;
 array<double,22>ridge; double intercept=0;
 explicit Head(const char* path){
  ifstream in(path);
  for(auto& x:mu)in>>x;for(auto& x:sd)in>>x;
  for(auto& row:w)for(auto& x:row)in>>x;
  for(auto& x:b)in>>x;for(auto& x:o)in>>x;in>>intercept;
  for(auto& x:ridge)in>>x;
  require(bool(in),"invalid learned head weights");
 }
 double predict(array<double,21> x,int arm)const{
  for(int i=0;i<21;i++)x[i]=clamp((x[i]-mu[i])/sd[i],-15.,15.);
  if(arm==2){double y=ridge[21];for(int i=0;i<21;i++)y+=x[i]*ridge[i];return y;}
  auto h=b;
  for(int i=0;i<21;i++)for(int j=0;j<32;j++)h[j]+=x[i]*w[i][j];
  double y=intercept;for(int j=0;j<32;j++)y+=tanh(h[j])*o[j];return y;
 }
};
array<double,21> features(const Exact& exact,const Net& n,const vector<int>& old,const vector<int>& cand,const Exact::Foot& oldf,const Exact::Foot& f,int axis,int tr,int h,int v){
 size_t i=0,j=0;int nchanged=0,overflow=0,zeros=0,l1=0,sum=0,maxd=0,np=0,nn=0,p=0,m=0;
 double demand=0,csum=0,cmin=numeric_limits<double>::max();
 while(i<oldf.size()||j<f.size()){
  int a=min(i<oldf.size()?oldf[i].first:A*L,j<f.size()?f[j].first:A*L),oldd=0,newd=0;
  if(i<oldf.size()&&oldf[i].first==a)oldd=oldf[i++].second;
  if(j<f.size()&&f[j].first==a)newd=f[j++].second;
  int d=newd-oldd;if(!d)continue;
  int full=exact.demand[a]+oldd;double cap2=2*cap[a];
  ++nchanged;demand+=full;maxd=max(maxd,full);csum+=cap2;cmin=min(cmin,cap2);
  overflow+=full>cap2;zeros+=cap2<=.002;l1+=abs(d);sum+=d;
  if(d>0){++np;p+=d;}else{++nn;m+=d;}
 }
 auto vias=[](const vector<int>&r){return count_if(r.begin(),r.end(),[](int e){return e&1;});};
 return {(double)n.span,(double)n.pins.size(),(double)old.size(),(double)cand.size(),(double)vias(old),(double)vias(cand),(double)nchanged,
 demand/max(1,nchanged),(double)maxd,csum/max(1,nchanged),nchanged?cmin:0.,(double)overflow,(double)zeros,
 (double)l1,(double)sum,double(p)/max(1,np),double(m)/max(1,nn),(double)axis,(double)tr,(double)h,(double)v};
}
static uint64_t mix(uint64_t x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
'''
sub('int main(int argc,char** argv)try{',head+r'''
int main(int argc,char** argv)try{
 if(argc==3&&string(argv[1])=="--predict"){
  Head model(argv[2]);array<double,21> x{};
  cout.precision(17);
  while(cin>>x[0]){for(int i=1;i<21;i++)cin>>x[i];require(bool(cin),"bad inference input");cout<<model.predict(x,2)<<' '<<model.predict(x,3)<<'\n';}
  return 0;
 }
''')
sub('require(argc==7,"usage CAP NET ROUTE_IN ROUTE_OUT BUDGET POLICY");','require(argc==9,"usage CAP NET ROUTE_IN ROUTE_OUT NET_VISITS ARM MODEL EXCLUDED_TILES");')
sub('int budget=stoi(argv[5]), policy=stoi(argv[6]);require(budget>0&&policy>=0&&policy<4,"bad policy");','int limit=stoi(argv[5]), arm=stoi(argv[6]);require(limit>0&&arm>=0&&arm<4,"bad arm");\n Head model(argv[7]);ifstream exclusions(argv[8]);set<int> excluded;int tile;while(exclusions>>tile)excluded.insert(tile);require(excluded.size()==15,"expected all note tiles excluded");')
s=s.replace('<<policy','<<arm')
sub('require(abs(start-3094132.627988)<.005,"not exact frozen Mac grade");','require(abs(start-2897577.929449)<.005,"not exact four-branch winner");')
sub('if(nets[i].span>0){','if(nets[i].span>0&&!excluded.count(nets[i].tile)){')
p=s.index('  double rank=gain;')
q=s.index('  if(gain>0)',p)
s=s[:p]+'  double rank=gain;\n'+s[q:]
sub('sort(order.begin(),order.end());int tries=0, accepted=0, visited=0;','sort(order.begin(),order.end());int tries=0, accepted=0, visited=0, pooled=0;uint64_t pool_hash=12345;const int K=8;')
sub('set<vector<int>> seen;','struct Option{double rank;size_t seq;vector<int> route;};\n  vector<Option> options;set<vector<int>> seen;')
s=s.replace('&&tries<budget','')
s=s.replace('if(policy==2||n.span>=12)','if(n.span>=12)').replace('if(policy==2||n.span>=24)','if(n.span>=24)').replace('if(policy==3||n.span>=48)','if(n.span>=48)').replace('   if(policy==1)reverse(lanes.begin(),lanes.end());','').replace('if(policy!=3&&abs(v-h)>(policy==2?5:3))','if(abs(v-h)>3)')
sub('''    ++tries;
    auto f=exact.footprint(cand);
    double cst=exact.delta(f,1);
    if(cst<best-1e-9){best=cst;winner=move(cand);winf=move(f);}''','''    uint64_t identity=mix(idx);
    for(int e:cand)identity=mix(identity^uint64_t(e));
    pool_hash=mix(pool_hash^identity);
    double rank=0;
    if(arm==0)rank=double(mix(identity^71)>>11);
    if(arm==1)rank=cost(cand);
    if(arm>=2)rank=model.predict(features(exact,n,old,cand,oldf,exact.footprint(cand),axis,tr,h,v),arm);
    options.push_back({rank,size_t(pooled++),move(cand)});''')
sub('  n.route=move(winner);oldf=move(winf);validate(n,parent);exact.apply(oldf,1);','''  sort(options.begin(),options.end(),[](const Option& a,const Option& b){return a.rank!=b.rank?a.rank<b.rank:a.seq<b.seq;});
  for(int i=0;i<min(K,(int)options.size());i++){
   ++tries;
   auto& cand=options[i].route;
   Net temporary;temporary.pins=n.pins;temporary.route=cand;validate(temporary,parent);
   auto f=exact.footprint(cand);double cst=exact.delta(f,1);
   if(cst<best-1e-9){best=cst;winner=move(cand);winf=move(f);}
  }
  n.route=move(winner);oldf=move(winf);validate(n,parent);exact.apply(oldf,1);''')
sub('if(visited%500==0||tries==budget)','if(visited%64==0)')
sub('if(tries>=budget)break;','if(visited>=limit)break;')
sub('<<" score="<<finish','<<" pool="<<pooled<<" pool_hash="<<pool_hash<<" score="<<finish')
# The old surrogate needs planar wire counts to be stateful. Integer half-demand
# conservatively supplies wire-equivalent utilization, including via pressure.
sub('direction.resize(L);cap.resize(A*L);layer.resize(L);','direction.resize(L);cap.resize(A*L);layer.resize(L);used.resize(A*L);')
sub('    if(arm==1)rank=cost(cand);','''    if(arm==1){
     for(int e:cand)if(e&1)rank+=.65;else{
      int a=e/2;double u=exact.demand[a]/2.,b=cap[a];
      if(b<.001)rank+=250+22*u*u;else{
       double v=max(0.,u+1-b),ov=max(0.,u-b);
       rank+=1+.15*(u+1)/b+3*(v*v-ov*ov);
      }
     }
    }''')
Path('neo_ranked_ab.cpp').write_text(s)
