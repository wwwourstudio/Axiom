"""Original, local coordinate-to-RGB regression. No external model, no network."""
import argparse, hashlib, json, math, pathlib, time
import numpy as np
from PIL import Image

W,H=256,128
REGIONS={'dev':(40,52),'heldout':(120,132),'fresh':(208,220)}
# All rows and RGB channels in these yaw columns are excluded from fitting.
MASKS={k:np.arange(lo,hi) for k,(lo,hi) in REGIONS.items()}
TRAIN=np.array([x for x in range(W) if all(x not in m for m in MASKS.values())])
CANDIDATES=((12,16,.01),(24,32,.01),(36,48,.01),(24,32,.1),(36,48,.1),(48,64,.1))

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def decode_image(path, expected):
    assert sha(path)==expected,'input hash does not match admitted photo'
    with Image.open(path) as im:
        assert im.width == 2 * im.height and im.width >= W, 'not a 2:1 panorama'
        assert im.width <= 8192, 'input too large'
        src=np.asarray(im.convert('RGB'))
    # Pixel center sampling, independently per location. No filter crosses split.
    xx=((np.arange(W)+.5)*src.shape[1]/W).astype(int)
    yy=((np.arange(H)+.5)*src.shape[0]/H).astype(int)
    return src[np.ix_(yy,xx)].astype(float)/255, list(src.shape[:2][::-1])

def basis(kx,ky):
    lon=2*math.pi*(np.arange(W)+.5)/W
    lat=math.pi*(np.arange(H)+.5)/H
    x=np.column_stack([np.ones(W)]+[f(k*lon) for k in range(1,kx+1) for f in (np.cos,np.sin)])
    y=np.column_stack([np.cos(k*lat) for k in range(ky+1)])
    return x,y

def fit(train_rgb,kx,ky,reg):
    """Exact minimizer of separably regularized Fourier-coordinate RGB decoder."""
    x,y=basis(kx,ky)
    xx=x[TRAIN]
    # This function only receives training columns, no target image or dev inputs.
    assert train_rgb.shape==(H,len(TRAIN),3)
    sy=np.linalg.solve(y.T@y+reg*np.eye(y.shape[1]),y.T)
    sx=np.linalg.solve(xx.T@xx+reg*np.eye(xx.shape[1]),xx.T)
    coeff=np.stack([sy@train_rgb[:,:,c]@sx.T for c in range(3)],axis=-1)
    return coeff

def predict(coeff,kx,ky):
    x,y=basis(kx,ky)
    return np.clip(np.stack([y@coeff[:,:,c]@x.T for c in range(3)],axis=-1),0,1)

def baselines(train):
    near=np.empty((H,W,3)); linear=near.copy()
    for x in range(W):
        dr=(TRAIN-x)%W; dl=(x-TRAIN)%W
        ri=np.argmin(dr); li=np.argmin(dl)
        r,l=dr[ri],dl[li]
        near[:,x]=train[:,li if l<=r else ri]
        linear[:,x]=train[:,li] if l+r==0 else (r*train[:,li]+l*train[:,ri])/(l+r)
    return near,linear

def metric(pred,truth,cols):
    err=(pred[:,cols]-truth[:,cols])
    mse=float(np.mean(err**2))
    return {'pixels':int(H*len(cols)), 'rgbMSE':mse,'psnrDb':None if mse==0 else float(-10*math.log10(mse)), 'rgbMAE':float(np.mean(np.abs(err)))}

def trajectory(pred,truth,name):
    lo,hi=REGIONS[name]; width=6
    route=list(range(lo,hi-width+1))+list(range(hi-width-1,lo-1,-1))
    frames=[pred[:,x:x+width] for x in route]
    gt=[truth[:,x:x+width] for x in route]
    errors=[float(np.mean((f-g)**2)) for f,g in zip(frames,gt)]
    # Difference of frame changes: measures continuity relative to actual image view.
    deltas=[float(np.mean(((b-a)-(gb-ga))**2)) for a,b,ga,gb in zip(frames,frames[1:],gt,gt[1:])]
    # Adjacent camera views overlap, so the texture must not drift in shared columns.
    overlap=[]
    for i in range(len(route)-1):
        a,b=frames[i:i+2]; d=route[i+1]-route[i]
        overlap.append(float(np.max(np.abs((a[:,1:]-b[:,:-1]) if d==1 else (a[:,:-1]-b[:,1:])))))
    return {'centers':route,'windowWidth':width,'frameRgbMSE':float(np.mean(errors)), 'frameChangeRgbMSE':float(np.mean(deltas)), 'maxSharedColumnDiscontinuity':max(overlap),'revisitExact':bool(np.array_equal(frames[0],frames[-1]))}

