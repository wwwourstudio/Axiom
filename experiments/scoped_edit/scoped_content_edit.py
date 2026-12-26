#!/usr/bin/env python3
"""Axiom experimental scoped edit: inert synthetic HTML fragments only.
Returns data in memory. No filesystem paths, remote calls, shell, JS, or credentials.
"""
import argparse, difflib, hashlib, html, json, re, sys, unicodedata
from html.parser import HTMLParser
MAX_SOURCE_BYTES=32768
MAX_TEXT=2000
ID=re.compile(r"[a-z][a-z0-9_-]{0,31}\Z")
ARTIFACT=re.compile(r"fixture-[a-z0-9_-]{1,40}\Z")
HASH=re.compile(r"[a-f0-9]{64}\Z")
EDITABLE={"p","h1","h2","h3","h4","span","li"}
PASSIVE={"main","section","article","header","footer","nav","div","ul","ol","strong","em","b","i","br"}|EDITABLE
ATTRS={"id","class","data-axiom-edit-id"}
OPS={"replace_text","prefix_text","suffix_text"}
TEMPLATE_MARKERS=("{{","}}","<%","%>","$"+"{")
ENTITY=re.compile(r"&(amp|lt|gt|quot|apos|#[0-9]{1,7}|#x[0-9a-fA-F]{1,6});")
class Refusal(ValueError): pass

def digest(s):return hashlib.sha256(s.encode("utf8")).hexdigest()
def canon(value):return json.dumps(value,sort_keys=True,separators=(",",":"),ensure_ascii=False)
def exact_keys(v,keys):return type(v) is dict and set(v)==set(keys)
def plain(s,limit):
    return isinstance(s,str) and len(s)<=limit and not any(c!="\n" and unicodedata.category(c) in {"Cc","Cf","Cs"} for c in s)
def source_ok(s):
    return plain(s,MAX_SOURCE_BYTES) and len(s.encode("utf8"))<=MAX_SOURCE_BYTES
def reject_template_markers(text):
    if any(marker in text for marker in TEMPLATE_MARKERS):raise Refusal("template-marker-outside-fragment-grammar")

def decode_text(raw):
    # Only complete, explicitly recognized HTML text entities; fail closed.
    if "<" in raw or ">" in raw or "&" in ENTITY.sub("",raw):raise Refusal("nonplain-or-ambiguous-text")
    out=html.unescape(raw)
    if not plain(out,MAX_TEXT):raise Refusal("invalid-text")
    reject_template_markers(out)
    return out

