# BMI 5352 — Lesson 08: Two-sample tests, paired t-test, and one-way ANOVA
# Reconstructed from submitted coursework; base R only.
# Run from the Statistical-Analysis-with-R project root:
# source("Lesson-08-T-Tests-ANOVA/lesson08.R")

output_dir <- "Lesson-08-T-Tests-ANOVA/outputs"
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
alpha <- 0.05

# Reconstruct the classical pooled two-sample t-test from summary statistics.
# The supplied exercises contain summaries, not individual measurements.
pooled_test <- function(label, mean1, sd1, n1, mean2, sd2, n2) {
  stopifnot(n1 > 1, n2 > 1, sd1 >= 0, sd2 >= 0)
  df <- n1 + n2 - 2
  pooled_var <- ((n1 - 1) * sd1^2 + (n2 - 1) * sd2^2) / df
  se <- sqrt(pooled_var * (1/n1 + 1/n2))
  difference <- mean1 - mean2
  statistic <- difference / se
  p_value <- 2 * pt(-abs(statistic), df = df)
  critical <- qt(1 - alpha / 2, df = df)
  data.frame(question = label, difference_group1_minus_group2 = difference,
             pooled_variance = pooled_var, standard_error = se,
             t_statistic = statistic, df = df, p_value = p_value,
             ci95_low = difference - critical * se,
             ci95_high = difference + critical * se,
             decision = ifelse(p_value < alpha, "Reject H0", "Fail to reject H0"))
}

# Q1: Solitaire vs no distraction, grams of biscuits consumed.
q1 <- pooled_test("Q1_biscuit_consumption", 52.1, 45.1, 22, 27.1, 26.4, 22)
# Q2: Solitaire vs no distraction, number of food items recalled.
q2 <- pooled_test("Q2_items_recalled", 4.9, 1.8, 22, 6.1, 1.8, 22)
# Q4: Automatic minus manual, 2012 city miles per gallon.
q4 <- pooled_test("Q4_city_mpg_auto_minus_manual", 16.12, 3.58, 26, 19.85, 4.51, 26)
two_sample_results <- rbind(q1, q2, q4)
write.csv(two_sample_results, file.path(output_dir, "two_sample_t_tests.csv"), row.names = FALSE)

# Q3: Paired wheat yields for the SAME seven farms, A vs B.
wheat <- data.frame(farm = 1:7,
                    variety_A = c(4.6, 4.8, 3.2, 4.7, 4.3, 3.7, 4.1),
                    variety_B = c(4.1, 4.0, 3.5, 4.1, 4.5, 3.3, 3.8))
wheat$difference_A_minus_B <- wheat$variety_A - wheat$variety_B
paired_result <- t.test(wheat$variety_A, wheat$variety_B, paired = TRUE, conf.level = .95)
paired_summary <- data.frame(question = "Q3_paired_wheat",
  n_pairs = nrow(wheat), mean_difference = mean(wheat$difference_A_minus_B),
  sd_difference = sd(wheat$difference_A_minus_B),
  t_statistic = unname(paired_result$statistic),
  df = unname(paired_result$parameter), p_value = paired_result$p.value,
  ci95_low = paired_result$conf.int[1], ci95_high = paired_result$conf.int[2],
  decision = ifelse(paired_result$p.value < alpha, "Reject H0", "Fail to reject H0"))
write.csv(wheat, file.path(output_dir, "wheat_paired_observations.csv"), row.names = FALSE)
write.csv(paired_summary, file.path(output_dir, "wheat_paired_t_test.csv"), row.names = FALSE)

# Q5: 98% CI for manual MINUS automatic highway mileage (positive direction).
# Classical equal-variance confidence interval to match the coursework method.
n_auto <- 26; n_manual <- 26
mean_auto <- 22.92; sd_auto <- 5.29
mean_manual <- 27.88; sd_manual <- 5.01
df_highway <- n_auto + n_manual - 2
sp2_highway <- ((n_auto - 1) * sd_auto^2 + (n_manual - 1) * sd_manual^2) / df_highway
se_highway <- sqrt(sp2_highway * (1/n_auto + 1/n_manual))
diff_highway <- mean_manual - mean_auto
crit98 <- qt(.99, df_highway)
highway_ci <- data.frame(question = "Q5_highway_manual_minus_auto",
  mean_difference = diff_highway, pooled_variance = sp2_highway,
  standard_error = se_highway, df = df_highway, confidence_level = .98,
  ci_low = diff_highway - crit98 * se_highway,
  ci_high = diff_highway + crit98 * se_highway)
write.csv(highway_ci, file.path(output_dir, "highway_98pct_confidence_interval.csv"), row.names = FALSE)

