import unittest,tempfile, pathlib, hashlib, json, numpy as np
from agent_kit import rank,model_load,feature
ROOT=pathlib.Path(__file__).parent
MODEL=ROOT/'agent-checkpoint.json';SHA=hashlib.sha256(MODEL.read_bytes()).hexdigest()
class TestKit(unittest.TestCase):
 def test_matches_numpy_reference(self):
  m=model_load(MODEL,SHA);w,b,v,c=[np.array(a,dtype=np.float32) for a in m['weights']]
  for row in json.loads((ROOT/'bank.json').read_text())['rows']:
   x=np.array(feature(row['type']),np.float32);ref=1/(1+np.exp(-np.clip(np.tanh(x@w+b)@v+c,-30,30)));got=rank(row['type'],m);self.assertFalse(got['proofVerified'])
   scores={a['tactic']:a['rankingScore'] for a in got['candidates']}
   self.assertTrue(np.allclose([scores[a] for a in m['tactics']],ref,atol=1e-6))
 def test_hash_and_size(self):
  with self.assertRaises(ValueError):model_load(MODEL,'0'*64)
  with tempfile.TemporaryDirectory() as d:
   p=pathlib.Path(d)/'bad';p.write_bytes(b'x'*140000)
   with self.assertRaises(ValueError):model_load(p,'')
 def test_no_empty_or_oversized(self):
  m=model_load(MODEL,SHA)
  for text in ('','x'*17000):
   with self.assertRaises(ValueError):rank(text,m)
if __name__=='__main__':unittest.main()
