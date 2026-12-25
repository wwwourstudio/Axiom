"""Author: Uncle Ted.
Research JEPA-style predictive vision experiment on original synthetic interface raster arrays.
Fixed target encoder, trained nonlinear context predictor; no original Awwwards screenshots.
"""
import argparse, hashlib, json, pathlib, platform, time
import numpy as np

W,H,G=96,64,8
TRAIN_FAMILIES=('center_hero','split_hero','left_rail','editorial','card_catalog','dashboard')
HOLDOUT_FAMILIES=('form_preview','timeline_story')
P=G*G
F=4
SEED=15391

def draw(seed,kind):
    rng=np.random.default_rng(seed)
    # Invented palettes sampled, not extracted from any reviewed site.
    dark=bool(rng.integers(2)); bg=rng.uniform(.065,.21,3) if dark else rng.uniform(.82,.96,3)
    ink=np.clip(bg + (.68 if dark else -.70),0,1)
    panel=np.clip(bg + (.115 if dark else -.10),0,1)
    accent=rng.uniform(.2,.8,3); accent[int(rng.integers(3))]=.94 if dark else .14
    img=np.broadcast_to(bg,(H,W,3)).copy().astype(np.float32)
    scale=int(rng.integers(1,3)); margin=int(rng.integers(3,7)); dense=int(rng.integers(2,5))
    def rect(x,y,w,h,c):
        x,y,w,h=map(int,(x,y,w,h)); x2,y2=min(W,x+w),min(H,y+h)
        if x2>max(x,0) and y2>max(y,0):
            img[max(y,0):y2,max(x,0):x2]=c
    def lines(x,y,w,n,size=1):
        for k in range(n):
            rect(x,y+k*(size+2),max(3,int(w*rng.uniform(.60,1))),size,ink)
    def picture(x,y,w,h):
        rect(x,y,w,h,panel); rect(x+w//4,y+h//5,max(3,w//3),max(3,h//2),accent)
        rect(x+w//2,y+h//2,max(3,w//4),max(2,h//3),np.clip(accent*.64+.17,0,1))
    def card(x,y,w,h):
        rect(x,y,w,h,panel)
        rect(x+2,y+2,max(2,w//2),max(2,h//3),accent)
        lines(x+2,y+h//2,w-4, max(1,min(3,h//5)),1)
    def button(x,y,w=15):
        rect(x,y,w,4+scale,accent); rect(x+2,y+2,max(2,w-5),1,ink)
    def nav(top=3):
        rect(margin,top,12,3,ink)
        for j in range(3): rect(W//2-8+j*10,top+1,6,1,ink)
        button(W-margin-15,top-1)
        rect(margin,top+7,W-2*margin,1,panel)
    nav()
    if kind=='center_hero':
        lines(24,15,47,2,scale+2); lines(31,28,34,2); button(40,37)
        for j in range(3): card(margin+j*30,46,27,14)
    elif kind=='split_hero':
        lines(margin+2,16,39,3,scale+1); lines(margin+2,33,33,dense); button(margin+2,47); picture(53,15,37,41)
    elif kind=='left_rail':
        rect(margin,14,21,46,panel); lines(margin+3,17,15,8)
        lines(31,15,57,2,scale+1)
        for j in range(2): card(31+j*30,29,27,28)
    elif kind=='editorial':
        lines(margin+2,14,59,2,scale+2); picture(margin+2,26,54,21)
        lines(62,27,27,dense+2); lines(margin+2,51,56,3)
    elif kind=='card_catalog':
        lines(margin+2,14,42,1,scale+2)
        for j in range(6): card(margin+(j%3)*30,23+(j//3)*19,27,16)
    elif kind=='dashboard':
        lines(margin,15,26,1,scale+1)
        for j in range(3): card(margin+j*30,22,27,13)
        picture(margin,39,55,20); lines(64,40,26,dense+1)
    elif kind=='form_preview':
        # Holdout family: no examples from this composition during fitting.
        lines(margin+2,13,36,2,scale+1)
        for j in range(dense): 
            y=26+j*5; rect(margin+2,y,35,3,panel); rect(margin+4,y+1,12,1,ink)
        button(margin+2,52,30); picture(49,14,41,46)
    elif kind=='timeline_story':
        # Holdout family: alternating visual/text sections.
        lines(27,13,42,1,scale+2); rect(47,23,2,36,accent)
        for j in range(3):
            y=25+j*12; x=margin if j%2==0 else 53
            picture(x,y,33,10); lines(53 if j%2==0 else margin,y+1,33,2)
    else: raise ValueError(kind)
    return np.clip(img,0,1)

def target_encoder(img):
    # Locally pooled RGB and luminance standard deviation: fixed visual target embedding.
    t=img.reshape(G,H//G,G,W//G,3).transpose(0,2,1,3,4)
    mean=t.mean((2,3)); lum=t@np.array([.2126,.7152,.0722],np.float32)
    return np.concatenate((mean,lum.std((2,3))[...,None]),axis=-1).reshape(P,F).astype(np.float32)

def create(n,families,seed):
    rng=np.random.default_rng(seed); maps=[]; masks=[]; indices=[]; hashes=[]
    for i in range(n):
        fam=families[i%len(families)]; image=draw(seed*100000+i,fam)
        hashes.append(hashlib.sha256(image.tobytes()).hexdigest())
        maps.append(target_encoder(image)); indices.append(fam)
        # Mask 40% cells including contiguous rectangle; never expose hidden features.
        mask=np.zeros((G,G),bool)
        yy,xx=rng.integers(0,5,size=2); mask[yy:yy+3,xx:xx+3]=True
        mask=mask.ravel(); ids=rng.choice(np.flatnonzero(~mask),25-int(mask.sum()),replace=False); mask[ids]=True
        masks.append(mask)
    y=np.asarray(maps,np.float32); m=np.asarray(masks)
    x=np.concatenate(((y*(~m[...,None])).reshape(n,-1),m.astype(np.float32)),axis=1)
    return x,y,m,np.asarray(indices),hashes

def evaluate(pred,y,m):
    return float(np.mean((pred[m]-y[m])**2))

def local_baseline(y,m):
    # Masked embeddings replaced by inverse-distance average from visible cells only.
    n=len(y); pos=np.indices((G,G)).reshape(2,-1).T
    dist=np.abs(pos[:,None]-pos[None,:]).sum(2)
    weights=1/np.maximum(dist,1)**2
    w=weights[None,:,:]*(~m[:,None,:])
    return np.einsum('nij,njf->nif',w,y)/w.sum(2)[...,None]

def mlp(x,p):
    h=np.tanh(x@p[0]+p[1]); return h,(h@p[2]+p[3]).reshape(len(x),P,F)

def run(out):
    out.mkdir(parents=True,exist_ok=True)
    t=time.monotonic()
    tx,ty,tm,tf,th=create(1200,TRAIN_FAMILIES,71)
    vx,vy,vm,vf,vh=create(240,TRAIN_FAMILIES,83)
    hx,hy,hm,hf,hh=create(320,HOLDOUT_FAMILIES,97)
    assert not(set(th)&set(hh)) and not(set(vh)&set(hh)) and not set(tf)&set(hf)
    for x,y,m in [(tx,ty,tm),(vx,vy,vm),(hx,hy,hm)]:
        assert np.all(x[:,:P*F].reshape(y.shape)[m]==0) and np.all(m.sum(1)==25)
    rng=np.random.default_rng(SEED); hidden=36
    # A fixed target encoder, neural context encoder + predictor train by masked embedding regression.
    p=[rng.normal(0,.05,(tx.shape[1],hidden)).astype(np.float32),np.zeros(hidden,np.float32),rng.normal(0,.035,(hidden,P*F)).astype(np.float32),np.zeros(P*F,np.float32)]
    initial=[v.copy() for v in p]
    train_mean=ty.mean(0)
    def mean_pred(y):return np.broadcast_to(train_mean,y.shape)
    def scores(x,y,m,par):return evaluate(mlp(x,par)[1],y,m)
    # Fit validation only; no holdout score enters training or selection.
    mom=[np.zeros_like(v) for v in p]; sq=[np.zeros_like(v) for v in p]
    best=None; steps=0
    for epoch in range(60):
        for ids in np.array_split(rng.permutation(len(tx)),24):
            x,y,m=tx[ids],ty[ids],tm[ids]; h,v=mlp(x,p)
            d=((v-y)*m[...,None]*(2/(m.sum()*F))).reshape(len(ids),-1)
            dh=(d@p[2].T)*(1-h*h)
            grads=[x.T@dh,dh.sum(0),h.T@d,d.sum(0)]
            steps+=1
            for a,g,mm,ss in zip(p,grads,mom,sq):
                mm*=.9; mm+=.1*g; ss*=.999; ss+=.001*g*g
                a-=.0025*(mm/(1-.9**steps))/(np.sqrt(ss/(1-.999**steps))+1e-8)
        mse=scores(vx,vy,vm,p)
        if best is None or mse<best[0]: best=(mse,epoch+1,[z.copy() for z in p])
    p=best[2]
    result={}
    for key,x,y,m,f in [('train',tx,ty,tm,tf),('validation',vx,vy,vm,vf),('holdout',hx,hy,hm,hf)]:
        trained=mlp(x,p)[1]; before=mlp(x,initial)[1]; local=local_baseline(y,m); avg=mean_pred(y)
        result[key]={'beforeTraining':evaluate(before,y,m),'trained':evaluate(trained,y,m),'trainingMeanBaseline':evaluate(avg,y,m),'visibleLocalInterpolationBaseline':evaluate(local,y,m),'perFamily':{str(k):{'trained':evaluate(trained[f==k],y[f==k],m[f==k]),'visibleLocalInterpolationBaseline':evaluate(local[f==k],y[f==k],m[f==k])} for k in np.unique(f)}}
    np.savez_compressed(out/'interface-predictor.npz',w0=p[0],b0=p[1],w1=p[2],b1=p[3])
    raw=(out/'interface-predictor.npz').read_bytes()
    # Verify checkpoint readback numerically on held-out context.
    with np.load(out/'interface-predictor.npz',allow_pickle=False) as n:
        loaded=[n[k] for k in ('w0','b0','w1','b1')]
        assert np.array_equal(mlp(hx,loaded)[1],mlp(hx,p)[1])
    out_data={'author':'Uncle Ted.','hardware':platform.machine(),'python':platform.python_version(),'numpy':np.__version__,'source':'Deterministic original raster UI fixtures; no Awwwards assets, screenshots, code, or outside data.','imageShape':[H,W,3],'targetEmbedding':'8x8 patches each pooled RGB + luminance std (fixed encoder)','maskedCells':25,'samples':{'train':len(tx),'validation':len(vx),'frozenLayoutFamilyHoldout':len(hx)},'trainFamilies':TRAIN_FAMILIES,'heldOutFamilies':HOLDOUT_FAMILIES,'seeds':{'train':71,'validation':83,'holdout':97,'model':SEED},'uniqueRasterHashes':len(set(th+vh+hh)),'holdoutRasterOverlap':0,'params':sum(v.size for v in p),'adamUpdates':steps,'epochs':60,'selectedEpoch':best[1],'metricsMaskedEmbeddingMSE':result,'weightArchiveBytes':len(raw),'weightArchiveSHA256':hashlib.sha256(raw).hexdigest(),'checkpointReplayExact':True,'seconds':time.monotonic()-t,'limits':'Prediction of fixed visual feature embeddings, not original image pixel reconstruction or learned target encoder. Synthetic low-res UI mosaics use rectangles and typography strokes; no real-world browser layout, accessibility, visual quality, generalization to Awwwards, or production capability claims.'}
    (out/'readout.json').write_text(json.dumps(out_data,indent=2)+'\n')
    # Generated demonstration raster contact sheet only, never third-party pixels.
    imgs=[draw(9700000+i,k) for i,k in enumerate(HOLDOUT_FAMILIES)]
    sheet=np.concatenate(imgs,axis=1)
    (out/'heldout-examples.ppm').write_bytes(f'P6\n{sheet.shape[1]} {sheet.shape[0]}\n255\n'.encode()+np.rint(sheet*255).astype(np.uint8).tobytes())
    print(json.dumps(out_data,indent=2))
if __name__=='__main__':
    cli=argparse.ArgumentParser(); cli.add_argument('--output',required=True,type=pathlib.Path); args=cli.parse_args(); run(args.output)