def bench(fn,repeats=50):
    fn()
    t=time.perf_counter()
    for _ in range(repeats): fn()
    return (time.perf_counter()-t)*1e3/repeats

def run(args):
    truth,dims=decode_image(pathlib.Path(args.image),args.sha256)
    train=truth[:,TRAIN].copy()
    near,linear=baselines(train)
    const=np.broadcast_to(train.mean(axis=(0,1)),truth.shape)
    sweeps=[]
    for kx,ky,reg in CANDIDATES:
        t=time.perf_counter(); co=fit(train,kx,ky,reg); fitms=(time.perf_counter()-t)*1000
        p=predict(co,kx,ky)
        sweeps.append((metric(p,truth,MASKS['dev'])['rgbMSE'],kx,ky,reg,co,fitms))
    _,kx,ky,reg,co,fitms=min(sweeps,key=lambda x:x[0])
    pred=predict(co,kx,ky)
    # Freeze selected configuration before test/fresh metrics.
    model={'format':'axiom-photo-fourier-rgb-v1','dimensions':[W,H],'kx':kx,'ky':ky,'ridge':reg,'coefficients':co.tolist(),'sourceSha256':args.sha256}
    out=pathlib.Path(args.out); out.mkdir(exist_ok=True,parents=True)
    mp=out/'model.json'; mp.write_text(json.dumps(model,separators=(',',':'))+'\n')
    result={'sourceSha256':args.sha256,'sourceDimensions':dims,'sampleDimensions':[W,H],'trainColumns':len(TRAIN),'holdoutRegions':REGIONS,'pixelSampling':'nearest source center, no cross-region filtering','modelSha256':sha(mp),'modelBytes':mp.stat().st_size,'modelParameters':int(co.size), 'fitWallMs':fitms,'validationCandidates':[{'kx':a[1],'ky':a[2],'ridge':a[3],'devMSE':a[0]} for a in sweeps],'selected':{'kx':kx,'ky':ky,'ridge':reg},'zeroWeightTrain':metric(np.zeros_like(truth),truth,TRAIN),'metrics':{},'trajectories':{},'decodeWallMs':{}}
    for name,p in [('zeroWeights',np.zeros_like(truth)),('trainMean',const),('nearestKnown',near),('horizontalLinear',linear),('learnedFourier',pred),('directSource',truth)]:
        result['metrics'][name]={k:metric(p,truth,v) for k,v in [('train',TRAIN),*MASKS.items()]}
        result['trajectories'][name]={k:trajectory(p,truth,k) for k in ['heldout','fresh']}
    result['decodeWallMs']['learnedFullFrame']=bench(lambda:predict(co,kx,ky))
    result['decodeWallMs']['directSourceCopyFullFrame']=bench(lambda:truth.copy())
    result['decodeWallMs']['directSourceViewCopy']=bench(lambda:truth[:,208:214].copy())
    result['decodeWallMs']['cachedLearnedViewCopy']=bench(lambda:pred[:,208:214].copy())
    result['limits']='One fixed photo, no novel geometry, no photographic generation beyond coordinate regression. Baselines are not models; direct-source uses withheld ground truth. No action-conditioned learner, no general decoder, no proof.'
    (out/'results.json').write_text(json.dumps(result,indent=2)+'\n')
    def img(p): return Image.fromarray(np.uint8(np.round(255*np.clip(p,0,1))))
    img(pred).save(out/'learned.png')
    img(truth).save(out/'direct.png')
    print(json.dumps(result,indent=2))

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('image');ap.add_argument('sha256');ap.add_argument('out');run(ap.parse_args())
