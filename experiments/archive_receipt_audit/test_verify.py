import copy
import tempfile
import shutil
import unittest
from pathlib import Path
from verify import ROOT, read_json, verify, verify_receipt, verify_manifest, sha, canonical

class ArchiveTests(unittest.TestCase):
    def setUp(self):
        self.fixture = read_json(ROOT / "experiments/static_jsx_edit/qualification.json")
        self.args = [copy.deepcopy(self.fixture[k]) for k in ("request", "proposal", "synthetic_approval", "accepted")]
        self.args.append("axiom-synthetic-static-jsx-edit-v1")

    def test_pinned_archives(self):
        self.assertEqual(verify()["manifest_files"], 21)
        self.assertEqual(verify()["receipts"], 3)
        self.assertTrue(verify()["exact_static_rollback"])

    def changed(self, index, key, value):
        self.args[index][key] = value
        with self.assertRaises(ValueError):
            verify_receipt(*self.args)

    def test_source_change_refused(self):
        self.changed(0, "source", self.args[0]["source"] + " ")

    def test_wrong_approval_refused(self):
        self.changed(2, "proposal_sha256", "0" * 64)

    def test_nonboolean_approval_refused(self):
        self.changed(2, "confirmed", 1)

    def test_stale_proposal_refused(self):
        self.changed(1, "proposal_sha256", "0" * 64)

    def test_accepted_candidate_change_refused(self):
        self.changed(3, "candidate", self.args[3]["candidate"] + " ")

    def test_diff_mismatch_refused(self):
        self.changed(1, "diff", "unrelated")

    def test_receipt_state_refused(self):
        self.changed(3, "status", "submitted")

    def test_manifest_changed_refused(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            destination = root / "experiments/static_jsx_edit"
            shutil.copytree(ROOT / "experiments/static_jsx_edit", destination)
            manifest = destination / "manifest.json"
            manifest.write_bytes(manifest.read_bytes() + b" ")
            with self.assertRaisesRegex(ValueError, "pinned manifest mismatch"):
                verify_manifest(root, "static_jsx_edit")

    def test_archive_file_change_refused(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            destination = root / "experiments/static_jsx_edit"
            shutil.copytree(ROOT / "experiments/static_jsx_edit", destination)
            fixture = destination / "qualification.json"
            fixture.write_bytes(fixture.read_bytes() + b" ")
            with self.assertRaisesRegex(ValueError, "archive file mismatch"):
                verify_manifest(root, "static_jsx_edit")

if __name__ == "__main__":
    unittest.main()
