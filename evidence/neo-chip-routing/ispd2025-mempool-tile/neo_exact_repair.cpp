// Author: Uncle Ted.
// Sparse exact organizer overflow scoring, preserving frozen incumbent.
#define main frozen_cli
#include "neo_cpu.cpp"
#undef main
#include <numeric>
#include <set>
struct Exact {
 vector<int> demand;
 vector<double> scale;
 array<double,4096> e25{},e75{};
 Exact():demand(A*L),scale(A*L){
  for(int i=0;i<A*L;i++)scale[i]=cap[i]>.001?5*exp(-.5*cap[i]):0;
  for(int i=0;i<4096;i++){e25[i]=i<2800?exp(.25*i):0;e75[i]=i<900?5*exp(.75*i):0;}
 }
 double score(int a,int u)const{
  require(u>=0,"negative capacity demand");
  if(scale[a])return u<2800?scale[a]*e25[u]:5*exp(.25*u-.5*cap[a]);
  return u==0?0:u<900?e75[u]:5*exp(.75*u);
 }
 double sum()const{double s=0;for(int z=1;z<L;z++)for(int x=0;x<W;x++)for(int y=0;y<H;y++){int a=id({z,x,y});s+=score(a,demand[a]);}return s;}
 using Foot=vector<pair<int,int>>;
 Foot footprint(const vector<int>& route)const{
  vector<int> wireNodes;Foot f;wireNodes.reserve(route.size()*2);f.reserve(route.size());
  for(int e:route)if((e&1)==0){
   int a=e/2;f.emplace_back(a,2);wireNodes.push_back(a);wireNodes.push_back(a+(direction[point(a).z]?W:1));
  }
  normal(wireNodes);
  for(int e:route)if(e&1){
   int a=e/2;P p=point(a);
   if(!p.z||binary_search(wireNodes.begin(),wireNodes.end(),a))continue;
   bool vert=direction[p.z];
   int x=vert?p.y:p.x, hi=vert?H:W, step=vert?W:1;
   if(x>0)f.emplace_back(a-step,x+1==hi?2:1);
   if(x+1<hi)f.emplace_back(a,x==0?2:1);
  }
  sort(f.begin(),f.end());size_t m=0;
  for(auto p:f)if(m&&f[m-1].first==p.first)f[m-1].second+=p.second;else f[m++]=p;
  f.resize(m);return f;
 }
 void apply(const Foot& f,int s){for(auto [a,u]:f)demand[a]+=u*s;}
 double delta(const Foot& f,int s)const{
  double c=0;
  for(auto [a,u]:f)c+=score(a,demand[a]+s*u)-score(a,demand[a]);
  return c;
 }
};
int main(int argc,char** argv)try{
 require(argc==7,"usage CAP NET ROUTE_IN ROUTE_OUT BUDGET POLICY");
 ifstream c(argv[1]),ns(argv[2]),rs(argv[3]);ofstream dest(argv[4]);require(c&&ns&&rs&&dest,"bad input/output");
 int budget=stoi(argv[5]), policy=stoi(argv[6]);require(budget>0&&policy>=0&&policy<4,"bad policy");
 c>>L>>W>>H;require(L==10&&W==428&&H==428,"unexpected graph dimensions");A=W*H;
 string line;getline(c,line);getline(c,line);
 for(int i=0;i<W+H-2;i++){int w;c>>w;require(w==4200,"unexpected spacing");}
 direction.resize(L);cap.resize(A*L);layer.resize(L);
 for(int z=0;z<L;z++){
  float mln;c>>layer[z]>>direction[z]>>mln;require(direction[z]==z%2,"bad direction");
  for(int i=0;i<A;i++)c>>cap[z*A+i];
 }require(bool(c),"bad cap parse");
 auto nets=readNets(ns);require(nets.size()==136120,"unexpected net count");
 Exact exact;vector<int> parent(A*L,-1);
 vector<Exact::Foot> footprints;footprints.reserve(nets.size());int record=0;
 for(auto& net:nets){
  require(bool(getline(rs,line))&&line==net.name,"unknown/out-of-order net");
  require(bool(getline(rs,line))&&line=="(","missing opening");
  while(getline(rs,line)&&line!=")"){
   int x,y,z,x2,y2,z2;require(sscanf(line.c_str(),"%d %d metal%d %d %d metal%d",&x,&y,&z,&x2,&y2,&z2)==6,"bad route segment");
   require(x%4200==2100&&y%4200==2100&&x2%4200==2100&&y2%4200==2100,"not GCell center");
   P a{z-1,x/4200,y/4200},b{z2-1,x2/4200,y2/4200};
   require(a.z>=0&&a.z<L&&b.z>=0&&b.z<L&&a.x>=0&&a.x<W&&b.x>=0&&b.x<W&&a.y>=0&&a.y<H&&b.y>=0&&b.y<H,"out of bounds");
   step(net.route,a,b);
  }
  require(line==")","missing closing");normal(net.route);validate(net,parent);
  footprints.push_back(exact.footprint(net.route));exact.apply(footprints.back(),1);++record;
 }
 require(!getline(rs,line),"extra route records");
 double start=exact.sum();
 cerr.setf(ios::fixed);cerr.precision(8);
 cerr<<"policy="<<policy<<" inherited_full_nets="<<record<<" exact_start="<<start<<'\n';
 require(abs(start-3094132.627988)<.005,"not exact frozen Mac grade");
 vector<pair<double,int>> order;order.reserve(nets.size());
 for(int i=0;i<int(nets.size());i++)if(nets[i].span>0){
  auto &f=footprints[i];double gain=-exact.delta(f,-1);
  double rank=gain;
  if(policy==1)rank=gain/sqrt(1.+nets[i].route.size());
  if(policy==2)rank=gain*sqrt(1.+nets[i].span);
  if(policy==3)rank=gain/(1.+.3*abs(nets[i].tile%10-5));
  if(gain>0)order.emplace_back(-rank,i);
 }
 sort(order.begin(),order.end());int tries=0, accepted=0, visited=0;
 for(auto [rank,idx]:order){
  (void)rank;auto& n=nets[idx];auto& oldf=footprints[idx];auto old=n.route;
  double oldCost=-exact.delta(oldf,-1);exact.apply(oldf,-1);
  vector<int> winner=n.route; auto winf=oldf;double best=oldCost;
  set<vector<int>> seen;
  for(int axis=0;axis<2&&tries<budget;axis++){
   vector<int> tracks;for(auto& p:n.pins)tracks.push_back(axis?p[0].x:p[0].y);sort(tracks.begin(),tracks.end());
   int mid=tracks[tracks.size()/2],extent=axis?W:H;
   vector<int> lanes{mid,tracks.front(),tracks.back(),mid-1,mid+1,mid-3,mid+3};
   if(policy==2||n.span>=12){lanes.push_back(mid-6);lanes.push_back(mid+6);}
   if(policy==2||n.span>=24){lanes.push_back(mid-12);lanes.push_back(mid+12);}
   if(policy==3||n.span>=48){lanes.push_back(mid-24);lanes.push_back(mid+24);}
   normal(lanes);
   if(policy==1)reverse(lanes.begin(),lanes.end());
   for(int tr:lanes)if(tr>=0&&tr<extent)for(int v=1;v<L&&tries<budget;v+=2)for(int h=2;h<L&&tries<budget;h+=2){
    if(policy!=3&&abs(v-h)>(policy==2?5:3))continue;
    auto cand=build(n,axis,tr,axis?v:h,axis?h:v);
    if(cand.empty()||cand==old||!seen.insert(cand).second)continue;
    ++tries;
    auto f=exact.footprint(cand);
    double cst=exact.delta(f,1);
    if(cst<best-1e-9){best=cst;winner=move(cand);winf=move(f);}
   }
  }
  n.route=move(winner);oldf=move(winf);validate(n,parent);exact.apply(oldf,1);
  if(best<oldCost-1e-9)++accepted;
  ++visited;
  if(visited%500==0||tries==budget)cerr<<"p="<<policy<<" visited="<<visited<<" proposals="<<tries<<" accepted="<<accepted<<" global="<<exact.sum()<<'\n';
  if(tries>=budget)break;
 }
 double finish=exact.sum();require(finish<=start+1e-8,"native objective worsened");
 for(const auto& n:nets){
  dest<<n.name<<"\n(\n";
  for(int e:n.route){
   P a=point(e/2),b=point(e/2+((e&1)?A:direction[a.z]?W:1));
   dest<<4200*a.x+2100<<' '<<4200*a.y+2100<<' '<<layer[a.z]<<' '<<4200*b.x+2100<<' '<<4200*b.y+2100<<' '<<layer[b.z]<<'\n';
  }dest<<")\n";
 }
 dest.flush();require(bool(dest),"route write");
 cerr<<"DONE policy="<<policy<<" visits="<<visited<<" proposals="<<tries<<" accepted="<<accepted<<" score="<<finish<<" independent_connectivity_errors=0\n";
 return 0;
}catch(const exception& x){cerr<<x.what()<<'\n';return 2;}
