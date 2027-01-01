import hashlib
import os
from pathlib import Path

import pandas as pd

d = Path(os.environ["D"])
for file, sha in [
    (
        "master.parquet",
        "ba7844ebf0f1ee0280fdde4dbf252bc8e685a79e2f66c3bc7aeaebbf8902a027",
    ),
    ("extras", "d4e0d8eec8a743d00411e949ac7b0e0254d30b4ddf77b88e829027e151ce11f3"),
    (
        "candidates_uttar_pradesh.parquet",
        "f67650a7de9f87b026c8160f9c28c8b932b9e9c0d63f1cf1903752f317f37562",
    ),
    (
        "head.parquet",
        "bb8a0f22e7e8fd54592e158cca55dee2f8e2926f74473a4fd6687b5207442773",
    ),
]:
    assert hashlib.sha256((d / file).read_bytes()).hexdigest() == sha
m = pd.read_parquet(d / "master.parquet")
h = pd.read_parquet(d / "head.parquet").iloc[:103733]
links = Path("local_elections_up/data/extracted/gp_pdf_links/links.parquet")
assert hashlib.sha256(links.read_bytes()).hexdigest() == (
    "3d77873186f7d77b53316bdf998e2a461d502e24a03812319ed5ff45d9aee6f6"
), "Printed seat links differ from the study snapshot"
x = pd.read_parquet(links)
assert x.election_gp_key.is_unique
assert h.election_gp_key.tolist() == x.election_gp_key.tolist() and len(x) == 103733
for a, b in zip(
    ["year", "district", "block", "winner", "reserved_woman"],
    [
        "election_year",
        "district_name_hindi",
        "block_name_hindi",
        "pradhan_name_hindi",
        "reserved_woman",
    ],
):
    u, v = m[a][: len(h)], h[b]
    assert (u.eq(v).fillna(False) | (u.isna() & v.isna())).all(), a
cat = x.printed_category.map(
    {"obc": "BC", "sc": "SC", "st": "ST", "unreserved": "NONE", "women": "NONE"}
)
new = x.printed_reserved_woman.astype(float)
old = m.reserved_woman[: len(x)]
known = new.notna()
assert known.sum() == 98150 and cat[known].notna().all()
checked = x.election_gp_key.isin(
    [
        "up2005__row1539",
        "up2005__row1541",
        "up2005__row26546",
        "up2005__row33074",
        "up2010__row29229",
    ]
)
assert checked.sum() == 5 and new[checked].ne(old[checked]).all()
assert (known & old.notna() & old.ne(new)).sum() == 119
assert (known & old.isna()).sum() == 745
caste = m.reserved_caste[: len(x)]
assert (known & caste.notna() & cat.ne(caste)).sum() == 59
for case, use in [("base", known & False), ("five", checked), ("all", known)]:
    out = d / case
    out.mkdir(exist_ok=True)
    for file, src in [
        ("master_extras.parquet", "extras"),
        ("candidates_uttar_pradesh.parquet", "candidates_uttar_pradesh.parquet"),
    ]:
        if not (out / file).exists():
            (out / file).symlink_to(d / src)
    z = m.copy()
    idx = x.index[use]
    z.loc[idx, "reserved_woman"] = new[idx]
    z.loc[idx, "reserved_caste"] = cat[idx]
    z.loc[idx, "quality_flags"] = z.loc[idx, "quality_flags"].str.replace(
        "gender_not_stated", "", regex=False
    )
    z.to_parquet(out / "master_uttar_pradesh.parquet", index=False)
    x.loc[
        use,
        [
            "election_gp_key",
            "printed_reserved_woman",
            "printed_category",
            "printed_code",
        ],
    ].to_csv(out / "patch.csv", index=False)
    print(case, z.groupby("year").reserved_woman.agg(["count", "sum"]))
