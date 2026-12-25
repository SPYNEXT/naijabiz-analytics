"""Monthly revenue forecast: linear regression in pure Python."""
import csv, os
from collections import defaultdict
BASE=os.path.join(os.path.dirname(__file__),"..")
rows=list(csv.DictReader(open(os.path.join(BASE,"data/sales.csv"))))
monthly=defaultdict(int)
for r in rows: monthly[int(r["month"].split("-")[1])]+=int(r["revenue_ngn"])
xs=list(range(1,13)); ys=[monthly[m] for m in xs]
mx=sum(xs)/12; my=sum(ys)/12
slope=sum((x-mx)*(y-my) for x,y in zip(xs,ys))/sum((x-mx)**2 for x in xs)
intercept=my-slope*mx
print("Monthly revenue:",ys)
print("Forecast next month (NGN):",round(intercept+slope*13))
