// Author: Uncle Ted.
// Bounded candidate overlay. Compiled separately from the frozen first attempt.
#define main frozen_router_cli
#include "neo_route.cpp"
#undef main
#include <numeric>
#include <random>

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

int main(int argc,char** argv){
  if(argc!=4){cerr<<"Usage: ./neo_overlay benchmark.gr repaired.routes candidate_budget\n";return 2;}
  const auto budget=stoull(argv[3]);
  if(budget>1000000) throw runtime_error("budget limited to one million");
  ifstream in(argv[1]); Design d; d.read(in);
  if(d.nx!=324 || d.ny!=324 || d.nz!=6 || d.nets.size()!=219794)
    throw runtime_error("experiment scoped to the pinned Adaptec1 grid");
  vector<int> medianX,medianY;
  for(auto& n:d.nets){
    vector<int> xs,ys;for(auto p:n.pins){xs.push_back(p.x);ys.push_back(p.y);}
    auto x=xs.begin()+xs.size()/2,y=ys.begin()+ys.size()/2;
    nth_element(xs.begin(),x,xs.end());nth_element(ys.begin(),y,ys.end());
    medianX.push_back(xs.empty()?0:*x);medianY.push_back(ys.empty()?0:*y);
    n.route=d.trunk(n,2,3,false,medianY.back());
    d.add(n,n.route,1);
  }
  if(d.score()!=array<long long,3>{4741898,400,6605226}) throw runtime_error("baseline changed");
  Scorer s(d);
  vector<bool> initiallyOverflowed(d.nets.size());
  int initialFailures=0;
  for(unsigned i=0;i<d.nets.size();i++) initialFailures+=(initiallyOverflowed[i]=s.overflowed(d.nets[i]));
  cerr<<"baseline_overflowed_nets="<<initialFailures<<" baseline_disconnected="<<disconnected(d)<<"\n";
  mt19937 rng(20261225);
  uint64_t evaluations=0, accepted=0, unchangedProposals=0;
  unsigned pass=0;
  vector<int> ids(d.nets.size());iota(ids.begin(),ids.end(),0);
  while(evaluations<budget && s.total>0){
    const auto countBefore=evaluations;
    shuffle(ids.begin(),ids.end(),rng);
    ++pass;
    for(int id:ids){
      if(evaluations>=budget || s.total==0) break;
      auto& n=d.nets[id];
      if(!s.overflowed(n)) continue;
      array<long long,3> best{s.total,s.peak,(long long)n.route.size()};
      s.apply(n,n.route,-1);
      vector<int> winner; bool improved=false;
      const int k=pass==1?5:pass==2?7:12;
      for(int trial=0;trial<k && evaluations<budget;trial++){
        const int hLayer=2*(rng()%3),vLayer=2*(rng()%3)+1;
        const bool transpose=rng()%2;
        const int radius=min(6+pass*4,40u);
        const int step=trial==0?0:int(rng()%(2*radius+1))-radius;
        const int line=clamp((transpose?medianX[id]:medianY[id])+step,0,(transpose?d.nx:d.ny)-1);
        auto proposal=d.trunk(n,hLayer,vLayer,transpose,line);
        ++evaluations;
        unchangedProposals+=(proposal==n.route);
        const auto candidate=s.projected(n,proposal);
        if(candidate<best){best=candidate;winner=move(proposal);improved=true;}
      }
      if(improved){n.route=move(winner);++accepted;}
      s.apply(n,n.route,1);
    }
    cerr<<"pass="<<pass<<" evaluated="<<evaluations<<" accepted="<<accepted<<" overflow="<<s.total<<" peak="<<s.peak<<"\n";
    if(evaluations==countBefore) break;
  }
  int failed=0,cleared=0,newlyFailed=0,blockageEdges=0,overloadedEdges=0;
  for(unsigned i=0;i<d.nets.size();i++){
    bool over=s.overflowed(d.nets[i]);failed+=over;
    cleared+=initiallyOverflowed[i]&&!over;newlyFailed+=!initiallyOverflowed[i]&&over;
  }
  for(unsigned e=0;e<d.used.size();e++) if(e%3!=2 && s.overflow(e)>0){
    ++overloadedEdges;blockageEdges+=d.capacity[e]==0;
  }
  const auto [total,peak,wl]=d.score();
  if(total!=s.total||peak!=s.peak) throw runtime_error("incremental evaluator mismatch");
  const int missing=disconnected(d);
  cerr<<"evaluated="<<evaluations<<" unchanged_proposals="<<unchangedProposals<<" accepted_updates="<<accepted
      <<" total_overflow="<<total<<" max_overflow="<<peak<<" wirelength="<<wl
      <<" disconnected_nets="<<missing<<" overflowed_nets="<<failed<<" cleared_nets="<<cleared
      <<" newly_overflowed_nets="<<newlyFailed<<" overloaded_edges="<<overloadedEdges
      <<" zero_capacity_edges_used="<<blockageEdges<<"\n";
  ofstream out(argv[2]); d.write(out);
  return out && missing==0 ? 0:3;
}
