import numpy as np
D=16

def geometry(p,x,y):
 sx,sy,sr,mh,phase,water,hue,light=p
 n=len(x);f=np.zeros((n,D),np.float32)
 def blend(index,a):
  a=np.asarray(a,dtype=np.float32).reshape(-1);f[:]*=(1-a[:,None]);f[:,index]+=a
 # sky
 upper=y<=.33
 t=np.clip(y/.36,0,1);u=np.clip((y-.33)/.25,0,1)
 f[:,0]=np.where(upper,1-t,0);f[:,1]=np.where(upper,t,1-u);f[:,2]=np.where(upper,0,u)
 dist=np.sqrt((x-sx)**2+(y-sy)**2)
 blend(3,np.clip(1-dist/(sr*2.7),0,1)**2*.48)
 disk=dist<sr;sun_t=np.clip((y-(sy-sr))/(2*sr),0,1)
 f[disk]=0; f[disk,4]=1-sun_t[disk];f[disk,5]=sun_t[disk]
 for yy,seed in [(0.18,.73),(0.29,.11)]:
  stripe=(np.abs(y-yy-.012*np.sin(22*x+seed+phase))<.008)&(np.sin(14*x+seed+phase)>.35)
  blend(6,stripe*.34)
 horizon=.61+.025*(water-.5)
 r1=.46-mh*(.65*np.sin(7*x+phase)+.28*np.sin(18*x+.6*phase)+.20*np.sin(32*x))
 r2=.54-.06*np.sin(10*x+2.1+phase)-.034*np.sin(27*x+1.3)
 far=(y>=r1)&(y<horizon);t=np.clip((y-r1)/.22,0,1)*.22
 f[far]=0;f[far,7]=1-t[far];f[far,8]=t[far]
 near=(y>=r2)&(y<horizon);t=np.clip((y-r2)*2,0,1)
 f[near]=0;f[near,9]=1-t[near];f[near,10]=t[near]
 lake=y>=horizon;t=np.clip((y-horizon)/(1-horizon),0,1)
 f[lake]=0;f[lake,11]=1-t[lake];f[lake,12]=t[lake]
 ripple=np.sin(y*190+np.sin(x*22)*1.8)>.72
 blend(13,lake*ripple*.17)
 # use safe positive denominator on lake pixels only
 den=np.maximum(.001,.045+.22*(y-horizon))
 path=np.exp(-((x-sx)/den)**2)*np.clip(1-(y-horizon)*1.6,0,1)
 blend(14,lake*path*np.where(ripple,.76,.27))
 shore=(y>.88+.055*np.cos(9*x+1.4))&((x<.26)|(x>.74))
 f[shore]=0;f[shore,15]=1
 # one geometry packet expands to a feature vector with style parameters
 return np.concatenate([f,f*hue,f*light,f*water],axis=1)
def teacher(p,x,y):
 # The teacher defines the palette used ONLY to form enrolled targets.
 sx,sy,sr,mh,phase,water,hue,light=p
 g=geometry(p,x,y)
 palette=np.array([[29+40*hue,35+12*hue,83-18*hue],[132+61*hue,85+26*hue,133-45*hue],[249,138+42*light,88+38*hue],[255,192+20*light,100],[255,249,189],[255,200,110],[251,178,173],[111-28*hue,71+10*hue,115-5*hue],[191,111,123],[48-9*hue,52+7*hue,88+5*hue],[90,75,118],[120+25*hue,88+12*light,132],[22,51+15*water,78+18*water],[178,145,162],[255,190,112],[19,30,50]],np.float32)
 return g[:,:D]@palette/255
