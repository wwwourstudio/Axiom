// Author: Uncle Ted.
// Frozen, untrained one-shot router for an ISPD global routing graph.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
struct Pin { int x,y,z; bool operator==(const Pin&) const = default; };
struct Net { string name; int id,width; vector<Pin> pins; vector<int> route; };
struct Design {
  int nx,ny,nz,x0,y0,dx,dy;
  vector<int> h,v,width,spacing,capacity,used;
  vector<Net> nets;
  int edge(int x,int y,int z,int a) const { return 3*((z*ny+y)*nx+x)+a; }
  Pin node(int n) const { return {n%nx,(n/nx)%ny,n/nx/ny}; }
  void read(istream& in) {
    string s;
    in>>s>>nx>>ny>>nz;
    if(s!="grid" || nx<1 || ny<1 || nz<2) throw runtime_error("bad grid");
    auto field=[&](vector<int>& f){ in>>s>>s; f.resize(nz); for(auto& n:f) in>>n; };
    field(v); field(h); field(width); field(spacing); vector<int> via; field(via);
    in>>x0>>y0>>dx>>dy>>s>>s;
    int count; in>>count;
    nets.reserve(count);
    for(int i=0;i<count;i++){
      Net n; int np;
      in>>n.name>>n.id>>np>>n.width;
      for(int j=0;j<np;j++){
        Pin p; in>>p.x>>p.y>>p.z; p={(p.x-x0)/dx,(p.y-y0)/dy,p.z-1};
        if(p.x<0 || p.x>=nx || p.y<0 || p.y>=ny || p.z<0 || p.z>=nz)
          throw runtime_error("pin outside grid");
        n.pins.push_back(p);
      }
      nets.push_back(move(n));
    }
    capacity.resize(nx*ny*nz*3);
    used.resize(capacity.size());
    for(int z=0;z<nz;z++) for(int y=0;y<ny;y++) for(int x=0;x<nx;x++){
      capacity[edge(x,y,z,0)] = x+1<nx?h[z]:0;
      capacity[edge(x,y,z,1)] = y+1<ny?v[z]:0;
    }
    int blocks; in>>blocks;
    for(int i=0;i<blocks;i++){
      Pin a,b; int c;
      in>>a.x>>a.y>>a.z>>b.x>>b.y>>b.z>>c;
      if(a.z!=b.z || abs(a.x-b.x)+abs(a.y-b.y)!=1)
        throw runtime_error("nonplanar capacity adjustment");
      capacity.at(edge(min(a.x,b.x),min(a.y,b.y),a.z-1,a.x==b.x?1:0))=c;
    }
    if(!in) throw runtime_error("bad input");
  }
  vector<int> trunk(const Net& n,int hLayer,int vLayer,bool transpose,int track) const {
    vector<int> es;
    if(n.pins.empty() || all_of(n.pins.begin(),n.pins.end(),[&](Pin p){return p==n.pins.front();})) return es;
    int trunkLayer = transpose ? vLayer : hLayer;
    int ribLayer = transpose ? hLayer : vLayer;
    if(n.pins.front().x==n.pins.back().x && n.pins.front().y==n.pins.back().y &&
       all_of(n.pins.begin(),n.pins.end(),[&](Pin p){return p.x==n.pins.front().x && p.y==n.pins.front().y;})){
      auto p=n.pins.front(); int lo=p.z,hi=p.z;
      for(auto q:n.pins){lo=min(lo,q.z); hi=max(hi,q.z);}
      for(int z=lo;z<hi;z++) es.push_back(edge(p.x,p.y,z,2));
      return es;
    }
    map<int,vector<Pin>> groups;
    for(auto p:n.pins) groups[transpose?p.y:p.x].push_back(p);
    auto e=[&](int u,int t,int z,int axis){return transpose?edge(t,u,z,axis):edge(u,t,z,axis);};
    auto via=[&](int u,int t,int a,int b){for(int z=min(a,b);z<max(a,b);z++) es.push_back(e(u,t,z,2));};
    int loU=groups.begin()->first,hiU=groups.rbegin()->first;
    if(loU==hiU) {
      auto& g=groups.begin()->second; int lo=numeric_limits<int>::max(),hi=-1;
      for(auto p:g){int t=transpose?p.x:p.y; lo=min(lo,t);hi=max(hi,t);via(loU,t,p.z,ribLayer);}
      for(int t=lo;t<hi;t++) es.push_back(e(loU,t,ribLayer,transpose?0:1));
    } else {
      for(int u=loU;u<hiU;u++) es.push_back(e(u,track,trunkLayer,transpose?1:0));
      for(auto& [u,g]:groups){
        int lo=track,hi=track;
        for(auto p:g){
          int t=transpose?p.x:p.y; lo=min(lo,t);hi=max(hi,t);
          via(u,t,p.z,t==track?trunkLayer:ribLayer);
        }
        if(lo!=hi) via(u,track,trunkLayer,ribLayer);
        for(int t=lo;t<hi;t++) es.push_back(e(u,t,ribLayer,transpose?0:1));
      }
    }
    sort(es.begin(),es.end()); es.erase(unique(es.begin(),es.end()),es.end());
    return es;
  }
  void add(const Net& n, const vector<int>& es,int sign){
    for(auto e:es) if(e%3!=2) used[e]+=sign*(max(n.width,width[node(e/3).z])+spacing[node(e/3).z]);
  }
  array<long long,3> score() const {
    array<long long,3> out{};
    for(unsigned e=0;e<used.size();e++){
      long long delta=max(0,used[e]-capacity[e]);
      out[0]+=delta; out[1]=max(out[1],delta);
    }
    for(auto& n:nets) out[2]+=n.route.size();
    return out;
  }
  void write(ostream& out) const {
    for(auto& n:nets){
      if(n.route.empty()) continue;
      out<<n.name<<' '<<n.id<<' '<<n.route.size()<<'\n';
      auto pos=[&](Pin p){out<<'('<<x0+p.x*dx+dx/2<<','<<y0+p.y*dy+dy/2<<','<<p.z+1<<')';};
      for(int e:n.route){
        auto p=node(e/3),q=p; if(e%3==0)q.x++;else if(e%3==1)q.y++;else q.z++;
        pos(p);out<<'-';pos(q);out<<'\n';
      }
      out<<"!\n";
    }
  }
};
int main(int argc,char**argv){
  if(argc!=3){cerr<<"Usage: ./neo_route benchmark.gr routes.txt\n";return 2;}
  ifstream in(argv[1]); Design d; d.read(in);
  for(auto& n:d.nets){
    vector<int> ys; for(auto p:n.pins)ys.push_back(p.y);
    auto mid=ys.begin()+ys.size()/2;
    nth_element(ys.begin(),mid,ys.end());
    n.route=d.trunk(n,2,3,false,ys.empty()?0:*mid);
    d.add(n,n.route,1);
  }
  auto [total,peak,wl]=d.score();
  cerr<<"nets="<<d.nets.size()<<" total_overflow="<<total<<" max_overflow="<<peak<<" wirelength="<<wl<<"\n";
  ofstream out(argv[2]); d.write(out); if(!out) return 3;
}
