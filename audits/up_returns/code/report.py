"""Collect aggregate results and check them against published baselines."""

import os
import shutil
from pathlib import Path

import pandas as pd

d = Path(os.environ["D"])
out = d / "results"
out.mkdir(exist_ok=True)
cases = ["base", "five", "all"]
rows = {}
for case in cases:
    src = d / case
    target = out / case
    target.mkdir(exist_ok=True)
    for pattern in [
        "works.csv",
        "elite.csv",
        "bounds.csv",
        "meta.csv",
        "meta.rds",
        "national_coverage.csv",
        "2001*.csv",
        "2011*.csv",
        "uttar_pradesh_*.csv",
        "assignment.md",
        "representation/data/results/*.csv",
        "representation/tabs/*.tex",
        "spending/tabs/*.tex",
        "spending/output/*.csv",
        "marriage/data/audit/*.csv",
    ]:
        files = list(src.glob(pattern))
        assert files, pattern
        for f in files:
            dest = target / f.relative_to(src)
            dest.parent.mkdir(exist_ok=True, parents=True)
            shutil.copy2(f, dest)
    assert len(list((target / "spending/tabs").glob("*.tex"))) == 12
    assert len(list((target / "representation/tabs").glob("*.tex"))) == 25

    def load(path):
        return pd.read_csv(target / path)

    rep = load("representation/data/results/model_inference.csv")
    assert len(rep) == 108 and rep.bootstrap_p.notna().sum() == 54
    mar = load("marriage/data/audit/receiving_estimates.csv")
    assert len(mar) == 76
    keys = [
        "state",
        "period",
        "sample",
        "fixed_effects",
        "outcome",
        "contrast",
        "variance",
    ]
    assert not rep.duplicated(keys).any()
    rep = rep.sort_values(keys, ignore_index=True)
    if case == "base":
        base = rep
        archived = pd.read_csv("quota_representation/data/results/model_inference.csv")
        assert not archived.duplicated(keys).any()
        archived = archived.sort_values(keys, ignore_index=True)
        fields = list(
            rep.columns.difference(["bootstrap_p", "bootstrap_low", "bootstrap_high"])
        )
        pd.testing.assert_frame_equal(base[fields], archived[fields])
        assert base.bootstrap_p.isna().equals(archived.bootstrap_p.isna())
        diff = base.bootstrap_p - archived.bootstrap_p
        print("Max bootstrap difference", diff.abs().max())
        base.assign(archived_p=archived.bootstrap_p, change=diff).to_csv(
            out / "bootstrap_audit.csv", index=False
        )
        pd.testing.assert_frame_equal(
            mar,
            pd.read_csv("quota_marriage/data/audit/receiving_estimates.csv"),
            check_dtype=False,
            rtol=1e-7,
            atol=1e-9,
        )
        for name in ["benchmarks", "transitions"]:
            f = "uttar_pradesh_" + name + ".csv"
            assert (src / f).read_bytes() == (
                Path("quota_assignment/tabs") / f
            ).read_bytes()
    tested = rep.dropna(subset=["bootstrap_p"])
    assert (tested.groupby("bootstrap_seed").size() == 2).all()
    assert (
        len(tested.drop_duplicates(keys[:-1] + ["bootstrap_seed", "bootstrap_p"])) == 27
    )
    paired = keys + ["bootstrap_seed", "bootstrap_B"]
    pd.testing.assert_frame_equal(base[paired], rep[paired])
    assert base.bootstrap_p.isna().equals(rep.bootstrap_p.isna())
    cut = (base.bootstrap_p.lt(0.05) != rep.bootstrap_p.lt(0.05)).sum()
    print(case, "crossings", cut)
    assert cut == 0, "Update the reported bootstrap comparison"
    r = rep.query(
        'state=="up" and fixed_effects and sample=="full" '
        'and variance=="cluster" and period=="05_10"'
    ).iloc[0]
    z = load("works.csv").query('term=="female_res_2005TRUE"')
    w = z[z.outcome.str.startswith("total_")].set_index("sample")
    a = load("uttar_pradesh_benchmarks.csv").query(
        'level=="block" and transition=="2005-2010"'
    )
    m = mar.query('state=="up" and wave==2005 and variant=="primary"').set_index(
        "outcome"
    )
    rows[case] = {
        "Block SD of reservation gap, 2005 to 2010 (pp)": 100 * a.observed_sd.iloc[0],
        "Women winning in 2010 after 2005 quota (pp)": 100 * r.estimate,
        "Open seat sample": r.n,
        "Pooled representation estimate (pp)": 100
        * load("representation/data/results/short_term_pooled.csv").estimate.iloc[0],
        "Graduate winners in 2010 (pp)": 100
        * load("elite.csv")
        .query('year==2010 and outcome=="graduate_plus"')
        .estimate.iloc[0],
        "Elite quality pooled estimate (pp)": load("meta.csv").pooled.iloc[0],
        "Completed projects, 2005 quota": w.loc["full", "estimate"],
        "Completed projects, standard error": w.loc["full", "std.error"],
        "Completed projects, sample": w.loc["full", "n"],
        "Completed projects, common links": w.loc["common", "estimate"],
        "Common links, sample": w.loc["common", "n"],
        "Completed roads, 2005 quota": z.query(
            'sample=="full" and outcome.str.startswith("connectivity")'
        ).estimate.iloc[0],
        "Linked wife share, 2005 quota (pp)": 100
        * m.loc["linked_wife_share", "estimate"],
        "Age gap, 2005 quota (years)": m.loc["mean_gap", "estimate"],
    }
summary = pd.DataFrame(rows)
summary.to_csv(out / "comparison.csv", float_format="%.8f")
print(summary.round(5).to_string())
