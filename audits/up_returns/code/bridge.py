import os
from pathlib import Path

import pandas as pd
from local_elections_up.build.link_historical_lgd import PANEL_YEARS, build_bridge

d = Path(os.environ["D"])
p = Path("local_elections_up/data/manual/crosswalks/active")
b = pd.read_csv(p / "up_block_xwalk.csv")
r = pd.read_csv(p / "up_historical_lgd_reviewed.csv")
lgd = pd.read_csv(d / "lgd.csv")
old = pd.read_parquet(d / "bridge.parquet")
for case in ["base", "five", "all"]:
    out = d / case
    panels = {k: pd.read_parquet(out / f"gp_panel_{k}.parquet") for k in PANEL_YEARS}
    bridge = build_bridge(panels, b, lgd, reviews=r)
    bridge["mapping_review_id"] = bridge.mapping_review_id.astype("string")
    if case == "base":
        pd.testing.assert_frame_equal(bridge, old, check_dtype=False)
    print(case, bridge.groupby("panel").lgd_gp_code.agg(["size", "count"]))
    bridge.to_parquet(out / "gp_lgd_bridge.parquet", index=False)
