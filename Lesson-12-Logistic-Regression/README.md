# Lesson 12 — Logistic Regression

**Course:** BMI 5352 Statistical Analysis with R  
**Scope:** Reproducible reconstruction of the two questions in the supplied Lesson 12 homework.

## Questions and methods

### Q1: Graduate school admission (`binary.csv`)

- Plot side-by-side GPA boxplots by admission outcome.
- Fit logistic regression `admit ~ gpa` and report the coefficient, Wald p-value, and odds ratio.
- Fit logistic regression `admit ~ gpa + gre` and interpret each odds ratio while holding the other predictor constant.
- Plot fitted probabilities; GRE is held at the observed median for the adjusted curve.
- `rank` exists in the provided file but **is not included** in the requested regression formulas.

Expected with provided data (400 records): GPA-only slope approximately **1.0511**, p approximately **0.000437**, odds ratio **2.861**. Adjusted GPA odds ratio approximately **2.127**; GRE odds ratio per GRE point approximately **1.00269**.

### Q2: Titanic survival (`titanic.txt`)

- Read the supplied *tab-delimited* file, select only `Survived`, `Pclass`, `Sex`, `Age`, and restrict to complete cases.
- Cross-tabulate survival versus sex (counts and column/within-sex proportions).
- Plot observed survival proportion by passenger class.
- Fit `Survived ~ Pclass + Sex + Age` as a logistic regression, treating ticket class as **categorical**, with first class as reference and female as the sex reference.
- Present odds ratios and adjusted model-based predicted survival probabilities by sex, age and class.

Expected with provided data (714 complete-age records): adjusted male-vs-female odds ratio approximately **0.0802**, age odds ratio **0.9637 per year**, and class 2/3 odds ratios approximately **0.2699 / 0.0757** relative to first class. These are **associations**, not causal effects.

## Run in RStudio

From `Statistical-Analysis-with-R` project root:

```r
source("Lesson-12-Logistic-Regression/lesson12.R")
list.files("Lesson-12-Logistic-Regression/outputs")
```

Requires **base R only**. Put `binary.csv` and `titanic.txt` under the root `private_data/` directory. Script also checks `Lesson-12-Logistic-Regression/data/` or project root as fallbacks.

## Generated outputs

**9 CSV tables**:

- `q1_admission_gpa_descriptive_summary.csv`
- `q1_gpa_only_logistic_coefficients.csv`
- `q1_gpa_gre_logistic_coefficients.csv`
- `q1_admissions_model_fit.csv`
- `q2_survival_by_sex_contingency.csv`
- `q2_survival_by_ticket_class.csv`
- `q2_titanic_logistic_coefficients.csv`
- `q2_titanic_model_fit.csv`
- `q2_titanic_predicted_survival_profiles.csv`

**4 PNG figures**:

- `q1_gpa_by_admission_boxplots.png`
- `q1_fitted_admission_probabilities.png`
- `q2_survival_rate_by_ticket_class.png`
- `q2_titanic_survival_by_age_sex_class.png`

All outputs are placed under `outputs/` and excluded by existing `.gitignore` until reviewed for publication.

## Notes and statistical integrity

- A logistic **coefficient** is a change in *log odds*; `exp(coefficient)` is the *odds ratio*. The original homework sometimes labels an intercept odds value as a probability: these are not equivalent.
- An odds ratio of 2.861 means **odds** multiply by 2.861 for a one-point GPA increase; it does not imply probability multiplies by 2.861.
- A GRE coefficient's effect per single point is small but the adjusted GRE predictor is statistically significant (Wald p approximately 0.01095); a 100-point GRE increase corresponds to a larger odds multiplier.
- The reference categories and adjustment variables must be specified for fair interpretation of the Titanic results.
- Although the homework requests R-session screenshots, this project provides a reproducible script and console-ready model summaries. **Capture actual RStudio screenshots from your own run** if needed; no screenshots are fabricated.
- Input files are included for local installation but are intentionally **not intended for GitHub upload** pending provenance and data sharing review.