# Q6: One-way ANOVA from original 14 individual nutritional index values.
nutrition <- data.frame(
  group = factor(c(rep("No access", 4), rep("Access: no graphics", 5),
                   rep("Access: graphics", 5)),
                 levels = c("No access", "Access: no graphics", "Access: graphics")),
  index = c(2, 8, 4, 6, 1, 4, 7, 5, 6, 2, 9, 6, 1, 1))
fit_anova <- aov(index ~ group, data = nutrition)
aov_tab <- as.data.frame(summary(fit_anova)[[1]])
aov_tab$source <- c("Between groups", "Within groups")
colnames(aov_tab)[1:5] <- c("df", "sum_squares", "mean_squares", "F_statistic", "p_value")
total_row <- data.frame(df = sum(aov_tab$df), sum_squares = sum(aov_tab$sum_squares),
                        mean_squares = NA_real_, F_statistic = NA_real_,
                        p_value = NA_real_, source = "Total")
aov_tab <- rbind(aov_tab, total_row)
aov_tab <- aov_tab[, c("source", "sum_squares", "df", "mean_squares", "F_statistic", "p_value")]
write.csv(nutrition, file.path(output_dir, "nutrition_anova_observations.csv"), row.names = FALSE)
write.csv(aov_tab, file.path(output_dir, "nutrition_anova_table.csv"), row.names = FALSE)

# Visualizations are descriptive; statistical significance should come from the tests above.
png(file.path(output_dir, "wheat_paired_yields.png"), width = 1000, height = 650, res = 130)
matplot(wheat$farm, wheat[, c("variety_A", "variety_B")], type = "b", pch = c(16, 17),
        lty = 1, col = c("#1f5a78", "#c16b3a"), xlab = "Farm", ylab = "Yield (metric tons per hectare)",
        main = "Wheat yields: paired measurements by farm", xaxt = "n")
axis(1, at = wheat$farm)
legend("bottomleft", legend = c("Variety A", "Variety B"), pch = c(16,17),
       lty = 1, col = c("#1f5a78", "#c16b3a"), bty = "n")
dev.off()

png(file.path(output_dir, "nutrition_group_boxplot.png"), width = 1000, height = 650, res = 130)
boxplot(index ~ group, data = nutrition, col = c("#bed8e8", "#d7e7cb", "#f3d7bd"),
        main = "Nutrition index by web-monitoring access", xlab = "Study group",
        ylab = "Composite nutritional index")
stripchart(index ~ group, data = nutrition, method = "jitter", vertical = TRUE,
           pch = 16, col = "#444444", add = TRUE, jitter = .10)
dev.off()

png(file.path(output_dir, "selected_mean_differences_ci95.png"), width = 1000, height = 700, res = 130)
plot(NA, xlim = range(c(two_sample_results$ci95_low, two_sample_results$ci95_high,
                        paired_summary$ci95_low, paired_summary$ci95_high)),
     ylim = c(.5, 4.5), yaxt = "n", ylab = "", xlab = "Difference in group means (95% CI)",
     main = "Selected mean differences and 95% CIs")
labels <- c("Q1: biscuits (solitaire - control)", "Q2: recall (solitaire - control)",
            "Q3: wheat (A - B)", "Q4: city MPG (auto - manual)")
axis(2, at = 4:1, labels = labels, las = 1, cex.axis = .75)
abline(v = 0, lty = 2, col = "#777777")
ests <- c(q1$difference_group1_minus_group2, q2$difference_group1_minus_group2,
          paired_summary$mean_difference, q4$difference_group1_minus_group2)
lows <- c(q1$ci95_low, q2$ci95_low, paired_summary$ci95_low, q4$ci95_low)
highs <- c(q1$ci95_high, q2$ci95_high, paired_summary$ci95_high, q4$ci95_high)
segments(lows, 4:1, highs, 4:1, lwd = 2, col = "#1f5a78")
points(ests, 4:1, pch = 19, col = "#1f5a78")
dev.off()

cat("Lesson 8: Two-Sample Tests, Paired t-Test and ANOVA\n")
print(two_sample_results[, c("question", "t_statistic", "df", "p_value", "decision")], row.names = FALSE)
cat(sprintf("Wheat paired test: t = %.3f | p = %.4f | 95%% CI [%.3f, %.3f]\n",
            paired_summary$t_statistic, paired_summary$p_value,
            paired_summary$ci95_low, paired_summary$ci95_high))
cat(sprintf("Highway MPG (manual - automatic): %.2f | 98%% CI [%.3f, %.3f]\n",
            diff_highway, highway_ci$ci_low, highway_ci$ci_high))
cat(sprintf("Nutrition ANOVA: F(2, 11) = %.3f | p = %.4f\n",
            aov_tab$F_statistic[1], aov_tab$p_value[1]))
cat("Lesson 8 completed successfully. Outputs:", output_dir, "\n")
