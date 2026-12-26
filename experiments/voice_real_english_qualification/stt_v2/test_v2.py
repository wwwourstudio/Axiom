import unittest
import numpy as np
from train_v2 import beam_decode,char_bigram,widened_context,ALPHABET
class Tests(unittest.TestCase):
    def test_ctc_prefix_repeat_blank(self):
        K=len(ALPHABET);z=np.full((5,K),-25.);z[np.arange(5),[1,1,0,1,2]]=25
        lm=char_bigram([{"y":[1,1,2]}]);self.assertEqual(beam_decode(z,lm,.15),"aab")
    def test_all_blank(self):
        z=np.full((4,len(ALPHABET)),-25.);z[:,0]=25
        self.assertEqual(beam_decode(z,char_bigram([{"y":[1]}]),0),"")
    def test_wide_shape_finite(self):
        z=np.ones((5,160));x=widened_context(z);self.assertEqual(x.shape,(5,288));self.assertTrue(np.isfinite(x).all())
    def test_char_bigram_normalized(self):
        lm=char_bigram([{"y":[1,1,2]}]);self.assertTrue(np.allclose(np.exp(lm[:,1:]).sum(1),1))
if __name__=="__main__":unittest.main()
