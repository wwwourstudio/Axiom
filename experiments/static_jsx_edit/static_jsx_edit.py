#!/usr/bin/env python3
"""Bounded original Axiom JSX copy-edit experiment. Synthetic fixed wrapper only."""
import argparse, difflib, hashlib, html, json, re, sys
from scoped_content_edit import (Fragment, Refusal, digest, canon, exact_keys, source_ok, plain,
                                 propose as propose_html, strict_object)
# This is a verified dependency of the experiment, not the live Axiom runtime.
HTML_DEPENDENCY_SHA256="c4e9087351bf07426f944dd634aa91d186b2ed706c12dd2f884b4f682be86528"
PREFIX="export function Fixture() {\n  return (\n"
SUFFIX="\n  );\n}\n"
TAGS={"main","section","div","p","h1","h2","span","ul","li","strong","em"}
RAW_TAG=re.compile(r'<([a-z][a-z0-9]*)(?: (?:id|data-axiom-edit-id)="[a-z][a-z0-9_-]{0,31}")*>')
def reject_braces(value):
    if any(c in value or c in html.unescape(value) for c in "{}"):
        raise Refusal("jsx-expression-delimiter-outside-static-grammar")
def require_single_line_label(value):
    # Checking equality to [text], not just length, catches trailing separators.
    # Apply to both literal and once entity-decoded form conservatively.
    if not plain(value,2000):raise Refusal("invalid-literal-text")
    for text in (value,html.unescape(value)):
        if not plain(text,2000) or not text or text!=text.strip() or text.splitlines()!=[text]:
            raise Refusal("nonempty-single-line-label-required")

class StaticFragment(Fragment):
    def __init__(self,source):
        self.root_count=0
        reject_braces(source)
        super().__init__(source)
        if self.root_count!=1:raise Refusal("single-static-main-required")
    def handle_starttag(self,tag,attrs):
        raw=self.get_starttag_text()
        if tag not in TAGS or not raw or not RAW_TAG.fullmatch(raw) or RAW_TAG.fullmatch(raw).group(1)!=tag:
            raise Refusal("noncanonical-static-jsx-start-tag")
        if not self.stack:
            self.root_count+=1
            if self.root_count!=1 or raw!="<main>":raise Refusal("single-static-main-required")
        return super().handle_starttag(tag,attrs)
    def handle_endtag(self,tag):
        if not self.source.startswith("</"+tag+">",self._source_offset()):
            raise Refusal("noncanonical-static-jsx-end-tag")
        return super().handle_endtag(tag)
    def handle_startendtag(self,tag,attrs):raise Refusal("static-jsx-selfclosing-not-supported")
    def handle_data(self,data):
        if not self.stack and data.strip():raise Refusal("text-outside-root")
        return super().handle_data(data)
    def _entity_text(self):
        if not self.stack:raise Refusal("entity-outside-root")
        return super()._entity_text()

def split_wrapper(source):
    if not source_ok(source):raise Refusal("invalid-source")
    if not source.startswith(PREFIX) or not source.endswith(SUFFIX):raise Refusal("exact-fixture-wrapper-required")
    inner=source[len(PREFIX):-len(SUFFIX)]
    if not inner.startswith("<main>") or not inner.endswith("</main>"):raise Refusal("single-static-main-required")
    return inner,StaticFragment(inner)
