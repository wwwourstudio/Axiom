#!/usr/bin/env python3
"""Synthetic audit-to-copy exercise; not actual Gardenia markup or site edit."""
import json
from scoped_content_edit import propose, accept, digest
# Original inert fixture inspired by the audit's status-language findings.
# Caller explicitly defines the desired wording, not the learner.
original='<section><p data-axiom-edit-id="collections">Synced collections</p><p data-axiom-edit-id="draft-status">Draft saved</p><p>Unchanged note</p></section>'
source=original
receipts=[]
for target,old,new in [("collections","Synced collections","Configured collections"),("draft-status","Draft saved","Draft saved on this device")]:
    scope={"artifact_id":"fixture-audit-copy","expected_source_sha256":digest(source),
           "allowed_targets":[target],"allowed_operations":["replace_text"]}
    goal={"operation":"replace_text","target_id":target,"expected_text":old,"text":new}
    p=propose(source,scope,goal)
    assert p["status"]=="review-required"
    # Explicit synthetic fixture approval only, not a real person's authorization.
    approval={"confirmed":True,"proposal_sha256":p["proposal_sha256"]}
    a=accept(source,scope,goal,approval)
    assert a["status"]=="accepted-in-memory"
    assert a["candidate"]==source.replace(">"+old+"<",">"+new+"<",1)
    assert accept(a["candidate"],scope,goal,approval)["status"]=="refused"
    assert "<p>Unchanged note</p>" in a["candidate"]
    receipts.append({"scope":scope,"goal":goal,"diff":p["diff"],"approval":approval,"accepted":a})
    source=a["candidate"]
print(json.dumps({"scope":"original synthetic audit-copy fixture only; no real Gardenia or website edit",
                  "initial":original,"final":source,"receipts":receipts,
                  "accepted_count":len(receipts),"replayed_stale_approvals_rejected":len(receipts),
                  "jepa_trained":False,"actual_site_change":False},indent=2))

