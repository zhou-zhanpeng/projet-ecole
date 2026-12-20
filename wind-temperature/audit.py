"""Check the common calendar and compare lag-12 autocorrelations."""
import csv
from pathlib import Path
from statistics import mean
from math import isfinite

def read(file, key, column):
    series = {}
    with Path(__file__).with_name(file).open(encoding="utf-8-sig") as f:
        for row in csv.DictReader(f):
            month = key(row)
            value = float(row[column])
            if month in series or not isfinite(value):
                raise ValueError((file, month))
            series[month] = value
    return series

def wind_key(row):
    month, year = row["date"].split()
    number = "Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec".split().index(month)+1
    return f"{year}-{number:02d}"

def acf12(x):
    avg = mean(x)
    centered = [v - avg for v in x]
    return sum(a*b for a,b in zip(centered, centered[12:])) / sum(a*a for a in centered)

wind = read("wind-power-production-us.csv", wind_key, "wind_united_states")
temp = read("average-monthly-surface-temperature.csv", lambda r: r["Day"][:7], "Average surface temperature")
months = sorted(wind.keys() & temp.keys())
assert months == [f"{2001+i//12}-{i%12+1:02d}" for i in range(266)]
print(len(months), months[0], months[-1])
for name, series in [("Wind", wind), ("Temperature", temp)]:
    x = [series[m] for m in months]
    delta = [b-a for a,b in zip(x, x[12:])]
    print(name, f"lag-12 ACF: raw {acf12(x):.3f}, seasonal difference {acf12(delta):.3f}")
