import hashlib,html,json,subprocess,sys,unittest
from pathlib import Path
from static_jsx_edit import PREFIX,SUFFIX,propose,accept,HTML_DEPENDENCY_SHA256
from scoped_content_edit import digest,propose as html_propose
ROOT=Path(__file__).parent
INNER='<main>\n    <h1 data-axiom-edit-id="heading">Synthetic workspace</h1>\n    <p data-axiom-edit-id="status">Synced collections</p>\n    <p id="note">Untouched note</p>\n  </main>'
SOURCE=PREFIX+INNER+SUFFIX
SCOPE={"artifact_id":"fixture-react-status","expected_source_sha256":digest(SOURCE),"allowed_targets":["status"],"allowed_operations":["replace_text"]}
GOAL={"operation":"replace_text","target_id":"status","expected_text":"Synced collections","text":"Configured collections"}
class Test(unittest.TestCase):
 def test_frozen_dependency(self):
  self.assertEqual(hashlib.sha256((ROOT/"scoped_content_edit.py").read_bytes()).hexdigest(),HTML_DEPENDENCY_SHA256)
 def test_runtime_candidate_and_explicit_accept(self):
  p=propose(SOURCE,SCOPE,GOAL);self.assertEqual(p["status"],"review-required",p)
  expected=SOURCE.replace(">Synced collections<",">Configured collections<",1)
  self.assertEqual(p["candidate"],expected);self.assertEqual(p["proposal"]["candidate_sha256"],digest(expected))
  self.assertTrue(p["candidate"].startswith(PREFIX) and p["candidate"].endswith(SUFFIX))
  self.assertIn('<p id="note">Untouched note</p>',p["candidate"])
  self.assertIn('\n-    <p data-axiom-edit-id="status">Synced collections</p>',p["diff"])
  self.assertIn('\n+    <p data-axiom-edit-id="status">Configured collections</p>',p["diff"])
  a=accept(SOURCE,SCOPE,GOAL,{"confirmed":True,"proposal_sha256":p["proposal_sha256"]})
  self.assertEqual(a["candidate"],expected);self.assertEqual(a["status"],"accepted-in-memory")
 def test_wrong_scope_and_label(self):
  for g in [{**GOAL,"expected_text":"Wrong label"},{**GOAL,"target_id":"heading"},{**GOAL,"target_id":"not-found"},{**GOAL,"operation":"prefix_text"},{**GOAL,"text":""},{**GOAL,"text":" trailing "},{**GOAL,"text":"two\nlines"},{**GOAL,"path":"../site"},{**GOAL,"text":"{doNotExecute}"}]:
   self.assertEqual(propose(SOURCE,SCOPE,g)["status"],"refused",g)
  self.assertEqual(propose(SOURCE,{**SCOPE,"allowed_targets":["missing"]},{**GOAL,"target_id":"missing"})["status"],"refused")
  self.assertEqual(propose(SOURCE,{**SCOPE,"allowed_operations":["replace_text","prefix_text"]},GOAL)["status"],"refused")
 def test_stale_changed_approval_and_inner_digest_refusal(self):
  p=propose(SOURCE,SCOPE,GOAL);ap={"confirmed":True,"proposal_sha256":p["proposal_sha256"]}
  self.assertEqual(accept(SOURCE.replace("Untouched note","Changed note"),SCOPE,GOAL,ap)["status"],"refused")
  self.assertEqual(accept(SOURCE,SCOPE,{**GOAL,"text":"Other"},ap)["status"],"refused")
  self.assertEqual(accept(SOURCE,{**SCOPE,"artifact_id":"fixture-other"},GOAL,ap)["status"],"refused")
  inner=html_propose(INNER,{**SCOPE,"expected_source_sha256":digest(INNER)},GOAL)
  self.assertEqual(accept(SOURCE,SCOPE,GOAL,{"confirmed":True,"proposal_sha256":inner["proposal_sha256"]})["status"],"refused")
  self.assertEqual(accept(SOURCE,SCOPE,GOAL,{"confirmed":False,"proposal_sha256":p["proposal_sha256"]})["status"],"refused")
 def test_nonstatic_jsx_refused(self):
  bad=[
   'import X from "x";\n'+SOURCE,SOURCE+'\nfunction extra() {}',SOURCE.replace("return (","const x=1; return ("),
   SOURCE.replace("<main>","<Main>"),SOURCE.replace("</main>","</MAIN>"),
   SOURCE.replace("<main>","<main {...props}>"),SOURCE.replace("<main>","<main className=\"fixed\">"),SOURCE.replace("<main>","<main onClick={handler}>"),
   SOURCE.replace('data-axiom-edit-id="status"','DATA-AXIOM-EDIT-ID="status"'),
   SOURCE.replace("Synced collections","{status}"),SOURCE.replace("Synced collections","&#123;status&#125;"),
   SOURCE.replace("Untouched note","{{template}}"),SOURCE.replace("Untouched note","&#123;&#123;template&#125;&#125;"),
   SOURCE.replace("</main>","<br /></main>"),SOURCE.replace("</main>","</main><main></main>"),
   SOURCE.replace('<p id="note">Untouched note</p>',"<button>Untouched note</button>"),
   SOURCE.replace("Synced collections","<em>Synced collections</em>"),SOURCE.replace("Untouched note",'<img src="foo"/>'),
   SOURCE.replace('data-axiom-edit-id="heading"','data-axiom-edit-id="status"')]
  for case in bad:
   with self.subTest(case=case): self.assertEqual(propose(case,{**SCOPE,"expected_source_sha256":digest(case)},GOAL)["status"],"refused")
 def test_literal_text_escapes_and_brace_rejection(self):
  p=propose(SOURCE,SCOPE,{**GOAL,"text":"A & B < C"})
  self.assertEqual(p["status"],"review-required");self.assertIn("A &amp; B &lt; C",p["candidate"])
  for v in ["literal { brace","&#123;","<% x %>","$"+"{value}"]:
   self.assertEqual(propose(SOURCE,SCOPE,{**GOAL,"text":v})["status"],"refused")
 def test_unicode_and_encoded_line_separators_refused(self):
  # U+2028/U+2029 are not ordinary LF; splitlines catches both, including
  # trailing forms and decoded numeric entities. Each old/new side fails closed.
  for sep in (chr(0x2028),chr(0x2029),chr(10),chr(13),chr(11),chr(0x85),"&#8232;","&#8233;","&#x2028;","&#x2029;"):
   for proposed in ("Configured"+sep+"collections","Configured collections"+sep):
    with self.subTest(new=repr(proposed)):
     self.assertEqual(propose(SOURCE,SCOPE,{**GOAL,"text":proposed})["status"],"refused")
   raw="Synced"+sep+"collections"
   source=SOURCE.replace("Synced collections",raw)
   expected=html.unescape(raw)
   with self.subTest(old=repr(raw)):
    self.assertEqual(propose(source,{**SCOPE,"expected_source_sha256":digest(source)},{**GOAL,"expected_text":expected})["status"],"refused")
   # Even if a caller tries to supply the escaped spelling instead of the
   # fully decoded expected label, the precondition must not admit it.
   if sep.startswith("&"):
    self.assertEqual(propose(source,{**SCOPE,"expected_source_sha256":digest(source)},{**GOAL,"expected_text":raw})["status"],"refused")
  # The observed complete decoded old label is checked independently,
  # even when the caller supplies a clean expected label that omits the break.
  for sep in (chr(0x2028),chr(0x2029),"&#8232;","&#x2029;"):
   source=SOURCE.replace("Synced collections","Synced"+sep+"collections")
   self.assertEqual(propose(source,{**SCOPE,"expected_source_sha256":digest(source)},GOAL)["reason"],"nonempty-single-line-label-required")
  empty=SOURCE.replace("Synced collections","")
  self.assertEqual(propose(empty,{**SCOPE,"expected_source_sha256":digest(empty)},{**GOAL,"expected_text":""})["status"],"refused")
 def test_inverse_edit_requires_fresh_approval(self):
  p=propose(SOURCE,SCOPE,GOAL);ap={"confirmed":True,"proposal_sha256":p["proposal_sha256"]}
  a=accept(SOURCE,SCOPE,GOAL,ap)
  self.assertEqual(accept(a["candidate"],SCOPE,GOAL,ap)["status"],"refused")
  inv_scope={**SCOPE,"expected_source_sha256":a["candidate_sha256"]}
  inv_goal={**GOAL,"expected_text":GOAL["text"],"text":GOAL["expected_text"]}
  rollback=propose(a["candidate"],inv_scope,inv_goal);self.assertEqual(rollback["status"],"review-required")
  self.assertEqual(accept(a["candidate"],inv_scope,inv_goal,ap)["status"],"refused")
  restored=accept(a["candidate"],inv_scope,inv_goal,{"confirmed":True,"proposal_sha256":rollback["proposal_sha256"]})
  self.assertEqual(restored["candidate"],SOURCE);self.assertEqual(restored["candidate_sha256"],digest(SOURCE))
 def test_actual_cli(self):
  def cli(r,exitcode=0):
   proc=subprocess.run([sys.executable,"-B",str(ROOT/"static_jsx_edit.py")],input=json.dumps(r),text=True,capture_output=True)
   self.assertEqual(proc.returncode,exitcode,proc.stderr);return json.loads(proc.stdout)
  r={"action":"propose","source":SOURCE,"scope":SCOPE,"goal":GOAL}
  p=cli(r);self.assertEqual(p["status"],"review-required")
  a=cli({**r,"action":"accept","approval":{"confirmed":True,"proposal_sha256":p["proposal_sha256"]}})
  self.assertEqual(a["candidate"],SOURCE.replace(">Synced collections<",">Configured collections<",1))
  self.assertEqual(cli({**r,"path":"../gardenia"},2)["status"],"refused")
  self.assertEqual(cli({**r,"goal":{**GOAL,"expected_text":"Wrong"}},2)["status"],"refused")
if __name__=="__main__":unittest.main()

