# U.S. wind generation and surface temperature

MAT 3379 · University of Ottawa · Winter 2026

**My contribution (Zhanpeng Zhou)** was limited to Part II, where I worked with the team on forecasting. Part I is included for context.

Both reports credit Philippe Deslauriers, Samuel Blais, El Mehdi Fimare and Zhanpeng Zhou.

## Part I — Exploratory analysis

[Team report (PDF)](report.pdf) · [Early R Markdown draft](Prj1RM.Rmd)

The team examined trends, seasonality, filtering and stationarity. The draft covers the initial exploration and differencing only.

## Part II — Forecasting

[Read the forecasting report, including R code (PDF, 37 pages)](part-ii/forecasting.pdf)

Does modelling wind generation and temperature jointly improve one-step-ahead forecasts? We compared a separate ARMA(2,2) model for each differenced series with a bivariate VAR(8). We used the first 80% of the observations for initial training, then expanded the training window as each new observation became available.

| Test-set RMSE | Univariate ARMA(2,2) | Bivariate VAR(8) |
|---|---:|---:|
| Differenced wind generation | 3,834.1060 | 4,315.3110 |
| Differenced temperature | 1.2916 | 1.4585 |

The separate models had lower forecast errors for both series on this test period. Compare models within each row because the series use different units.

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
