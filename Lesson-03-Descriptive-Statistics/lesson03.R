# Lesson 03 - Descriptive Statistics and Visualization
# BMI 5352 | Statistical Analysis with R
# Reconstructed from the completed homework and its original instructions.
# Run from the repository ROOT in RStudio:
# source("Lesson-03-Descriptive-Statistics/lesson03.R")
# No external R packages required.

lesson_dir <- "Lesson-03-Descriptive-Statistics"
output_dir <- file.path(lesson_dir, "outputs")
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

cat("Lesson 3: Descriptive Statistics and Visualization\n")

# Q1: Key statistical concepts (formulas are described in the lesson README).
# Mean: mean(x); Median: median(x); Sample SD: sd(x)
# z-score for observed value x: (x - mean) / sample SD

# Q2: The provided homework includes a separate illustrative distribution.
# Its source data were not supplied, so do not fabricate a histogram.
# The original description is documented in README.md, not regenerated here.

# Q3-Q4: Built-in R dataset `cars`, speed and stopping distance.
data(cars, package = "datasets")
stopifnot(ncol(cars) == 2L, all(c("speed", "dist") %in% names(cars)))
summarize_numeric <- function(x, name) {
  data.frame(variable = name, n = sum(!is.na(x)),
             mean = mean(x, na.rm = TRUE),
             median = median(x, na.rm = TRUE),
             min = min(x, na.rm = TRUE),
             max = max(x, na.rm = TRUE),
             range_width = diff(range(x, na.rm = TRUE)),
             IQR = IQR(x, na.rm = TRUE),
             sample_sd = sd(x, na.rm = TRUE))
}
cars_summary <- rbind(
  summarize_numeric(cars$speed, "speed"),
  summarize_numeric(cars$dist, "stopping_distance")
)
print(cars_summary, row.names = FALSE)
write.csv(cars_summary, file.path(output_dir, "cars_summary.csv"), row.names = FALSE)

png(file.path(output_dir, "cars_speed_histogram.png"), width = 1000, height = 700, res = 140)
hist(cars$speed, col = "steelblue", border = "white",
     main = "Car speeds", xlab = "Speed (mph)", ylab = "Number of cars")
dev.off()

png(file.path(output_dir, "cars_stopping_distance_histogram.png"), width = 1000, height = 700, res = 140)
hist(cars$dist, col = "darkseagreen3", border = "white",
     main = "Car stopping distances", xlab = "Stopping distance (feet)", ylab = "Number of cars")
dev.off()

# Q5-Q7: Bladder-cancer sample (clinical weight by recorded gender).
# Raw data remain private; outputs (patient-derived summaries and plots) are
# excluded by the repository .gitignore until data-use/privacy review.
input_candidates <- c(
  file.path("private_data", "H3.BLCA.txt"),
  file.path("Original R files", "H3.BLCA.txt")
)
found <- input_candidates[file.exists(input_candidates)]
if (!length(found)) {
  stop("Cannot locate H3.BLCA.txt. Place it at private_data/H3.BLCA.txt in the repository root.")
}
blca <- read.delim(found[1], header = TRUE, sep = "\t", stringsAsFactors = FALSE,
                   na.strings = c("", "NA"), check.names = FALSE)
needed <- c("sampleID", "gender", "weight", "number_pack_years_smoked")
if (!all(needed %in% names(blca))) stop("Missing expected columns: ", paste(setdiff(needed, names(blca)), collapse = ", "))
blca$weight <- suppressWarnings(as.numeric(blca$weight))
if (!any(is.finite(blca$weight))) stop("No valid numeric weight measurements found.")
blca$gender <- trimws(toupper(blca$gender))
weights <- blca$weight[is.finite(blca$weight)]
cat("BLCA records:", nrow(blca), "| distinct sample IDs:", length(unique(blca$sampleID)),
    "| usable weights:", length(weights), "\n")
cat("Duplicate sample IDs:", sum(duplicated(blca$sampleID)),
    "| missing weights:", sum(is.na(blca$weight)), "\n")

all_summary <- summarize_numeric(weights, "weight_all_records")
groups <- sort(unique(blca$gender[!is.na(blca$gender) & blca$gender != ""]))
by_gender <- do.call(rbind, lapply(groups, function(g) {
  vals <- blca$weight[blca$gender == g & is.finite(blca$weight)]
  if (!length(vals)) return(NULL)
  summarize_numeric(vals, paste0("weight_", tolower(g)))
}))
weight_summary <- rbind(all_summary, by_gender)
print(weight_summary, row.names = FALSE)
write.csv(weight_summary, file.path(output_dir, "blca_weight_summary.csv"), row.names = FALSE)

# Boxplot outliers use Tukey's 1.5*IQR whisker convention (boxplot.stats).
outlier_summary <- do.call(rbind, lapply(c("ALL", groups), function(g) {
  vals <- if (g == "ALL") weights else blca$weight[blca$gender == g & is.finite(blca$weight)]
  stats <- boxplot.stats(vals)
  data.frame(group = g, count = length(vals),
             outlier_count = length(stats$out),
             whisker_low = stats$stats[1], whisker_high = stats$stats[5])
}))
print(outlier_summary, row.names = FALSE)
write.csv(outlier_summary, file.path(output_dir, "blca_weight_outlier_summary.csv"), row.names = FALSE)

png(file.path(output_dir, "blca_weight_boxplot.png"), width = 950, height = 720, res = 140)
boxplot(weights, col = "lightskyblue", main = "Weight distribution: BLCA records",
        ylab = "Weight (dataset units)")
dev.off()

plot_data <- subset(blca, is.finite(weight) & !is.na(gender) & gender != "")
png(file.path(output_dir, "blca_weight_by_gender_boxplot.png"), width = 1100, height = 750, res = 140)
boxplot(weight ~ gender, data = plot_data, col = c("thistle2", "lightblue"),
        main = "Weight distribution by recorded gender", xlab = "Gender",
        ylab = "Weight (dataset units)")
dev.off()

# Q7: Sample-standardized score for weight of 100.
z_100 <- (100 - mean(weights)) / sd(weights)
z_result <- data.frame(observed_weight = 100, sample_mean = mean(weights),
                       sample_sd = sd(weights), z_score = z_100)
print(z_result, row.names = FALSE)
write.csv(z_result, file.path(output_dir, "blca_weight_100_zscore.csv"), row.names = FALSE)
cat("Lesson 3 completed successfully. Outputs:", output_dir, "\n")
