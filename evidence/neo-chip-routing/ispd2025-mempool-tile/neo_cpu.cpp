// Author: Uncle Ted.
// Frozen blank-grid transfer baseline: greedy congestion-respecting median trunks.
#include <algorithm>
#include <array>
#include <cmath>
#include <fstream>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
struct P { int z,x,y; };
struct Net { string name; vector<vector<P>> pins; int span=0, tile=0; vector<int> route; };
int W,H,L,A;
vector<int> direction;
vector<string> layer;
vector<float> cap;
vector<int> used;
int id(P p){return p.z*A+p.y*W+p.x;}
P point(int n){return {n/A,n%W,n%A/W};}
void require(bool b,const char* s){if(!b)throw runtime_error(s);}
void step(vector<int>&v,P a,P b){
 if(a.z!=b.z){require(a.x==b.x&&a.y==b.y,"bad via");for(int z=min(a.z,b.z);z<max(a.z,b.z);z++)v.push_back(2*id({z,a.x,a.y})+1);}
 else if(a.x!=b.x){require(a.y==b.y&&a.z>0&&direction[a.z]==0,"bad horizontal");for(int x=min(a.x,b.x);x<max(a.x,b.x);x++)v.push_back(2*id({a.z,x,a.y}));}
 else if(a.y!=b.y){require(a.z>0&&direction[a.z]==1,"bad vertical");for(int y=min(a.y,b.y);y<max(a.y,b.y);y++)v.push_back(2*id({a.z,a.x,y}));}
}
void normal(vector<int>&v){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}
vector<Net> readNets(istream &in){
 vector<Net> n; string name,buf; 
 while(getline(in,name)){
  name.erase(name.find_last_not_of(" \t\r\n")+1);
  if(name.empty())continue;
  require(bool(getline(in,buf))&&buf[0]=='(',"missing net (");
  Net net;net.name=name;bool close=false;
  while(getline(in,buf)){
   if(buf[0]==')'){close=true;break;}
   size_t k=buf.find("[(");
   require(k!=string::npos,"missing pin alternatives");
   vector<P> pin;
   while((k=buf.find('(',k))!=string::npos){
    P p;require(sscanf(buf.c_str()+k,"(%d, %d, %d)",&p.z,&p.x,&p.y)==3,"bad pin tuple");
    require(p.z>=0&&p.z<L&&p.x>=0&&p.x<W&&p.y>=0&&p.y<H,"pin bounds");
    pin.push_back(p);++k;
   }
   require(!pin.empty(),"empty pin");net.pins.push_back(move(pin));
  }
  require(close&&!net.pins.empty(),"bad net termination");
  int xmin=W,xmax=0,ymin=H,ymax=0;
  for(const auto& pin:net.pins){auto p=pin[0];xmin=min(xmin,p.x);xmax=max(xmax,p.x);ymin=min(ymin,p.y);ymax=max(ymax,p.y);}
  net.span=xmax-xmin+ymax-ymin;net.tile=((xmin+xmax)*5/W)+10*((ymin+ymax)*5/H);
  n.push_back(move(net));
 }
 return n;
}
double cost(const vector<int>&r){
 double c=0;
 for(int e:r){
  if(e&1){c+=.65;continue;}
  int u=used[e/2]; double b=cap[e/2];
  if(b<.001)c+=250+22*u*u;else{
   double v=max(0.,u+1-b), old=max(0.,u-b);
   c+=1+.15*(u+1)/b+3*(v*v-old*old);
  }
 }
 return c;
}
vector<int> build(const Net& n,bool axis,int tr,int z0,int z1){
 vector<int> r; int lo=numeric_limits<int>::max(),hi=-1;
 for(const auto& pin:n.pins){
  const P* selected=&pin.front();int best=numeric_limits<int>::max();
  for(const P& p:pin){
   int d=3*abs((axis?p.x:p.y)-tr)+abs(p.z-z1);
   if(d<best){best=d;selected=&p;}
  }
  P p=*selected,a{z1,p.x,p.y},b{z1,axis?tr:p.x,axis?p.y:tr},c{z0,b.x,b.y};
  int s=axis?b.y:b.x;
  lo=min(lo,s);hi=max(hi,s);
  if(a.x!=b.x||a.y!=b.y){step(r,p,a);step(r,a,b);step(r,b,c);}
  else step(r,p,c);
 }
 step(r,{z0,axis?tr:lo,axis?lo:tr},{z0,axis?tr:hi,axis?hi:tr});
 normal(r);
 return r;
}
vector<int> route(const Net& n){
 if(n.pins.size()==1)return {};
 for(P p:n.pins[0]){
  if(all_of(n.pins.begin()+1,n.pins.end(),[&](const auto& pin){return any_of(pin.begin(),pin.end(),[&](P q){return id(p)==id(q);});})){
   // Native checker needs a marked point for multi-pin zero-span nets.
   vector<int> r;step(r,p,{p.z==L-1?p.z-1:p.z+1,p.x,p.y});return r;
  }
 }
 vector<int> retained;double score=numeric_limits<double>::infinity();
 for(int axis=0;axis<2;axis++){
  vector<int> tracks;for(const auto& pin:n.pins)tracks.push_back(axis?pin[0].x:pin[0].y);
  sort(tracks.begin(),tracks.end());
  int mid=tracks[tracks.size()/2],extent=axis?W:H;
  vector<int> lanes{mid,tracks.front(),tracks.back(),mid-1,mid+1};
  if(n.span>=12){lanes.push_back(mid-4);lanes.push_back(mid+4);}
  if(n.span>=32){lanes.push_back(mid-12);lanes.push_back(mid+12);}
  normal(lanes);
  for(int tr:lanes)if(tr>=0&&tr<extent)for(int z=1;z+1<L;z+=2){
   int vertical=z,horizontal=z+1;
   auto candidate=build(n,axis,tr,axis?vertical:horizontal,axis?horizontal:vertical);
   double c=cost(candidate);
   if(c<score){score=c;retained=move(candidate);}
  }
 }
 require(!retained.empty(),"failed full-route candidate");
 return retained;
}
void validate(const Net& n,vector<int>& parent){
 if(n.route.empty()){require(n.pins.size()==1,"empty multi-pin route");return;}
 vector<int> touched;
 auto touch=[&](int a){if(parent[a]<0){parent[a]=a;touched.push_back(a);}};
 auto find=[&](int a){while(a!=parent[a]){parent[a]=parent[parent[a]];a=parent[a];}return a;};
 for(int e:n.route){
  int a=e/2, b=a+((e&1)?A:(direction[point(a).z]?W:1));
  touch(a);touch(b);parent[find(a)]=find(b);
 }
 int r=find(touched[0]);
 for(int a:touched)require(find(a)==r,"disconnected segment");
 for(auto& pin:n.pins)require(any_of(pin.begin(),pin.end(),[&](P p){int a=id(p);return parent[a]>=0&&find(a)==r;}),"uncovered pin");
 for(int a:touched)parent[a]=-1;
}
int main(int argc,char**argv)try{
 require(argc==4,"usage: neo_cpu CAP NET ROUTE");
 ifstream c(argv[1]), n(argv[2]);ofstream f(argv[3]);
 require(bool(c)&&bool(n)&&bool(f),"input/output open");
 c>>L>>W>>H;require(bool(c)&&L==10&&W==428&&H==428,"unexpected visible MemPool dimensions");A=W*H;
 string line;getline(c,line);getline(c,line);
 for(int j=0;j<W+H-2;j++){int spacing;c>>spacing;require(spacing==4200,"unexpected spacing");}
 direction.resize(L);layer.resize(L);cap.resize(A*L);used.resize(A*L);
 for(int z=0;z<L;z++){
  float minlen;c>>layer[z]>>direction[z]>>minlen;require(direction[z]==z%2,"unexpected layer direction");
  for(int i=0;i<A;i++)c>>cap[z*A+i];
 }
 require(bool(c),"capacity parse failed");auto nets=readNets(n);require(nets.size()==136120,"net count mismatch");
 array<vector<int>,100> bins;
 for(int i=0;i<int(nets.size());i++)bins[nets[i].tile].push_back(i);
 for(auto& b:bins)stable_sort(b.begin(),b.end(),[&](int a,int b){return nets[a].span>nets[b].span;});
 size_t done=0;vector<int> parent(A*L,-1);long long vias=0,wires=0;
 for(size_t round=0;done<nets.size();round++)for(const auto& bucket:bins)if(round<bucket.size()){
  auto& net=nets[bucket[round]];net.route=route(net);validate(net,parent);
  for(int e:net.route)if(e&1)++vias;else{++wires;++used[e/2];}
  if(++done%20000==0)cerr<<"routed "<<done<<"/"<<nets.size()<<'\n';
 }
 for(const auto& net:nets){
  f<<net.name<<"\n(\n";
  for(int e:net.route){
   P a=point(e/2),b=point(e/2+((e&1)?A:direction[a.z]?W:1));
   f<<4200*a.x+2100<<' '<<4200*a.y+2100<<' '<<layer[a.z]<<' '<<4200*b.x+2100<<' '<<4200*b.y+2100<<' '<<layer[b.z]<<'\n';
  }
  f<<")\n";
 }
 f.flush();require(bool(f),"route write");
 cout<<"nets="<<done<<" independent_connectivity_errors=0 wire_unit_edges="<<wires<<" vias="<<vias<<'\n';
 return 0;
}catch(const exception& x){cerr<<x.what()<<'\n';return 2;}
