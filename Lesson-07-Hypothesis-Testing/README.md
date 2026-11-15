# Lesson 07 — Hypothesis Testing and Confidence Intervals

**Course:** BMI 5352 — Statistical Analysis with R  
**Source:** Original *Lesson 7 Homework* instructions and the completed submission.  
**Status:** Reconstructed R script; validation in RStudio pending.

## Coverage

1. Q1: Express null and alternative hypotheses for a fair coin, smoking-cessation tape, and change in GRE verbal scores.
2. Q2: Given t statistics and sample sizes, calculate upper-tail, lower-tail, and two-tailed p-values, then decide at alpha = 0.05.
3. Q3: Recover midpoint and margin of error from a supplied 95% confidence interval for adult pulse rates; explain why 99% confidence increases the margin of error when other inputs stay fixed.
4. Q4: Recover the sample mean, margin of error, and sample standard deviation from a supplied 90% t interval and sample size.

## Run

From the main `Statistical-Analysis-with-R` directory in **RStudio Console**:

```r
source("Lesson-07-Hypothesis-Testing/lesson07.R")
list.files("Lesson-07-Hypothesis-Testing/outputs")
```

Only **base R** is required. The script generates four CSV tables and two PNG plots in an automatically created `outputs/` folder.

## Corrections and methodological clarifications

- Q1: Formulates directional alternatives from the actual question: coin `p != 0.5`, tape `p > 0.20`, GRE `mu != 462`. No sample data were given, so these are **hypotheses**, not conducted significance tests.
- Q2(b): The original answer reported both **0.0018** and **0.00018**; the correctly calculated lower-tail p-value is approximately **0.001786**. The original conclusion also incorrectly restated the alternative as `mu > mu0` rather than `mu < mu0`.
- Q2(c): For the two-sided test, calculate `2 * pt(-abs(t), df)`, not the ambiguous unparenthesized `1 - pt(t, df) * 2`.
- Q3: The supplied interval is **(70.89, 74.50)**. The original written explanation also mentions **72.50**, which is a transcription error. Margin of error = **1.805 bpm**. A 99% interval corresponds to **alpha = 0.01**, not **0.1%**.
- Q4: Mean = **71**, margin of error = **6**, and reconstructed sample SD is approximately **17.535** (using `qt(0.95,24)`). This reverses a given confidence interval formula; it is not a new one-sample t-test on individual observations.

## Scope and limitations

All observations or summaries are given by the assignment. This project does **not** claim to have collected original experimental data. The saved figures visualize calculated or supplied results, not additional findings. Generated outputs are intentionally ignored by the repository-level `.gitignore` until reviewed for publication.
