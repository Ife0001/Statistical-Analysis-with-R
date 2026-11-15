# Statistical Analysis with R

**A portfolio of applied statistical programming, inference, and visualization in R**

This repository presents 11 completed statistical analysis projects developed from coursework in BMI 5352: Statistical Analysis with R. Each project includes a standalone R script and documentation describing its analytical objectives, statistical methods, assumptions, and generated outputs.

The projects progress from foundational R operations and descriptive statistics to hypothesis testing, analysis of variance, linear regression, and logistic regression. They include examples involving healthcare data, student outcomes, transport, and other applied settings.

> **Project status:** All 11 lesson scripts were successfully executed in RStudio (R 4.5.1), and their expected output files were verified. Analyses based on supplied summary statistics are distinguished from models fitted to individual-level observations. Some scripts require external datasets that are not distributed with the repository.

## Featured visualizations

| Descriptive statistics | Statistical estimation |
|:---:|:---:|
| ![Weight distribution by gender](figures/blca_weight_by_gender_boxplot.png) | ![Confidence intervals for weight](figures/weight_mean_confidence_intervals.png) |
| **Weight distribution by gender** | **Confidence intervals for mean weight** |

| Group comparisons | Categorical association |
|:---:|:---:|
| ![Nutrition monitoring group boxplots](figures/nutrition_group_boxplot.png) | ![Airport body scan contingency table mosaic](figures/q6_full_body_scan_mosaic.png) |
| **Group comparisons (ANOVA)** | **Chi-square analysis of categorical responses** |

