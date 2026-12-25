// Author: Uncle Ted.
// Second-round local detours over the exact verified round-one placement and route.
#define main frozen_router_cli
#include "neo_route.cpp"
#undef main
#include <cstdio>
#include <numeric>
#include <random>
#include <sstream>

struct Scorer {
  Design& d;
  vector<int> hist;
  long long total=0;
  int peak=0;
  explicit Scorer(Design& design) : d(design),hist(1,0) {
    for(size_t e=0;e<d.used.size();e++) if(e%3!=2){
      int o=overflow(e);
      count(o,1); total+=o; peak=max(peak,o);
    }
  }
  int overflow(int e) const { return max(0,d.used[e]-d.capacity[e]); }
  void count(int o,int delta){
    if((size_t)o>=hist.size()) hist.resize(o+1);
    hist[o]+=delta;
  }
  int demand(const Net& n,int e) const {
    int z=d.node(e/3).z;
    return max(n.width,d.width[z])+d.spacing[z];
  }
  void apply(const Net& n,const vector<int>& route,int sign){
    for(int e:route) if(e%3!=2){
      int old=overflow(e);
      d.used[e]+=sign*demand(n,e);
      int now=overflow(e);
      if(old!=now){count(old,-1); count(now,1); total+=now-old;peak=max(peak,now);}
    }
    while(peak>0 && !hist[peak]) --peak;
  }
  array<long long,3> projected(const Net& n,const vector<int>& route) const {
    array<long long,3> out{total,peak,(long long)route.size()};
    for(int e:route) if(e%3!=2){
      const int before=overflow(e);
      const int after=max(0,d.used[e]+demand(n,e)-d.capacity[e]);
      out[0]+=after-before; out[1]=max(out[1],(long long)after);
    }
    return out;
  }
  bool overflowed(const Net& n) const {
    return any_of(n.route.begin(),n.route.end(),[&](int e){return e%3!=2 && overflow(e)>0;});
  }
};

// An independent union-find connectivity check over the result edge list.
// Covers all nets, including >1000-pin nets skipped by eval2008.pl's pin test.
int disconnected(const Design& d){
  vector<int> prev(d.nx*d.ny*d.nz,-1), touched;
  auto root=[&](int a){while(prev[a]!=a){prev[a]=prev[prev[a]];a=prev[a];}return a;};
  auto touch=[&](int a){if(prev[a]==-1){prev[a]=a;touched.push_back(a);}};
  const array<int,3> stride{1,d.nx,d.nx*d.ny};
  int errors=0;
  for(auto& n:d.nets){
    for(int e:n.route){
      int a=e/3,b=a+stride[e%3];
      touch(a);touch(b);prev[root(a)]=root(b);
    }
    int representative=-1; bool bad=false;
    for(auto p:n.pins){
      int a=d.edge(p.x,p.y,p.z,0)/3;touch(a);
      if(representative==-1)representative=root(a);
      if(root(a)!=representative) bad=true;
    }
    for(int a:touched){if(root(a)!=representative) bad=true;}
    for(int a:touched)prev[a]=-1;
    touched.clear();
    errors+=bad;
  }
  return errors;
}

void read_routes(Design& d,istream& in){
  map<string,int> byName;
  for(unsigned i=0;i<d.nets.size();i++) byName.emplace(d.nets[i].name,i);
  vector<bool> loaded(d.nets.size());
  string name,line,end;
  int id, size;
  while(in>>name>>id>>size){
    auto idx=byName.at(name); auto& n=d.nets[idx];
    if(loaded[idx] || id!=n.id || size<=0) throw runtime_error("bad incumbent route header");
    loaded[idx]=true;
    getline(in,line);
    for(int i=0;i<size;i++){
      getline(in,line);Pin p,q;
      if(sscanf(line.c_str(),"(%d,%d,%d)-(%d,%d,%d)",&p.x,&p.y,&p.z,&q.x,&q.y,&q.z)!=6)
        throw runtime_error("bad incumbent route segment");
      auto decode=[&](Pin a){
        a={(a.x-d.x0)/d.dx,(a.y-d.y0)/d.dy,a.z-1};
        if(a.x<0||a.x>=d.nx||a.y<0||a.y>=d.ny||a.z<0||a.z>=d.nz)
          throw runtime_error("incumbent endpoint out of bounds");
        return a;
      };
      p=decode(p);q=decode(q);
      int x=q.x-p.x,y=q.y-p.y,z=q.z-p.z;
      if(x+y+z!=1 || min({x,y,z})<0) throw runtime_error("expected forward unit edge");
      n.route.push_back(d.edge(p.x,p.y,p.z,x?0:y?1:2));
    }
    in>>end;if(end!="!") throw runtime_error("bad incumbent route terminator");
    if(!is_sorted(n.route.begin(),n.route.end()) || adjacent_find(n.route.begin(),n.route.end())!=n.route.end())
      throw runtime_error("incumbent route edges must be strictly ordered");
    d.add(n,n.route,1);
  }
  if(!in.eof()) throw runtime_error("incumbent route parse error");
}

