# U.S. wind generation and surface temperature

How much does each series resemble its own values from a year earlier? This MAT 3379 team project explores trends, seasonality, filtering and stationarity in monthly U.S. data.

## Coursework · University of Ottawa · Winter 2026

[Read the team report (PDF)](report.pdf) · Philippe Deslauriers, Samuel Blais, El Mehdi Fimare and Zhanpeng Zhou

The [R Markdown draft](Prj1RM.Rmd) covers the initial exploration and differencing. It retains the original author credit. The report includes later work on filtering and stationarity that the draft does not reproduce.

## Calendar and autocorrelation check · December 2026

The two CSV files cover different periods. Matching by calendar month gives **266 consecutive observations from January 2001 to February 2023**. This independent check uses the full overlap.

| Series | Lag-12 ACF, original | Lag-12 ACF, year-over-year change |
|---|---:|---:|
| Wind generation | 0.834 | −0.109 |
| Surface temperature | 0.947 | −0.321 |

For each series, the year-over-year change subtracts the value 12 months earlier, leaving 254 observations. The negative temperature result deserves care. Consecutive annual changes for the same calendar month share a measurement with opposite signs. Differencing can therefore introduce negative autocorrelation. These figures describe each series separately and do not estimate a causal effect of temperature on generation.

Run `python3 audit.py` from this directory with Python 3.9 or later. The [script](audit.py) checks for duplicate months, nonfinite values and gaps in the shared calendar before computing the table.

## Data included with the coursework

- [Wind generation](wind-power-production-us.csv) · U.S. Energy Information Administration, as credited in the draft. National generation in thousands of MWh.
- [Surface temperature](average-monthly-surface-temperature.csv) · Our World in Data, as credited in the draft. National average in °C. The check uses Celsius values directly because some monthly means are negative.
