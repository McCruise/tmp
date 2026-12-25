x = data["historical"]
rows = x.index[x.duplicated(keep=False)]

cols = ["SourceRow", "CurveID", "ObservationDate", "Rate"]

display(hist.loc[hist.SourceRow.isin(rows), cols]
        .sort_values(["ObservationDate", "Rate"]))


for key in ["curve_index", "base_currency"]:
    x = data[key]

    print(key)
    print("Last populated columns:", width(x).tolist())

    header = data[key + "_header"].iloc[0].rename("Field")

    display(x.T.join(header).tail(6).fillna("NO HEADER"))



m = hist.Outlier & hist.CurveID.str.endswith("USD-SOFR-3M")

display(hist.loc[m, [
    "PreviousDate", "PreviousRate",
    "ObservationDate", "Rate", "DailyChangeBP"
]])

