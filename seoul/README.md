# Seoul Bike Demand

How much does the average hourly rental count change when the bike service is closed for part of the year?

| Hours included | Hours | Mean rentals per hour |
|---|---:|---:|
| All recorded hours | 8,760 | 704.60 |
| Service operating | 8,465 | 729.16 |
| Service closed | 295 | 0.00 |

All 295 zero counts occurred during closures. The overall mean describes realized use across the year. The operating-hour mean describes use while bikes were available. Neither estimates unmet demand during closures.

## Original coursework · March 2025

Zhanpeng Zhou's [R Markdown analysis](exploration.Rmd) explores rental counts, weather, seasonality, outliers and correlations. The portfolio copy uses a relative path and standardized column names. From this directory, use R with Pandoc installed.

```r
install.packages(c("rmarkdown","janitor","gridExtra","ggplot2","ggpubr","moments"))
rmarkdown::render("exploration.Rmd", output_format = "html_document")
```

## Portfolio extension · December 2026

Run `python run.py` with Python 3 from this folder. It imports the CSV into an in-memory SQLite database and executes [audit.sql](audit.sql). The first query returns no duplicate date-hour combinations. The second compares operating status and zero counts. See [verified output](results.txt).

## Data

[Seoul Bike Sharing Demand, UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/560/seoul+bike+sharing+demand), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The included coursework CSV covers December 2017 through November 2018. Column names and line endings were standardized. Dates use DD/MM/YYYY.
