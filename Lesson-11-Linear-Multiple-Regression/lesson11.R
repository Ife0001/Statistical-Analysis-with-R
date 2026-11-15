# Lesson 11 — Linear and Multiple Regression
# BMI 5352, Statistical Analysis with R
# Reconstructed from the submitted assignment and data; base R only.
# Run from the root of Statistical-Analysis-with-R:
# source("Lesson-11-Linear-Multiple-Regression/lesson11.R")

message("Lesson 11: Linear and Multiple Regression")

lesson_dir <- "Lesson-11-Linear-Multiple-Regression"
out_dir <- file.path(lesson_dir, "outputs")
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

input_candidates <- c("private_data/stat_females.txt", "private_data/11.txt")
available <- input_candidates[file.exists(input_candidates)]
if (length(available) == 0L) {
  stop("Missing local dataset. Put stat_females.txt in the project-root private_data folder.")
}
dat <- read.table(available[1], header = TRUE, sep = "\t", na.strings = c("", "NA"))
required <- c("Height", "momheight", "dadheight")
if (!all(required %in% names(dat))) stop("Unexpected dataset columns; expected Height, momheight, dadheight")
if (!all(vapply(dat[required], is.numeric, logical(1)))) stop("Height variables must be numeric")
if (nrow(dat) != 214) warning("Source file does not contain the original 214 observations")
if (anyNA(dat[required])) warning("Some heights are missing; lm will use complete cases")

# Q1(a): Original assignment requested two scatterplots.
png(file.path(out_dir, "student_vs_mother_height.png"), width=1000, height=720, res=130)
plot(dat$momheight, dat$Height, pch=19, col=rgb(.2,.35,.65,.45),
     xlab="Mother's estimated height (inches)", ylab="Student's self-reported height (inches)",
     main="Student Height vs. Mother's Height")
abline(lm(Height ~ momheight, data=dat), col="#B55343", lwd=3)
grid()
dev.off()

png(file.path(out_dir, "student_vs_father_height.png"), width=1000, height=720, res=130)
plot(dat$dadheight, dat$Height, pch=19, col=rgb(.2,.35,.65,.45),
     xlab="Father's estimated height (inches)", ylab="Student's self-reported height (inches)",
     main="Student Height vs. Father's Height")
grid()
dev.off()

# Q1(b): Fit the model using actual 214 student observations.
fit_mom <- lm(Height ~ momheight, data=dat)
mom_summ <- summary(fit_mom)
mom_coef <- as.data.frame(mom_summ$coefficients)
mom_coef$term <- rownames(mom_coef)
names(mom_coef)[1:4] <- c("estimate", "std_error", "t_value", "p_value")
mom_coef <- mom_coef[, c("term", "estimate", "std_error", "t_value", "p_value")]
write.csv(mom_coef, file.path(out_dir, "q1_mother_height_regression_coefficients.csv"), row.names=FALSE)

model_summary <- data.frame(n=nobs(fit_mom), r_squared=mom_summ$r.squared,
    adjusted_r_squared=mom_summ$adj.r.squared, residual_standard_error=mom_summ$sigma,
    model_f_statistic=unname(mom_summ$fstatistic[1]))
write.csv(model_summary, file.path(out_dir, "q1_mother_height_model_summary.csv"), row.names=FALSE)

png(file.path(out_dir, "q1_regression_residuals.png"), width=1000, height=720, res=130)
plot(fitted(fit_mom), resid(fit_mom), pch=19, col=rgb(.2,.35,.65,.45),
     xlab="Fitted student height (inches)", ylab="Residual (inches)",
     main="Mother-Height Model: Residuals vs. Fitted")
abline(h=0, lty=2, col="#B55343", lwd=2)
grid()
dev.off()

# Q2: The absenteeism exercise supplies model coefficients, p-values and summary variances,
#       but NOT the individual 146 observations. Do not pretend to refit this model.
q2_coef <- data.frame(
  term=c("Intercept", "eth (1=not Aboriginal)", "sex (1=male)", "lrn (1=slow learner)"),
  estimate=c(18.93,-9.11,3.10,2.15),
  std_error=c(2.57,2.60,2.64,2.65),
  reported_t=c(7.37,-3.51,1.18,.81),
  reported_p=c(0.0000,0.0000,0.2411,0.4177),
  significant_at_0_05=c(TRUE,TRUE,FALSE,FALSE)
)
write.csv(q2_coef, file.path(out_dir, "q2_absenteeism_supplied_coefficients.csv"), row.names=FALSE)

# First student: Aboriginal=0, male=1, slow learner=1, actual absence=2.
first_student <- data.frame(eth=0,sex=1,lrn=1,observed_days=2)
first_student$predicted_days <- with(first_student, 18.93 - 9.11*eth + 3.10*sex + 2.15*lrn)
first_student$residual <- first_student$observed_days - first_student$predicted_days
write.csv(first_student, file.path(out_dir, "q2_first_student_prediction_residual.csv"), row.names=FALSE)

n <- 146L; p <- 3L; residual_variance <- 240.57; response_variance <- 264.17
r_squared <- 1 - residual_variance/response_variance
adjusted_r_squared <- 1 - (1-r_squared)*(n-1)/(n-p-1)
q2_summary <- data.frame(n=n, predictors=p, response_variance=response_variance,
    residual_variance=residual_variance, r_squared=r_squared,
    adjusted_r_squared=adjusted_r_squared,
    note="Calculated from reported variances, not from the original 146 observations")
write.csv(q2_summary, file.path(out_dir, "q2_absenteeism_reported_model_metrics.csv"), row.names=FALSE)

cat(sprintf("Q1 mother-height model: Height = %.4f + %.4f * momheight | n=%d | R^2=%.4f\n",
   unname(coef(fit_mom)[1]), unname(coef(fit_mom)[2]), nobs(fit_mom), mom_summ$r.squared))
cat(sprintf("Q2 absenteeism: predicted days=%.2f | observed=%.0f | residual=%.2f\n",
   first_student$predicted_days, first_student$observed_days, first_student$residual))
cat(sprintf("Q2 absenteeism: R^2=%.4f | adjusted R^2=%.4f (from supplied summaries)\n",
   r_squared, adjusted_r_squared))
cat("Lesson 11 completed successfully. Outputs:", out_dir, "\n")
