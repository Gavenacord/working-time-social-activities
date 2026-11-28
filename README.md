# Working Time and Social Activities
### Applied econometrics | American Time Use Survey | R

**Gaven Acord — University of Texas at Arlington**  
ECON 3318: Economic Data Analysis · Collaborative academic research · November 2026

## Executive summary

This project examines whether individuals who spend more time working report less time participating in social activities. Using 3,662 American Time Use Survey (ATUS) observations, our group compared simple and multiple ordinary least squares (OLS) models and evaluated their statistical assumptions.

The baseline multiple regression estimated that an additional hour of work was associated with approximately **20.5 fewer minutes of social activity**, holding included wage and demographic characteristics constant. Model diagnostics identified limitations that warrant caution when interpreting conventional statistical inference.

## My contribution

I actively contributed to the development of R code, econometric analysis, and interpretation of statistical results throughout this collaborative research project. My contributions included statistical programming, evaluating regression outputs, interpreting model diagnostics, and assessing methodological limitations.

I also authored the final 11-page research report, synthesizing quantitative findings, data visualizations, model comparisons, and recommendations for further analysis into a comprehensive research document.

This project demonstrates my ability to apply statistical programming, economic reasoning, quantitative analysis, and technical communication to empirical research.

## Data and methodology

- Source: American Time Use Survey (course-provided sample as analyzed in the report; survey year and sampling details are not documented in the report).
- Sample: 3,662 observations.
- Outcome: daily minutes spent on social activities.
- Main explanatory variable: daily minutes spent working.
- Controls: hourly wage, age, gender, education, race, marital status and weekly exercise status.
- Methods: descriptive statistics, correlation analysis, simple and multiple OLS, interaction testing, Ramsey RESET, residual plots and a Breusch-Pagan auxiliary regression.

## Key findings

| Metric | Reported result |
| --- | ---: |
| Work/social time correlation | -0.47 |
| Simple OLS work-time coefficient | -0.33206 |
| Simple OLS R² | 0.2228 |
| Preliminary multiple OLS R² | 0.2772 |
| Preliminary multiple OLS adjusted R² | 0.2743 |
| Work × wage interaction p-value | 0.9504 |
| Baseline multiple OLS work-time coefficient | -0.342 |

The estimated negative association persisted after adding controls. The wage interaction provided little evidence of a changing work-time association across wage levels in the tested specification and was removed from the baseline model. These results describe associations, not causal effects.

## Selected visualizations

### Exploratory analysis

![Distribution of daily working minutes](visualizations/IMG_5255.png)

The working-time distribution includes a large concentration at zero, which reflects survey days without recorded work rather than necessarily unemployment.

![Distribution of daily social minutes](visualizations/IMG_5256.png)

### Regression relationship

![Working time versus social activity with fitted line](visualizations/IMG_5257.png)

The fitted line illustrates a negative association, with substantial variation around the model predictions.

### Model diagnostics

![Baseline residuals versus working time](visualizations/IMG_5258.png)

The changing residual spread motivates formal testing of the constant-variance assumption. All figures are extracted from the original collaborative report (pages 2, 4 and 8).

## Diagnostic results and limitations

| Diagnostic | Reported statistic | Interpretation |
| --- | --- | --- |
| Ramsey RESET | F = 12.461; p < 0.001 | Evidence of potential functional-form misspecification |
| Breusch-Pagan auxiliary regression | F = 26.607; p < 0.001 | Evidence against constant error variance |

The report retained the baseline model for comparison. Conventional standard errors and hypothesis tests may be unreliable under heteroskedasticity. Robust standard errors were recommended but not implemented. The observational design does not establish causality, and substantial variation remains unexplained.

## Recommended next steps

- Re-estimate inference using heteroskedasticity-robust standard errors.
- Investigate nonlinear specifications and compare model fit.
- Consider additional variables such as employment status, caregiving, retirement and technology-based social activity.
- Document the original sample construction and reproduce the analysis if the dataset and scripts become available.

## Project files

- [Full research report (PDF)](Research_Report.pdf)
- [Selected visualizations](visualizations/)

## Reproducibility and attribution

This repository is a research communication portfolio, not a fully reproducible code repository. The original R scripts and analysis dataset are not included. Numerical results are transcribed from the final group report, not independently recomputed. Research and figures are credited to Group 6; final report authored by Gaven Acord. No independent implementation or correction of the original models is claimed.
