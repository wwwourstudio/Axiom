#!/usr/bin/env python3
"""Bounded WebSight v0.1 visual-prediction pilot. No live page rendering/requests.
Dataset credit: HuggingFaceM4/WebSight (CC BY 4.0), pinned to 5508574f915c18fc74983d9f6f11b7ffed4f93b6.
See README in this directory for attribution and scope.
"""
import argparse
import hashlib
import io
import json
import re
from pathlib import Path
from urllib.request import Request, urlopen

import numpy as np
import PIL
from PIL import Image
import pyarrow
import pyarrow.parquet as pq

REVISION = "5508574f915c18fc74983d9f6f11b7ffed4f93b6"
SHARD = "data/train-00000-of-00071-eb722b04b83e13b7.parquet"
URL = f"https://huggingface.co/datasets/HuggingFaceM4/WebSight/resolve/{REVISION}/{SHARD}"
SIZE = 437528576
FOOTER_LENGTH = 370090 + 8
RANGE_START, RANGE_END = 4, 11047680
RANGE_SHA256 = "77dc8f604197a581a7a395573923d7ba3bb70f1900bf4ce93f449c2820d76216"
FOOTER_SHA256 = "5fc1240c258d95677cad70e30d4ea910e944efb9d44b5185ff2ea5b2845b42cd"
# Conservative exclusion: don't train on rows whose source markup embeds real
# images, external stylesheet/scripting, media, SVG, or an explicit URL resource.
EMBEDDED = re.compile(r"<\s*(?:img|image|picture|source|video|audio|iframe|object|embed|link|script|svg|canvas)\b|\burl\s*\(|@import\b", re.I)
GRID = 6
MASK = np.array([r in (2, 3) and c in (2, 3) for r in range(GRID) for c in range(GRID)])
BORDER = np.array([(r in (1, 4) and c in (2, 3)) or (c in (1, 4) and r in (2, 3))
                   for r in range(GRID) for c in range(GRID)])
def sha(b):
    return hashlib.sha256(b).hexdigest()

def get_range(start, end):
    n = end - start + 1
    if not (0 < n <= 12 * 1024 * 1024):
        raise ValueError("requested bytes exceed bounded cap")
    req = Request(URL, headers={"Range": f"bytes={start}-{end}", "Accept-Encoding": "identity"})
    with urlopen(req, timeout=90) as response:
        if response.status != 206 or response.headers.get("Content-Range") != f"bytes {start}-{end}/{SIZE}":
            raise ValueError("incorrect range response; refusing to read full shard")
        data = response.read(n + 1)
    if len(data) != n:
        raise ValueError("incorrect byte count")
    return data

def download_sparse(path):
    footer = get_range(SIZE - FOOTER_LENGTH, SIZE - 1)
    data = get_range(RANGE_START, RANGE_END)
    if sha(footer) != FOOTER_SHA256:
        raise ValueError("source metadata footer hash mismatch")
    if sha(data) != RANGE_SHA256:
        raise ValueError("source data range hash mismatch")
    with path.open("wb") as f:
        f.write(b"PAR1")
        f.seek(RANGE_START); f.write(data)
        f.seek(SIZE - FOOTER_LENGTH); f.write(footer)

