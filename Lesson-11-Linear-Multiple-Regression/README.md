# Lesson 11 — Linear and Multiple Regression

**BMI 5352 | Statistical Analysis with R**

This project reconstructs two distinct exercises from the completed Lesson 11 homework, while preserving the difference between an analysis fitted to observations and interpretation of **reported** regression summaries.

## Q1: Student height and parental height

The original supplied `11.txt` contains **214 observations** and three columns (`Height`, `momheight`, `dadheight`), measured in inches. The students self-reported their own heights and *estimated* their parents' heights. We reproduce both requested scatterplots and fit `lm(Height ~ momheight)` to the source data. The fitted relationship is approximately:

`Predicted student height = 34.0223 + 0.4834 × mother's estimated height`

The script also reports R-squared, coefficient uncertainty, and a residual plot as additional diagnostics. These relationships are associations, not evidence that altering a mother's height changes a student's height.

## Q2: School absenteeism (supplied textbook model)

The assignment **does not provide the raw 146-student dataset**. Instead, it supplies a regression table:

`Predicted days absent = 18.93 - 9.11 × eth + 3.10 × sex + 2.15 × lrn`

Variable coding: `eth`: 0 Aboriginal, 1 not Aboriginal; `sex`: 0 female, 1 male; `lrn`: 0 average learner, 1 slow learner. Therefore, **eth** indicates 9.11 *fewer* expected absence days for non-Aboriginal students (holding other variables constant); **sex** indicates 3.10 *more* expected days for male students; **lrn** indicates 2.15 *more* days for slow learners. Only `eth` is significant at alpha 0.05 (reported p < .0001); `sex` (p=.2411) and `lrn` (p=.4177) are not significant.

For the first observation (eth=0, sex=1, lrn=1, observed days=2), predicted absence=24.18 days, residual = **-22.18** days. Using the provided variances (residual=240.57, outcome=264.17), R²≈0.0893 and adjusted R²≈0.0700. These are **calculations from provided outputs**, not a fitted multiple regression using accessible student records.

### Corrections compared with the original submitted homework

- The original explanation accidentally reversed statistical significance for the ethnicity coefficient and for the sex coefficient. Corrected here.
- The original text described female students as having the positive sex coefficient even though `sex=1` means *male*. Corrected here.
- The original text described average learners as positive even though `lrn=1` means *slow learner*. Corrected here.
- An intercept at zero mother-height is an extrapolation with no meaningful biological interpretation.

## Running the project

From the **portfolio root** in RStudio:

```r
source("Lesson-11-Linear-Multiple-Regression/lesson11.R")
list.files("Lesson-11-Linear-Multiple-Regression/outputs")
```

Copy `stat_females.txt` into `private_data/` before running. Only base R is needed.

## Reproducibility and data policy

The starter archive includes the class-supplied dataset for **local use only**. It is placed in `private_data/`, which your root `.gitignore` should exclude, along with `**/outputs/`. Confirm source licensing before sharing the raw dataset or individual-level charts publicly. Do not claim that Q2 was refitted from raw data.
