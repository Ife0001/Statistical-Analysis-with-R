# Lesson 08 — Two-Sample t-Tests, Paired t-Test, and One-Way ANOVA

**Course:** BMI 5352 — Statistical Analysis with R  
**Status:** Script reconstructed; run locally in RStudio to validate.  
**Software:** Base R only; no external datasets or packages are required.

## Objective and exercises

This lesson reproduces calculations in the original Lesson 8 homework using either the supplied summary statistics or the small tables of observations. It is coursework reconstruction, not an independent experiment.

| Question | Design | Outcome | Technique |
|---|---|---|---|
| Q1 | Solitaire during lunch vs control (22 each) | Biscuit grams consumed | Pooled independent-samples t-test |
| Q2 | Same groups (22 each) | Number of food items recalled | Pooled independent-samples t-test |
| Q3 | 7 farms with each wheat variety | Crop yield | Paired t-test |
| Q4 | Automatic vs manual cars (26 each) | City MPG | Pooled independent-samples t-test |
| Q5 | Automatic vs manual cars (26 each) | Highway MPG | 98% CI for difference in means |
| Q6 | 3 nutrition-monitoring groups | Standardized nutritional index | One-way ANOVA |

## How to run

Open the main `Statistical-Analysis-with-R` RStudio project, then execute:

```r
source("Lesson-08-T-Tests-ANOVA/lesson08.R")
list.files("Lesson-08-T-Tests-ANOVA/outputs")
```

This generates **9 output files** in `outputs/`: six CSVs (data and statistics) and three PNGs. The folder is excluded from Git via the repository-root `.gitignore` until output review.

## Interpretation and source-aware corrections

- **Q1:** The pooled test (solitaire minus control) gives approximately *t*(42) = 2.244, *p* = 0.0302. There is evidence of a difference in mean biscuit consumption at 5%, assuming the problem's stated conditions.
- **Q2:** Approximately *t*(42) = -2.211, *p* = 0.0325. The solitaire group recalled fewer items on average.
- **Q3:** The paired design is essential because each farm supplies both measurements. Mean difference (A − B) is 0.30; approximately *t*(6) = 1.944, *p* = 0.0999; 95% CI roughly [-0.078, 0.678]. The original solution used an incorrect 95% critical value (`qt(.975, 6)` is about 2.447, not 2.104). Do **not** describe the null as “significant” just because it was not rejected.
- **Q4:** *t*(50) ≈ -3.303, *p* ≈ 0.00177. The original homework used `df=42` in the `pt()` call despite correctly calculating 50 degrees of freedom.
- **Q5:** The positive difference is defined as **manual minus automatic** highway MPG = 4.96. Its 98% classical pooled CI is approximately [1.526, 8.394] MPG. Use a consistent direction throughout. 
- **Q6:** The original solution accidentally repeated biscuit-study parameters for the nutrition experiment. The correct 14 supplied nutritional observations yield *F*(2,11) ≈ 0.205, *p* ≈ 0.8177. This does not establish that the intervention has no effect; it means the sample provides insufficient evidence of a difference in group means. Small sample sizes limit interpretability.

### Methodology notes

For Q1, Q2, Q4 and Q5, the *individual observations are not available*, only means, standard deviations and group sizes. Thus the pooled tests and intervals are reconstructed algebraically rather than by inventing pseudo-observations. An SD ratio less than two is not proof that population variances are equal; the script intentionally preserves the **classical pooled approach used in the submission**. In applied research, Welch's test may be preferable when equal variances are not justified.

Q3 and Q6 include all individual values supplied by the homework and are analyzed directly. All reported values are rounded for the narrative, while the CSV files preserve numerical precision.

## Responsible publication

Original homework documents are kept locally. Generated tables/plots can be reviewed before publication. Cite the original coursework exercise/source where appropriate; no new primary data were collected for this repository.
