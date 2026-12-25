// Uncle Ted. Finite conditional SU(2) Wilson pilot: no continuum inference.
#include <bits/stdc++.h>
using namespace std;
struct Q {double a,b,c,d; Q operator*(Q y)const{return {a*y.a-b*y.b-c*y.c-d*y.d,a*y.b+b*y.a+c*y.d-d*y.c,a*y.c-b*y.d+c*y.a+d*y.b,a*y.d+b*y.c-c*y.b+d*y.a};} Q bar()const{return {a,-b,-c,-d};}};
Q id{1,0,0,0},gen{0,1,0,0};
struct Lat{
 int N,T,V,L; vector<Q> U; vector<int> pin; vector<array<int,4>> plaq; vector<vector<int>> touch; vector<array<int,4>> sites; vector<vector<int>> paths; vector<array<int,4>> anchors;
 mt19937_64 rng; uniform_real_distribution<double> uni{0,1}; normal_distribution<double> norm{0,1}; long long yes=0,tries=0;
 Lat(int n,int t,int l,int seed,bool hot):N(n),T(t),V(n*n*n*t),L(l),U(4*V,id),pin(4*V),touch(4*V),sites(V),rng(seed){
 for(int t0=0;t0<T;t0++)for(int z=0;z<N;z++)for(int y=0;y<N;y++)for(int x=0;x<N;x++){int v=idx(x,y,z,t0);sites[v]={x,y,z,t0};}
 for(int v=0;v<V;v++)for(int a=0;a<4;a++)for(int b=a+1;b<4;b++){
 int p=plaq.size();array<int,4> e{4*v+a,4*step(v,a)+b,-(4*step(v,b)+a)-1,-(4*v+b)-1};plaq.push_back(e);for(int i:e)touch[i<0?-i-1:i].push_back(p);}
 for(int z=0;z<N;z+=L)for(int y=0;y<N;y+=L)for(int x=0;x<N;x+=L)for(int a=0;a<3;a++){
 int v=idx(x,y,z,0);vector<int> p;for(int k=0;k<L;k++){int i=4*v+a;if(pin[i])throw runtime_error("overlap");pin[i]=1;p.push_back(i);v=step(v,a);}
 paths.push_back(p);anchors.push_back({x,y,z,a});}
 if(hot)for(int i=0;i<(int)U.size();i++)if(!pin[i])U[i]=haar();
 }
 int idx(int x,int y,int z,int t)const{return ((t*N+z)*N+y)*N+x;}
 int step(int v,int a)const{auto s=sites[v];s[a]=(s[a]+1)%(a==3?T:N);return idx(s[0],s[1],s[2],s[3]);}
 Q haar(){Q q{norm(rng),norm(rng),norm(rng),norm(rng)};double r=sqrt(q.a*q.a+q.b*q.b+q.c*q.c+q.d*q.d);return {q.a/r,q.b/r,q.c/r,q.d/r};}
 double traceP(int p,int repl=-1,Q val={0,0,0,0})const{Q q=id;for(int s:plaq[p]){int i=s<0?-s-1:s;Q h=i==repl?val:U[i];q=q*(s<0?h.bar():h);}return q.a;}
 double local(int i,Q h)const{double s=0;for(int p:touch[i])s-=traceP(p,i,h);return s;}
 double energy()const{double s=0;for(int p=0;p<(int)plaq.size();p++)s-=traceP(p);return s;}
 double score(int i)const{return local(i,gen*U[i]);}
 double dot(Q x,Q y){return x.a*y.a+x.b*y.b+x.c*y.c+x.d*y.d;}
 Q scale(Q x,double t){return {t*x.a,t*x.b,t*x.c,t*x.d};}
 Q add(Q x,Q y){return {x.a+y.a,x.b+y.b,x.c+y.c,x.d+y.d};}
 Q vmf(Q a,double k){
  if(k<1e-14){tries++;yes++;return haar();}
  if(k<.5){for(;;){Q q=haar();tries++;if(uni(rng)<exp(k*(dot(a,q)-1))){yes++;return q;}}}
  gamma_distribution<double> g(1.5,1/k);double x;
  for(;;){x=g(rng);tries++;if(x<=2&&uni(rng)<sqrt(1-x/2)){yes++;break;}}
  Q z;double n;
  do{z=haar();z=add(z,scale(a,-dot(z,a)));n=sqrt(dot(z,z));}while(n<1e-12);
  return add(scale(a,1-x),scale(z,sqrt(max(0.0,x*(2-x)))/n));
 }
 Q staple(int i){return {-local(i,{1,0,0,0}),-local(i,{0,1,0,0}),-local(i,{0,0,1,0}),-local(i,{0,0,0,1})};}
 void heatControl(){
  for(int i=0;i<(int)U.size();i++)if(!pin[i]){Q h=staple(i),v=haar();if(abs(local(i,v)+dot(h,v))>1e-9)throw runtime_error("staple orientation");break;}
  for(double k:{0.0,.2,.5,2.0,12.0,50.0}){double m=0,m2=0;int n=24000;
    for(int j=0;j<n;j++){Q q=vmf({1,0,0,0},k);if(abs(dot(q,q)-1)>1e-10)throw runtime_error("quaternion norm");m+=q.a;m2+=q.a*q.a;}
    m/=n;m2/=n;double w=0,e=0;int bins=100000;for(int j=0;j<bins;j++){double t=-1+2*(j+.5)/bins;double q=sqrt(1-t*t)*exp(k*(t-1));w+=q;e+=t*q;}double exact=e/w,se=sqrt(max(0.0,m2-m*m)/n);
    if(abs(m-exact)>5*se+1e-4)throw runtime_error("vMF moment mismatch");
    cerr<<"vmf k="<<k<<" mean="<<m<<" target="<<exact<<" se="<<se<<"\n";
  }yes=tries=0;
 }
 void sweep(double beta){for(int i=0;i<(int)U.size();i++){if(pin[i])continue;Q h=staple(i);double n=sqrt(dot(h,h));U[i]=vmf(n>1e-14?scale(h,1/n):id,beta*n);}}
 void control(){for(int i=0;i<(int)U.size();i++)if(!pin[i]){Q old=U[i],h=haar();double a=energy(),d=local(i,h)-local(i,old);U[i]=h;double b=energy();U[i]=old;if(abs((b-a)-d)>1e-9)throw runtime_error("local energy mismatch");break;}
 int i=paths[0][0];double e=1e-6;Q h1=Q{cos(e),sin(e),0,0}*U[i],h2=Q{cos(e),-sin(e),0,0}*U[i];if(abs((local(i,h1)-local(i,h2))/(2*e)-score(i))>1e-8)throw runtime_error("score derivative mismatch");}
 int dist(int i,int j){auto a=sites[i/4],b=sites[j/4];int d=0;for(int k=0;k<3;k++){int q=abs(a[k]-b[k]);d+=min(q,N-q);}return d;}
 bool disjoint(int i,int j){for(int p:touch[i])for(int q:touch[j])if(p==q)return false;return true;}
 void record(int sample){
 double E=-energy()/plaq.size();
 // all scores, same selected direction; group by exact spatial midpoint-start separation
 vector<double> mid(paths.size()),spread(paths.size()),far1(paths.size()),far2(paths.size());
 for(int i=0;i<(int)paths.size();i++){auto p=paths[i];mid[i]=score(p[L/2]);double s=0;for(int j:p)s+=score(j);spread[i]=s/L;far1[i]=score(p[L/4]);far2[i]=score(p[(3*L)/4]);}
 double mu=accumulate(mid.begin(),mid.end(),0.0)/mid.size();
 double mu_sp=accumulate(spread.begin(),spread.end(),0.0)/spread.size();
 cout<<sample<<","<<E<<","<<double(yes)/max(1LL,tries)<<","<<mu<<","<<mu_sp;
 // score cross-products across disjoint plaquette stars binned by midpoint-start spatial distance
 for(int d=1;d<=3*N/2;d++){double q=0,l=0,r=0;int n=0;for(int i=0;i<(int)paths.size();i++)for(int j=i+1;j<(int)paths.size();j++){if(anchors[i][3]!=anchors[j][3])continue;int a=paths[i][L/2],b=paths[j][L/2];if(dist(a,b)!=d||!disjoint(a,b))continue;q+=mid[i]*mid[j];l+=mid[i];r+=mid[j];n++;}if(n)cout<<","<<d<<":"<<n<<":"<<q/n<<":"<<l/n<<":"<<r/n;}
 if(L>=4){double q=0,l=0,r=0;int n=0;for(int i=0;i<(int)paths.size();i++)if(disjoint(paths[i][L/4],paths[i][(3*L)/4])){q+=far1[i]*far2[i];l+=far1[i];r+=far2[i];n++;}if(n)cout<<",same:"<<n<<":"<<q/n<<":"<<l/n<<":"<<r/n;}
 for(int i=0;i<(int)U.size();i++)if(pin[i]&&(U[i].a!=1||U[i].b!=0||U[i].c!=0||U[i].d!=0))throw runtime_error("pin changed");
 cout<<"\n";
 }
};
int main(int argc,char**argv){int N=atoi(argv[1]),T=atoi(argv[2]),L=atoi(argv[3]),seed=atoi(argv[5]),hot=atoi(argv[6]),burn=atoi(argv[7]),samples=atoi(argv[8]),thin=atoi(argv[9]);double beta=atof(argv[4]);Lat x(N,T,L,seed,hot);x.control();x.heatControl();cerr<<"controls passed: "<<N<<","<<T<<","<<L<<","<<beta<<","<<seed<<","<<hot<<",paths="<<x.paths.size()<<"\n";for(int i=0;i<burn;i++)x.sweep(beta);for(int i=0;i<samples;i++){for(int j=0;j<thin;j++)x.sweep(beta);x.record(i);} }

