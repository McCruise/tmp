folder = next(ROOT.rglob(files["zero"])).parent.parent

for p in folder.rglob("*.csv"):
    with p.open(encoding="utf-8-sig", errors="replace") as f:
        for i, line in enumerate(f, 1):
            if "IRGOVT" in line.upper():
                print(p.name, i, line.strip()[:250])



display(
    bas("curve_index")[[5, 9, 10]].rename(columns={
        5: "CurveIndex",
        9: "DiscountCurve",
        10: "HistoricalCurve"
    })
)
