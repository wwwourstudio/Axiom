#!/usr/bin/env python3
"""Direct a precise audit-inspired synthetic JSX task through the actual editor CLI."""
import json,subprocess,sys
from pathlib import Path
from test_static_jsx_edit import SOURCE,SCOPE,GOAL
from scoped_content_edit import digest
ROOT=Path(__file__).parent
def call(r,code=0):
    p=subprocess.run([sys.executable,"-B",str(ROOT/"static_jsx_edit.py")],
                     input=json.dumps(r),text=True,capture_output=True,timeout=20)
    if p.returncode!=code:raise RuntimeError(f"Unexpected {p.returncode}: {p.stderr} {p.stdout}")
    return json.loads(p.stdout)
def qualify():
    request={"action":"propose","source":SOURCE,"scope":SCOPE,"goal":GOAL}
    prop=call(request)
    assert prop["status"]=="review-required"
    approval={"confirmed":True,"proposal_sha256":prop["proposal_sha256"]}
    accepted=call({**request,"action":"accept","approval":approval})
    # Independent expected string is a test oracle only, never given to editor.
    expected=SOURCE.replace(">Synced collections<",">Configured collections<",1)
    assert accepted["candidate"]==expected
    assert accepted["candidate_sha256"]==digest(expected)
    refusal={
        "wrong_expected_label":call({**request,"goal":{**GOAL,"expected_text":"Wrong label"}},2),
        "out_of_scope_target":call({**request,"goal":{**GOAL,"target_id":"heading"}},2),
        "absent_target":call({**request,"scope":{**SCOPE,"allowed_targets":["missing"]},"goal":{**GOAL,"target_id":"missing"}},2),
        "stale_source":call({**request,"action":"accept","source":accepted["candidate"],"approval":approval},2),
        "wrong_approval":call({**request,"action":"accept","approval":{"confirmed":True,"proposal_sha256":"0"*64}},2),
    }
    assert all(r["status"]=="refused" for r in refusal.values())
    inv={"action":"propose","source":accepted["candidate"],"scope":{**SCOPE,"expected_source_sha256":accepted["candidate_sha256"]},
         "goal":{**GOAL,"expected_text":GOAL["text"],"text":GOAL["expected_text"]}}
    rollback=call(inv)
    assert call({**inv,"action":"accept","approval":approval},2)["status"]=="refused"
    inverse_approval={"confirmed":True,"proposal_sha256":rollback["proposal_sha256"]}
    restored=call({**inv,"action":"accept","approval":inverse_approval})
    assert restored["candidate"]==SOURCE and restored["candidate_sha256"]==digest(SOURCE)
    return {"scope":"original synthetic JSX status-copy fixture only; no real Gardenia source or app execution",
      "task":"Owner-directed fixture edit: replace exact status label 'Synced collections' with 'Configured collections' (no claim of sync).",
      "request":request,"proposal":prop,"synthetic_approval":approval,"accepted":accepted,"refusals":refusal,
      "inverse_request":inv,"inverse_proposal":rollback,"inverse_synthetic_approval":inverse_approval,"restored":restored,
      "exact_original_restored":True,"jepa_trained":False,"actual_site_change":False}
if __name__=="__main__":print(json.dumps(qualify(),indent=2))

