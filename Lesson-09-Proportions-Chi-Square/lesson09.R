# BMI 5352 | Lesson 09 - Proportion Inference and Chi-Square Tests
# Reconstructed from the supplied Lesson 9 homework and original instructions.
# Base R only. Run from the root of Statistical-Analysis-with-R:
# source("Lesson-09-Proportions-Chi-Square/lesson09.R")

cat("Lesson 9: Proportion Inference and Chi-Square Tests\n")
output_dir <- file.path("Lesson-09-Proportions-Chi-Square", "outputs")
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

save_csv <- function(object, filename) {
  write.csv(object, file.path(output_dir, filename), row.names = FALSE)
}

# Q1 and Q2: one-proportion normal-approximation (Wald) confidence intervals.
# Proportions were supplied rounded, not as exact numerator counts.
proportion_ci <- function(question, label, p_hat, n, confidence = 0.95) {
  z_critical <- qnorm(1 - (1 - confidence) / 2)
  standard_error <- sqrt(p_hat * (1 - p_hat) / n)
  margin <- z_critical * standard_error
  data.frame(question = question, population = label, n = n,
             sample_proportion = p_hat, standard_error = standard_error,
             margin_of_error = margin,
             lower_95 = p_hat - margin, upper_95 = p_hat + margin,
             expected_successes = n * p_hat,
             expected_failures = n * (1 - p_hat))
}

one_proportion <- rbind(
  proportion_ci("Q1", "Adult driver retesting support", 0.66, 1018),
  proportion_ci("Q2", "Marijuana legalization support (2010 GSS)", 0.48, 1259)
)
save_csv(one_proportion, "q1_q2_single_proportion_ci.csv")
cat(sprintf("Q1: 95%% CI [%.4f, %.4f], margin %.4f\n",
            one_proportion$lower_95[1], one_proportion$upper_95[1], one_proportion$margin_of_error[1]))
cat(sprintf("Q2: 95%% CI [%.4f, %.4f]; majority claim not established\n",
            one_proportion$lower_95[2], one_proportion$upper_95[2]))

# Q3: two-proportion CI. Independent-samples, unpooled SE for estimation.
p_ca <- 0.080; n_ca <- 11545
p_or <- 0.088; n_or <- 4691
difference <- p_ca - p_or
se_unpooled <- sqrt(p_ca * (1 - p_ca) / n_ca + p_or * (1 - p_or) / n_or)
z95 <- qnorm(0.975)
ci_lower <- difference - z95 * se_unpooled
ci_upper <- difference + z95 * se_unpooled

sleep_ci <- data.frame(comparison = "California minus Oregon",
                       sample_proportion_CA = p_ca, n_CA = n_ca,
                       sample_proportion_OR = p_or, n_OR = n_or,
                       difference = difference, se_unpooled = se_unpooled,
                       lower_95 = ci_lower, upper_95 = ci_upper)
save_csv(sleep_ci, "q3_two_proportion_ci.csv")
cat(sprintf("Q3 CA - OR: difference %.4f, 95%% CI [%.4f, %.4f]\n",
            difference, ci_lower, ci_upper))

# Q4: two-sided equality test uses pooled SE under H0: p_CA = p_OR.
# Because input percentages are rounded, the test is approximate.
pooled_p <- (n_ca * p_ca + n_or * p_or) / (n_ca + n_or)
se_pooled <- sqrt(pooled_p * (1 - pooled_p) * (1/n_ca + 1/n_or))
z_stat <- difference / se_pooled
p_value_sleep <- 2 * pnorm(-abs(z_stat))
conditions <- data.frame(state = c("California", "Oregon"),
                         n = c(n_ca, n_or), p_hat = c(p_ca, p_or),
                         successes = c(n_ca * p_ca, n_or * p_or),
                         failures = c(n_ca * (1-p_ca), n_or * (1-p_or)),
                         success_failure_condition = c(TRUE, TRUE))
save_csv(conditions, "q4_success_failure_conditions.csv")
sleep_test <- data.frame(null = "p_CA = p_OR", alternative = "p_CA != p_OR",
                         pooled_proportion = pooled_p, pooled_se = se_pooled,
                         z_statistic = z_stat, p_value = p_value_sleep,
                         alpha = 0.05,
                         decision = ifelse(p_value_sleep < 0.05, "Reject H0", "Fail to reject H0"),
                         potential_error_if_decision_wrong = ifelse(p_value_sleep < 0.05,
                           "Type I error", "Type II error"))
save_csv(sleep_test, "q4_two_proportion_test.csv")
cat(sprintf("Q4 pooled two-proportion z = %.4f | p = %.5f | %s\n",
            z_stat, p_value_sleep, sleep_test$decision))

# Q5: goodness of fit for equal choice probabilities (rock/paper/scissors).
rps_observed <- c(Rock = 43, Paper = 21, Scissors = 35)
rps_test <- chisq.test(rps_observed, p = rep(1/3, 3))
rps_table <- data.frame(choice = names(rps_observed), observed = as.numeric(rps_observed),
                        expected = as.numeric(rps_test$expected),
                        chi_square_contribution = as.numeric((rps_observed - rps_test$expected)^2 / rps_test$expected))
