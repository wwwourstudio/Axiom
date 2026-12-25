// Author: Uncle Ted.
// Fresh routing initialization from blank occupancy and congestion lessons, no prior route input.
#define main frozen_router_cli
#include "neo_route.cpp"
#undef main
#include <cstdio>
#include <climits>
#include <numeric>
#include <random>
#include <queue>
#include <future>
#include <unordered_map>

struct Scorer {
  Design& d;
  vector<int> hist, xyUsed,xyCap,xyHistory;
  long long total=0;
  int peak=0;
  explicit Scorer(Design& design) : d(design),hist(1,0),xyUsed(d.nx*d.ny*2),xyCap(xyUsed.size()),xyHistory(xyUsed.size()) {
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
          w+=penalty*extra+(penalty/2)*xyInc+int(8LL*u/max(1,cap))+s.xyHistory[i]/4;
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

struct Stats {uint64_t trials=0,unchanged=0,pairTrials=0,pairWins=0,regionTrials=0,regionWins=0,accepted=0,pruned=0;};
struct Branch {
  int id,policy;
  array<long long,3> score;
  Stats stats;
  vector<pair<int,vector<int>>> changed;
};
uint64_t pair_search(Design& d,Scorer& s,mt19937& rng,uint64_t limit,Stats& stats){
  unordered_map<int,vector<int>> users;
  for(unsigned i=0;i<d.nets.size();i++)for(int e:d.nets[i].route)
    if(e%3!=2&&s.overflow(e)>0){
      auto& v=users[e];if(v.size()<10)v.push_back(i);
    }
  vector<int> hot;
  for(const auto& [e,v]:users)if(v.size()>=2)hot.push_back(e);
  sort(hot.begin(),hot.end());
  shuffle(hot.begin(),hot.end(),rng);
  stable_sort(hot.begin(),hot.end(),[&](int a,int b){return s.xyOverflow(a)>s.xyOverflow(b);});
  uint64_t done=0;
  for(int e:hot){
    if(done>=limit||s.total==0)break;
    if(s.overflow(e)==0)continue;
    const auto& v=users.at(e);
    for(int k=0;k<3&&done<limit;k++){
      const int ia=v[rng()%v.size()],ib=v[rng()%v.size()];
      if(ia==ib)continue;
      auto& a=d.nets[ia];auto& b=d.nets[ib];
      if(!binary_search(a.route.begin(),a.route.end(),e)||!binary_search(b.route.begin(),b.route.end(),e))continue;
      const auto ca=corridor(d,a,e,3+rng()%9),cb=corridor(d,b,e,3+rng()%9);
      const array<long long,3> pre{s.total,s.peak,(long long)(a.route.size()+b.route.size())};
      s.apply(a,a.route,-1);s.apply(b,b.route,-1);
      auto ra=maze(d,s,a,ca,4+rng()%7,20+10*(rng()%6));
      if(!ra.empty())s.apply(a,ra,1);
      auto rb=ra.empty()?vector<int>{}:maze(d,s,b,cb,4+rng()%7,20+10*(rng()%6));
      if(!rb.empty()){
        s.apply(b,rb,1);
        const array<long long,3> post{s.total,s.peak,(long long)(ra.size()+rb.size())};
        ++done;++stats.pairTrials;
        if(post<pre){
          a.route=move(ra);b.route=move(rb);++stats.pairWins;++stats.accepted;
          continue;
        }
        s.apply(b,rb,-1);
      }
      if(!ra.empty())s.apply(a,ra,-1);
      s.apply(a,a.route,1);s.apply(b,b.route,1);
    }
  }
  return done;
}

// Select 3-5 nets sharing a collapsed spatial edge; remove all originals,
// move the cluster as a unit, and compare the exact combined resource state.
uint64_t region_search(Design& d,Scorer& s,mt19937& rng,uint64_t limit,Stats& stats,int flavor){
  struct User {int id,e;};
  unordered_map<int,vector<User>> users;
  for(unsigned i=0;i<d.nets.size();i++)for(int e:d.nets[i].route)
    if(e%3!=2&&s.xyOverflow(e)>0){
      auto& v=users[s.xy(e)];
      if(v.size()<18 && (v.empty()||v.back().id!=(int)i))v.push_back({(int)i,e});
    }
  vector<int> zones;
  for(const auto& [k,v]:users)if(v.size()>=3)zones.push_back(k);
  sort(zones.begin(),zones.end());shuffle(zones.begin(),zones.end(),rng);
  auto excess=[&](int k){return max(0,s.xyUsed[k]-s.xyCap[k]);};
  stable_sort(zones.begin(),zones.end(),[&](int a,int b){return excess(a)>excess(b);});
  uint64_t done=0;
  for(int k:zones){
    if(done>=limit||s.total==0)break;
    if(excess(k)==0)continue;
    const auto& v=users.at(k);
    for(int t=0;t<(flavor==8?6:8)&&done<limit;t++){
      vector<User> selection;
      const int want=flavor==8?3:4+(rng()%2);
      for(int trial=0;trial<20&&(int)selection.size()<want;trial++){
        const User u=v[rng()%v.size()];
        const Net& n=d.nets[u.id];
        if(binary_search(n.route.begin(),n.route.end(),u.e)&&
           none_of(selection.begin(),selection.end(),[&](User q){return q.id==u.id;}))selection.push_back(u);
      }
      if((int)selection.size()!=want)continue;
      array<long long,3> pre{s.total,s.peak,0};
      for(auto [i,e]:selection)pre[2]+=d.nets[i].route.size();
      for(auto [i,e]:selection)s.apply(d.nets[i],d.nets[i].route,-1);
      vector<vector<int>> alternatives;
      long long length=0;bool found=true;
      for(unsigned j=0;j<selection.size();j++){
        const auto [i,e]=selection[j];const auto& n=d.nets[i];auto cut=corridor(d,n,e,4+rng()%9);
        vector<int> candidate;
        if(j==0 || (flavor==9&&j==2&&t%2==0)){
          candidate=maze(d,s,n,cut,5+rng()%8,24+12*(rng()%9));
        }else{
          const bool x=e%3==0;
          vector<pair<int,int>> lanes; lanes.reserve(64);
          for(int off=-32;off<=32;off++)if(off&&(off>0)==((t+j)%2==0)){
            const int coord=(x?cut.start.y:cut.start.x)+off;
            if(coord<0||coord>=(x?d.ny:d.nx))continue;
            int cost=2*abs(off);
            for(int q=x?cut.start.x:cut.start.y;q<(x?cut.end.x:cut.end.y);q++){
              const int z=x?d.edge(q,coord,0,0):d.edge(coord,q,0,1);
              const int lk=s.xy(z),u=s.xyUsed[lk],c=s.xyCap[lk];
              cost+=24*max(0,u+2-c)+int(7LL*u/max(1,c));
            }
            lanes.emplace_back(cost,off);
          }
          sort(lanes.begin(),lanes.end());
          for(unsigned attempt=0;attempt<min(3u,(unsigned)lanes.size())&&candidate.empty();attempt++)
            candidate=move_corridor(d,n,cut,2*(rng()%3)+(x?0:1),2*(rng()%3)+(x?1:0),lanes[attempt].second);
          if(candidate.empty())candidate=maze(d,s,n,cut,4+rng()%6,30+10*(rng()%7));
        }
        if(candidate.empty()){found=false;break;}
        s.apply(n,candidate,1);length+=candidate.size();alternatives.push_back(move(candidate));
      }
      if(found){
        ++done;++stats.regionTrials;
        if(array<long long,3>{s.total,s.peak,length}<pre){
          for(unsigned j=0;j<selection.size();j++)d.nets[selection[j].id].route=move(alternatives[j]);
          ++stats.regionWins;++stats.accepted;continue;
        }
      }
      for(unsigned j=0;j<alternatives.size();j++)s.apply(d.nets[selection[j].id],alternatives[j],-1);
      for(auto [i,e]:selection)s.apply(d.nets[i],d.nets[i].route,1);
    }
  }
  return done;
}

void search(Design& d,Scorer& s,uint64_t limit,int policy,uint32_t seed,Stats& stats){
  mt19937 rng(seed);
  if(policy>=8&&limit>1000){
    stats.trials+=region_search(d,s,rng,limit*(policy==8?12:18)/100,stats,policy);
    policy=policy==8?4:7;
  }
  if((policy==3||policy==7) && limit>2000)
    stats.trials+=pair_search(d,s,rng,limit*(policy==7?45:25)/100,stats);
  vector<int> ids(d.nets.size());iota(ids.begin(),ids.end(),0);
  for(unsigned pass=1;stats.trials<limit&&s.total>0;pass++){
    const auto began=stats.trials;
    shuffle(ids.begin(),ids.end(),rng);
    if(policy!=0&&policy!=4){
      vector<int> merit(ids.size());
      for(unsigned i=0;i<d.nets.size();i++)for(int e:d.nets[i].route)if(e%3!=2&&s.overflow(e)>0){
        int k=policy==6?6*s.overflow(e)+s.xyOverflow(e):s.overflow(e)+4*s.xyOverflow(e);
        if(policy==5)k+=d.capacity[e]==0?100:0;
        merit[i]=max(merit[i],k);
      }
      stable_sort(ids.begin(),ids.end(),[&](int a,int b){return merit[a]>merit[b];});
    }
    for(int id:ids){
      if(stats.trials>=limit||s.total==0)break;
      auto& n=d.nets[id];int bad=-1,mx=-1;
      for(int e:n.route)if(e%3!=2&&s.overflow(e)>0){
        int merit=policy==6?6*s.overflow(e)+s.xyOverflow(e):s.overflow(e)+4*s.xyOverflow(e);
        if(merit>mx){mx=merit;bad=e;}
      }
      if(bad<0)continue;
      const auto cut=corridor(d,n,bad,policy%2?12:8);
      const auto tight=corridor(d,n,bad,2);
      array<long long,3> best{s.total,s.peak,(long long)n.route.size()};
      s.apply(n,n.route,-1);
      const bool x=bad%3==0;
      vector<pair<int,int>> ranked[2];
      int span=policy==4?60:policy==2?48:36;
      for(int j=-span;j<=span;j++)if(j){
        const int line=(x?cut.start.y:cut.start.x)+j;
        if(line<0||line>=(x?d.ny:d.nx))continue;
        int pressure=abs(j)*(policy==4?1:3);
        for(int u=x?cut.start.x:cut.start.y;u<(x?cut.end.x:cut.end.y);u++){
          int f=x?d.edge(u,line,0,0):d.edge(line,u,0,1);
          const int k=s.xy(f),used=s.xyUsed[k],cap=s.xyCap[k];
          pressure+=24*max(0,used+2-cap)+int(8LL*used/max(1,cap));
        }
        ranked[j>0].emplace_back(pressure,j);
      }
      for(auto& side:ranked)sort(side.begin(),side.end());
      vector<int> offsets;
      for(unsigned j=0;j<4;j++)for(auto& side:ranked)if(j<side.size())offsets.push_back(side[j].second);
      vector<int> winner;
      for(int t=0;t<24&&stats.trials<limit;t++){
        vector<int> candidate;
        const int corr=policy==1?8:policy==4?20:16;
        if(t<corr&&!offsets.empty()){
          const int of=offsets[t%offsets.size()];
          int z=2*((t+pass+policy)%3)+(x?0:1),orth=2*(rng()%3)+(x?1:0);
          candidate=move_corridor(d,n,t%3?cut:tight,z,orth,of);
        } else {
          int mr=(policy==1?5:3)+rng()%(policy==2?11:7);
          candidate=maze(d,s,n,t%3?cut:tight,mr,20+10*(rng()%12));
        }
        if(candidate.empty())continue;
        ++stats.trials;stats.unchanged+=(candidate==n.route);
        const auto post=s.projected(n,candidate);
        if(post<best){best=post;winner=move(candidate);}
      }
      if(!winner.empty()){++stats.accepted;n.route=move(winner);}
      s.apply(n,n.route,1);
    }
    if(began==stats.trials)break;
  }
}

int main(int argc,char**argv){
  if(argc!=4){
    cerr<<"Usage: ./neo_fresh official_adaptec_input.gr output.route|- policy\n";return 2;
  }
  const int policy=stoi(argv[3]);if(policy<1||policy>3)throw runtime_error("unknown fresh policy");
  mt19937 orderSeed(20261241+policy);
  ifstream input(argv[1]);Design d;d.read(input);
  if(d.nets.size()!=219794||d.nx!=324||d.ny!=324||d.nz!=6||
     !all_of(d.used.begin(),d.used.end(),[](int u){return u==0;}))
    throw runtime_error("expected blank original benchmark");
  Scorer s(d);
  struct Order {int id,span,rank,midX,midY;};
  vector<Order> ids;ids.reserve(d.nets.size());
  vector<int> pins(d.nx*d.ny);
  for(auto& n:d.nets)for(auto p:n.pins)++pins[p.y*d.nx+p.x];
  for(unsigned i=0;i<d.nets.size();i++){
    auto& n=d.nets[i];int ax=d.nx,bx=-1,ay=d.ny,by=-1;
    vector<int> xs,ys;long long heat=0;
    for(auto p:n.pins){ax=min(ax,p.x);bx=max(bx,p.x);ay=min(ay,p.y);by=max(by,p.y);xs.push_back(p.x);ys.push_back(p.y);heat+=pins[p.y*d.nx+p.x];}
    auto x=xs.begin()+xs.size()/2,y=ys.begin()+ys.size()/2;
    nth_element(xs.begin(),x,xs.end());nth_element(ys.begin(),y,ys.end());
    const int span=xs.empty()?0:bx-ax+by-ay;
    // Hard-to-place routes and dense pins get earlier access to the grid.
    const int rank=2*span+int(min(128LL,heat/long(max(size_t(1),n.pins.size()))))+int(min(size_t(32),n.pins.size()));
    ids.push_back({int(i),span,rank,xs.empty()?0:*x,ys.empty()?0:*y});
  }
  shuffle(ids.begin(),ids.end(),orderSeed);
  if(policy==1){
    stable_sort(ids.begin(),ids.end(),[](const Order& a,const Order& b){return a.rank<b.rank;});
  }else if(policy==2){
    // Each region lays down its hardest nets but alternates regions, preventing
    // one hotspot from using all available cross-die lanes early.
    vector<vector<Order>> bins(121);
    for(auto z:ids)bins[11*(z.midY/32)+z.midX/32].push_back(z);
    for(auto& bin:bins)stable_sort(bin.begin(),bin.end(),[](const Order& a,const Order& b){return a.rank>b.rank;});
    vector<int> binOrder(121);iota(binOrder.begin(),binOrder.end(),0);shuffle(binOrder.begin(),binOrder.end(),orderSeed);
    ids.clear();
    for(unsigned i=0;ids.size()<d.nets.size();i++)for(int k:binOrder)if(i<bins[k].size())ids.push_back(bins[k][i]);
  }else{
    auto crowded=[](const Order& a){return a.midX>=64&&a.midX<=127&&a.midY>=96&&a.midY<=223;};
    stable_sort(ids.begin(),ids.end(),[&](const Order& a,const Order& b){
      if(crowded(a)!=crowded(b))return !crowded(a);
      return a.rank>b.rank;
    });
  }
  for(int y=0;y<d.ny;y++)for(int x=0;x<d.nx;x++){
    // Weak corridor priors from the audit, not any earlier route geometry.
    int heat=(x>=64&&x<=127&&y>=96&&y<=223)?2:0;
    if(x>=128&&x<=143&&y>=216&&y<=224)heat+=2;
    s.xyHistory[2*(y*d.nx+x)]=s.xyHistory[2*(y*d.nx+x)+1]=heat;
  }
  auto measure=[&](const Net& n,const vector<int>& es){
    long long of=0,peak=s.peak,risk=(policy==1?12LL:policy==2?6LL:8LL)*es.size();
    for(int e:es)if(e%3!=2){
      const int demand=s.demand(n,e),after=max(0,d.used[e]+demand-d.capacity[e]);
      const int xy=s.xy(e),u=s.xyUsed[xy],cap=s.xyCap[xy];
      of+=after-s.overflow(e);peak=max(peak,(long long)after);
      const int use=d.used[e]+demand;
      risk+=int(6LL*use*use/max(1,d.capacity[e]*d.capacity[e]))+
            int(8LL*(u+demand)*(u+demand)/max(1,cap*cap))+
            (policy==3?5:2)*s.xyHistory[xy];
    }
    // Correct exact placement objective first, soft projected congestion and
    // historical pressures break ties before length.
    return array<long long,4>{of,peak,risk,(long long)es.size()};
  };
  uint64_t cold=0;
  for(unsigned ix=0;ix<ids.size();ix++){
    const auto [id,span,rank,mx,my]=ids[ix];auto& n=d.nets[id];
    if(!span){
      n.route=d.trunk(n,2,3,false,my);s.apply(n,n.route,1);continue;
    }
    array<long long,4> best{LLONG_MAX,LLONG_MAX,LLONG_MAX,LLONG_MAX};vector<int> win;
    auto offer=[&](bool flip,int h,int v,int coordinate){
      auto proposal=d.trunk(n,h,v,flip,clamp(coordinate,0,(flip?d.nx:d.ny)-1));
      auto sc=measure(n,proposal);++cold;
      if(sc<best){best=sc;win=move(proposal);}
    };
    for(int h=0;h<6;h+=2)for(int v=1;v<6;v+=2){offer(false,h,v,my);offer(true,h,v,mx);}
    // Long shifts are available on the first placement, before knots form.
    for(int t=0;t<8;t++){
      const bool flip=t%2;int spanOff=(8+8*(t/4))*policy;
      int step=(t%4<2?-1:1)*spanOff;
      int h=2*((id+t)%3),v=2*((id+2*t)%3)+1;
      offer(flip,h,v,(flip?mx:my)+step);
    }
    n.route=move(win);s.apply(n,n.route,1);
    for(int e:n.route)if(e%3!=2&&s.xyOverflow(e)>0){
      const int k=s.xy(e);s.xyHistory[k]=min(100,s.xyHistory[k]+1);
    }
    if((ix+1)%50000==0)cerr<<"fresh placed="<<ix+1<<" seed_proposals="<<cold<<" current_partial_TOF="<<s.total<<"\n";
  }
  auto [ct,cm,cw]=d.score();
  const int firstMissing=disconnected(d);
  if(firstMissing)throw runtime_error("fresh placement is disconnected");
  cerr<<"fresh_seed_evaluations="<<cold<<" seed_total_overflow="<<ct<<" seed_max_overflow="<<cm<<" seed_wirelength="<<cw
      <<" seed_disconnected="<<firstMissing<<"\n";
  // Reconsider complete nets from this contestant's own freshly occupied grid,
  // not a previous saved route. Keep only strict exact objective improvements.
  uint64_t reconsidered=0,moved=0;
  const uint64_t cap=policy==1?400000:600000;
  if(policy!=1) stable_sort(ids.begin(),ids.end(),[&](const Order& a,const Order& b){return a.rank>b.rank;});
  for(const auto [id,span,rank,mx,my]:ids){
    if(reconsidered>=cap||s.total==0)break;
    auto& n=d.nets[id];if(!span||!s.overflowed(n))continue;
    array<long long,3> best{s.total,s.peak,(long long)n.route.size()};vector<int> winner;
    s.apply(n,n.route,-1);
    for(int t=0;t<20&&reconsidered<cap;t++){
      const bool flip=t%2;
      const int h=2*((id+t)%3),v=2*((id+t/3)%3)+1;
      int offs=t<8?0:(int(orderSeed()%2)?1:-1)*int(2+orderSeed()%(12*policy));
      auto r=d.trunk(n,h,v,flip,clamp((flip?mx:my)+offs,0,(flip?d.nx:d.ny)-1));
      const auto score=s.projected(n,r);++reconsidered;
      if(score<best){best=score;winner=move(r);}
    }
    if(!winner.empty()){n.route=move(winner);++moved;}
    s.apply(n,n.route,1);
  }
  cerr<<"reflow_evaluations="<<reconsidered<<" reflow_accepted="<<moved<<" post_reflow_TOF="<<s.total<<"\n";
  Stats refine;
  for(unsigned k=0;k<s.xyHistory.size();k++){
    int o=max(0,s.xyUsed[k]-s.xyCap[k]);s.xyHistory[k]=min(200,s.xyHistory[k]+o);
  }
  search(d,s,500000,7,20261244+policy,refine);
  auto pruning=prune(d,s);
  auto [to,mo,wl]=d.score();int missing=disconnected(d);
  if(to!=s.total||mo!=s.peak||array<long long,3>{to,mo,wl}>array<long long,3>{ct,cm,cw})
    throw runtime_error("fresh final scoring consistency failure");
  int affected=0,edges=0,blocked=0;
  for(auto& n:d.nets)affected+=s.overflowed(n);
  for(unsigned e=0;e<d.used.size();e++)if(e%3!=2&&s.overflow(e)>0){++edges;blocked+=d.capacity[e]==0;}
  cerr<<"fresh_seed_evaluations="<<cold<<" reflow_evaluations="<<reconsidered<<" reflow_accepted="<<moved<<" refinement_evaluations="<<refine.trials<<" pair_evaluations="<<refine.pairTrials
      <<" pair_accepted="<<refine.pairWins<<" refinement_accepted="<<refine.accepted<<" deterministic_edges_pruned="<<pruning
      <<" total_overflow="<<to<<" max_overflow="<<mo<<" wirelength="<<wl<<" disconnected_nets="<<missing
      <<" overflowed_nets="<<affected<<" overloaded_edges="<<edges<<" zero_capacity_edges_used="<<blocked<<"\n";
  if(string(argv[2])=="-"){d.write(cout);return cout&&missing==0?0:3;}
  ofstream output(argv[2]);d.write(output);return output&&missing==0?0:3;
}
