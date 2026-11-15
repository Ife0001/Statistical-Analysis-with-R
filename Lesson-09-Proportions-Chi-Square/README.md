# Lesson 09 — Proportion Inference and Chi-Square Tests

**BMI 5352 · Statistical Analysis with R**  
**Status:** Reconstructed script; requires execution in the user's RStudio environment.

## Scope

| Question | Original exercise | Reproducible analysis |
|---|---|---|
| 1 | Marist Poll: driver retesting at age 65 | Normal-approximation 95% CI for a single proportion; compare with 70% |
| 2 | 2010 General Social Survey: marijuana legalization | 95% CI, success–failure check, majority claim |
| 3 | CDC sleep-deprivation survey: California vs Oregon | Unpooled two-proportion 95% confidence interval |
| 4 | Same sleep-deprivation comparison | Pooled two-proportion z-test, Type II error interpretation |
| 5 | Rock-paper-scissors counts 43/21/35 | Chi-square goodness-of-fit for three equally likely choices |
| 6 | Airport full-body scans by political affiliation | Expected cell counts and chi-square independence test |

## Run

From the `Statistical-Analysis-with-R` project root, in the **RStudio Console**:

```r
source("Lesson-09-Proportions-Chi-Square/lesson09.R")
list.files("Lesson-09-Proportions-Chi-Square/outputs")
```

The script uses **base R only** and requires **no external dataset**: all inputs are numerical counts or percentages included in the assigned questions. Its generated `outputs/` folder is ignored by Git per the repository `.gitignore`.

## Statistical decisions and limitations

- Questions 1–3 use the normal-approximation (Wald) confidence intervals taught in the exercise. These are approximate intervals, not exact binomial intervals.
- The original sources provide **rounded percentages**, not raw response counts, so the confidence intervals and z-test using these percentages are approximate.
- For **Q1**, the 95% confidence interval is below 70%; it does **not** support the claim that more than 70% favor retesting.
- For **Q2**, the 95% interval includes 50%; a majority is **not established**. The supplied 48% is a sample statistic.
- For **Q3**, the standard error for the confidence interval is *unpooled* because the goal is estimation of the difference in proportions.
- For **Q4**, the standard error is *pooled* under the null hypothesis of equal population proportions. Using rounded source percentages yields approximately **z = −1.6811, two-sided p = 0.09274**, versus approximately 0.099 in the submitted homework, which used the unpooled standard error for its test. Both fail to reject at 0.05. If that decision is wrong because a true difference exists, that is a Type II error.
- For **Q5**, expected frequency is 33 in every category; chi-square ≈ 7.515, df = 2, p ≈ 0.02334. Reject equal selection proportions at α = 0.05, assuming independent plays.
- For **Q6**, expected counts include ≈ 47.55 (Republican / Should not), 296.63 (Democrat / Should), and 20.98 (Independent / No answer). Chi-square ≈ 4.358, df = 4, p ≈ 0.35977. Fail to reject independence at α = 0.05. This does **not** establish that affiliation and opinion are independent; it means insufficient evidence of association in this sample.
- Independence of individuals/selections is an assumption stated or implied by the homework, not verifiable from aggregated counts. Figures and tables should be inspected before public release.

## Outputs

Ten CSV result/diagnostic tables and four PNG visualizations. Each output file can be recreated by running the script. No patient-level records are included.

## Attribution

This is a documented **reconstruction of course homework** based on supplied exercises, not a new original survey or independently collected dataset. Historical poll/GSS/CDC figures are from the provided assignment and are not offered as current estimates.
