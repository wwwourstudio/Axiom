import copy, hashlib, json, subprocess, sys, unittest
from pathlib import Path
from scoped_content_edit import propose,accept,execute,digest
SOURCE='<main><h1 data-axiom-edit-id="title">Original &amp; simple</h1><p data-axiom-edit-id="body">Existing line</p></main>'
SCOPE={"artifact_id":"fixture-sample","expected_source_sha256":digest(SOURCE),"allowed_targets":["title"],"allowed_operations":["replace_text","prefix_text","suffix_text"]}
GOAL={"operation":"replace_text","target_id":"title","expected_text":"Original & simple","text":"New & simpler"}
class Test(unittest.TestCase):
 def test_real_in_memory_edit(self):
  p=propose(SOURCE,SCOPE,GOAL); self.assertEqual(p["status"],"review-required")
  expected=SOURCE.replace("Original &amp; simple","New &amp; simpler")
  self.assertEqual(p["candidate"],expected)
  self.assertEqual(p["proposal"]["candidate_sha256"],digest(expected))
  self.assertIn("-<main>",p["diff"]);self.assertIn("\n+<main>",p["diff"])
  a=accept(SOURCE,SCOPE,GOAL,{"confirmed":True,"proposal_sha256":p["proposal_sha256"]})
  self.assertEqual(a["status"],"accepted-in-memory");self.assertEqual(a["candidate"],expected)
 def test_literal_markup_escaped(self):
  p=propose(SOURCE,SCOPE,{**GOAL,"text":"<script>hello</script> & <b>world</b>"})
  self.assertEqual(p["status"],"review-required")
  self.assertIn("&lt;script&gt;hello&lt;/script&gt; &amp; &lt;b&gt;",p["candidate"])
  self.assertNotIn("<script>",p["candidate"])
 def test_prefix_suffix_preserve_entity_bytes(self):
  for op,text,expected in [("prefix_text","New: ","New: Original &amp; simple"),("suffix_text"," — done","Original &amp; simple — done")]:
   p=propose(SOURCE,SCOPE,{**GOAL,"operation":op,"text":text})
   self.assertEqual(p["candidate"],SOURCE.replace("Original &amp; simple",expected))
 def test_approval_binding(self):
  p=propose(SOURCE,SCOPE,GOAL)
  for bad in [None,{},{"confirmed":False,"proposal_sha256":p["proposal_sha256"]},{"confirmed":True,"proposal_sha256":"0"*64}]:
   self.assertEqual(accept(SOURCE,SCOPE,GOAL,bad)["status"],"refused")
  self.assertEqual(accept(SOURCE,SCOPE,{**GOAL,"text":"Different"},{"confirmed":True,"proposal_sha256":p["proposal_sha256"]})["status"],"refused")
  changed=SOURCE.replace("Existing line","New line")
  self.assertEqual(accept(changed,SCOPE,GOAL,{"confirmed":True,"proposal_sha256":p["proposal_sha256"]})["reason"],"stale-source-hash")
 def test_scope_and_unsafe_goal(self):
  for g in [{**GOAL,"target_id":"body"},{**GOAL,"operation":"delete"},{**GOAL,"expected_text":"Wrong"},{**GOAL,"text":"Original & simple"},{**GOAL,"text":"{{template}}"},{**GOAL,"path":"../other"},{**GOAL,"text":"a\u202eb"},{**GOAL,"text":"a\0b"}]:
   self.assertEqual(propose(SOURCE,SCOPE,g)["status"],"refused",g)
  for scope in [{**SCOPE,"artifact_id":"../../config"},{**SCOPE,"expected_source_sha256":"0"*64},{**SCOPE,"allowed_targets":["title","title"]},{**SCOPE,"allowed_operations":["prefix_text"]},{**SCOPE,"shell":"echo"}]:
   self.assertEqual(propose(SOURCE,scope,GOAL)["status"],"refused",scope)
 def test_reject_unsupported_markup(self):
  bad=[
   '<h1 data-axiom-edit-id="title">Original &amp; simple</h1><p data-axiom-edit-id="title">Duplicate</p>',
   '<h1 data-axiom-edit-id="title"><b>Original</b> &amp; simple</h1>',
   '<h1 data-axiom-edit-id="title" onclick="x">Original &amp; simple</h1>',
   '<script>ignored</script><h1 data-axiom-edit-id="title">Original &amp; simple</h1>',
   '<h1 data-axiom-edit-id="title">Original &amp; simple</h2>',
   '<h1 data-axiom-edit-id="title">Original &amp; simple',
   '<h1 data-axiom-edit-id="title" data-axiom-edit-id="title">Original &amp; simple</h1>',
   '<a data-axiom-edit-id="title" href="https://example.invalid">Original &amp; simple</a>',
   '<h1 data-axiom-edit-id="title">Original & simple</h1>',
   '<h1 data-axiom-edit-id="title">Original &amp; simple</h1><!-- hidden -->',
   '<input data-axiom-edit-id="title" value="Original">',
  ]
  for source in bad:
   with self.subTest(source=source): self.assertEqual(propose(source,{**SCOPE,"expected_source_sha256":digest(source)},GOAL)["status"],"refused")
 def test_no_template_markers_anywhere_in_source(self):
  for adjacent in [
   '<p>{{pending}}</p>', '<p>&#123;&#123;pending&#125;&#125;</p>',
   '<p>&#36;&#123;pending</p>', '<p>&lt;% pending %&gt;</p>',
   '<span>{</span><span>{pending</span>', '<span>&#123;</span><span>&#123;pending</span>'
  ]:
   with self.subTest(adjacent=adjacent):
    source=SOURCE.replace('</main>',adjacent+'</main>')
    self.assertEqual(propose(source,{**SCOPE,"expected_source_sha256":digest(source)},GOAL)["reason"],"template-marker-outside-fragment-grammar")
  source=SOURCE.replace("Original &amp; simple","&#123;&#123;old")
  self.assertEqual(propose(source,{**SCOPE,"expected_source_sha256":digest(source)},{**GOAL,"expected_text":"{{old"})["status"],"refused")
 def test_no_composed_marker_at_edit_boundary(self):
  cases=[
   ("{ready","{ready","prefix_text","{"),
   ("&#123;ready","{ready","prefix_text","{"),
   ("ready{","ready{","suffix_text","{"),
   ("ready&#123;","ready{","suffix_text","{"),
   ("ready}","ready}","suffix_text","}"),
   ("ready&#36;","ready$","suffix_text","{"),
   ("ready&lt;","ready<","suffix_text","%"),
   ("%ready","%ready","prefix_text","<"),
  ]
  for raw,old,op,addition in cases:
   with self.subTest(raw=raw,op=op,addition=addition):
    source=SOURCE.replace("Original &amp; simple",raw)
    scope={**SCOPE,"expected_source_sha256":digest(source)}
    goal={**GOAL,"expected_text":old,"operation":op,"text":addition}
    self.assertEqual(propose(source,scope,goal)["reason"],"template-marker-outside-fragment-grammar")
  # A marker can also form across adjacent passive text nodes AFTER the edit.
  source='<main><span>{</span><h1 data-axiom-edit-id="title">ready</h1></main>'
  p=propose(source,{**SCOPE,"expected_source_sha256":digest(source)},
            {**GOAL,"expected_text":"ready","operation":"prefix_text","text":"{"})
  self.assertEqual(p["reason"],"template-marker-outside-fragment-grammar")
  # Single braces by themselves remain inert plain content.
  source=SOURCE.replace("Original &amp; simple","&#123;ready")
  self.assertEqual(propose(source,{**SCOPE,"expected_source_sha256":digest(source)},
    {**GOAL,"expected_text":"{ready","operation":"suffix_text","text":" done"})["status"],"review-required")
 def test_plain_multiple_lines_unicode(self):
  s='<main>\n<h1 data-axiom-edit-id="title">Hello</h1>\n<p data-axiom-edit-id="body">Fixed</p>\n</main>'
  p=propose(s,{**SCOPE,"expected_source_sha256":digest(s)},{**GOAL,"expected_text":"Hello","text":"Café — welcome"})
  self.assertEqual(p["candidate"],s.replace("Hello","Café — welcome"))
 def test_determinism_and_nonmutating(self):
  s=copy.deepcopy(SCOPE);g=copy.deepcopy(GOAL)
  self.assertEqual(propose(SOURCE,s,g),propose(SOURCE,s,g))
  self.assertEqual(s,SCOPE);self.assertEqual(g,GOAL)
 def test_cli_actual_entrypoint(self):
  path=Path(__file__).parent/"scoped_content_edit.py"
  def cli(req,code=0):
   r=subprocess.run([sys.executable,"-B",str(path)],input=json.dumps(req),text=True,capture_output=True)
   self.assertEqual(r.returncode,code,r.stderr);return json.loads(r.stdout)
  req={"action":"propose","source":SOURCE,"scope":SCOPE,"goal":GOAL}
  p=cli(req); self.assertEqual(p["status"],"review-required")
  a=cli({**req,"action":"accept","approval":{"confirmed":True,"proposal_sha256":p["proposal_sha256"]}})
  self.assertEqual(a["candidate"],p["candidate"])
  self.assertEqual(cli({**req,"action":"accept","approval":{"confirmed":False,"proposal_sha256":p["proposal_sha256"]}},2)["status"],"refused")
  self.assertEqual(cli({**req,"path":"/server"},2)["status"],"refused")
  bad=subprocess.run([sys.executable,"-B",str(path)],input='{"action":"propose","action":"accept"}',text=True,capture_output=True)
  self.assertEqual(bad.returncode,2);self.assertEqual(json.loads(bad.stdout)["reason"],"duplicate-json-key")
if __name__=="__main__":unittest.main()

