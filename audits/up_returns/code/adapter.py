import os
from pathlib import Path

import pandas as pd
from local_elections.common.adapters import uttar_pradesh as up

d = Path(os.environ["D"])
for year in ["2005", "2010"]:
    rows = up.read(d / f"{year}.parquet", year, up.DECLARED[year])
    for case in ["base", "five", "all"]:
        root = d / case
        m = pd.read_parquet(root / "master_uttar_pradesh.parquet")
        m = m[m.year.astype(str) == year].reset_index(drop=True)
        changes = (
            pd.read_csv(root / "patch.csv")
            .set_index("election_gp_key")
            .to_dict("index")
        )

        def adapt(i, r):
            t = changes.get(f"up{year}__row{i+1}")
            if t:
                name = {
                    "sc": "Scheduled Caste",
                    "st": "Scheduled Tribe",
                    "obc": "Other Backward Class",
                    "women": "Female",
                    "unreserved": "Unreserved",
                }[t["printed_category"]]
                if t["printed_reserved_woman"] and name != "Female":
                    name += " - Female"
                r = dict(
                    r,
                    reserved_raw_cleaned_english=name,
                    gp_code=str(int(t["printed_code"])),
                )
            seat = up.seat_row(r, year, up.SEAT_FILES[year])
            if t:
                assert seat["gp_no"] == str(int(t["printed_code"]))
            return seat

        got = pd.DataFrame(adapt(i, r) for i, r in enumerate(rows))
        for c, v in [
            ("gram_panchayat", "gram_panchayat"),
            ("winner", "winner"),
            ("district", "district"),
            ("block", "block"),
            ("caste_reservation", "reserved_caste"),
            ("woman_reserved", "reserved_woman"),
        ]:
            a = got[c].astype("string").fillna("")
            b = m[v].astype("Int64") if v == "reserved_woman" else m[v]
            b = b.astype("string").fillna("")
            if not a.equals(b):
                print(year, case, c, (a != b).sum(), flush=True)
            assert (a == b).all(), (year, case, c)
        print(case, year, len(got), "verified", flush=True)
