# Lesson 07 — Hypothesis Testing and Confidence Intervals
# BMI 5352 | Reconstructed from original completed homework and assignment.
# Requires only base R; no external dataset or package is needed.
# Run from repository root: source("Lesson-07-Hypothesis-Testing/lesson07.R")

lesson_dir <- "Lesson-07-Hypothesis-Testing"
if (!file.exists(file.path(lesson_dir, "lesson07.R"))) {
  stop("Run this script with the Statistical-Analysis-with-R project root as the working directory.")
}
output_dir <- file.path(lesson_dir, "outputs")
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
cat("Lesson 7: Hypothesis Testing and Confidence Intervals\n")

# Q1 — Specify hypotheses, not hypothesis tests (no observational data given).
# 'p' refers to population proportion; 'mu' refers to population mean.
q1 <- data.frame(
  scenario = c("Fair coin", "Motivational tape and smoking cessation", "GRE verbal score change"),
  parameter = c("p = probability of heads", "p = quit success proportion with tape", "mu = mean 2011 GRE verbal score"),
  null_hypothesis = c("p = 0.50", "p = 0.20", "mu = 462"),
  alternative_hypothesis = c("p != 0.50", "p > 0.20", "mu != 462"),
  tail = c("two-sided", "right-sided", "two-sided"),
  stringsAsFactors = FALSE
)
write.csv(q1, file.path(output_dir, "q1_hypotheses.csv"), row.names = FALSE)

# Q2 — Given t statistics: find tail-specific p-values and 5% decisions.
q2 <- data.frame(
  case = c("a", "b", "c", "d"),
  n = c(10L, 16L, 6L, 27L),
  t_statistic = c(1.91, -3.45, 0.83, 2.13),
  alternative = c("greater", "less", "two.sided", "greater"),
  stringsAsFactors = FALSE
)
q2$df <- q2$n - 1L
q2$p_value <- mapply(function(t_value, df, alternative) {
  if (alternative == "greater") return(pt(t_value, df = df, lower.tail = FALSE))
  if (alternative == "less") return(pt(t_value, df = df))
  2 * pt(-abs(t_value), df = df)
}, q2$t_statistic, q2$df, q2$alternative)
q2$alpha <- 0.05
q2$decision <- ifelse(q2$p_value < q2$alpha, "Reject H0", "Fail to reject H0")
write.csv(q2, file.path(output_dir, "q2_t_test_p_values.csv"), row.names = FALSE)
print(q2[, c("case", "df", "t_statistic", "p_value", "decision")], row.names = FALSE)

# Q3 — Mean pulse rate confidence interval, given limits.
ci95_lower <- 70.89
ci95_upper <- 74.50
pulse_midpoint <- (ci95_lower + ci95_upper) / 2
pulse_margin <- (ci95_upper - ci95_lower) / 2
q3 <- data.frame(
  confidence_level = 0.95,
  lower_limit = ci95_lower,
  upper_limit = ci95_upper,
  midpoint_bpm = pulse_midpoint,
  margin_of_error_bpm = pulse_margin,
  comparison = "99% CI would have a larger margin of error if other inputs stayed constant",
  stringsAsFactors = FALSE
)
write.csv(q3, file.path(output_dir, "q3_pulse_rate_ci.csv"), row.names = FALSE)
cat(sprintf("Q3 pulse rate: midpoint %.3f bpm | 95%% CI margin of error %.3f bpm\n", pulse_midpoint, pulse_margin))

# Q4 — Recover sample mean, margin of error, and sample SD from given 90% t CI.
q4_lower <- 65
q4_upper <- 77
q4_n <- 25L
q4_df <- q4_n - 1L
q4_confidence <- 0.90
q4_mean <- (q4_lower + q4_upper) / 2
q4_margin <- (q4_upper - q4_lower) / 2
q4_t_critical <- qt(1 - (1 - q4_confidence) / 2, df = q4_df)
q4_se <- q4_margin / q4_t_critical
q4_sd <- q4_se * sqrt(q4_n)
q4 <- data.frame(
  confidence_level = q4_confidence, n = q4_n, df = q4_df,
  lower_limit = q4_lower, upper_limit = q4_upper,
  estimated_sample_mean = q4_mean, margin_of_error = q4_margin,
  t_critical = q4_t_critical, standard_error = q4_se,
  estimated_sample_sd = q4_sd
)
write.csv(q4, file.path(output_dir, "q4_reconstruct_sample_statistics.csv"), row.names = FALSE)
cat(sprintf("Q4 sample mean %.2f | margin %.2f | SD %.3f\n", q4_mean, q4_margin, q4_sd))

# Plot 1 — Given hypothesis-test p-values and the 5% threshold.
png(file.path(output_dir, "q2_p_values.png"), width = 1100, height = 700, res = 140)
par(mar = c(5, 5, 4, 2) + 0.1)
bp <- barplot(q2$p_value, names.arg = paste0("Q2", q2$case),
              ylim = c(0, max(q2$p_value, 0.05) * 1.15),
              ylab = "p-value", main = "Lesson 7: Inference from Given t Statistics")
abline(h = 0.05, lty = 2, lwd = 2)
text(bp, q2$p_value, labels = sprintf("%.4f", q2$p_value), pos = 3, cex = 0.85)
legend("topright", legend = "alpha = 0.05", lty = 2, bty = "n")
dev.off()

# Plot 2 — Draw the two given confidence intervals on separate scales.
png(file.path(output_dir, "confidence_intervals.png"), width = 1100, height = 700, res = 140)
par(mfrow = c(2, 1), mar = c(4, 5, 3, 2))
plot(c(ci95_lower - 2, ci95_upper + 2), c(0.5, 1.5), type = "n", yaxt = "n",
     xlab = "Pulse rate (beats per minute)", ylab = "", main = "Q3: Given 95% CI")
segments(ci95_lower, 1, ci95_upper, 1, lwd = 3)
points(pulse_midpoint, 1, pch = 19)
points(c(ci95_lower, ci95_upper), c(1, 1), pch = 3)
plot(c(q4_lower - 5, q4_upper + 5), c(0.5, 1.5), type = "n", yaxt = "n",
     xlab = "Population mean (units not specified)", ylab = "", main = "Q4: Given 90% CI")
segments(q4_lower, 1, q4_upper, 1, lwd = 3)
points(q4_mean, 1, pch = 19)
points(c(q4_lower, q4_upper), c(1, 1), pch = 3)
dev.off()

stopifnot(
  abs(q2$p_value[q2$case == "b"] - 0.00178592096276) < 1e-8,
  abs(pulse_margin - 1.805) < 1e-9,
  abs(q4_sd - 17.5348145569) < 1e-6
)
cat("Lesson 7 completed successfully. Outputs:", output_dir, "\n")
