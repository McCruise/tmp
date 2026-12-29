# 4.2.2 | Sensitivity of 99.9% portfolio hVaR to the length of the historical window
from pathlib import Path
import csv
import numpy as np
import pandas as pd
from IPython.display import display, HTML

def run_422():
    folder = Path.cwd()
    if (folder / "Ind testing").is_dir():
        folder = folder / "Ind testing"
    file = folder / "Portfolio_PnL.csv"

    # Use signed portfolio P&Ls in EUR. The base scenario is not a historical observation.
    with file.open("rb") as f:
        enc = "utf-16" if f.read(2) in (b"\xff\xfe", b"\xfe\xff") else "utf-8-sig"
    with file.open(encoding=enc) as f:
        header = f.readline()
        skip = int(header.lower().startswith("sep="))
        if skip:
            header = f.readline()
    sep = csv.Sniffer().sniff(header, delimiters=",;\t").delimiter
    raw = pd.read_csv(file, sep=sep, skiprows=skip, encoding=enc, dtype=str, keep_default_na=False)
    raw.columns = raw.columns.str.strip()
    ids = raw["Grouping"].str.strip()
    hist = ~ids.str.fullmatch(r"(?i)base\s+scenario")
    dates = pd.to_datetime(ids[hist].str.extract(r"^SSHIST_(\d{4}-\d{2}-\d{2})_\d+$", expand=False))
    s = raw.loc[hist, "Scenario P&L"].str.replace(r"\s+", "", regex=True)
    s = s.str.replace(r"[−–]", "-", regex=True).str.replace(r"^'?-?\(-?([\d,.]+)\)$", r"-\1", regex=True)
    loss = -pd.to_numeric(s.str.replace(",", "", regex=False)).to_numpy(dtype=float)
    if dates.isna().any() or dates.duplicated().any() or not np.isfinite(loss).all():
        raise ValueError("Check scenario dates and P&Ls in Portfolio_PnL.csv.")

    # Keep the full AWA extract as the benchmark. Shorter windows include both endpoints.
    end = pd.Timestamp("2025-12-31")
    losses = pd.Series(loss, index=pd.DatetimeIndex(dates)).sort_index()
    if len(losses) != 2596 or losses.index.max() != end:
        raise ValueError("Expected the 31 Dec 2025 export with 2,596 historical scenarios.")

    rows = []
    for years in range(10, 2, -1):
        start = end - pd.DateOffset(years=years)
        sample = losses if years == 10 else losses.loc[start:end]
        ordered = sample.sort_values(ascending=False, kind="stable")
        n = len(ordered)
        if not n:
            raise ValueError(f"No historical scenarios in the {years}-year window.")

        # Type 4 rank m = N/1000. Use the maximum loss for m <= 1.
        j, remainder = divmod(n, 1000)
        i = max(j - 1, 0)
        hvar = ordered.iloc[i]
        drivers = ordered.index[i].strftime("%d %b %Y")
        if j and remainder:
            hvar += (remainder / 1000) * (ordered.iloc[i + 1] - ordered.iloc[i])
            drivers += " / " + ordered.index[i + 1].strftime("%d %b %Y")
        elif n <= 1000:
            drivers += " (maximum)"

        if years == 10:
            base = hvar
            if abs(base - 78_539_240.70) > 0.01:
                raise ValueError("Full-sample hVaR differs from EUR 78,539,240.70. Check the portfolio export.")
        rows.append([years, n, n / 1000, hvar / 1e6, (hvar - base) / base, drivers])

    table = pd.DataFrame(rows, columns=["Years", "Scenarios", "Rank", "hVaR (EUR m)", "Change", "Determining scenarios"])
    title = "99.9% portfolio hVaR by observation window | 31 Dec 2025"
    note = "Change is relative to the 10-year estimate. A rank below one uses the sample maximum."
    out = folder / "results" / "IT_422" / pd.Timestamp.now().strftime("%Y%m%d_%H%M%S_%f")
    out.mkdir(parents=True, exist_ok=True)

    # Keep numeric values in Excel and show the same table in the notebook.
    from openpyxl.styles import Font, PatternFill, Alignment
    with pd.ExcelWriter(out / "hVaR_observation_windows.xlsx", engine="openpyxl") as writer:
        table.to_excel(writer, sheet_name="Observation windows", startrow=1, index=False)
        ws = writer.sheets["Observation windows"]
        ws.sheet_view.showGridLines = False
        ws.merge_cells("A1:F1")
        ws["A1"] = title
        ws["A1"].font = Font(bold=True, color="173553", size=13)
        ws.row_dimensions[1].height = 28
        for letter, width in zip("ABCDEF", (10, 15, 11, 19, 15, 34)):
            ws.column_dimensions[letter].width = width
        for row in ws.iter_rows(min_row=2, max_row=10):
            r = row[0].row
            ws.row_dimensions[r].height = 21
            bg = "173553" if r == 2 else "D9F0EB" if r == 3 else "F0F5F9" if r % 2 == 0 else "FFFFFF"
            for c, fmt in zip(row, ("0", "#,##0", "0.000", "0.0000", "+0.000%;-0.000%;0.000%", "General")):
                c.fill = PatternFill("solid", fgColor=bg)
                c.font = Font(bold=r <= 3, color="FFFFFF" if r == 2 else "173553")
                c.alignment = Alignment(horizontal="left" if c.column == 6 else "right", vertical="center", indent=1)
                if r > 2:
                    c.number_format = fmt
        ws.merge_cells("A12:F12")
        ws["A12"] = note
        ws["A12"].font = Font(italic=True, size=10, color="41566A")
        ws["A12"].alignment = Alignment(wrap_text=True, vertical="center")
        ws.row_dimensions[12].height = 32

    fmt = {"Scenarios": "{:,}".format, "Rank": "{:.3f}".format, "hVaR (EUR m)": "{:.4f}".format,
           "Change": lambda v: f"{v:+.3%}" if v else "0.000%"}
    print(title)
    display(HTML(table.to_html(index=False, formatters=fmt, border=0)))
    print(note)
    print("Saved to", out)

run_422()
