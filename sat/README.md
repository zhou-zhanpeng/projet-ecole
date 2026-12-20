# SAT scores and university GPA

Which single measure explains more variation in university GPA in this sample of 105 students, high school GPA or math SAT score?

| Predictor | In-sample R² |
|---|---:|
| High school GPA | 0.608 |
| Math SAT score | 0.439 |

High school GPA explains about 17 percentage points more variation in this sample. These results describe model fit. Predictive accuracy on new students would require separate validation.

## Original coursework · April 2025

Zhanpeng Zhou · [Report (PDF)](report.pdf) · [R Markdown](analysis.Rmd) · [Course dataset](sat.xls)

Part I uses simulated spending data to compare groups. Parts II and III use the course dataset to fit simple and multiple linear regressions, inspect residuals and compare models using AIC.

## Reproduce the report

Open R in this folder with Pandoc and XeLaTeX installed.

```r
install.packages(c("rmarkdown", "ggplot2", "ggpubr", "readxl", "patchwork", "gridExtra", "GGally", "MASS"))
rmarkdown::render("analysis.Rmd")
```
