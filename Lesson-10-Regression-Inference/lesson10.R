# BMI 5352 | Lesson 10: Regression Inference
# Reconstructed from original assignment and completed submission.
# Important: only published/assignment regression summaries are available;
# do not present these calculations as a new fit to raw observations.
# Run from the Statistical-Analysis-with-R project root:
# source("Lesson-10-Regression-Inference/lesson10.R")

lesson_dir <- "Lesson-10-Regression-Inference"
if (!file.exists(file.path(lesson_dir, "lesson10.R"))) {
  stop("Run this script from the Statistical-Analysis-with-R project root.")
}
out_dir <- file.path(lesson_dir, "outputs")
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
fmt_p <- function(p) format.pval(p, digits = 3, eps = 1e-5)

# Question 1: beer consumption and blood alcohol content (BAC)
# Given: n=16, b0=-0.0127, b1=0.0180, slope t=7.48, r=0.89
q1 <- data.frame(
  sample_size = 16L,
  intercept_g_dL = -0.0127,
  slope_g_dL_per_beer = 0.0180,
  t_slope_reported = 7.48,
  df = 16L - 2L,
  p_value_two_sided = 2 * pt(-abs(7.48), df = 14),
  correlation = 0.89,
  r_squared_from_rounded_r = 0.89^2
)
write.csv(q1, file.path(out_dir, "q1_beer_bac_regression_summary.csv"), row.names = FALSE)

# Question 2: metropolitan poverty percentage and murders per million
# Given regression output; n=20, slope=2.559, SE=0.390, reported t=6.562
q2_n <- 20L; q2_b0 <- -29.901; q2_b1 <- 2.559; q2_se <- 0.390
q2_df <- q2_n - 2L
q2_crit <- qt(0.975, q2_df)
q2_ci <- q2_b1 + c(-1, 1) * q2_crit * q2_se
q2 <- data.frame(
  sample_size = q2_n,
  intercept = q2_b0,
  slope_murders_per_million_per_percentage_point = q2_b1,
  slope_standard_error = q2_se,
  reported_t_slope = 6.562,
  df = q2_df,
  p_value_two_sided_from_reported_t = 2 * pt(-abs(6.562), q2_df),
  slope_ci95_lower = q2_ci[1],
  slope_ci95_upper = q2_ci[2],
  r_squared_reported = 0.7052
)
write.csv(q2, file.path(out_dir, "q2_poverty_murder_regression_summary.csv"), row.names = FALSE)

# Question 3: gestational age and head circumference among low-birth-weight babies
# Given fitted equation and SE; do not imply individual infant records are available.
q3_n <- 25L; q3_b0 <- 3.91; q3_b1 <- 0.78; q3_se <- 0.35
q3_df <- q3_n - 2L
q3_t <- q3_b1 / q3_se
q3_ci <- q3_b1 + c(-1, 1) * qt(0.975, q3_df) * q3_se
q3 <- data.frame(
  sample_size = q3_n,
  intercept_cm = q3_b0,
  slope_cm_per_week = q3_b1,
  slope_standard_error = q3_se,
  gestational_age_weeks_for_prediction = 28,
  predicted_head_circumference_cm = q3_b0 + q3_b1 * 28,
  t_slope = q3_t,
  df = q3_df,
  p_value_two_sided = 2 * pt(-abs(q3_t), q3_df),
  slope_ci95_lower = q3_ci[1],
  slope_ci95_upper = q3_ci[2]
)
write.csv(q3, file.path(out_dir, "q3_gestation_head_circumference_summary.csv"), row.names = FALSE)

# Visual 1: two independent reported slope estimates (distinct units)
# Separate panels avoid invalid numeric comparisons between unlike outcomes.
png(file.path(out_dir, "q2_q3_slope_confidence_intervals.png"), width = 1200, height = 640, res = 140)
par(mfrow = c(1, 2), mar = c(5, 5, 4, 2))
plot(NA, xlim = range(c(0, q2_ci, q2_b1)), ylim = c(0.5, 1.5), yaxt = "n",
     xlab = "Murders/million per +1 percentage point poverty", ylab = "",
     main = "Q2: Poverty slope (95% CI)")
abline(v = 0, lty = 2, col = "grey50")
segments(q2_ci[1], 1, q2_ci[2], 1, lwd = 4)
points(q2_b1, 1, pch = 19, cex = 1.5)
plot(NA, xlim = range(c(0, q3_ci, q3_b1)), ylim = c(0.5, 1.5), yaxt = "n",
     xlab = "Head circumference (cm) per +1 week gestation", ylab = "",
     main = "Q3: Gestational age slope (95% CI)")
abline(v = 0, lty = 2, col = "grey50")
segments(q3_ci[1], 1, q3_ci[2], 1, lwd = 4)
points(q3_b1, 1, pch = 19, cex = 1.5)
mtext("Recreated from supplied regression summaries; no raw study data used", side = 1, outer = TRUE, line = -1, cex = 0.75)
dev.off()

# Visual 2: specified model prediction line without invented scatter observations.
# Plot only the reported fitted equation over an illustrative range of weeks.
png(file.path(out_dir, "q3_reported_regression_equation.png"), width = 1050, height = 660, res = 140)
weeks <- seq(24, 36, by = 0.1)
pred <- q3_b0 + q3_b1 * weeks
plot(weeks, pred, type = "l", lwd = 3,
     xlab = "Gestational age (weeks)", ylab = "Predicted head circumference (cm)",
     main = "Q3: Reported fitted regression line")
points(28, q3_b0 + q3_b1 * 28, pch = 19, cex = 1.3)
abline(v = 28, lty = 3, col = "grey60")
text(28, q3_b0 + q3_b1 * 28, labels = "28 weeks: 25.75 cm", pos = 4, offset = 0.7)
mtext("Illustrative fitted line from equation; not a raw-data scatterplot", side = 1, line = 3.4, cex = 0.8)
dev.off()

stopifnot(abs(q1$r_squared_from_rounded_r - 0.7921) < 1e-10)
stopifnot(abs(q3$predicted_head_circumference_cm - 25.75) < 1e-10)
stopifnot(q2_ci[1] > 0, q3_ci[1] > 0)
cat("Lesson 10: Regression Inference (from supplied regression summaries)\n")
cat(sprintf("Q1: BAC = -0.0127 + 0.0180 * beers | p = %s | R^2 from rounded r = %.4f\n", fmt_p(q1$p_value_two_sided), q1$r_squared_from_rounded_r))
cat(sprintf("Q2: Poverty slope = %.3f | 95%% CI [%.3f, %.3f] | p = %s\n", q2_b1, q2_ci[1], q2_ci[2], fmt_p(q2$p_value_two_sided_from_reported_t)))
cat(sprintf("Q3: Head circumference at 28 weeks = %.2f cm | p = %.5f | slope 95%% CI [%.3f, %.3f]\n", q3$predicted_head_circumference_cm, q3$p_value_two_sided, q3_ci[1], q3_ci[2]))
cat("Lesson 10 completed successfully. Outputs:", out_dir, "\n")
