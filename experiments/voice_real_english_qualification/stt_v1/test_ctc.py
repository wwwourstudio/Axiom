import itertools, unittest
import numpy as np
from scipy.special import logsumexp
from original_stt import ctc, decode, metrics, dist, ALPHABET
class CtcValidation(unittest.TestCase):
    def test_exhaustive_paths(self):
        rng=np.random.default_rng(1); z=rng.normal(size=(4,3)); y=[1,2]
        lp=z-logsumexp(z,axis=1,keepdims=True); paths=[]
        for p in itertools.product(range(3),repeat=4):
            reduced=[i for t,i in enumerate(p) if i and (not t or i!=p[t-1])]
            if reduced==y:paths.append(sum(lp[t,i] for t,i in enumerate(p)))
        self.assertAlmostEqual(ctc(z,y),-logsumexp(paths)/len(y),places=11)
    def test_gradient(self):
        rng=np.random.default_rng(2);z=rng.normal(size=(5,4)); y=[1,1]
        loss,g=ctc(z,y,True)
        for t,i in itertools.product(range(5),range(4)):
            p=z.copy();m=z.copy();p[t,i]+=1e-5;m[t,i]-=1e-5
            self.assertAlmostEqual(g[t,i],(ctc(p,y)-ctc(m,y))/2e-5,places=6)
    def test_impossible_repeat(self):
        with self.assertRaises(ValueError):ctc(np.zeros((2,3)),[1,1])
    def test_decode_and_metrics(self):
        z=np.zeros((5,len(ALPHABET)));z[np.arange(5),[1,1,0,1,2]]=9
        self.assertEqual(decode(z),"aab");self.assertEqual(dist("ab","ac"),1)
        self.assertEqual(metrics([""],["abc"])["CER"],1)
if __name__=="__main__":unittest.main()
