# BMI 5352 | Lesson 5: Probability Models and Distributions
# Reconstructed from the original homework; corrected computational inconsistencies
# Base R only. Run from the root of Statistical-Analysis-with-R:
# source("Lesson-05-Probability-Distributions/lesson05.R")

out_dir <- file.path("Lesson-05-Probability-Distributions", "outputs")
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
cat("Lesson 5: Probability Models and Distributions\n")

# Utility: long-form results table for easy review
results <- data.frame(question = character(), item = character(), result = numeric(),
                      interpretation = character(), stringsAsFactors = FALSE)
add_result <- function(question, item, value, interpretation) {
  results <<- rbind(results, data.frame(question = question, item = item,
                                           result = as.numeric(value),
                                           interpretation = interpretation,
                                           stringsAsFactors = FALSE))
}

# Q1: Bernoulli trials. Success = correct answer, p = 1/4, n = 10.
# Dice values 1,...,6 are not Bernoulli outcomes unless recoded to a binary event.
bernoulli <- data.frame(scenario = c("Multiple choice: correct answer", "Die roll: exact face value"),
                        bernoulli_as_stated = c(TRUE, FALSE),
                        explanation = c("Binary correct/incorrect; independent guessing; constant p=0.25",
                                        "Six possible outcomes; can be converted to Bernoulli for a chosen event"))
write.csv(bernoulli, file.path(out_dir, "q1_bernoulli_conditions.csv"), row.names = FALSE)

# Q2: Standard-normal probabilities
add_result("Q2", "P(Z < -1.45)", pnorm(-1.45), "Lower tail")
add_result("Q2", "P(Z > 1.38)", pnorm(1.38, lower.tail = FALSE), "Upper tail")
add_result("Q2", "P(-0.3 < Z < 1.4)", pnorm(1.4) - pnorm(-0.3), "Probability between two z values")
add_result("Q2", "P(abs(Z) < 0.4)", pnorm(0.4) - pnorm(-0.4), "Central probability")

# Q3: Sampling two female students from 6 women among 10 students
add_result("Q3", "With replacement", (6/10)^2, "Independent draws")
add_result("Q3", "Without replacement", (6/10) * (5/9), "Second probability changes")

# Q4: Discrete probability distribution of airline bag-fee revenue
bag_revenue <- c(0, 25, 60)
bag_prob <- c(0.5, 0.3, 0.2)
stopifnot(isTRUE(all.equal(sum(bag_prob), 1)))
expected_bag_revenue <- sum(bag_revenue * bag_prob)
variance_bag_revenue <- sum(bag_prob * (bag_revenue - expected_bag_revenue)^2)
sd_bag_revenue <- sqrt(variance_bag_revenue)
bag_model <- data.frame(bags = 0:2, revenue_usd = bag_revenue, probability = bag_prob,
                        weighted_revenue = bag_revenue * bag_prob,
                        squared_deviation_weighted = bag_prob * (bag_revenue - expected_bag_revenue)^2)
write.csv(bag_model, file.path(out_dir, "q4_baggage_probability_model.csv"), row.names = FALSE)
add_result("Q4", "Expected baggage revenue USD", expected_bag_revenue, "Mean revenue per passenger")
add_result("Q4", "Revenue variance USD squared", variance_bag_revenue, "Weighted squared deviations")
add_result("Q4", "Revenue standard deviation USD", sd_bag_revenue, "Square root of variance")

# Q5: June Los Angeles daily high temperatures; assumed normal N(78, 5) in Fahrenheit
mu_f <- 78; sd_f <- 5
add_result("Q5", "P(temp F >= 83)", pnorm(83, mean = mu_f, sd = sd_f, lower.tail = FALSE),
           "At least 83 F")
add_result("Q5", "10th percentile F", qnorm(0.10, mean = mu_f, sd = sd_f),
           "Very cold threshold")
mu_c <- (mu_f - 32) * 5/9
sd_c <- sd_f * 5/9
add_result("Q5", "Normal mean C", mu_c, "F-to-C linear transformation")
add_result("Q5", "Normal standard deviation C", sd_c, "Scale SD by 5/9")

