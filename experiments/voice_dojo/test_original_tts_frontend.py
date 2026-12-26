import json, re, unittest
from original_tts_frontend import normalize, LEXICON

# Separately written exact-output fixture corpus after freezing rules.
VALID=[
 ("0","zero"),("17","seventeen"),("39","thirty nine"),("105","one hundred five"),
 ("1,008","one thousand eight"),("3,050,007","three million fifty thousand seven"),
 ("999999999","nine hundred ninety nine million nine hundred ninety nine thousand nine hundred ninety nine"),
 ("-12.30","minus twelve point three zero"),("+4.005","plus four point zero zero five"),
 ("$1.01","one dollar and one cent"),("$21.50","twenty one dollars and fifty cents"),
 ("$0.07","zero dollars and seven cents"),("$100","one hundred dollars"),
 ("2.5%","two point five percent"),("-7%","minus seven percent"),
 ("22nd","twenty second"),("13th","thirteenth"),("101st","one hundred first"),("500th","five hundredth"),
 ("2024-02-29","february twenty ninth two thousand twenty four"),
 ("2031-08-01","august first two thousand thirty one"),
 ("2000-12-31","december thirty first two thousand"),
 ("00:05","twelve oh five A M"),("11:59","eleven fifty nine A M"),("23:10","eleven ten P M"),
 ("18:00","six P M"),("NASA","nasa"),("GPU","G P U"),("QPU","Q P U"),("U.S.","U S"),
 ("e.g.","for example"),("i.e.","that is"),("etc.","et cetera"),("vs.","versus"),("approx.","approximately"),
 ("Hello, world!","hello world"),("The total is $8.25.","the total is eight dollars and twenty five cents"),
 ("Meet at 14:07?","meet at two oh seven P M"),("Please say API.","please say A P I"),
 ("It's ready.","it's ready"),("Thank you.","thank you"),
]
INVALID=[
 "", "   ","0"*4097,"hello\x00", "3/4/2026","4/5","4-5","2025-02-29","2024-13-01","2024-2-3",
 "2024-01-02-3","24:00","12:60","1:02","14:00 PM","$2.001","-$3","01","01234","1,23","1000000000","12.1234567",
 "2th","11st","123A","1.2a","1.2.3","1..2","1+2","St.","Dr.","XZY","A.B.","US","read","lead","bass","wind",
 "Quazzle","hello 🧪","<script>","你好","...","hello \x7f","5 / 2"
]
def spoken(result):return " ".join(t["spoken"] for t in result["tokens"] if t["kind"] in ("word","letter"))
def baseline(text):
    # Casefold and split only, retaining alphanumeric raw data. It has no
    # normalization/lexicon gate and always guesses what can be spoken.
    return " ".join(re.findall(r"[A-Za-z0-9]+(?:['’][A-Za-z]+)*",text.lower()))
class Verification(unittest.TestCase):
    def test_exact_heldout(self):
        for source,expected in VALID:
            with self.subTest(source=source):
                out=normalize(source)
                self.assertEqual(out["status"],"ready",out["issues"])
                self.assertEqual(spoken(out),expected)
                for tok in out["tokens"]:
                    self.assertEqual(tok["source"],source[tok["start"]:tok["end"]])
                    if tok["kind"] in ("word","letter"):self.assertTrue(tok["phonemes"])
    def test_abstain(self):
        for source in INVALID:
            with self.subTest(source=source): self.assertEqual(normalize(source)["status"],"unresolved")
    def test_prosody(self):
        out=normalize("Hello, world?\nThank you!")
        self.assertEqual([(t["pause_ms"],t["contour"]) for t in out["tokens"] if t["kind"]=="boundary"],
          [(150,"continuation"),(350,"question"),(220,"line_break"),(350,"emphasis")])
    def test_typed_phones(self):
        self.assertEqual(normalize("QPU")["tokens"][0]["phonemes"],("K","Y","UW1"))
        self.assertEqual(normalize("Hello")["tokens"][0]["phonemes"],("HH","EH0","L","OW1"))
        self.assertEqual(normalize("lead")["tokens"][0]["phonemes"],())
        self.assertEqual(normalize("Rivlet")["tokens"][0]["status"],"unresolved")
    def test_bounds(self):
        self.assertEqual(normalize(None)["status"],"unresolved")
        self.assertEqual(normalize("999999999 "*400)["status"],"unresolved")
    def test_separate_number_rules(self):
        self.assertEqual(normalize("21st")["tokens"][-1]["spoken"],"first")
        self.assertEqual(normalize("$1.01")["tokens"][-1]["spoken"],"cent")
        self.assertEqual(normalize("1.00")["tokens"][-1]["spoken"],"zero")
if __name__=="__main__":
    suite=unittest.defaultTestLoader.loadTestsFromTestCase(Verification)
    run=unittest.TextTestRunner(verbosity=2).run(suite)
    good=sum(normalize(s)["status"]=="ready" and spoken(normalize(s))==e for s,e in VALID)
    negative=sum(normalize(s)["status"]=="unresolved" for s in INVALID)
    print(json.dumps({"scope":"handwritten US-English normalization fixtures, not speech or natural prosody","ready_cases":len(VALID),"exact":good,"baseline_exact":sum(baseline(s)==e for s,e in VALID),"negative_cases":len(INVALID),"abstained":negative,"lexicon_words":len(LEXICON),"unittest_groups":run.testsRun,"failures":len(run.failures)+len(run.errors)},indent=2))
    raise SystemExit(0 if run.wasSuccessful() else 1)