vector<int> detour(const Design& d,const Net& n,int edge,int newlayer,int orthLayer,int shift){
  const auto a=d.node(edge/3); const bool x=edge%3==0;
  auto b=a;if(x)b.x++;else b.y++;
  auto c=a,e=b;
  if(x)c.y+=shift,e.y+=shift;
  else c.x+=shift,e.x+=shift;
  if(c.x<0||c.y<0||e.x>=d.nx||e.y>=d.ny) return {};
  if(shift==0 && newlayer==a.z) return {};
  vector<int> inserted;
  auto via=[&](Pin p,int from,int to){
    for(int z=min(from,to);z<max(from,to);z++) inserted.push_back(d.edge(p.x,p.y,z,2));
  };
  auto wire=[&](Pin p,Pin q,int z){
    if(p.x!=q.x) for(int u=min(p.x,q.x);u<max(p.x,q.x);u++) inserted.push_back(d.edge(u,p.y,z,0));
    if(p.y!=q.y) for(int t=min(p.y,q.y);t<max(p.y,q.y);t++) inserted.push_back(d.edge(p.x,t,z,1));
  };
  if(shift){
    via(a,a.z,orthLayer);wire(a,c,orthLayer);via(c,orthLayer,newlayer);
    via(b,b.z,orthLayer);wire(b,e,orthLayer);via(e,orthLayer,newlayer);
  }else{via(a,a.z,newlayer);via(b,b.z,newlayer);}
  wire(c,e,newlayer);
  // Skip detours which add a wire on unavailable edges. Do not invalidate the
  // incumbent for unrelated blockages: same global checker decides acceptance.
  if(any_of(inserted.begin(),inserted.end(),[&](int v){return v%3!=2 && d.capacity[v]==0;})) return {};
  vector<int> proposal;proposal.reserve(n.route.size()+inserted.size());
  for(int v:n.route)if(v!=edge) proposal.push_back(v);
  proposal.insert(proposal.end(),inserted.begin(),inserted.end());
  sort(proposal.begin(),proposal.end());
  proposal.erase(unique(proposal.begin(),proposal.end()),proposal.end());
  return proposal;
}

