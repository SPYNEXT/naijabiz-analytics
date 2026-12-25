"""NaijaBiz KPIs by state, category and channel."""
import csv, os
from collections import defaultdict
BASE=os.path.join(os.path.dirname(__file__),"..")
rows=list(csv.DictReader(open(os.path.join(BASE,"data/sales.csv"))))
rev=sum(int(r["revenue_ngn"]) for r in rows)
print("Orders:",len(rows),"Revenue NGN:",rev)
for key in ["state","category","channel","payment"]:
    g=defaultdict(int)
    for r in rows: g[r[key]]+=int(r["revenue_ngn"])
    print("\nBy",key)
    for k,v in sorted(g.items(),key=lambda x:-x[1]): print(k,f"{v:,}")
