# Lesson 03 — Descriptive Statistics & Visualization

**Course:** BMI 5352, Statistical Analysis with R  
**Type:** Reconstructed and reproducible coursework analysis (not independent research).

## Questions covered

- **Q1:** Statistical definitions: arithmetic mean $\bar{x}=\sum x_i/n$; median (middle ordered observation, or midpoint of the two central values); sample standard deviation $s=\sqrt{\sum_i(x_i-\bar{x})^2/(n-1)}$; z-score $z=(x-\bar{x})/s$.
- **Q2:** Interpret an illustrated distribution in the original assignment. The submitted interpretation calls it U-shaped/multimodal, centered near 5, spanning approximately −5 to 15, with possible left-side unusual values. **The original figure has no accompanying raw observations**, so this visualization is **not programmatically recreated**. Claims about skew and mean/median ordering cannot be confirmed from a picture alone.
- **Q3:** R built-in `cars` data: speed histogram, mean, median, range, interquartile range and standard deviation.
- **Q4:** `cars` stopping-distance histogram and same descriptive measures.
- **Q5:** Boxplot of `weight` for the supplied BLCA records.
- **Q6:** Compare weight boxplots by the dataset's recorded gender; count Tukey boxplot outliers and compare medians/spread. Visual comparisons are descriptive, not hypothesis tests.
- **Q7:** Sample z-score for weight = 100.

## Run locally

In RStudio, open the master `Statistical-Analysis-with-R` project so the repository root is your working directory, then run:

```r
source("Lesson-03-Descriptive-Statistics/lesson03.R")
list.files("Lesson-03-Descriptive-Statistics/outputs")
```

The supplied `H3.BLCA.txt` should be stored at `private_data/H3.BLCA.txt`. All outputs are saved to `Lesson-03-Descriptive-Statistics/outputs/`, which the main repository `.gitignore` should exclude. Base R only; no packages to install.

## Input and data-quality notes

The uploaded `H3.BLCA.txt` contains **379 rows** and four fields (`sampleID`, `gender`, `weight`, `number_pack_years_smoked`). The uploaded copy has 379 distinct sample identifiers and 379 observed weights; missing smoking pack-year entries are unrelated to the requested weight analysis. `sampleID` and the case-level records remain private until the source and redistribution rights are confirmed. This differs from the Lesson 2 `patients.txt` file, which had repeated patient IDs.

Weight is labeled simply `weight` in the source; because the file doesn't explicitly declare a unit, plots use **dataset units** rather than asserting kilograms. The script reports missing data and duplicates before calculating summaries. Outliers are descriptive flags under the 1.5×IQR convention; they are not automatically data errors or records to remove.

## Verification targets for your local run

- BLCA records: **379**; observed weights: **379**.
- Weight mean: approximately **81.0052**; sample standard deviation: approximately **23.6772**.
- Z-score for weight 100: approximately **0.80224**.
- The script also prints the built-in `cars` summary, gender-specific statistics, and outlier counts. Validate actual R-generated PNGs visually before publishing.

## Generated files

| Filename | Description |
|---|---|
| `cars_summary.csv` | Speed and stopping-distance descriptive statistics |
| `cars_speed_histogram.png` | Histogram of speeds |
| `cars_stopping_distance_histogram.png` | Histogram of stopping distances |
| `blca_weight_summary.csv` | Overall and gender-stratified weight summaries |
| `blca_weight_outlier_summary.csv` | Boxplot outlier counts and whisker limits |
| `blca_weight_boxplot.png` | Overall weight boxplot |
| `blca_weight_by_gender_boxplot.png` | Boxplots by gender |
| `blca_weight_100_zscore.csv` | Calculated z-score for 100 |

**Public GitHub guidance:** Publish this R script and README after local validation. Keep the raw `private_data/` folder and patient-derived `outputs/` private until appropriate review. If `.gitignore` was added after files were tracked, untrack those files before pushing.