int main(int argc,char** argv){
  if(argc!=5){cerr<<"Usage: ./neo_round2 benchmark.gr incumbent.routes result.routes candidate_budget\n";return 2;}
  const auto budget=stoull(argv[4]);
  if(budget>1000000) throw runtime_error("budget limited to one million");
  ifstream in(argv[1]),routes(argv[2]); Design d; d.read(in); read_routes(d,routes);
  if(d.score()!=array<long long,3>{877748,66,7400758} || disconnected(d)!=0)
    throw runtime_error("wrong or invalid incumbent");
  Scorer s(d); int baseline=0;
  for(auto& n:d.nets)baseline+=s.overflowed(n);
  cerr<<"incumbent_overflowed_nets="<<baseline<<" incumbent_disconnected=0\n";
  vector<int> medianX,medianY;
  for(auto& n:d.nets){
    vector<int> xs,ys;for(auto p:n.pins){xs.push_back(p.x);ys.push_back(p.y);}
    auto x=xs.begin()+xs.size()/2,y=ys.begin()+ys.size()/2;
    nth_element(xs.begin(),x,xs.end());nth_element(ys.begin(),y,ys.end());
    medianX.push_back(xs.empty()?0:*x);medianY.push_back(ys.empty()?0:*y);
  }
  mt19937 rng(20261226); vector<int> ids(d.nets.size());iota(ids.begin(),ids.end(),0);
  uint64_t eval=0,accepted=0,skipped=0,same=0,detours=0,trunks=0,detourWins=0,trunkWins=0;
  vector<bool> initially(d.nets.size());for(unsigned i=0;i<d.nets.size();i++)initially[i]=s.overflowed(d.nets[i]);
  for(unsigned pass=1;eval<budget && s.total>0;pass++){
    const auto began=eval;
    shuffle(ids.begin(),ids.end(),rng);
    for(int id:ids){
      if(eval>=budget||s.total==0) break;
      auto& n=d.nets[id];int maxEdge=-1,mx=0;
      for(int e:n.route) if(e%3!=2){
        int overflow=s.overflow(e);
        if(overflow>mx){mx=overflow;maxEdge=e;}
      }
      if(maxEdge<0) continue;
      array<long long,3> best{s.total,s.peak,(long long)n.route.size()};
      s.apply(n,n.route,-1);
      vector<int> winner;int kind=0;
      const bool x=maxEdge%3==0;
      for(int trial=0;trial<12 && eval<budget;trial++){
        const int h=2*(rng()%3),v=2*(rng()%3)+1;
        const bool transpose=rng()%2;
        const int span=min(12+int(pass)*7,48);
        vector<int> candidate;int proposalKind;
        if(trial<8){
          const int mode=trial<3?trial:int(rng()%3);
          int layer=2*mode+(x?0:1);
          const int shift=trial<3?0:(int(rng()%2)?1:-1)*int(1+rng()%min(5u,pass+1));
          candidate=detour(d,n,maxEdge,layer,x?v:h,shift);
          if(candidate.empty()){++skipped;continue;}
          ++detours;proposalKind=1;
        }else{
          const int step=trial==8?0:int(rng()%(2*span+1))-span;
          const int pos=clamp((transpose?medianX[id]:medianY[id])+step,0,(transpose?d.nx:d.ny)-1);
          candidate=d.trunk(n,h,v,transpose,pos);++trunks;proposalKind=2;
        }
        ++eval;same+=(candidate==n.route);
        auto score=s.projected(n,candidate);
        if(score<best){best=score;winner=move(candidate);kind=proposalKind;}
      }
      if(kind){++accepted;(kind==1?detourWins:trunkWins)++;n.route=move(winner);}
      s.apply(n,n.route,1);
    }
    cerr<<"pass="<<pass<<" evaluations="<<eval<<" accepted="<<accepted<<" total_overflow="<<s.total<<" max_overflow="<<s.peak<<"\n";
    if(began==eval)break;
  }
  int affected=0,cleared=0,newly=0,blocked=0,edges=0;
  for(unsigned i=0;i<d.nets.size();i++){
    const bool now=s.overflowed(d.nets[i]);affected+=now;
    cleared+=initially[i]&&!now;newly+=!initially[i]&&now;
  }
  for(unsigned e=0;e<d.used.size();e++) if(e%3!=2 && s.overflow(e)>0){++edges;blocked+=d.capacity[e]==0;}
  const auto [to,mo,wl]=d.score();
  const int errors=disconnected(d);
  if(to!=s.total||mo!=s.peak) throw runtime_error("incremental checker disagreement");
  cerr<<"evaluations="<<eval<<" unchanged_proposals="<<same<<" rejected_before_scoring="<<skipped
      <<" detours_scored="<<detours<<" trunks_scored="<<trunks<<" accepted_updates="<<accepted
      <<" accepted_detours="<<detourWins<<" accepted_trunks="<<trunkWins
      <<" total_overflow="<<to<<" max_overflow="<<mo<<" wirelength="<<wl<<" disconnected_nets="<<errors
      <<" overflowed_nets="<<affected<<" cleared_nets="<<cleared<<" newly_overflowed_nets="<<newly
      <<" overloaded_edges="<<edges<<" zero_capacity_edges_used="<<blocked<<"\n";
  ofstream out(argv[3]);d.write(out);return out && errors==0?0:3;
}
