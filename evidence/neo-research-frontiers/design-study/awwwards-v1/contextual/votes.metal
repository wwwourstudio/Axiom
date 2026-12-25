#include <metal_stdlib>
using namespace metal;
uint mix32(uint a){a^=a>>16;a*=0x7feb352d;a^=a>>15;a*=0x846ca68b;a^=a>>16;return a;}
kernel void votes(device uint4* notes [[buffer(0)]], constant uint* ratings [[buffer(1)]],constant uint* profiles [[buffer(2)]],constant uint* relevance [[buffer(3)]],uint id [[thread_position_in_grid]]){
 if(id>=1000000)return;uint role=id%10, w[7];for(uint j=0;j<7;j++)w[j]=profiles[role*7+j]*5+1+mix32(id*37+j*2197+0x13ac)%23;
 uint winner=0,second=0,best=0,runner=0;
 for(uint k=0;k<10;k++){uint score=0;for(uint j=0;j<7;j++)score+=w[j]*ratings[k*7+j];score+=relevance[role*10+k]*(95+mix32(id*41+787)%50);score=score*32+(mix32(id*19+k*4177+19)%32);
 if(k==0||score>best){runner=best;second=winner;best=score;winner=k;}else if(k==1||score>runner){runner=score;second=k;}}
 int contribution=-100000,reason=0;for(int j=0;j<7;j++){int delta=int(w[j])*(int(ratings[winner*7+j])-int(ratings[second*7+j]));if(delta>contribution){contribution=delta;reason=j;}}
 int fit=int(95+mix32(id*41+787)%50)*(int(relevance[role*10+winner])-int(relevance[role*10+second]));if(fit>contribution)reason=7;notes[id]=uint4(winner,second,uint(reason)|(role<<8),best-runner);
}
