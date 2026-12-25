// Author: Uncle Ted.
// Exact cross-branch route overlay, tree pruning, and aggregate XY-heat repair.
#define main frozen_router_cli
#include "neo_route.cpp"
#undef main
#include <cstdio>
#include <numeric>
#include <random>
#include <queue>

struct Scorer {
  Design& d;
  vector<int> hist, xyUsed,xyCap;
  long long total=0;
  int peak=0;
  explicit Scorer(Design& design) : d(design),hist(1,0),xyUsed(d.nx*d.ny*2),xyCap(xyUsed.size()) {
    for(size_t e=0;e<d.used.size();e++) if(e%3!=2){
      xyUsed[xy(e)]+=d.used[e];xyCap[xy(e)]+=d.capacity[e];
      int o=overflow(e);
      count(o,1); total+=o; peak=max(peak,o);
    }
  }
  int xy(int e) const {return 2*(e/3%(d.nx*d.ny))+e%3;}
  int xyOverflow(int e) const {const int i=xy(e);return max(0,xyUsed[i]-xyCap[i]);}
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
      int delta=sign*demand(n,e);
      d.used[e]+=delta;xyUsed[xy(e)]+=delta;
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

struct Cut { Pin start,end; vector<int> removed; };
Cut corridor(const Design& d,const Net& n,int e,int radius) {
  const auto a=d.node(e/3);const bool x=e%3==0;
  const int lower=x?a.x:a.y,dim=x?d.nx:d.ny;
  auto node=[&](int p){auto f=a;if(x)f.x=p;else f.y=p;return f;};
  auto key=[&](int p){auto v=node(p);return d.edge(v.x,v.y,v.z,e%3);};
  auto contains=[&](int f){return binary_search(n.route.begin(),n.route.end(),f);};
  auto protectedNode=[&](int p){
    const auto f=node(p);
    if(find(n.pins.begin(),n.pins.end(),f)!=n.pins.end())return true;
    if(f.z>0&&contains(d.edge(f.x,f.y,f.z-1,2)))return true;
    if(f.z+1<d.nz&&contains(d.edge(f.x,f.y,f.z,2)))return true;
    if(x) return (f.y>0&&contains(d.edge(f.x,f.y-1,f.z,1))) ||
                 (f.y+1<d.ny&&contains(d.edge(f.x,f.y,f.z,1)));
    return (f.x>0&&contains(d.edge(f.x-1,f.y,f.z,0))) ||
           (f.x+1<d.nx&&contains(d.edge(f.x,f.y,f.z,0)));
  };
  int lo=lower,hi=lower+1;
  while(lo>0&&lower-lo<radius&&!protectedNode(lo)&&contains(key(lo-1)))--lo;
  while(hi+1<dim&&hi-(lower+1)<radius&&!protectedNode(hi)&&contains(key(hi)))++hi;
  Cut c{node(lo),node(hi),{}};
  for(int p=lo;p<hi;p++)c.removed.push_back(key(p));
  return c;
}
vector<int> replace(const Net& n,const Cut& c,vector<int> extra){
  vector<int> kept;kept.reserve(n.route.size()+extra.size());
  set_difference(n.route.begin(),n.route.end(),c.removed.begin(),c.removed.end(),back_inserter(kept));
  kept.insert(kept.end(),extra.begin(),extra.end());
  sort(kept.begin(),kept.end());kept.erase(unique(kept.begin(),kept.end()),kept.end());return kept;
}
vector<int> move_corridor(const Design& d,const Net& n,const Cut& c,int z,int ortho,int shift){
  Pin a=c.start,b=c.end,p=a,q=b;const bool x=a.x!=b.x;
  if(x)p.y+=shift,q.y+=shift;else p.x+=shift,q.x+=shift;
  if(p.x<0||p.y<0||q.x>=d.nx||q.y>=d.ny||(!shift&&z==a.z))return {};
  vector<int> added;
  auto via=[&](Pin f,int from,int to){
    for(int j=min(from,to);j<max(from,to);j++)added.push_back(d.edge(f.x,f.y,j,2));
  };
  auto wire=[&](Pin f,Pin g,int l){
    if(f.x!=g.x)for(int i=min(f.x,g.x);i<max(f.x,g.x);i++)added.push_back(d.edge(i,f.y,l,0));
    if(f.y!=g.y)for(int i=min(f.y,g.y);i<max(f.y,g.y);i++)added.push_back(d.edge(f.x,i,l,1));
  };
  if(shift){
    via(a,a.z,ortho);wire(a,p,ortho);via(p,ortho,z);
    via(b,b.z,ortho);wire(b,q,ortho);via(q,ortho,z);
  }else{via(a,a.z,z);via(b,b.z,z);}
  wire(p,q,z);
  if(any_of(added.begin(),added.end(),[&](int f){return f%3!=2&&d.capacity[f]==0;}))return {};
  return replace(n,c,move(added));
}

// Bounded Dijkstra in a 3-D window. Positive length cost breaks ties after
// congestion penalty. All added wires avoid zero capacity. The global scorer
// (not this proxy) decides whether the candidate wins.
vector<int> maze(const Design& d,const Scorer& s,const Net& n,const Cut& cut,int radius,int penalty){
  const auto a=cut.start,b=cut.end;
  const int x0=max(0,a.x-radius),y0=max(0,a.y-radius);
  const int nx=min(d.nx-1,b.x+radius)-x0+1,ny=min(d.ny-1,b.y+radius)-y0+1;
  const int stride=nx*ny;
  auto local=[&](Pin p){return p.z*stride+(p.y-y0)*nx+p.x-x0;};
  const int src=local(a),dst=local(b),nn=stride*d.nz;
  vector<int> dist(nn,1000000000), parent(nn,-1), incoming(nn,-1);
  using Entry=pair<int,int>;priority_queue<Entry,vector<Entry>,greater<Entry>> pq;
  dist[src]=0;pq.emplace(0,src);
  while(!pq.empty()){
    auto [cost,v]=pq.top();pq.pop();
    if(dist[v]!=cost)continue;
    if(v==dst)break;
    const int x=v%nx,y=v/nx%ny,z=v/stride;
    auto visit=[&](int to,int f){
      int w=1;
      if(f%3!=2){
        if(d.capacity[f]==0)return;
        if(!binary_search(n.route.begin(),n.route.end(),f)||binary_search(cut.removed.begin(),cut.removed.end(),f)){
          int extra=max(0,d.used[f]+s.demand(n,f)-d.capacity[f])-s.overflow(f);
          int i=s.xy(f),u=s.xyUsed[i],cap=s.xyCap[i];
          const int xyInc=max(0,u+s.demand(n,f)-cap)-max(0,u-cap);
          w+=penalty*extra+(penalty/2)*xyInc+int(8LL*u/max(1,cap));
        }
      }
      if(cost+w<dist[to]){dist[to]=cost+w;parent[to]=v;incoming[to]=f;pq.emplace(cost+w,to);}
    };
    if(x>0)visit(v-1,d.edge(x+x0-1,y+y0,z,0));
    if(x+1<nx)visit(v+1,d.edge(x+x0,y+y0,z,0));
    if(y>0)visit(v-nx,d.edge(x+x0,y+y0-1,z,1));
    if(y+1<ny)visit(v+nx,d.edge(x+x0,y+y0,z,1));
    if(z>0)visit(v-stride,d.edge(x+x0,y+y0,z-1,2));
    if(z+1<d.nz)visit(v+stride,d.edge(x+x0,y+y0,z,2));
  }
  if(parent[dst]<0)return {};
  vector<int> edges;for(int t=dst;t!=src;t=parent[t])edges.push_back(incoming[t]);
  return replace(n,cut,move(edges));
}

// Deterministic simplification, not a candidate evaluation. Keep a spanning
// tree that prefers lower-congestion wires, then remove unpinned leaves.
uint64_t prune(Design& d,Scorer& s){
  vector<int> lookup(d.nx*d.ny*d.nz,-1);
  uint64_t removedTotal=0;
  const array<int,3> stride{1,d.nx,d.nx*d.ny};
  for(auto& n:d.nets){
    if(n.route.size()<2)continue;
    vector<int> nodes;
    auto idx=[&](int v){if(lookup[v]<0){lookup[v]=int(nodes.size());nodes.push_back(v);}return lookup[v];};
    vector<pair<int,int>> ends;ends.reserve(n.route.size());
    for(int e:n.route){int u=idx(e/3),v=idx(e/3+stride[e%3]);ends.emplace_back(u,v);}
    vector<bool> pinned(nodes.size());
    for(auto p:n.pins){int a=lookup[d.edge(p.x,p.y,p.z,0)/3];if(a>=0)pinned[a]=true;}
    vector<int> parent(nodes.size());iota(parent.begin(),parent.end(),0);
    auto root=[&](int a){while(parent[a]!=a){parent[a]=parent[parent[a]];a=parent[a];}return a;};
    vector<int> priority;priority.reserve(n.route.size());
    for(int e:n.route){int o=e%3==2?0:min(s.overflow(e),s.demand(n,e));priority.push_back(o);}
    vector<int> order(n.route.size());iota(order.begin(),order.end(),0);
    stable_sort(order.begin(),order.end(),[&](int a,int b){return priority[a]<priority[b];});
    vector<vector<int>> adj(nodes.size());
    vector<bool> keep(n.route.size());
    vector<int> degree(nodes.size());
    for(int i:order){
      const auto [u,v]=ends[i];
      if(root(u)==root(v))continue;
      parent[root(u)]=root(v);keep[i]=true;++degree[u];++degree[v];
      adj[u].push_back(i);adj[v].push_back(i);
    }
    vector<int> leaves;
    for(unsigned i=0;i<nodes.size();i++)if(degree[i]==1&&!pinned[i])leaves.push_back(i);
    while(!leaves.empty()){
      const int u=leaves.back();leaves.pop_back();
      if(degree[u]!=1||pinned[u])continue;
      for(int i:adj[u])if(keep[i]){
        keep[i]=false;--degree[u];auto [x,y]=ends[i];int v=x==u?y:x;
        if(--degree[v]==1&&!pinned[v])leaves.push_back(v);
        break;
      }
    }
    vector<int> removed,retained;retained.reserve(n.route.size());
    for(unsigned i=0;i<n.route.size();i++)(keep[i]?retained:removed).push_back(n.route[i]);
    if(!removed.empty()){s.apply(n,removed,-1);n.route=move(retained);removedTotal+=removed.size();}
    for(int v:nodes)lookup[v]=-1;
  }
  return removedTotal;
}

int main(int argc,char**argv){
  if(argc!=12){
    cerr<<"Usage: ./neo_round5 benchmark.gr winner.route round3.route result.route budget expected_tof expected_mof expected_wl challenger-0.route challenger-1.route challenger-2.route\n";
    return 2;
  }
  const uint64_t budget=stoull(argv[5]);if(budget>1000000)throw runtime_error("outside budget");
  const array<long long,3> expected{stoll(argv[6]),stoll(argv[7]),stoll(argv[8])};
  auto load=[&](const char* paths){
    Design d;ifstream in(argv[1]),routes(paths);d.read(in);read_routes(d,routes);
    return d;
  };
  Design d=load(argv[2]),base=load(argv[3]);
  if(d.score()!=expected || disconnected(d)!=0 || base.score()!=array<long long,3>{515742,50,7520948})
    throw runtime_error("unexpected or disconnected input");
  Scorer s(d);
  uint64_t evaluated=0, accepted=0, unchanged=0, rejected=0, prescreen=0;
  vector<bool> initial(d.nets.size());
  for(unsigned i=0;i<d.nets.size();i++)initial[i]=s.overflowed(d.nets[i]);
  // Repurpose one challenger net at a time against the fully updated global
  // occupancy. Each transplant independently counts against the candidate budget.
  for(int arg=9;arg<12;arg++){
    Design challenger=load(argv[arg]);if(disconnected(challenger)!=0)throw runtime_error("bad challenger");
    uint64_t considered=0, adopted=0;
    for(unsigned i=0;i<d.nets.size()&&evaluated<budget;i++){
      auto& n=d.nets[i];auto& alternative=challenger.nets[i].route;
      if(alternative==base.nets[i].route || alternative==n.route)continue;
      const array<long long,3> prior{s.total,s.peak,(long long)n.route.size()};
      s.apply(n,n.route,-1);const auto now=s.projected(n,alternative);
      ++considered;++evaluated;
      if(now<prior){n.route=move(alternative);++adopted;++accepted;}
      s.apply(n,n.route,1);
    }
    cerr<<"challenger="<<arg-9<<" evaluated="<<considered<<" accepted="<<adopted<<" total_overflow="<<s.total<<" max_overflow="<<s.peak<<"\n";
  }
  auto pruning=prune(d,s);
  if(disconnected(d)!=0)throw runtime_error("pruning disconnected a net");
  const auto [pt,pm,pw]=d.score();
  cerr<<"deterministic_edges_pruned="<<pruning<<" total_overflow="<<pt<<" max_overflow="<<pm<<" wirelength="<<pw<<"\n";
  std::mt19937 rng(20261230);
  vector<int> ids(d.nets.size());iota(ids.begin(),ids.end(),0);
  array<uint64_t,2> scored{},wins{};
  for(unsigned pass=1;evaluated<budget&&s.total>0;pass++){
    const auto begin=evaluated;
    shuffle(ids.begin(),ids.end(),rng);
    vector<int> priorities(d.nets.size());
    for(unsigned i=0;i<d.nets.size();i++)
      for(int e:d.nets[i].route)if(e%3!=2&&s.overflow(e)>0)
        priorities[i]=max(priorities[i],s.xyOverflow(e)*4+s.overflow(e));
    stable_sort(ids.begin(),ids.end(),[&](int a,int b){return priorities[a]>priorities[b];});
    for(int id:ids){
      if(evaluated>=budget||s.total==0)break;
      auto& n=d.nets[id];int bad=-1,mx=-1;
      for(int e:n.route)if(e%3!=2&&s.overflow(e)>0){
        const auto merit=s.xyOverflow(e)*4+s.overflow(e);
        if(merit>mx){mx=merit;bad=e;}
      }
      if(bad<0)continue;
      const bool x=bad%3==0;
      const auto cut=corridor(d,n,bad,8+min(pass,5u));
      const auto shortCut=corridor(d,n,bad,1);
      array<long long,3> best{s.total,s.peak,(long long)n.route.size()};
      s.apply(n,n.route,-1);
      vector<pair<int,int>> ranked[2];
      for(int j=-32;j<=32;j++)if(j){
        const int line=(x?cut.start.y:cut.start.x)+j;
        if(line<0||line>=(x?d.ny:d.nx))continue;
        int score=2*abs(j);
        for(int u=x?cut.start.x:cut.start.y;u<(x?cut.end.x:cut.end.y);u++){
          const int e=x?d.edge(u,line,0,0):d.edge(line,u,0,1);
          const int k=s.xy(e),now=s.xyUsed[k],cap=s.xyCap[k];
          score+=30*max(0,now+2-cap)+int(8LL*now/max(1,cap));
        }
        ++prescreen;ranked[j>0].emplace_back(score,j);
      }
      for(auto& side:ranked)sort(side.begin(),side.end());
      vector<int> offsets;
      for(unsigned rank=0;rank<4;rank++)
        for(const auto& side:ranked)if(rank<side.size())offsets.push_back(side[rank].second);
      vector<int> choice;int winner=-1;
      for(int t=0;t<28&&evaluated<budget;t++){
        vector<int> candidate;int kind;
        if(t<20&&!offsets.empty()){
          const int offset=offsets[t%offsets.size()];
          int z=2*int((t+pass)%3)+(x?0:1),orth=2*int(rng()%3)+(x?1:0);
          candidate=move_corridor(d,n,cut,z,orth,offset);kind=0;
        }else{
          const int radius=5+int(rng()%7);
          candidate=maze(d,s,n,t%2?cut:shortCut,radius,20+30*(t%5));kind=1;
        }
        if(candidate.empty()){++rejected;continue;}
        ++evaluated;++scored[kind];unchanged+=(candidate==n.route);
        const auto now=s.projected(n,candidate);
        if(now<best){best=now;choice=move(candidate);winner=kind;}
      }
      if(winner>=0){++accepted;++wins[winner];n.route=move(choice);}
      s.apply(n,n.route,1);
    }
    cerr<<"pass="<<pass<<" evaluations="<<evaluated<<" accepted="<<accepted<<" overflow="<<s.total<<" peak="<<s.peak<<"\n";
    if(evaluated==begin)break;
  }
  int affected=0,cleared=0,newly=0,blocked=0,edges=0;
  for(unsigned i=0;i<d.nets.size();i++){
    const bool after=s.overflowed(d.nets[i]);affected+=after;
    cleared+=initial[i]&&!after;newly+=!initial[i]&&after;
  }
  for(unsigned e=0;e<d.used.size();e++)if(e%3!=2&&s.overflow(e)>0){++edges;blocked+=d.capacity[e]==0;}
  const auto [to,mo,wl]=d.score();const int errors=disconnected(d);
  if(to!=s.total||mo!=s.peak)throw runtime_error("incremental checker disagreement");
  cerr<<"evaluations="<<evaluated<<" accepted="<<accepted<<" unchanged_proposals="<<unchanged
      <<" rejected_before_scoring="<<rejected<<" coarse_lane_prescreens="<<prescreen
      <<" heat_corridor_scored="<<scored[0]<<" heat_maze_scored="<<scored[1]
      <<" heat_corridor_accepted="<<wins[0]<<" heat_maze_accepted="<<wins[1]
      <<" total_overflow="<<to<<" max_overflow="<<mo<<" wirelength="<<wl<<" disconnected_nets="<<errors
      <<" overflowed_nets="<<affected<<" cleared_nets="<<cleared<<" newly_overflowed_nets="<<newly
      <<" overloaded_edges="<<edges<<" zero_capacity_edges_used="<<blocked<<"\n";
  ofstream out(argv[4]);d.write(out);return out&&errors==0?0:3;
}
