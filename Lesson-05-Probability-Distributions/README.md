# Lesson 05 — Probability Models and Distributions

**Course:** BMI 5352 Statistical Analysis with R  
**Type:** Reconstructed coursework exercise, not original empirical research  
**Dependencies:** Base R (no packages or external datasets)

## Purpose
Reproduce eight original homework questions covering Bernoulli trials, standard-normal probabilities, sampling with/without replacement, discrete probability distributions, normal transformations, geometric waiting-time probabilities, binomial counts, and sickle cell inheritance probabilities.

## Run
From the **root** of your `Statistical-Analysis-with-R` RStudio project, enter:

```r
source("Lesson-05-Probability-Distributions/lesson05.R")
list.files("Lesson-05-Probability-Distributions/outputs")
```

The script creates five output files: `q1_bernoulli_conditions.csv`, `q4_baggage_probability_model.csv`, `lesson05_probability_results.csv`, `q2_standard_normal_regions.png`, and `q7_binomial_archery.png` (five files total). The outputs folder is excluded by the master `.gitignore` until reviewed for public use.

## Source exercises

| Question | Analysis | R functions / concepts |
|---|---|---|
| Q1 | Bernoulli trials | Binary outcomes, independence, constant probability |
| Q2 | Standard normal region probabilities | `pnorm()` |
| Q3 | Sampling women twice with / without replacement | Multiplication rule, conditional probability |
| Q4 | Airline baggage fee random variable | Expected value, variance, standard deviation |
| Q5 | Normal temperatures, percentile, Fahrenheit to Celsius | `pnorm()`, `qnorm()`, affine transformations |
| Q6 | Basketball first miss / first make | `dgeom()`, `pgeom()` |
| Q7 | Archery bullseyes | `dbinom()`, `pbinom()`, `dgeom()` |
| Q8 | Sickle cell trait carrier-parent probability examples | `dbinom()`, `dgeom()` |

## Reproducibility and corrections
- The original homework is the source of the **questions and scenario assumptions**. Numerical outputs are recomputed programmatically and may not exactly match rounded handwritten figures.
- Q4: baggage revenue is $19.50 on average; variance is 527.25 USD², so the standard deviation is approximately $22.96.
- Q5: Celsius temperature follows a normal model with mean approximately 25.56°C and SD approximately 2.78°C, given the Fahrenheit normality assumption.
- Q7(d): the original handwritten final addition repeats the 4-bullseye figure in the sum. Correctly summing probabilities for 4, 5, and 6 gives **0.90112**.
- Q1: a six-outcome die roll is not itself Bernoulli, though a binary question such as "rolled a six?" would be.
- Q8: probability model is conditional on the stated parental genotypes and independent births. This is a teaching example, not clinical risk advice.

## Portfolio note
This project showcases explicit assumptions, checks, and reproducible calculations; it does not use individual-level patient data. Preview charts before publishing.
