from pathlib import Path
import csv
from collections import Counter
p=Path(__file__).resolve().parents[1]/"processed/data_final_da_lam_sach.csv"
with p.open(encoding="utf-8",newline="") as f:
    rows=list(csv.DictReader(f))
assert len(rows)==6058 and len(rows[0])==9
assert all(all(r.values()) for r in rows)
assert Counter(r["Status"] for r in rows)=={"low":1999,"mid":2043,"high":2016}
print("Validated 6058 records")
