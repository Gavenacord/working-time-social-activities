# Working Time and Social Activities
### Applied Econometrics | American Time Use Survey | R

**Gaven Acord — University of Texas at Arlington**  
ECON 3318: Economic Data Analysis · Collaborative Academic Research · November 2026

## Executive Summary

This project examines whether individuals who spend more time working report less time participating in social activities. Using 3,662 American Time Use Survey (ATUS) observations, our group compared simple and multiple ordinary least squares (OLS) models and evaluated their statistical assumptions.

The baseline multiple regression estimated that an additional hour of work was associated with approximately **20.5 fewer minutes of social activity**, holding included wage and demographic characteristics constant. Model diagnostics identified limitations that warrant caution when interpreting conventional statistical inference.

## My Contribution

I actively contributed to the development of R code, econometric analysis, and interpretation of statistical results throughout this collaborative research project. My contributions included statistical programming, evaluating regression outputs, interpreting model diagnostics, and assessing methodological limitations.

I also authored the final 11-page research report, synthesizing quantitative findings, data visualizations, model comparisons, and recommendations for further analysis into a comprehensive research document.

This project demonstrates my ability to apply statistical programming, economic reasoning, quantitative analysis, and technical communication to empirical research.

## Technical Skills

- R programming and statistical analysis
- Exploratory data analysis
- Simple and multiple OLS regression
- Hypothesis testing and statistical inference
- Categorical variable encoding
- Interaction effects
- Model specification testing
- Heteroskedasticity diagnostics
- Data visualization
- Technical research writing

## Data and Methodology

- **Source:** American Time Use Survey (ATUS), course-provided sample. Survey year and sampling details are not documented in the report.
- **Sample:** 3,662 observations.
- **Dependent variable:** Daily minutes spent on social activities.
- **Primary independent variable:** Daily minutes spent working.
- **Control variables:** Hourly wage, age, gender, education, race, marital status, and weekly exercise status.
- **Methods:** Descriptive statistics, correlation analysis, simple and multiple OLS regression, interaction testing, Ramsey RESET, residual analysis, and a Breusch-Pagan auxiliary regression.

## Key Findings

| Metric | Reported Result |
| --- | ---: |
| Sample size | 3,662 |
| Work/social time correlation | -0.47 |
| Simple OLS work-time coefficient | -0.33206 |
| Simple OLS R-squared | 0.2228 |
| Preliminary multiple OLS R-squared | 0.2772 |
| Preliminary multiple OLS adjusted R-squared | 0.2743 |
| Work × wage interaction p-value | 0.9504 |
| Baseline multiple OLS work-time coefficient | -0.342 |

The estimated negative association persisted after adding controls. The wage interaction provided little evidence of a changing work-time association across wage levels in the tested specification and was removed from the baseline model.

These results describe statistical associations rather than causal effects.

## Selected Visualizations

### Exploratory Analysis

![Distribution of daily working minutes](visualizations/IMG_5255.png)

The working-time distribution includes a large concentration at zero, reflecting survey days without recorded work rather than necessarily unemployment.

![Distribution of daily social minutes](visualizations/IMG_5256.png)

### Regression Relationship

![Working time versus social activity with fitted line](visualizations/IMG_5257.png)

The fitted regression line illustrates a negative association between working time and social activity, with substantial variation around the model predictions.

### Model Diagnostics

![Baseline residuals versus working time](visualizations/IMG_5258.png)

The changing residual spread motivates formal testing of the constant-variance assumption.

All figures are extracted from the original collaborative research report.

## Diagnostic Results and Limitations

| Diagnostic | Reported Statistic | Interpretation |
| --- | --- | --- |
| Ramsey RESET | F = 12.461; p < 0.001 | Evidence of potential functional-form misspecification |
| Breusch-Pagan auxiliary regression | F = 26.607; p < 0.001 | Evidence against constant error variance |

The report retained the baseline model for comparison. Conventional standard errors and hypothesis tests may be unreliable under heteroskedasticity.

Heteroskedasticity-robust standard errors were recommended but not implemented. The observational research design does not establish causality, and substantial variation remains unexplained.

## R Source Code

Recovered and documented R scripts are available for review.

| Script | Description |
| --- | --- |
| [Descriptive Statistics](./R/descriptive_statistics.R) | Summary statistics, standard deviations, covariance, and correlation analysis |
| [Regression Analysis](./R/regression_analysis.R) | Categorical variable encoding, multiple OLS regression, and interaction effects |
| [Model Diagnostics](./R/model_diagnostics.R) | Baseline regression, Ramsey RESET, residual analysis, and heteroskedasticity testing |

These scripts preserve substantive portions of the original statistical analysis and have been organized and documented for portfolio presentation.

## Recommended Next Steps

- Re-estimate statistical inference using heteroskedasticity-robust standard errors.
- Investigate nonlinear specifications and compare model fit.
- Consider additional explanatory variables such as employment status, caregiving, retirement, and technology-based social activity.
- Document the original sample construction and reproduce the analysis if the original dataset becomes available.

## Project Files

- [Full Research Report (PDF)](./Research_Report.pdf)
- [R Source Code](./R/)
- [Research Visualizations](./visualizations/)

## Reproducibility and Attribution

This repository documents a collaborative applied econometrics project completed at the University of Texas at Arlington.

Recovered R scripts preserve substantive portions of the original statistical analysis. The complete original codebase and analysis dataset are not included, limiting full reproducibility. Reported numerical results are drawn from the original research report and have not been independently recomputed.

Research, source code, and visualizations are credited to Group 6. My individual contributions included R programming, statistical analysis, interpretation of results, and authorship of the final 11-page research report.
