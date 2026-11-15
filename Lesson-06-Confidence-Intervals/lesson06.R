# Lesson 06 - Statistical Estimation and Confidence Intervals
# BMI 5352 | Statistical Analysis with R
# Reconstructed from original Lesson 6 instructions and submitted homework.
# Run from portfolio ROOT:
# source("Lesson-06-Confidence-Intervals/lesson06.R")
# Uses base R only. Source dataset remains in private_data (Git-ignored).

lesson_dir <- "Lesson-06-Confidence-Intervals"
output_dir <- file.path(lesson_dir, "outputs")
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
cat("Lesson 6: Statistical Estimation and Confidence Intervals\n")

input_candidates <- c(file.path("private_data", "yrbss_samp.txt"),
                      file.path("Original R files", "yrbss_samp.txt"))
found <- input_candidates[file.exists(input_candidates)]
if (!length(found)) {
  stop("Cannot find yrbss_samp.txt. Copy it to private_data/yrbss_samp.txt at the project root.")
}

yrbss <- read.delim(found[1], sep = "\t", header = TRUE,
                    stringsAsFactors = FALSE, na.strings = c("", "NA"))
vars <- c("weight", "physically_active_7d")
if (!all(vars %in% names(yrbss))) {
  stop("Required columns missing: ", paste(setdiff(vars, names(yrbss)), collapse = ", "))
}
for (v in vars) yrbss[[v]] <- suppressWarnings(as.numeric(yrbss[[v]]))

# Q1: sample mean, SE and 95% t confidence interval for two variables.
# The source is a simple classroom sample, not necessarily a nationally
# representative probability sample; no YRBSS survey weights are supplied.
mean_ci <- function(x, variable, confidence_level) {
  x <- x[is.finite(x)]
  n <- length(x)
  if (n < 2L) stop("At least two usable values are required for ", variable)
  mean_value <- mean(x)
  sample_sd <- sd(x)
  se <- sample_sd / sqrt(n)
  t_critical <- qt((1 + confidence_level) / 2, df = n - 1)
  data.frame(variable = variable, n = n, missing_count = length(yrbss[[variable]]) - n,
             confidence_level = confidence_level,
             sample_mean = mean_value, sample_sd = sample_sd,
             standard_error = se, t_critical = t_critical,
             ci_lower = mean_value - t_critical * se,
             ci_upper = mean_value + t_critical * se)
}
q1 <- do.call(rbind, lapply(vars, function(v) mean_ci(yrbss[[v]], v, .95)))
write.csv(q1, file.path(output_dir, "q1_95pct_mean_confidence_intervals.csv"), row.names = FALSE)
cat("Q1: 95% confidence intervals\n")
print(q1[, c("variable", "n", "sample_mean", "standard_error", "ci_lower", "ci_upper")],
      row.names = FALSE)

# Q2: 99% confidence interval for WEIGHT, not physically_active_7d.
q2 <- mean_ci(yrbss$weight, "weight", .99)
write.csv(q2, file.path(output_dir, "q2_weight_99pct_confidence_interval.csv"), row.names = FALSE)
cat(sprintf("Q2: Weight 99%% CI = [%.3f, %.3f] (n=%d)\n",
            q2$ci_lower, q2$ci_upper, q2$n))

# Q3: the supplied five-number summary and SD (NO individual credit data).
# To interpret whether an INDIVIDUAL value is unusual, do NOT divide
# the SD by sqrt(100). The SE describes uncertainty in the sample mean.
credit_n <- 100L
credit_mean <- 13.65
credit_median <- 14
credit_sd <- 1.91
credit_se <- credit_sd / sqrt(credit_n)
mean_ci_95 <- credit_mean + c(-1, 1) * qt(.975, df = credit_n - 1) * credit_se
# Approximate 95% INDIVIDUAL reference range if the population is normal.
# This is not a formally calibrated prediction interval or a CI for the mean.
individual_reference <- credit_mean + c(-1, 1) * qnorm(.975) * credit_sd
credit_values <- c(16, 18)
q3 <- data.frame(
  credits = credit_values,
  sample_mean = credit_mean,
  sample_median = credit_median,
  sample_sd = credit_sd,
  z_vs_individual_sd = (credit_values - credit_mean) / credit_sd,
  approx_individual_95pct_low = individual_reference[1],
  approx_individual_95pct_high = individual_reference[2],
  outside_approx_95pct_reference = (credit_values < individual_reference[1] |
                                    credit_values > individual_reference[2]),
  sample_mean_95pct_ci_low = mean_ci_95[1],
  sample_mean_95pct_ci_high = mean_ci_95[2]
)
write.csv(q3, file.path(output_dir, "q3_credit_load_interpretation.csv"), row.names = FALSE)
cat(sprintf("Q3: Mean credits=%.2f | median=%d | SD=%.2f\n",
            credit_mean, credit_median, credit_sd))
cat(sprintf("Approximate normal-model 95%% individual reference range: [%.2f, %.2f]\n",
            individual_reference[1], individual_reference[2]))
cat("Individual credit values (16, 18):\n")
print(q3[, c("credits", "z_vs_individual_sd", "outside_approx_95pct_reference")],
      row.names = FALSE)

# Visualization A: different confidence levels for weight mean
png(file.path(output_dir, "weight_mean_confidence_intervals.png"),
    width = 1150, height = 750, res = 150)
plot(c(q1$ci_lower[1], q1$ci_upper[1], q2$ci_lower, q2$ci_upper),
     c(1, 1, 2, 2), type = "n", yaxt = "n", xlab = "Weight (dataset units)",
     ylab = "", ylim = c(.5, 2.5), main = "Weight: 95% and 99% confidence intervals")
axis(2, at = c(1, 2), labels = c("95%", "99%"), las = 1)
segments(q1$ci_lower[1], 1, q1$ci_upper[1], 1, lwd = 4, col = "steelblue")
segments(q2$ci_lower, 2, q2$ci_upper, 2, lwd = 4, col = "darkorange3")
points(c(q1$sample_mean[1], q2$sample_mean), c(1, 2), pch = 19, cex = 1.5)
abline(v = q1$sample_mean[1], lty = 3, col = "gray50")
mtext("Classroom sample; no survey-design weighting applied", side = 1, line = 4, cex = .8)
dev.off()

# Visualization B: interpreting unusual individual course loads
png(file.path(output_dir, "credit_load_reference_range.png"),
    width = 1150, height = 750, res = 150)
plot(c(individual_reference, 16, 18, 13.65), c(1, 1, 1, 1, 1),
     type = "n", yaxt = "n", xlab = "Credits per semester", ylab = "",
     ylim = c(.65, 1.35), main = "Individual course load compared with an approximate 95% range")
segments(individual_reference[1], 1, individual_reference[2], 1,
         lwd = 9, col = "lightsteelblue")
points(credit_mean, 1, pch = 19, cex = 1.5)
points(16, 1.12, pch = 19, col = "darkgreen", cex = 1.5)
points(18, 1.12, pch = 19, col = "firebrick", cex = 1.5)
text(c(16, 18), 1.19, labels = c("16", "18"), cex = .9)
mtext("Reference range assumes an approximately normal population; summary data only",
      side = 1, line = 4, cex = .75)
dev.off()

cat("Lesson 6 completed successfully. Outputs:", output_dir, "\n")