def fit(source):
    with source.open("rb") as f:
        f.seek(RANGE_START)
        actual_sha = sha(f.read(RANGE_END - RANGE_START + 1))
        f.seek(SIZE - FOOTER_LENGTH)
        footer_sha = sha(f.read(FOOTER_LENGTH))
    if footer_sha != FOOTER_SHA256:
        raise ValueError("unexpected pinned metadata footer")
    if actual_sha != RANGE_SHA256:
        raise ValueError("unexpected pinned row group bytes")
    reader = pq.ParquetFile(source)
    assert reader.metadata.num_row_groups == 116
    seen_images, seen_html = set(), set()
    accepted = [[], [], []]
    rejected = {"external_or_embedded": 0, "duplicate": 0, "malformed": 0}
    manifest = []
    for group in range(3):
        rows = reader.read_row_group(group).to_pylist()
        assert len(rows) == 100
        for index, row in enumerate(rows):
            html = row.get("text")
            blob = (row.get("image") or {}).get("bytes")
            if not isinstance(html, str) or not isinstance(blob, bytes):
                rejected["malformed"] += 1; continue
            if EMBEDDED.search(html):
                rejected["external_or_embedded"] += 1; continue
            image_hash = sha(blob)
            html_hash = sha(re.sub(r"\s+", " ", html).strip().encode())
            if image_hash in seen_images or html_hash in seen_html:
                rejected["duplicate"] += 1; continue
            try:
                with Image.open(io.BytesIO(blob)) as im:
                    im.load()
                    rgb = np.asarray(im.convert("RGB").resize((GRID, GRID), Image.Resampling.BOX), dtype=np.float64)
            except (OSError, ValueError):
                rejected["malformed"] += 1; continue
            seen_images.add(image_hash); seen_html.add(html_hash)
            accepted[group].append(rgb.reshape(GRID * GRID, 3) / 255.0)
            manifest.append({"row_group": group, "row_index": index, "image_sha256": image_hash, "normalized_html_sha256": html_hash})
    if min(map(len, accepted)) < 15:
        raise ValueError("too few eligible separately held-out rows")
    train = np.array(accepted[0] + accepted[1])
    held_out = np.array(accepted[2])
    x = train[:, ~MASK, :].reshape(len(train), -1)
    y = train[:, MASK, :].reshape(len(train), -1)
    xt = held_out[:, ~MASK, :].reshape(len(held_out), -1)
    yt = held_out[:, MASK, :].reshape(len(held_out), -1)
    # Fixed ridge coefficient; neither hyperparameters nor weights use the
    # held-out group. Predict masked center RGB patch latent from visible cells.
    xm, ym = x.mean(axis=0), y.mean(axis=0)
    xx = x - xm
    weights = np.linalg.solve(xx.T @ xx + np.eye(x.shape[1]), xx.T @ (y - ym))
    pred = np.clip((xt - xm) @ weights + ym, 0, 1)
    mean_baseline = np.broadcast_to(ym, yt.shape)
    border_baseline = np.tile(held_out[:, BORDER, :].mean(axis=1), (1, MASK.sum()))
    def metric(p):
        return {"mse": float(np.mean((p - yt)**2)), "mae": float(np.mean(np.abs(p - yt)))}
    result = {
        "dataset": "HuggingFaceM4/WebSight", "dataset_license": "CC-BY-4.0", "revision": REVISION,
        "shard": SHARD, "shard_total_bytes": SIZE, "row_group_range": [RANGE_START, RANGE_END],
        "range_sha256": actual_sha, "footer_sha256": footer_sha,
        "bounded_body_bytes": RANGE_END - RANGE_START + 1 + FOOTER_LENGTH,
        "candidate_rows": 300, "accepted_by_group": list(map(len, accepted)), "excluded": rejected,
        "training_rows": len(train), "test_rows": len(held_out), "training_groups": [0, 1], "test_group": 2,
        "model": "fixed ridge linear masked center RGB prediction, 6x6 pooled image latent",
        "ridge_coefficient": 1.0, "trainable_coefficients_plus_intercept": int(weights.size + ym.size),
        "test_metrics": {"learned_head": metric(pred), "training_target_mean": metric(mean_baseline),
                         "per_image_visible_border_mean": metric(border_baseline)},
        "test_set_used_for_tuning": False, "html_executed": False, "source_images_redistributed": False,
        "versions": {"numpy": np.__version__, "pyarrow": pyarrow.__version__, "pillow": PIL.__version__},
        "sample_manifest": manifest,
    }
    model = {"dataset": "HuggingFaceM4/WebSight", "license_notice": "CC BY 4.0; trained on WebSight v0.1; see README",
             "revision": REVISION, "feature_mean": xm.tolist(), "target_mean": ym.tolist(), "weights": weights.tolist(),
             "grid": GRID, "mask": MASK.tolist()}
    return result, model

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--sparse", type=Path, required=True)
    ap.add_argument("--download", action="store_true", help="fetch only bounded pinned row groups / footer")
    ap.add_argument("--results", type=Path, required=True)
    ap.add_argument("--model", type=Path, required=True)
    args = ap.parse_args()
    if args.download:
        download_sparse(args.sparse)
    result, model = fit(args.sparse)
    args.results.write_text(json.dumps(result, indent=2) + "\n")
    args.model.write_text(json.dumps(model, separators=(",", ":")) + "\n")
    print(json.dumps({k:v for k,v in result.items() if k != "sample_manifest"}, indent=2))
if __name__ == "__main__":
    main()
