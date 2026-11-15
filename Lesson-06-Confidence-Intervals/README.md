# Lesson 06 — Statistical Estimation and Confidence Intervals

**BMI 5352 | Statistical Analysis with R**

Reconstructed from the original Lesson 6 instructions and the submitted homework; all calculations run in base R. This is a coursework reproduction, not a population-weighted YRBSS analysis or independent research study.

## Questions and methods

- **Q1:** For `weight` and `physically_active_7d`, calculate mean, sample standard deviation, standard error (`sd/sqrt(n)`), and **95% two-sided t confidence intervals** using available observations for each variable.
- **Q2:** Calculate the **99% t confidence interval for weight**. The submitted homework mistakenly substituted the physical-activity mean (3.75) and standard error (~0.26) into the weight formula; this script uses the correct variable.
- **Q3:** The college-credit task supplies summary statistics only: n=100, mean=13.65, median=14, SD=1.91, min=8, Q1=13, Q3=15, max=18. For determining whether **individual** course loads of 16 or 18 are unusual, the homework used `SD/sqrt(n)` as though 16 and 18 were alternative estimates of the population mean. That approach is not valid for individual observations. The corrected analysis compares values with the original SD and, **only under an approximately normal population assumption**, a descriptive 95% reference range of `mean ± 1.96 × SD`. On that basis, 16 is within the range; 18 is just above it. This is not a formally estimated prediction interval and is sensitive to the normality assumption and discrete course-load values.

## Input and usage

Place `yrbss_samp.txt` in the repository-root `private_data/` folder (never commit it without provenance/permission review). Then, from the project root in **RStudio Console**:

```r
source("Lesson-06-Confidence-Intervals/lesson06.R")
list.files("Lesson-06-Confidence-Intervals/outputs")
```

The original sample has 100 rows and 13 columns. Both requested numerical variables have 100 non-missing values in the supplied file. Base R only; no package installation required.

## Generated outputs (5)

1. `q1_95pct_mean_confidence_intervals.csv`
2. `q2_weight_99pct_confidence_interval.csv`
3. `q3_credit_load_interpretation.csv`
4. `weight_mean_confidence_intervals.png`
5. `credit_load_reference_range.png`

## Reproducibility and limits

- The sample dataset is provided as a local input; source and redistribution rights must be verified before publishing.
- These ordinary confidence intervals ignore any complex survey design (sampling weights, clustering, stratification), because such information was not included in the classroom file. Do not describe them as nationally representative estimates.
- All outputs are written under `outputs/`, excluded by the portfolio's `.gitignore` pending review.
- Source homework calculations are preserved as separate originals, not silently overwritten. Corrections are explicitly documented above.