# Q6: Basketball foul shots, P(make)=0.8, P(miss)=0.2
add_result("Q6", "First miss on 5th shot", dgeom(4, prob = 0.2), "4 makes then a miss")
add_result("Q6", "First make on 4th shot", dgeom(3, prob = 0.8), "3 misses then a make")
add_result("Q6", "First make within 3 shots", pgeom(2, prob = 0.8), "1 - P(3 misses)")

# Q7: Archery, n=6 independent arrows and p(bullseye)=0.8
add_result("Q7", "First bullseye on 3rd arrow", dgeom(2, prob = 0.8), "2 misses then hit")
add_result("Q7", "At least one miss in 6", 1 - dbinom(6, size = 6, prob = 0.8),
           "Complement of all six hits")
add_result("Q7", "Exactly 4 bullseyes", dbinom(4, size = 6, prob = 0.8), "Binomial probability")
add_result("Q7", "At least 4 bullseyes", pbinom(3, size = 6, prob = 0.8, lower.tail = FALSE),
           "P(4)+P(5)+P(6)")
add_result("Q7", "At most 4 bullseyes", pbinom(4, size = 6, prob = 0.8), "P(0 through 4)")

# Q8: Sickle cell inheritance illustration; both parents carriers (assumed independent births)
p_disease <- 0.25
add_result("Q8", "Exactly 2 of 3 affected", dbinom(2, size = 3, prob = p_disease),
           "Binomial; 3 births")
add_result("Q8", "None of 3 affected", dbinom(0, size = 3, prob = p_disease),
           "Binomial; 3 births")
add_result("Q8", "First affected child is 3rd", dgeom(2, prob = p_disease),
           "First two unaffected; third affected")

write.csv(results, file.path(out_dir, "lesson05_probability_results.csv"), row.names = FALSE)

# Reproducible plots: only theoretical distribution functions, no external datasets
png(file.path(out_dir, "q2_standard_normal_regions.png"), width = 1100, height = 650, res = 140)
x <- seq(-3.5, 3.5, length.out = 900)
plot(x, dnorm(x), type = "l", lwd = 2, main = "Standard Normal Distribution",
     xlab = "z-score", ylab = "Density")
regions <- list(c(-3.5,-1.45), c(-0.3, 1.4))
cols <- c("skyblue", "lightgoldenrod")
for (i in seq_along(regions)) {
  v <- x[x >= regions[[i]][1] & x <= regions[[i]][2]]
  polygon(c(v[1], v, tail(v, 1)), c(0, dnorm(v), 0), col = cols[i], border = NA)
}
lines(x, dnorm(x), lwd = 2)
legend("topright", legend = c("Z < -1.45", "-0.3 < Z < 1.4"), fill = cols, bty = "n")
dev.off()

png(file.path(out_dir, "q7_binomial_archery.png"), width = 1100, height = 650, res = 140)
k <- 0:6
barplot(dbinom(k, size = 6, prob = 0.8), names.arg = k,
        main = "Number of Bullseyes in 6 Arrows (p=0.8)",
        xlab = "Bullseyes", ylab = "Probability", col = "steelblue")
dev.off()

# Lightweight reproducibility checks for key manually derived answers
stopifnot(abs(expected_bag_revenue - 19.5) < 1e-12,
          abs(variance_bag_revenue - 527.25) < 1e-12,
          abs(dbinom(2, size=3, prob=0.25) - 0.140625) < 1e-12,
          abs(pbinom(3, size=6, prob=0.8, lower.tail=FALSE) - 0.90112) < 1e-12)
cat("Expected baggage revenue: $", sprintf("%.2f", expected_bag_revenue),
    " | SD: $", sprintf("%.2f", sd_bag_revenue), "\n", sep = "")
cat("Archery P(at least 4 bullseyes): ", sprintf("%.5f", pbinom(3,6,0.8, lower.tail=FALSE)), "\n", sep = "")
cat("Lesson 5 completed successfully. Outputs: ", out_dir, "\n", sep = "")
