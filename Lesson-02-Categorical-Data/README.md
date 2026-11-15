# Lesson 02 — Categorical Clinical Data Analysis in R

**Course:** BMI 5352 — Statistical Analysis with R  
**Topics:** categorical variables, frequency distributions, contingency tables, marginal totals, bar charts, pie charts, and segmented bar charts.

## Purpose

Reconstruct the original Lesson 2 homework as a reproducible base-R analysis. The primary dataset contains 403 oncology records and five fields: `X_PATIENT`, `gender`, `pathologic_T`, `pathologic_N`, and `pathologic_M`. The report reproduces homework questions 3–9 and includes the Berkeley admissions arithmetic from question 2.

## Run

From the **root of the repository** in RStudio:

```r
source("Lesson-02-Categorical-Data/lesson02.R")
```

The script expects `private_data/patients.txt` (tab-delimited). The provided starter ZIP places the file there for local use, but `.gitignore` must exclude the entire `private_data/` directory before public publishing. The script also checks `Recovered-Datasets/patients.txt` and `Original R files/patients.txt` as alternatives. No R packages beyond base R are required.

## Generated outputs (local only)

- `data_quality_summary.csv`
- `pathologic_T_frequency.csv`
- `gender_bar_chart.png`
- `pathologic_N_pie_chart.png`
- `pathologic_T_by_gender_with_margins.csv`
- `pathologic_M_by_gender_counts.csv`
- `pathologic_M_by_gender_segmented.png`
- `berkeley_admissions_input.csv`

The `outputs/` directory is Git-ignored because its artifacts derive from individual-level source data. Screenshots or non-disclosive aggregate charts can be reviewed separately for publication once data provenance and redistribution terms are confirmed.

## Data-quality notes

A preliminary check of the supplied source file found **403 records**, **379 distinct patient identifiers**, and **24 exact duplicate rows** (also 24 repeated-ID rows). Frequency tables and plots retain the supplied records to reproduce the original coursework; no deduplication is performed. For patient-level inference, the appropriate unit of analysis must be confirmed first. The categorical codes `TX`, `NX`, and `MX` must not be interpreted as absence of disease; they indicate unknown/unassessable staging categories.

## Berkeley admissions interpretation

There are two different measures: the *admission rate within each group* and the *share of all admitted applicants*. The original homework conflated these. The script reports both, along with the overall admission percentage. The supplied question's date (`1875`) appears erroneous and should be checked against the original teaching source before including historical context.

## Scope and limitations

This is a reconstruction of coursework, **not an independent clinical study**. Group comparisons are descriptive, and no causal or clinical claims are inferred. Patient IDs are dataset-level codes but still warrant source/provenance and sharing review. Do not commit the underlying dataset or the excluded generated outputs to the public repository without that review.
