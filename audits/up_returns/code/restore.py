import csv
import hashlib
import os
import subprocess
from pathlib import Path

d = Path(os.environ["D"]) / "local_elections"
for r in list(
    csv.DictReader(open("quota_elite_quality/evidence/analysis_inputs.csv"))
) + [dict(path="../local_elections/data/sources.json")]:
    rel = r["path"].split("local_elections/")[1]
    rev = (
        "3ce4c6df28320dd66687054af7c4495801c02f83"
        if rel.endswith("delhi/release/winners.parquet")
        else "1ba3a96a34afc485b279220b57d1a6ea415928ff"
    )
    f = d / rel
    f.parent.mkdir(parents=True, exist_ok=True)
    if not f.exists():
        raw = subprocess.check_output(
            ["git", "-C", "local_elections", "show", rev + ":" + rel]
        )
        if "sha256" in r:
            assert hashlib.sha256(raw).hexdigest() == r["sha256"], rel
        f.write_bytes(raw)
    print(rel, flush=True)