def propose(source,scope,goal):
    try:
        if not exact_keys(scope,{"artifact_id","expected_source_sha256","allowed_targets","allowed_operations"}):
            raise Refusal("invalid-scope")
        if scope["allowed_operations"]!=["replace_text"]:raise Refusal("only-static-replace-authorized")
        if not source_ok(source) or digest(source)!=scope["expected_source_sha256"]:raise Refusal("stale-or-invalid-full-source")
        if not exact_keys(goal,{"operation","target_id","expected_text","text"}) or goal["operation"]!="replace_text":
            raise Refusal("only-static-replace-authorized")
        require_single_line_label(goal["text"])
        require_single_line_label(goal["expected_text"])
        reject_braces(goal["text"]);reject_braces(goal["expected_text"])
        inner,parsed=split_wrapper(source)
        selected=goal["target_id"]
        if isinstance(selected,str) and selected in parsed.targets:
            require_single_line_label(parsed.targets[selected][3])
        inner_scope={**scope,"expected_source_sha256":digest(inner)}
        p=propose_html(inner,inner_scope,goal)
        if p["status"]!="review-required":return p
        candidate=PREFIX+p["candidate"]+SUFFIX
        checked_inner,checked=split_wrapper(candidate)
        if parsed.markup!=checked.markup or parsed.targets.keys()!=checked.targets.keys():raise Refusal("jsx-structure-changed")
        require_single_line_label(checked.targets[selected][3])
        # Explicitly pin byte-intact fixed wrapper and inner untouched byte regions.
        lo,hi=p["proposal"]["source_span"]
        replacement_length=len(p["candidate"])-len(inner)+hi-lo
        if candidate[:len(PREFIX)+lo]!=source[:len(PREFIX)+lo] or candidate[len(PREFIX)+lo+replacement_length:]!=source[len(PREFIX)+hi:]:
            raise Refusal("jsx-edit-span-invariant-failed")
        payload={"schema":"axiom-synthetic-static-jsx-edit-v1","scope":scope,"goal":goal,
            "source_sha256":digest(source),"candidate_sha256":digest(candidate),
            "inner_proposal_sha256":p["proposal_sha256"],"html_dependency_sha256":HTML_DEPENDENCY_SHA256,
            "source_span":[len(PREFIX)+lo,len(PREFIX)+hi],"text_before":p["proposal"]["text_before"],"text_after":p["proposal"]["text_after"]}
        preview="\n".join(difflib.unified_diff(source.splitlines(),candidate.splitlines(),lineterm="",
              fromfile=scope["artifact_id"]+":before",tofile=scope["artifact_id"]+":preview"))+"\n"
        return {"status":"review-required","proposal_sha256":digest(canon(payload)),"proposal":payload,"diff":preview,"candidate":candidate}
    except (Refusal,ValueError,TypeError,RecursionError) as err:return {"status":"refused","reason":str(err)}
def accept(source,scope,goal,approval):
    p=propose(source,scope,goal)
    if p["status"]!="review-required":return p
    if not exact_keys(approval,{"confirmed","proposal_sha256"}) or approval["confirmed"] is not True or approval["proposal_sha256"]!=p["proposal_sha256"]:
        return {"status":"refused","reason":"matching-explicit-approval-required"}
    return {"status":"accepted-in-memory","artifact_id":scope["artifact_id"],
       "source_sha256":p["proposal"]["source_sha256"],"candidate_sha256":p["proposal"]["candidate_sha256"],
       "proposal_sha256":p["proposal_sha256"],"candidate":p["candidate"]}
def execute(r):
    if type(r) is not dict:return {"status":"refused","reason":"invalid-request"}
    if r.get("action")=="propose" and exact_keys(r,{"action","source","scope","goal"}):
        return propose(r["source"],r["scope"],r["goal"])
    if r.get("action")=="accept" and exact_keys(r,{"action","source","scope","goal","approval"}):
        return accept(r["source"],r["scope"],r["goal"],r["approval"])
    return {"status":"refused","reason":"unsupported-request"}
def main():
    # Runtime only reads stdin. No input path supplied by caller. No app execution.
    parser=argparse.ArgumentParser(description=__doc__);parser.parse_args()
    try:
        raw=sys.stdin.read(131073)
        if len(raw)>131072:raise Refusal("request-limit")
        r=json.loads(raw,object_pairs_hook=strict_object,
                     parse_constant=lambda x:(_ for _ in ()).throw(Refusal("nonfinite-json")))
        result=execute(r)
    except (ValueError,TypeError,RecursionError) as e:result={"status":"refused","reason":str(e)}
    print(json.dumps(result,ensure_ascii=True,indent=2))
    return 2 if result["status"]=="refused" else 0
if __name__=="__main__":raise SystemExit(main())