save_csv(rps_table, "q5_rock_paper_scissors_counts.csv")
save_csv(data.frame(chi_square = unname(rps_test$statistic),
                    df = unname(rps_test$parameter), p_value = rps_test$p.value,
                    decision = ifelse(rps_test$p.value < 0.05, "Reject H0", "Fail to reject H0")),
         "q5_goodness_of_fit_test.csv")
cat(sprintf("Q5 rock-paper-scissors chi-square(2) = %.4f | p = %.5f\n",
            unname(rps_test$statistic), rps_test$p.value))

# Q6: observed counts by response (rows) and political affiliation (columns).
scan_observed <- matrix(c(264, 38, 16,
                          299, 55, 15,
                          351, 77, 22), nrow = 3, ncol = 3,
                        dimnames = list(Response = c("Should", "Should not", "No answer"),
                                        Party = c("Republican", "Democrat", "Independent")))
scan_test <- chisq.test(scan_observed, correct = FALSE)
scan_expected <- scan_test$expected
observed_table <- as.data.frame.matrix(scan_observed)
observed_table$Response <- rownames(observed_table)
observed_table <- observed_table[c("Response", "Republican", "Democrat", "Independent")]
expected_table <- as.data.frame.matrix(round(scan_expected, 4))
expected_table$Response <- rownames(expected_table)
expected_table <- expected_table[c("Response", "Republican", "Democrat", "Independent")]
save_csv(observed_table, "q6_full_body_scans_observed.csv")
save_csv(expected_table, "q6_full_body_scans_expected.csv")
save_csv(data.frame(chi_square = unname(scan_test$statistic),
                    df = unname(scan_test$parameter), p_value = scan_test$p.value,
                    minimum_expected = min(scan_expected),
                    decision = ifelse(scan_test$p.value < 0.05, "Reject H0", "Fail to reject H0")),
         "q6_chi_square_independence.csv")
cat(sprintf("Q6 expected Republican 'Should not' = %.2f; Democrat 'Should' = %.2f; Independent 'No answer' = %.2f\n",
            scan_expected["Should not", "Republican"], scan_expected["Should", "Democrat"], scan_expected["No answer", "Independent"]))
cat(sprintf("Q6 chi-square(4) = %.4f | p = %.5f\n",
            unname(scan_test$statistic), scan_test$p.value))

# Presentation-quality base R figures.
png(file.path(output_dir, "q1_q2_proportion_confidence_intervals.png"),
    width = 1200, height = 720, res = 135)
par(mar = c(5, 13, 4, 2))
plot(x = one_proportion$sample_proportion, y = c(2, 1),
     xlim = c(0.42, 0.73), ylim = c(0.5, 2.5), yaxt = "n", pch = 19,
     cex = 1.4, xlab = "Proportion", ylab = "", main = "95% confidence intervals for population proportions")
axis(2, at = c(1, 2), labels = c("Marijuana legalization", "Driver retesting"), las = 1)
segments(one_proportion$lower_95, c(2, 1), one_proportion$upper_95, c(2, 1), lwd = 3)
abline(v = 0.50, col = "gray60", lty = 2)
abline(v = 0.70, col = "gray60", lty = 3)
legend("topright", legend = c("50% threshold", "70% threshold"),
       lty = c(2, 3), col = "gray60", bty = "n")
dev.off()

png(file.path(output_dir, "q3_sleep_difference_ci.png"),
    width = 1100, height = 650, res = 130)
par(mar = c(5, 6, 4, 2))
plot(difference, 1, xlim = c(-0.022, 0.007), ylim = c(0.5, 1.5),
     yaxt = "n", pch = 19, cex = 1.6,
     xlab = "California minus Oregon (proportion)", ylab = "",
     main = "Sleep-deprivation rate difference: 95% CI")
segments(ci_lower, 1, ci_upper, 1, lwd = 4)
abline(v = 0, col = "gray40", lty = 2)
dev.off()

png(file.path(output_dir, "q5_rock_paper_scissors_observed_expected.png"),
    width = 1050, height = 690, res = 130)
barplot(rbind(rps_table$observed, rps_table$expected), beside = TRUE,
        names.arg = rps_table$choice, legend.text = c("Observed", "Equal-choice expected"),
        args.legend = list(x = "topright", bty = "n"),
        ylab = "Number of plays", main = "Rock-paper-scissors: observed vs. expected")
dev.off()

png(file.path(output_dir, "q6_full_body_scan_mosaic.png"),
    width = 1100, height = 800, res = 130)
mosaicplot(scan_observed, main = "Support for airport full-body scans by political affiliation",
           xlab = "Response", ylab = "Political affiliation", color = TRUE)
dev.off()

cat("Lesson 9 completed successfully. Outputs:", output_dir, "\n")