class Fragment(HTMLParser):
    def __init__(self,source):
        super().__init__(convert_charrefs=False)
        self.source=source; self.starts=[0]
        self.starts.extend(i+1 for i,c in enumerate(source) if c=="\n")
        self.stack=[];self.targets={};self.all_ids=set();self.markup=[];self.text_parts=[]
        # Reject markers in the raw fragment, the once entity-decoded fragment,
        # and the concatenated decoded text nodes (even across passive tags).
        reject_template_markers(source)
        reject_template_markers(html.unescape(source))
        self.feed(source);self.close()
        if self.stack:raise Refusal("unclosed-tag")
        decoded="".join(self.text_parts)
        if not plain(decoded,MAX_SOURCE_BYTES):raise Refusal("invalid-decoded-fragment-text")
        reject_template_markers(decoded)
    def _source_offset(self):
        line,col=self.getpos()
        return self.starts[line-1]+col
    def handle_starttag(self,tag,attrs):
        if tag not in PASSIVE:raise Refusal("unsupported-tag")
        raw=self.get_starttag_text()
        if not raw:raise Refusal("invalid-start-tag")
        keys=[k for k,v in attrs]
        if len(keys)!=len(set(keys)) or any(k not in ATTRS or not isinstance(v,str) for k,v in attrs):raise Refusal("unsupported-or-duplicate-attribute")
        values=dict(attrs);target=values.get("data-axiom-edit-id")
        # Only bounded passive identifier/class attributes; no URLs, inline
        # event handlers, styles, actions or configuration.
        for k,v in attrs:
            if k=="class":
                if len(v)>160 or not re.fullmatch(r"[A-Za-z0-9 _-]*",v):raise Refusal("unsupported-class")
            elif not ID.fullmatch(v):raise Refusal("unsupported-identifier")
        if target is not None:
            if tag not in EDITABLE or target in self.all_ids:raise Refusal("invalid-or-duplicate-target")
            self.all_ids.add(target)
        if any(e["target"] for e in self.stack):
            # An editable node cannot contain nested markup. Any such source
            # is outside this deliberately narrow first fixture grammar.
            raise Refusal("nested-editable-markup")
        self.markup.append(("start",tag,tuple(attrs),raw))
        if tag!="br":self.stack.append({"tag":tag,"target":target,"start":self._source_offset()+len(raw)})
    def handle_startendtag(self,tag,attrs):
        if tag!="br":raise Refusal("unsupported-self-closing-tag")
        self.handle_starttag(tag,attrs)
    def handle_endtag(self,tag):
        if not self.stack or self.stack[-1]["tag"]!=tag:raise Refusal("unbalanced-tag")
        pos=self._source_offset();m=re.match(r"</"+re.escape(tag)+r"\s*>",self.source[pos:],re.I)
        if not m:raise Refusal("invalid-end-tag")
        self.markup.append(("end",tag,m.group()))
        e=self.stack.pop()
        if e["target"] is not None:
            self.targets[e["target"]]=(e["tag"],e["start"],pos,decode_text(self.source[e["start"]:pos]))
    def handle_data(self,data):
        if "<" in data or ">" in data:raise Refusal("malformed-markup")
        self.text_parts.append(data)
    def _entity_text(self):
        # Validate the complete spelling from exact source, not permissive HTMLParser.
        match=ENTITY.match(self.source,self._source_offset())
        if not match:raise Refusal("unsupported-entity")
        self.text_parts.append(html.unescape(match.group()))
    def handle_entityref(self,name):self._entity_text()
    def handle_charref(self,name):self._entity_text()
    def handle_comment(self,data):raise Refusal("unsupported-comment")
    def handle_decl(self,decl):raise Refusal("fragment-only-no-document-declaration")
    def unknown_decl(self,data):raise Refusal("unknown-declaration")
    def handle_pi(self,data):raise Refusal("unsupported-processing-instruction")

def _scope(scope):
    if not exact_keys(scope,{"artifact_id","expected_source_sha256","allowed_targets","allowed_operations"}):raise Refusal("invalid-scope")
    a,h,t,o=(scope[k] for k in ("artifact_id","expected_source_sha256","allowed_targets","allowed_operations"))
    if not isinstance(a,str) or not ARTIFACT.fullmatch(a):raise Refusal("fixture-id-required")
    if not isinstance(h,str) or not HASH.fullmatch(h):raise Refusal("source-hash-required")
    if not isinstance(t,list) or not 1<=len(t)<=32 or any(not isinstance(x,str) or not ID.fullmatch(x) for x in t) or len(set(t))!=len(t):raise Refusal("invalid-target-scope")
    if not isinstance(o,list) or not 1<=len(o)<=len(OPS) or any(not isinstance(x,str) or x not in OPS for x in o) or len(set(o))!=len(o):raise Refusal("invalid-operation-scope")
