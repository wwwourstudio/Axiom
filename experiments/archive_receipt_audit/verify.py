"""Read-only consistency checks of two pinned synthetic archives, not authorization."""
import difflib
import hashlib
import html
import json
from pathlib import Path

BASE = "f9d58b4d1638436451129eb51166d79fdbc5b7ed"
ROOT = Path(__file__).resolve().parents[2]
ARCHIVES = {
    "scoped_edit": ("37a6f03869380b8d0dc8ac76e6a9b300cd88db928abc8270b862afa7b1875baa", 12),
    "static_jsx_edit": ("228088fa9ce34edd3c786174f4258fff07393d4a12e838c9865b8a56faf6297f", 9),
}

def require(condition, label):
    if not condition:
        raise ValueError(label)

def sha_bytes(value):
    return hashlib.sha256(value).hexdigest()

def sha(value):
    return sha_bytes(value.encode("utf8"))

def canonical(value):
    return json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False)

def read_json(path):
    return json.loads(path.read_bytes())

def verify_manifest(root, name):
    directory = root / "experiments" / name
    expected, count = ARCHIVES[name]
    manifest_bytes = (directory / "manifest.json").read_bytes()
    require(sha_bytes(manifest_bytes) == expected, "pinned manifest mismatch")
    manifest = json.loads(manifest_bytes)
    names = set()
    for file in manifest["files"]:
        leaf = file["name"]
        require(Path(leaf).name == leaf and leaf not in names and leaf != "manifest.json", "invalid manifest filename")
        names.add(leaf)
        path = directory / leaf
        require(not path.is_symlink(), "unexpected symlink")
        data = path.read_bytes()
        require(len(data) == file["bytes"] and sha_bytes(data) == file["sha256"], "archive file mismatch")
        if "git_blob_sha1" in file:
            actual = hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
            require(actual == file["git_blob_sha1"], "archive blob mismatch")
    require(len(names) == count, "archive count mismatch")
    return count

def verify_receipt(request, preview, approval, accepted, schema):
    source, scope, goal = (request[k] for k in ("source", "scope", "goal"))
    payload = preview["proposal"]
    require(request["action"] == "propose", "unexpected request action")
    require(preview["status"] == "review-required" and accepted["status"] == "accepted-in-memory", "receipt state mismatch")
    require(payload["schema"] == schema and payload["scope"] == scope and payload["goal"] == goal, "scope or goal mismatch")
    require(goal["operation"] == "replace_text" and goal["operation"] in scope["allowed_operations"] and goal["target_id"] in scope["allowed_targets"], "unexpected fixture goal")
    require(sha(source) == scope["expected_source_sha256"] == payload["source_sha256"] == accepted["source_sha256"], "source mismatch")
    digest = sha(canonical(payload))
    require(digest == preview["proposal_sha256"] == accepted["proposal_sha256"], "proposal digest mismatch")
    require(approval == {"confirmed": True, "proposal_sha256": digest} and approval["confirmed"] is True, "synthetic approval mismatch")
    require(accepted["artifact_id"] == scope["artifact_id"], "artifact mismatch")
    start, end = payload["source_span"]
    require(type(start) is int and type(end) is int and 0 <= start < end <= len(source), "invalid source span")
    require(html.unescape(source[start:end]) == goal["expected_text"] == payload["text_before"], "before text mismatch")
    require(goal["text"] == payload["text_after"], "after text mismatch")
    candidate = source[:start] + html.escape(goal["text"], quote=False) + source[end:]
    require(candidate == preview["candidate"] == accepted["candidate"], "unexpected candidate or untouched text changed")
    require(sha(candidate) == payload["candidate_sha256"] == accepted["candidate_sha256"], "candidate hash mismatch")
    expected_diff = "\n".join(difflib.unified_diff(source.splitlines(), candidate.splitlines(), lineterm="", fromfile=scope["artifact_id"] + ":before", tofile=scope["artifact_id"] + ":preview")) + "\n"
    require(preview["diff"] == expected_diff, "preview diff mismatch")
    return candidate

def verify(root=ROOT):
    total = sum(verify_manifest(root, name) for name in ARCHIVES)
    scoped = root / "experiments/scoped_edit"
    request = read_json(scoped / "example_request.json")
    approval = read_json(scoped / "example_accept.json")
    require({k:v for k,v in approval.items() if k not in ("action", "approval")} == {k:v for k,v in request.items() if k != "action"} and approval["action"] == "accept", "accept/request mismatch")
    verify_receipt(request, read_json(scoped / "example_proposal.json"), approval["approval"], read_json(scoped / "example_accepted.json"), "axiom-synthetic-scoped-edit-v1")
    static = read_json(root / "experiments/static_jsx_edit/qualification.json")
    schema = "axiom-synthetic-static-jsx-edit-v1"
    forward = verify_receipt(static["request"], static["proposal"], static["synthetic_approval"], static["accepted"], schema)
    require(forward == static["inverse_request"]["source"], "inverse chain mismatch")
    restored = verify_receipt(static["inverse_request"], static["inverse_proposal"], static["inverse_synthetic_approval"], static["restored"], schema)
    require(restored == static["request"]["source"] and static["exact_original_restored"] is True, "rollback mismatch")
    require(static["jepa_trained"] is False and static["actual_site_change"] is False, "unsupported qualification claim")
    return {"base_revision": BASE, "manifest_files": total, "receipts": 3, "exact_static_rollback": True, "execution": "none", "scope": "pinned synthetic archives only"}

if __name__ == "__main__":
    print(json.dumps(verify(), indent=2))