| Regression inference | Linear regression |
|:---:|:---:|
| ![Regression slope confidence intervals](figures/q2_q3_slope_confidence_intervals.png) | ![Student versus mother's height](figures/student_vs_mother_height.png) |
| **Regression coefficient confidence intervals** | **Student and maternal height** |

| Admission modeling | Survival modeling |
|:---:|:---:|
| ![Fitted graduate admission probabilities](figures/q1_fitted_admission_probabilities.png) | ![Titanic survival probability by age sex and class](figures/q2_titanic_survival_by_age_sex_class.png) |
| **Predicted probabilities from logistic regression** | **Titanic survival probabilities by passenger characteristics** |

## Skills Demonstrated

Statistical programming: Data manipulation, exploratory analysis, functions, and reproducible analytical workflows using R.
Descriptive analytics: Data summaries, distributions, outlier detection, and categorical data analysis.
Statistical inference: Confidence intervals, hypothesis testing, p-values, and interpretation of statistical uncertainty.
Group comparisons: Independent and paired t-tests, one-way ANOVA, and chi-square tests.
Predictive modeling: Simple and multiple linear regression, logistic regression, and model interpretation.
Data visualization: Histograms, boxplots, scatterplots, confidence interval charts, and fitted probability curves.
Analytical communication: Interpretation of statistical results, documentation of assumptions, and communication of findings and limitations.

## Projects

| Lesson | Topic | Methods and skills | Project |
|---|---|---|---|
| 01 | R fundamentals | Vectors, indexing, importing and exporting files | [Explore](Lesson-01-R-Fundamentals/) |
| 02 | Categorical data | Frequencies, contingency tables, categorical visualizations | [Explore](Lesson-02-Categorical-Data/) |
| 03 | Descriptive statistics | Summary statistics, standardized scores, boxplots, histograms | [Explore](Lesson-03-Descriptive-Statistics/) |
| 05 | Probability distributions | Bernoulli, binomial, and normal probability models | [Explore](Lesson-05-Probability-Distributions/) |
| 06 | Confidence intervals | Standard errors, t-based intervals, interpretation | [Explore](Lesson-06-Confidence-Intervals/) |
| 07 | Hypothesis testing | Null and alternative hypotheses, t-test p-values, confidence intervals | [Explore](Lesson-07-Hypothesis-Testing/) |
| 08 | t-tests and ANOVA | Independent/paired t-tests, one-way analysis of variance | [Explore](Lesson-08-T-Tests-ANOVA/) |
| 09 | Proportions and chi-square | Proportion intervals, two-proportion z-test, chi-square tests | [Explore](Lesson-09-Proportions-Chi-Square/) |
| 10 | Regression inference | Slope tests, regression coefficient intervals, prediction from reported models | [Explore](Lesson-10-Regression-Inference/) |
| 11 | Linear and multiple regression | Model fitting, scatterplots, residuals, R-squared, adjusted R-squared | [Explore](Lesson-11-Linear-Multiple-Regression/) |
| 12 | Logistic regression | Binary outcomes, odds ratios, model comparisons, predicted probabilities | [Explore](Lesson-12-Logistic-Regression/) |

*Lesson 04 is not included in this collection.*

## Repository organization

```text
Statistical-Analysis-with-R/
├── README.md
├── .gitignore
├── Statistical-Analysis-with-R.Rproj  
├── figures/                             # Selected public-facing PNG charts
├── Lesson-01-R-Fundamentals/
├── Lesson-02-Categorical-Data/
├── Lesson-03-Descriptive-Statistics/
├── Lesson-05-Probability-Distributions/
├── Lesson-06-Confidence-Intervals/
├── Lesson-07-Hypothesis-Testing/
├── Lesson-08-T-Tests-ANOVA/
├── Lesson-09-Proportions-Chi-Square/
├── Lesson-10-Regression-Inference/
├── Lesson-11-Linear-Multiple-Regression/
└── Lesson-12-Logistic-Regression/
```

Each lesson folder contains a documented R script and a lesson-specific README. Scripts write results to their own `outputs/` folders, which are intentionally excluded from version control. Selected PNG charts appear in the root-level `figures/` folder.

## Running the analyses

1. Install [R](https://cran.r-project.org/) and optionally [RStudio](https://posit.co/download/rstudio-desktop/).
2. Clone or download this repository and set the working directory to its root.
3. Open the `.Rproj` file if your copy contains one, or open the folder as an RStudio project.
4. Run a lesson script from the project root, for example:

```r
source("Lesson-07-Hypothesis-Testing/lesson07.R")
list.files("Lesson-07-Hypothesis-Testing/outputs")
```

**Data availability and reproducibility:** Some lessons require input files that are not distributed with this repository. The `private_data/` directory, original workspace backups, and recovered datasets/models are excluded from Git to prevent inadvertent disclosure or distribution of potentially restricted data. Consult each lesson's README for its specific input requirements. Lessons using only supplied summary statistics or built-in R data can be executed without these external files. **Successful local execution does not imply that every analysis can be reproduced from a fresh public clone without access to the permitted input datasets.**

## Statistical interpretation and documentation

- The projects distinguish **statistical significance** from practical importance.
- Confidence intervals and p-values are interpreted with their corresponding assumptions and model context.
- Odds ratios are interpreted as changes in **odds**, not changes in probability.
- Analyses reconstructed from published or coursework **summary statistics** are labeled accordingly; they do not represent refitting models to unavailable raw records.
- Original homework calculations were checked during reconstruction, and relevant corrections are documented in the lesson files.

## Tools

- **R** (locally validated using R 4.5.1)
- **RStudio** for script execution and results review
- **Base R** for the reconstructed analyses and visualizations
- **Git and GitHub** for version control and publication

## Data use and attribution

This repository is an educational portfolio developed from statistical analysis coursework. It is intended to demonstrate statistical programming, analytical reasoning, visualization, and reproducible research practices.

Original datasets, assignment materials, and other source resources remain subject to their respective licenses, institutional policies, and permitted-use restrictions. Raw datasets that may contain restricted information are excluded from the repository. Any figures shared publicly must comply with applicable data-use and privacy requirements.

The analyses are provided for educational purposes and are not intended for clinical decision-making.