def _propose(source,scope,goal):
    _scope(scope)
    if not source_ok(source):raise Refusal("invalid-source")
    if digest(source)!=scope["expected_source_sha256"]:raise Refusal("stale-source-hash")
    if not exact_keys(goal,{"operation","target_id","expected_text","text"}):raise Refusal("invalid-goal")
    op,target,before,text=(goal[k] for k in ("operation","target_id","expected_text","text"))
    if not isinstance(op,str) or op not in scope["allowed_operations"]:raise Refusal("operation-out-of-scope")
    if not isinstance(target,str) or target not in scope["allowed_targets"]:raise Refusal("target-out-of-scope")
    if not plain(before,MAX_TEXT) or not plain(text,MAX_TEXT):raise Refusal("invalid-literal-text")
    reject_template_markers(before)
    reject_template_markers(text)
    parsed=Fragment(source)
    if target not in parsed.targets:raise Refusal("target-not-found")
    tag,start,end,actual=parsed.targets[target]
    if actual!=before:raise Refusal("expected-text-mismatch")
    new=text if op=="replace_text" else text+actual if op=="prefix_text" else actual+text
    if not plain(new,MAX_TEXT) or new==actual:raise Refusal("invalid-or-noop")
    # Prefix/suffix can compose a marker across the old/new boundary.
    reject_template_markers(new)
    # Preserve original representation when adding literal text; replacement
    # is escaped data only. Never infer or edit the markup or other texts.
    old_raw=source[start:end]
    escaped=html.escape(text,quote=False)
    raw=escaped if op=="replace_text" else escaped+old_raw if op=="prefix_text" else old_raw+escaped
    candidate=source[:start]+raw+source[end:]
    if not source_ok(candidate):raise Refusal("candidate-limit")
    checked=Fragment(candidate)
    if parsed.markup!=checked.markup or set(parsed.targets)!=set(checked.targets):raise Refusal("structure-changed")
    if checked.targets[target][3]!=new or any(parsed.targets[k][3]!=checked.targets[k][3] for k in parsed.targets if k!=target):raise Refusal("unexpected-content-change")
    if candidate[:start]!=source[:start] or candidate[start+len(raw):]!=source[end:]:raise Refusal("scope-invariant-failed")
    payload={"schema":"axiom-synthetic-scoped-edit-v1","scope":scope,"goal":goal,
        "source_sha256":digest(source),"candidate_sha256":digest(candidate),"target_tag":tag,
        "text_before":actual,"text_after":new,"source_span":[start,end]}
    return {"status":"review-required","proposal_sha256":digest(canon(payload)),"proposal":payload,
        "diff":"\n".join(difflib.unified_diff(source.splitlines(),candidate.splitlines(),lineterm="",
                 fromfile=scope["artifact_id"]+":before",tofile=scope["artifact_id"]+":preview"))+"\n",
        "candidate":candidate}
def propose(source,scope,goal):
    try:return _propose(source,scope,goal)
    except (Refusal,ValueError,TypeError,RecursionError) as e:return {"status":"refused","reason":str(e)}
def accept(source,scope,goal,approval):
    p=propose(source,scope,goal)
    if p["status"]!="review-required":return p
    if not exact_keys(approval,{"confirmed","proposal_sha256"}) or approval["confirmed"] is not True or approval["proposal_sha256"]!=p["proposal_sha256"]:
        return {"status":"refused","reason":"matching-explicit-approval-required"}
    return {"status":"accepted-in-memory","artifact_id":scope["artifact_id"],"source_sha256":p["proposal"]["source_sha256"],
            "candidate_sha256":p["proposal"]["candidate_sha256"],"proposal_sha256":p["proposal_sha256"],"candidate":p["candidate"]}
def execute(request):
    if type(request) is not dict:return {"status":"refused","reason":"invalid-request"}
    action=request.get("action")
    if action=="propose" and exact_keys(request,{"action","source","scope","goal"}):
        return propose(request["source"],request["scope"],request["goal"])
    if action=="accept" and exact_keys(request,{"action","source","scope","goal","approval"}):
        return accept(request["source"],request["scope"],request["goal"],request["approval"])
    return {"status":"refused","reason":"unsupported-request"}
def strict_object(pairs):
    value={}
    for k,v in pairs:
        if k in value:raise Refusal("duplicate-json-key")
        value[k]=v
    return value
def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.parse_args()
    try:
        raw=sys.stdin.read(131073)
        if len(raw)>131072:raise Refusal("request-limit")
        out=execute(json.loads(raw,object_pairs_hook=strict_object,parse_constant=lambda x:(_ for _ in ()).throw(Refusal("nonfinite-json"))))
    except (ValueError,TypeError,RecursionError) as e:out={"status":"refused","reason":str(e)}
    print(json.dumps(out,ensure_ascii=True,indent=2))
    return 2 if out["status"]=="refused" else 0
if __name__=="__main__":raise SystemExit(main())

