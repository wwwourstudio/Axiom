"""Offline aggregate validation and synthetic numerical checks; no private data."""
import json,math,unittest,sys
from pathlib import Path
import numpy as np
ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/"prosody"))
sys.path.insert(0,str(ROOT/"acoustic"))
import text_prosody_branches as p
import acoustic_envelope_v1 as a
def read(path):return json.loads((ROOT/path).read_text())
class Tests(unittest.TestCase):
    def test_prosody_calibration(self):
        for hz in (117,173,239):
            fixture=.1*np.sin(2*np.pi*hz*np.arange(p.RATE)/p.RATE);sample,*_=p.extract(fixture)
            self.assertGreater(np.isfinite(sample).sum(),30);self.assertLess(abs(np.nanmedian(sample)-hz),2)
    def test_acoustic_relative_amplitude_invariance(self):
        x=np.random.default_rng(962).normal(0,.05,a.RATE);za,ra=a.spectra(x);zb,rb=a.spectra(x*.5)
        self.assertLess(np.max(abs(za-zb)),1e-8);self.assertLess(np.max(abs(ra*.5-rb)),1e-12)
    def test_stt_no_promotion(self):
        v1=read("stt_v1/aggregate_private_stt.json");v2=read("stt_v2/aggregate_stt_v2.json")
        self.assertEqual(v1["split"],{"train":36,"development":12,"heldout":12})
        self.assertEqual(v2["split"],{"train":48,"development":12,"heldout":12});self.assertEqual(v2["old_consumed_test_now_train"],12)
        self.assertFalse(v1["beats_both_heldout_CER_and_WER"]);self.assertFalse(v2["beats_both_CER_WER"])
        self.assertFalse(v2["natural_transcription_qualification"])
        self.assertAlmostEqual(v1["heldout"]["WER"],154/151);self.assertAlmostEqual(v2["selected_heldout"]["WER"],147/146)
    def test_prosody_no_promotion(self):
        d=read("prosody/text-prosody-metrics.json");m=d["metrics"]
        self.assertEqual(d["counts"],{"train":33,"development":10,"heldout":12})
        self.assertGreater(m["selected_branch_heldout"]["normalized_mse"],m["baseline"]["normalized_mse"])
        self.assertFalse(d["audio_generated"]);self.assertFalse(m["candidate_weights_persisted"])
    def test_acoustic_narrow_gain_only(self):
        d=read("acoustic/acoustic-envelope-metrics.json")
        before=d["heldout_baseline"]["clip_equal_mse_db2"];after=d["heldout_candidate"]["clip_equal_mse_db2"]
        self.assertAlmostEqual(d["relative_mse_reduction"],1-after/before)
        self.assertAlmostEqual(d["relative_mse_reduction"],.1543681865741675)
        self.assertEqual(d["heldout_candidate"]["clips"],12);self.assertEqual(d["heldout_candidate"]["frames"],3547)
        self.assertFalse(d["promotion"]);self.assertFalse(d["original_audio_generated"]);self.assertFalse(d["audio_or_weights_exported"])
    def test_aggregate_schema_no_raw_fields(self):
        forbidden={"text","transcript","prediction","predictions","id","clip_id","weights","audio","path","file","donor_identity"}
        def walk(x):
            if isinstance(x,dict):
                self.assertFalse(set(x)&forbidden)
                for v in x.values():walk(v)
            elif isinstance(x,list):
                for v in x:walk(v)
        for n in ("stt_v1/aggregate_private_stt.json","stt_v2/aggregate_stt_v2.json","prosody/text-prosody-metrics.json","acoustic/acoustic-envelope-metrics.json"):walk(read(n))
if __name__=="__main__":unittest.main()
