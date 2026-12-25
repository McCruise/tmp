def read_rows(key):
    path, = ROOT.rglob(files[key])
    with path.open(encoding="utf-8-sig", newline="") as f:
        return [r for r in csv.reader(f) if r]

ci = data["curve_index"][[5, 10, 31, 32, 33]].copy()
ci["CSV_fields"] = [len(r) for r in read_rows("curve_index")]

display(ci)



ref = bas("base_currency")[16].iloc[0]

print("Domestic curve:", ref)
print("Found in zero curves:", ref in set(bas("zero")[5]))

display(bas("zero")[[5]])



for i, row in enumerate(read_rows("zero"), 1):
    for j, value in enumerate(row, 1):
        if value != value.strip():
            print(i, j, repr(value))
