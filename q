
# 4.2.1 | Sensitivity of 99.9% portfolio hVaR to excluding four consecutive months
from pathlib import Path
import csv
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import matplotlib.dates as mdates
from IPython.display import display

def run_421():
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

    # AWA Type 4. Recalculate the one-based rank using the remaining sample size.
    def hvar(x):
        ordered = np.sort(x)[::-1]
        m = len(x) / 1000
        j = int(m)
        if j < 1:
            return ordered[0]
        return ordered[j - 1] + (m - j) * (ordered[j] - ordered[j - 1])

    base = hvar(loss)
    if len(loss) != 2596 or dates.max() != pd.Timestamp("2025-12-31") or abs(base - 78539240.70) > 0.01:
        raise ValueError("Check the 31 Dec 2025 portfolio export. Expected 2,596 scenarios and EUR 78,539,240.70 hVaR.")

    # Exclude by scenario date. Annual shocks outside the block can still overlap the period.
    months = dates.dt.to_period("M")
    first = months.min() + int(dates.min().day > 1)
    last = months.max() - int(not dates.max().is_month_end)
    starts = pd.period_range(first, last - 3, freq="M")
    rows = []
    for start in starts:
        end = start + 3
        omit = months.between(start, end).to_numpy()
        kept = loss[~omit]
        new = hvar(kept)
        rows.append([f"{start.strftime('%b %Y')} to {end.strftime('%b %Y')}", int(omit.sum()), len(kept),
                     base / 1e6, new / 1e6, (new - base) / 1e6, 100 * (new - base) / base])

    results = pd.DataFrame(rows, columns=["Excluded period", "Removed", "Remaining", "Full hVaR (EUR m)",
                                          "Revised hVaR (EUR m)", "Change (EUR m)", "Change (%)"])
    top5 = results.loc[results["Change (EUR m)"].abs().nlargest(5).index].reset_index(drop=True)
    top5.index += 1
    top5.index.name = "Rank"
    out = folder / "results" / "IT_421" / pd.Timestamp.now().strftime("%Y%m%d_%H%M%S_%f")
    out.mkdir(parents=True, exist_ok=True)

    # One point per excluded period. Highlight the block containing the 20 largest losses.
    x = starts.to_timestamp()
    y = results["Revised hVaR (EUR m)"].to_numpy()
    k = starts.get_loc(pd.Period("2022-12", freq="M"))
    fig, ax = plt.subplots(figsize=(11, 4.8), layout="constrained", facecolor="white")
    ax.set_facecolor("white")
    ax.plot(x, y, color="#163B60", lw=1.9, label="Revised hVaR")
    ax.axhline(base / 1e6, color="#B54B24", ls="--", lw=1.5, label=f"Full sample   EUR {base / 1e6:.3f}m")
    ax.scatter(x[k], y[k], s=85, color="#007C70", edgecolor="white", zorder=4,
               label=f"Dec 2022 to Mar 2023 excluded   EUR {y[k]:.3f}m")
    ax.set_title("99.9% portfolio hVaR after excluding four consecutive months",
                 loc="left", pad=46, fontsize=14, weight="bold", color="#163B60")
    ax.legend(loc="lower left", bbox_to_anchor=(0, 1.01), ncol=3, frameon=False, borderaxespad=0, fontsize=9.5)
    ax.set_xlabel("First month of excluded period")
    ax.set_ylabel("99.9% hVaR (EUR m)")
    ax.xaxis.set_major_locator(mdates.YearLocator())
    ax.xaxis.set_major_formatter(mdates.DateFormatter("%Y"))
    ax.margins(x=0.015, y=0.12)
    ax.grid(axis="y", color="#DBE3EA", linewidth=0.7)
    ax.set_axisbelow(True)
    for edge in ("top", "right", "left"):
        ax.spines[edge].set_visible(False)
    ax.spines["bottom"].set_color("#BDCAD6")
    fig.savefig(out / "hVaR_four_month_exclusions.png", dpi=300, bbox_inches="tight")
    plt.show()
    plt.close(fig)

    # Save unrounded values to Excel. Format the notebook table without Jinja2.
    with pd.ExcelWriter(out / "hVaR_four_month_exclusions.xlsx", engine="openpyxl") as writer:
        for name, table in [("Top 5", top5), ("All exclusions", results)]:
            table.to_excel(writer, sheet_name=name, index=False)
            ws = writer.sheets[name]
            ws.freeze_panes = "B2"
            ws.auto_filter.ref = ws.dimensions
            for col, width in zip("ABCDEFG", [27, 12, 14, 21, 24, 19, 16]):
                ws.column_dimensions[col].width = width
            for row in ws.iter_rows(min_row=2, min_col=4, max_col=7):
                for cell, fmt in zip(row, ["0.0000", "0.0000", "+0.0000;-0.0000;0.0000", '+0.000"%";-0.000"%";0.000"%"']):
                    cell.number_format = fmt
    shown = top5.copy()
    for col, fmt in zip(shown.columns[3:], ["{:.4f}", "{:.4f}", "{:+.4f}", "{:+.3f}%"]):
        shown[col] = shown[col].map(fmt.format)
    print(f"Five largest absolute changes across {len(results)} exclusions. Changes are relative to full-sample hVaR.")
    display(shown)
    print("Saved to", out)

run_421()
